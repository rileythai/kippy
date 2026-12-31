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

# fortran unit tests, run with `meson test` (mise run test)

test_units = executable(
  'test_units',
  files('test_units.f90'),
  fortran_args: fflags,
  link_with: reader_lib,
  link_language: 'fortran',
  install: false,
)
test('units', test_units)

test_bands = executable(
  'test_bands',
  files('test_bands.f90'),
  fortran_args: fflags,
  link_with: [kipp_lib, reader_lib],
  link_language: 'fortran',
  install: false,
)
test('bands', test_bands)
