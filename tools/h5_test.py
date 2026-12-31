#!/usr/bin/env python3
# kippy - Kippenhahn diagram viewer
# Copyright (C) 2026 the kippy authors (see AUTHORS)
#
# This file is part of kippy.
#
# kippy is free software: you can redistribute it and/or modify
# it under the terms of the GNU Lesser General Public License as
# published by the Free Software Foundation, either version 3 of the
# License, or (at your option) any later version.
#
# kippy is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE. See the GNU Lesser General Public
# License for more details.
#
# You should have received a copy of the GNU Lesser General Public
# License along with kippy. If not, see <https://www.gnu.org/licenses/>.

"""check what the .h5 reader does beyond drawing like a .kipp (tools/golden.py)

runs convdump and convview on small files made with h5py:

    uv run tools/h5_test.py
"""

import os
import re
import subprocess
import tempfile
import time
from pathlib import Path

import h5py
import numpy as np

import kippy

NZONE = 8
MODELS = [1, 2, 3]


def write(path, models=MODELS, **columns):
    """write a small run; columns override or add cell columns as (data, attributes)"""
    ncell = NZONE * len(models)
    zone = np.tile(np.arange(NZONE), len(models))
    cells = {
        "m_g": (2e33 * (NZONE - zone) / NZONE, {}),
        "r_cm": (7e10 * (NZONE - zone) / NZONE, {}),
        "mixing_type": ((zone >= 6).astype("i1"), {}),
        "eps_nuc": ((10.0**zone).astype("f4"), {}),
        **columns
    }
    with h5py.File(path, "w", track_order=True) as h5:
        for name, (data, attrs) in cells.items():
            h5[name] = np.broadcast_to(data, ncell) if np.ndim(data) == 0 else data
            h5[name].attrs.update(attrs)
        h5["models/model_number"] = models
        h5["models/star_age_yr"] = 1e3 * np.array(models)
        h5["models/first_row"] = NZONE * np.arange(len(models))
        h5["models/n_cells"] = np.full(len(models), NZONE, "i4")
    return path


