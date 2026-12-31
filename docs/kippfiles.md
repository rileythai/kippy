# `kipp` files

## Introduction

When using `kippy` with `MESA`, it is generally optimal for both disk space and file count to instead dump the relevant quantities into Fortran binary over the native ASCII formats of `profile` files. The routines to make the `.kipp` files that `kippy` expects, and an example/tutorial for their implementation, are on the [writing from MESA](mesa.md) page.

The [file format](#file-format) itself is specified below,
for writing `.kipp` files from other codes. The same data can also be stored as a compressed
[HDF5 file](#hdf5-file), which suits long runs.

## File format

A `.kipp` input is two files: the binary data file, whose path must end in
`.kipp`, and a plain text sidecar header describing its columns.

### Data file

The data file is a headerless stream of **little-endian 64-bit IEEE floats**
with no record markers. It is read as rows of `ncols` values, where `ncols`
comes from the header, and each row is one cell of one model. Integer
quantities such as the model number and mixing type are stored as floats and
rounded to the nearest integer.

- The rows of one model must be contiguous. A row whose model number differs
  from the previous row starts a new model.
- Within a model, rows run from the **surface to the centre**, as MESA numbers
  its zones. `kippy` reverses them on load.
- Model numbers should increase through the file. A restart may append rows
  with model numbers that jump backwards; when a model number appears more than
  once, the last copy in the file is kept.
- The age and time step of a model are taken from its last row, so every row of
  a model should carry the same values.
- The file must contain at least two models. A partial row at the end of the
  file, such as one left by a run that was killed mid-write, is ignored.

The file can be read in Python with:

```python
import numpy as np

data = np.fromfile("profile.kipp", dtype="<f8").reshape(-1, ncols)
```

### Header file

For a data file `path/to/file.kipp`, the header is `path/to/file.kipp.hdr`. If
that is absent, `kippy` looks for `file.kipp.hdr` in the working directory.

The header is read line by line, and the first word of each line decides how it
is used:

| Line | Meaning |
| --- | --- |
| `ncols <n>` | Number of values per row. Required |
| `<index> <name> [unit]` | Names column `<index>`, counted from 1, with an optional unit |
| `dtype ...`, `columns`, `columns:` | Ignored |
| Blank lines and any other line | Ignored |

!!! warning
    The `dtype` line is informational only. `kippy` always reads the data as
    little-endian float64, so a file written with any other type will load as
    garbage.

Column names are case-sensitive single words; use letters, digits and
underscores only, since a space, comma or slash ends the name. Every index must
lie between 1 and `ncols`, and `ncols` can be at most 512. Columns without a
name line are skipped.

The optional third word is the column's unit, for example `2 star_age Myr` or
`8 rho g/cm^3`. The age, time step, mass and radius columns are converted from
it on load, so it must be one of the units below for that column's role (any
case), and any other unit stops the load with an error. Without a unit these
columns are read in the units their names imply. A stated mass or radius unit
also becomes that axis's starting display unit; the time axis picks its unit
from the view.

| Role | Units |
| --- | --- |
| Age, time step | `s`, `min`, `hr`, `d`, `yr`, `kyr`, `Myr`, `Gyr` |
| Mass | `g`, `kg`, `Msun` |
| Radius | `cm`, `m`, `km`, `Rsun` |

The mixing and energy columns ignore a unit. For a colour field, the unit only
labels the colorbar.

### Required columns

Each role below must be named by one of its accepted names, except the time
step, which is optional. The units are those used when the header line gives
none.

| Role | Accepted names | Units |
| --- | --- | --- |
| Model number | `model_number`, `model` | |
| Age | `star_age_yr`, `star_age`, `age_yr` | yr |
| Time step (optional) | `dt_s`, `dt` | s |
| Mass coordinate | `m_g`, `mass_g`, `mass` | g |
| Radius coordinate | `r_cm`, `radius_cm`, `r` | cm |
| Mixing type | `mixing_type`, `mix_type`, `mixing` | MESA mixing code |
| Energy generation | `eps_net_erg_g_s`, `eps_nuc`, `eps_net`, `eps` | erg/g/s |

The mixing column uses MESA's mixing codes, mapped to the `kippy` zone types:

| Code | Zone type |
| --- | --- |
| 0 | Radiative |
| 1 | Convective |
| 2 | Overshoot |
| 3 | Semiconvective |
| 4 | Thermohaline |
| 5 | Neutral (MESA rotational mixing) |
| 9 | Convective (MESA leftover convection) |
| Any other | Neutral |

The energy column drives the single `epsnuc` layer; there is no separate
neutrino layer, so a net rate such as `eps_nuc - non_nuc_neu` is the natural
choice. Each cell is binned to the nearest integer of `log10|eps|`, positive
values as gain and negative values as loss. Cells with `|eps|` below
`10^0.5`, about 3.16 erg/g/s, are not drawn.

### Colour fields

Every other named column, such as `zone`, `dm_g` or `T_K` in the example above,
is offered as a colour field under its header name, so it can be shown with
`color <name>`. Names longer than 32 characters are truncated. See
[colour fields](formats.md#colour-fields) for how the values are binned and
how the colorbar title shows the unit.

## HDF5 file

A path ending in `.h5` is read as an HDF5 file of columns. It holds the same quantities as a `.kipp`
stream and needs no header file. Each column is a one-dimensional dataset of integers or floats of any
precision, which `kippy` converts to 64-bit floats as it reads.

### Cell columns

Cell columns sit at the top level and have one value per cell:

- the four cell roles of [required columns](#required-columns), under the same accepted names: mass
  coordinate, radius coordinate, mixing type and energy generation.
- any other column, offered as a [colour field](#colour-fields) under its dataset name.

The cells of one model are contiguous and run from the **surface to the centre**.

### Models

The group `models` has one value per model in each dataset:

| Dataset | Meaning |
| --- | --- |
| `model_number` | Model number |
| `star_age_yr` | Age, in years unless `units` says otherwise |
| `dt_s` | Time step, in seconds unless `units` says otherwise. Optional |
| `first_row` | Row of the model's first cell in every cell column, counted from 0 |
| `n_cells` | Number of cells |

The other accepted names of the first three also work. When a model number appears more than once, the
last copy is kept. Rows that no model points to are ignored, and so are models missing from any of these
datasets. A writer that adds the cells first and `n_cells` last therefore leaves a readable file if it is
killed.

If a required dataset is missing, the load stops with an error that lists every missing one.

### Attributes

Both are optional text attributes of a dataset:

| Attribute | Meaning |
| --- | --- |
| `units` | Unit of the column, with the names and rules of the [header file](#header-file) |
| `scale` | `log` or `linear`, the scale a colour field starts in |

`kippy` reads a colour field when it is first drawn, so the `color` list shows no range for it before
that. Without a `scale`, `kippy` must read the column to choose one, as
[colour fields](formats.md#colour-fields) describes, and the first `color` list waits for every such
column. State a `scale` in files of long runs.

### Writing

- Create the file with creation order tracking (`track_order=True` in h5py,
  `H5Pset_link_creation_order` in HDF5). `kippy` then numbers the colour fields in the order they were
  written, and otherwise alphabetically.
- Compress with gzip and shuffle, which every HDF5 library can read. Chunks of 131072 rows suit
  `kippy`, which reads about 8 of them at a time.
- 32-bit floats keep 7 digits and turn values below about 1e-45 into zero, so keep the mass coordinate
  and trace abundances in 64 bits.

```python
import h5py
import numpy as np

n_cells = np.array([1500, 1510])
with h5py.File("run.h5", "w", track_order=True) as h5:
    for name, values in cells.items():  # m_g, r_cm, mixing_type, eps_nuc, ...
        h5.create_dataset(name, data=values, chunks=(131072,), maxshape=(None,),
                          shuffle=True, compression="gzip", compression_opts=1)
    h5["T_K"].attrs["scale"] = "log"
    h5["models/model_number"] = [1, 2]
    h5["models/star_age_yr"] = [1.0e3, 1.1e3]
    h5["models/first_row"] = np.cumsum(n_cells) - n_cells
    h5["models/n_cells"] = n_cells
```

One model of a column is then `h5["T_K"][first:first + n]`.

!!! note
    HDF5 locks a file while a program has it open for writing, so `kippy` cannot open it until that
    program closes it. Set `HDF5_USE_FILE_LOCKING=FALSE` in the environment to open it anyway.
