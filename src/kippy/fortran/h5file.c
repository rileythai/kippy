/* kippy - Kippenhahn diagram viewer
 * Copyright (C) 2026 the kippy authors (see AUTHORS)
 *
 * This file is part of kippy.
 *
 * kippy is free software: you can redistribute it and/or modify
 * it under the terms of the GNU Lesser General Public License as
 * published by the Free Software Foundation, either version 3 of the
 * License, or (at your option) any later version.
 *
 * kippy is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU Lesser General Public
 * License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public
 * License along with kippy. If not, see <https://www.gnu.org/licenses/>.
 */

/* h5file.c -- the few HDF5 calls h5file.f90 needs
 *
 * in C because hdf5.h then checks the types and constants, and gfortran's
 * hdf5.mod only works with the compiler version that built it.
 *
 * a "column" is a 1-d dataset of integers or floats. every function returns -1
 * on failure; the caller prints the message, so HDF5's own error stack is off.
 */
#include <hdf5.h>
#include <string.h>

int64_t kippy_h5_open(const char *path)
{
    H5Eset_auto2(H5E_DEFAULT, NULL, NULL);
    return H5Fopen(path, H5F_ACC_RDONLY, H5P_DEFAULT);
}

void kippy_h5_close(int64_t file)
{
    H5Fclose(file);
}

/* number of rows of a column */
int64_t kippy_h5_rows(int64_t file, const char *path)
{
    hssize_t rows = -1;
    hid_t dset = H5Dopen2(file, path, H5P_DEFAULT);
    if (dset < 0) return -1;
    hid_t space = H5Dget_space(dset), type = H5Dget_type(dset);
    H5T_class_t cls = H5Tget_class(type);
    if (H5Sget_simple_extent_ndims(space) == 1 && (cls == H5T_INTEGER || cls == H5T_FLOAT))
        rows = H5Sget_simple_extent_npoints(space);
    H5Tclose(type);
    H5Sclose(space);
    H5Dclose(dset);
    return rows;
}

/* number of links in a group */
int64_t kippy_h5_links(int64_t file, const char *group)
{
    H5G_info_t info;
    return H5Gget_info_by_name(file, group, &info, H5P_DEFAULT) < 0 ? -1 : (int64_t)info.nlinks;
}

/* name of link k (from 0) of a group, in creation order if the group tracks
 * it, else alphabetical */
int kippy_h5_link_name(int64_t file, const char *group, int64_t k, char *name, size_t len)
{
    unsigned flags = 0;
    hid_t grp = H5Gopen2(file, group, H5P_DEFAULT);
    if (grp < 0) return -1;
    hid_t plist = H5Gget_create_plist(grp);
    H5Pget_link_creation_order(plist, &flags);
    H5Pclose(plist);
    H5_index_t order = (flags & H5P_CRT_ORDER_TRACKED) ? H5_INDEX_CRT_ORDER : H5_INDEX_NAME;
    ssize_t n = H5Lget_name_by_idx(grp, ".", order, H5_ITER_INC, (hsize_t)k, name, len, H5P_DEFAULT);
    H5Gclose(grp);
    return (n < 0 || (size_t)n >= len) ? -1 : 0;
}

/* read n rows of a column from row first (from 0), converted to double */
int kippy_h5_read(int64_t file, const char *path, int64_t first, int64_t n, double *v)
{
    hsize_t start = (hsize_t)first, count = (hsize_t)n;
    herr_t err = -1;
    hid_t dset = H5Dopen2(file, path, H5P_DEFAULT);
    if (dset < 0) return -1;
    hid_t space = H5Dget_space(dset), mem = H5Screate_simple(1, &count, NULL);
    if (first >= 0 && first + n <= H5Sget_simple_extent_npoints(space) &&
        H5Sselect_hyperslab(space, H5S_SELECT_SET, &start, NULL, &count, NULL) >= 0)
        err = H5Dread(dset, H5T_NATIVE_DOUBLE, mem, space, H5P_DEFAULT, v);
    H5Sclose(mem);
    H5Sclose(space);
    H5Dclose(dset);
    return err < 0 ? -1 : 0;
}

/* text attribute of a column, "" if it has none. fixed and variable length
 * strings both occur: Fortran writes the first, h5py the second */
int kippy_h5_text(int64_t file, const char *path, const char *attr, char *text, size_t len)
{
    int status = -1;
    text[0] = '\0';
    if (H5Aexists_by_name(file, path, attr, H5P_DEFAULT) <= 0) return 0;
    hid_t a = H5Aopen_by_name(file, path, attr, H5P_DEFAULT, H5P_DEFAULT);
    if (a < 0) return -1;
    hid_t type = H5Aget_type(a), space = H5Aget_space(a);
    if (H5Tget_class(type) == H5T_STRING && H5Sget_simple_extent_npoints(space) == 1) {
        if (H5Tis_variable_str(type) > 0) {
            char *s = NULL;
            if (H5Aread(a, type, &s) >= 0 && s && strlen(s) < len) {
                strcpy(text, s);
                status = 0;
            }
            if (s) H5free_memory(s);
        } else if (H5Tget_size(type) < len && H5Aread(a, type, text) >= 0) {
            text[H5Tget_size(type)] = '\0';
            status = 0;
        }
    }
    H5Sclose(space);
    H5Tclose(type);
    H5Aclose(a);
    return status;
}