def write_ramp_masses(path):
    """replace the masses by a surface to centre ramp, so that cells have a height to draw"""
    with h5py.File(path, "a") as h5:
        h5["m_g"][:] = np.tile(2e33 * np.arange(NZONE, 0, -1) / NZONE, len(h5["m_g"]) // NZONE)


def run(name, path, commands=()):
    """exit code and output of a kippy executable, headless"""
    env = kippy.child_env()
    env.pop("DISPLAY", None)
    proc = subprocess.run([str(kippy.executable(name)), str(path)],
                          check=False,
                          env=env,
                          input="".join(c + "\n" for c in [*commands, "quit"]),
                          stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT,
                          text=True)
    return proc.returncode, proc.stdout


def dumped(path):
    """convdump's values that the reader sets; it also prints .cnv-only ones that no .h5 fills"""
    code, out = run("convdump", path)
    assert code == 0, out
    return re.findall(r"(nmodels|ncyc|nconv|ncoord|xmcoord\.sum)[= ]\s*(\S+)", out)


def field_line(output, name):
    """last line of a field list that names the column"""
    return [line.split() for line in output.splitlines() if name in line.split()[1:2]][-1][2:]


def test_trace_value_keeps_float64():
    trace = np.full(NZONE * 3, 1.0)
    trace[5] = 1e-55
    write("a.h5", tri_alpha=(trace, {}))
    code, out = run("convview", "a.h5", ["fields"])
    assert code == 0, out
    assert field_line(out, "tri_alpha") == ["log", "1.000E-55", "..", "1.000E+00"], out


def test_range_is_blank_until_column_is_drawn():
    write("a.h5", T_K=(np.linspace(1.0, 9.0, NZONE * 3), {"scale": "log"}))
    _, out = run("convview", "a.h5", ["fields"])
    assert field_line(out, "T_K") == ["log"], out
    _, out = run("convview", "a.h5", ["color T_K", "fields"])
    assert field_line(out, "T_K") == ["log", "1.000E+00", "..", "9.000E+00"], out


def test_fixed_length_attributes_as_fortran_writes_them():
    write("a.h5", T_K=(1.0, {"scale": np.bytes_("linear  "), "units": np.bytes_("K")}))
    code, out = run("convview", "a.h5", ["fields"])
    assert code == 0, out
    assert field_line(out, "T_K") == ["lin"], out


def test_log_scale_without_positive_values_falls_back_to_linear():
    write("a.h5", L=(-1.0, {"scale": "log"}))
    code, out = run("convview", "a.h5", ["color L", "fields"])
    assert code == 0, out
    assert "no log scale for L" in out, out
    assert field_line(out, "L")[0] == "lin", out


def test_last_copy_of_a_model_wins():
    old, new = np.linspace(4.0, 6.0, NZONE), np.linspace(1.0, 9.0, NZONE)
    write("restarted.h5", models=[1, 3, 2, 3], m_g=(np.repeat([1.0, 2.0, 3.0, 5.0], NZONE), {}),
          T_K=(np.r_[new, old, new[::-1], new], {}))
    write("clean.h5", models=[1, 2, 3], m_g=(np.repeat([1.0, 3.0, 5.0], NZONE), {}),
          T_K=(np.r_[new, new[::-1], new], {}))
    dumps, pngs = [], []
    for name in ("restarted", "clean"):
        dumps.append(dumped(f"{name}.h5"))
        write_ramp_masses(f"{name}.h5")
        run("convview", f"{name}.h5", ["color T_K", f"save {name}.png"])
        pngs.append(Path(f"{name}.png").read_bytes())
    assert dumps[0] == dumps[1], dumps
    assert pngs[0] == pngs[1]


def test_rows_past_the_last_model_are_ignored():
    write("a.h5")
    whole = dumped("a.h5")
    with h5py.File("a.h5", "a") as h5:
        for name in ("m_g", "r_cm", "mixing_type", "eps_nuc"):
            data = np.r_[h5[name][:], np.full(5, 9)]
            del h5[name]
            h5[name] = data
    assert dumped("a.h5") == whole


def test_unreadable_colour_column_keeps_the_session():
    write("a.h5", T_K=(np.ones(NZONE), {}))
    code, out = run("convview", "a.h5", ["color T_K", "color 4", "fields", "save after.png"])
    assert code == 0 and "of T_K" in out, out
    assert Path("after.png").exists(), out


def test_file_rewritten_after_loading_is_refused():
    write("live.h5", T_K=(1.0, {"scale": "log"}))
    env = {k: v for k, v in kippy.child_env().items() if k != "DISPLAY"}
    with subprocess.Popen([str(kippy.executable("convview")), "live.h5"],
                          env=env,
                          stdin=subprocess.PIPE,
                          stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT,
                          text=True) as proc:
        proc.stdin.write("save loaded.png\n")
        proc.stdin.flush()
        deadline = time.monotonic() + 20
        while not Path("loaded.png").exists():
            assert time.monotonic() < deadline, "convview did not load live.h5"
            time.sleep(0.05)
        write("live.h5", models=[1, 2, 4], T_K=(2.0, {"scale": "log"}))
        out, _ = proc.communicate("color T_K\nsave still.png\nquit\n", timeout=20)
    assert proc.returncode == 0 and "live.h5 has changed" in out, out
    assert Path("still.png").exists(), out


def test_errors_name_what_is_wrong():
    Path("text.h5").write_text("not hdf5\n")
    code, out = run("convdump", "text.h5")
    assert code != 0 and "cannot open text.h5" in out, out
    code, out = run("convdump", "absent.h5")
    assert code != 0 and "no file absent.h5" in out, out

    with h5py.File("other.h5", "w") as h5:
        h5["m_g"] = [1.0]
    code, out = run("convdump", "other.h5")
    assert code != 0, out
    for name in ("models/model_number", "models/star_age_yr", "models/first_row", "models/n_cells", "r_cm",
                 "mixing_type", "eps_net_erg_g_s"):
        assert name in out, out
    assert " m_g" not in out, out

    write("short.h5", r_cm=(np.ones(NZONE), {}))
    code, out = run("convdump", "short.h5")
    assert code != 0 and "r_cm" in out, out

    write("scale.h5", T_K=(1.0, {"scale": "sqrt"}))
    code, out = run("convdump", "scale.h5")
    assert code != 0 and "T_K has scale sqrt" in out, out

    write("unit.h5", m_g=(1.0, {"units": "lb"}))
    code, out = run("convdump", "unit.h5")
    assert code != 0 and "m_g has unit lb" in out, out


def main():
    with tempfile.TemporaryDirectory() as tmp:
        os.chdir(tmp)
        for name, test in list(globals().items()):
            if name.startswith("test_"):
                test()
                print("ok", name)


if __name__ == "__main__":
    main()
