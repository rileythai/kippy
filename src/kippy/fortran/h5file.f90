! kippy - Kippenhahn diagram viewer
! Copyright (C) 2026 the kippy authors (see AUTHORS)
!
! This file is part of kippy.
!
! kippy is free software: you can redistribute it and/or modify
! it under the terms of the GNU Lesser General Public License as
! published by the Free Software Foundation, either version 3 of the
! License, or (at your option) any later version.
!
! kippy is distributed in the hope that it will be useful, but WITHOUT
! ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
! FITNESS FOR A PARTICULAR PURPOSE. See the GNU Lesser General Public
! License for more details.
!
! You should have received a copy of the GNU Lesser General Public
! License along with kippy. If not, see <https://www.gnu.org/licenses/>.

! h5file.f90 -- read-only access to the columns of an HDF5 file
module h5file
   !! Read-only access to columns of an HDF5 file.
   !!
   !! A column is a 1-d dataset of integers or floats, of any precision, read as float64. A failure
   !! stops the program w/ an error naming file or column, or prints it if caller passes `ok`. HDF5
   !! calls are in h5file.c.

   use typedef, only: int32, int64, real64
   use iso_c_binding, only: c_char, c_int, c_int64_t, c_size_t, c_double, c_null_char

   implicit none (type, external)
   private

   public :: H5_NAME_LEN, h5_open, h5_close, h5_columns, h5_rows, h5_read, h5_text

   integer(int32), parameter :: H5_NAME_LEN = 256
      !! Longest column name or text attribute, w/ its terminating null.

   interface
      integer(c_int64_t) function c_open(path) bind(c, name='kippy_h5_open')
         !! Open file read-only and return its HDF5 id, or -1.
         import :: c_int64_t, c_char
         character(kind=c_char), intent(in) :: path(*)
            !! Null-terminated path.
      end function c_open

      subroutine h5_close(file) bind(c, name='kippy_h5_close')
         !! Close file opened by `h5_open`.
         import :: c_int64_t
         integer(c_int64_t), value :: file
            !! File id.
      end subroutine h5_close

      integer(c_int64_t) function c_rows(file, path) bind(c, name='kippy_h5_rows')
         !! Return number of rows of column, or -1 if `path` is not one.
         import :: c_int64_t, c_char
         integer(c_int64_t), value :: file
            !! File id.
         character(kind=c_char), intent(in) :: path(*)
            !! Null-terminated column path.
      end function c_rows

      integer(c_int64_t) function c_links(file, group) bind(c, name='kippy_h5_links')
         !! Return number of links in group, or -1.
         import :: c_int64_t, c_char
         integer(c_int64_t), value :: file
            !! File id.
         character(kind=c_char), intent(in) :: group(*)
            !! Null-terminated group path.
      end function c_links

      integer(c_int) function c_link_name(file, group, k, name, len) bind(c, name='kippy_h5_link_name')
         !! Get name of one link of group, returning 0, or -1 on failure.
         import :: c_int, c_int64_t, c_size_t, c_char
         integer(c_int64_t), value :: file
            !! File id.
         character(kind=c_char), intent(in) :: group(*)
            !! Null-terminated group path.
         integer(c_int64_t), value :: k
            !! Link index from 0, in creation order if group tracks it, else alphabetical.
         character(kind=c_char), intent(out) :: name(*)
            !! Null-terminated name.
         integer(c_size_t), value :: len
            !! Length of `name`.
      end function c_link_name

      integer(c_int) function c_read(file, path, first, n, v) bind(c, name='kippy_h5_read')
         !! Read rows of a column as float64, returning 0, or -1 on failure.
         import :: c_int, c_int64_t, c_char, c_double
         integer(c_int64_t), value :: file
            !! File id.
         character(kind=c_char), intent(in) :: path(*)
            !! Null-terminated column path.
         integer(c_int64_t), value :: first
            !! First row, from 0.
         integer(c_int64_t), value :: n
            !! Number of rows.
         real(c_double), intent(out) :: v(*)
            !! Value of each row.
      end function c_read

      integer(c_int) function c_text(file, path, attr, text, len) bind(c, name='kippy_h5_text')
         !! Get text attribute, returning 0, or -1 if it is not one string.
         import :: c_int, c_int64_t, c_size_t, c_char
         integer(c_int64_t), value :: file
            !! File id.
         character(kind=c_char), intent(in) :: path(*)
            !! Null-terminated column path.
         character(kind=c_char), intent(in) :: attr(*)
            !! Null-terminated attribute name.
         character(kind=c_char), intent(out) :: text(*)
            !! Null-terminated value, empty if column has no such attribute.
         integer(c_size_t), value :: len
            !! Length of `text`.
      end function c_text
   end interface

contains

   subroutine fail(msg, ok)
      !! Print message and set `ok` false, or stop program if caller passed no `ok`.
      ! Arguments
      character(len=*), intent(in) :: msg
         !! What failed.
      logical, intent(out), optional :: ok
         !! Set false.
      if (.not. present(ok)) error stop '[h5file] '//msg
      print '(a)', ' [h5file] '//msg
      ok = .false.
   end subroutine fail

   integer(int64) function h5_open(path, ok) result(file)
      !! Open HDF5 file read-only and return its id.
      ! Arguments
      character(len=*), intent(in) :: path
         !! Path of file.
      logical, intent(out), optional :: ok
         !! Whether file opened.
      logical :: exists
      if (present(ok)) ok = .true.
      file = c_open(trim(path)//c_null_char)
      if (file >= 0) return
      inquire (file=trim(path), exist=exists)
      if (exists) then
         call fail('cannot open '//trim(path)//': not an HDF5 file, or still open in a running code', ok)
      else
         call fail('no file '//trim(path), ok)
      end if
   end function h5_open

   subroutine h5_columns(file, group, names)
      !! List every column of a group, none if there is no such group.
      !!
      !! In creation order if group tracks it, else alphabetical. Leaves out subgroups and datasets
      !! that are not columns.
      ! Arguments
      integer(int64), intent(in) :: file
         !! File id.
      character(len=*), intent(in) :: group
         !! Path of group, `/` for root.
      character(len=H5_NAME_LEN), allocatable, intent(out) :: names(:)
         !! Name of each column.
      character(len=H5_NAME_LEN), allocatable :: tmp(:)
      character(len=H5_NAME_LEN) :: name
      integer(int64) :: k, nlinks
      integer(int32) :: n

      nlinks = c_links(file, trim(group)//c_null_char)
      allocate (tmp(max(nlinks, 0_int64)))
      n = 0
      do k = 0, nlinks - 1
         if (c_link_name(file, trim(group)//c_null_char, k, name, int(H5_NAME_LEN, c_size_t)) /= 0) &
            error stop '[h5file] cannot read the column names'
         name = from_c(name)
         if (h5_rows(file, trim(group)//'/'//name) < 0) cycle
         n = n + 1
         tmp(n) = name
      end do
      names = tmp(1:n)
   end subroutine h5_columns

   integer(int64) function h5_rows(file, path) result(rows)
      !! Return number of rows of column, or -1 if `path` is not one.
      ! Arguments
      integer(int64), intent(in) :: file
         !! File id.
      character(len=*), intent(in) :: path
         !! Path of column.
      rows = c_rows(file, trim(path)//c_null_char)
   end function h5_rows

   subroutine h5_read(file, path, first, v, ok)
      !! Read `size(v)` rows of a column.
      ! Arguments
      integer(int64), intent(in) :: file
         !! File id.
      character(len=*), intent(in) :: path
         !! Path of column.
      integer(int64), intent(in) :: first
         !! First row, from 0.
      real(real64), contiguous, intent(out) :: v(:)
         !! Value of each row.
      logical, intent(out), optional :: ok
         !! Whether every row was read.
      character(len=64) :: span
      if (present(ok)) ok = .true.
      if (c_read(file, trim(path)//c_null_char, first, size(v, kind=int64), v) == 0) return
      write (span, '(i0,a,i0)') first, ' to ', first + size(v, kind=int64) - 1
      call fail('cannot read rows '//trim(span)//' of '//trim(path)//': column too short or damaged', ok)
   end subroutine h5_read

   function h5_text(file, path, attr) result(text)
      !! Return text attribute of a column, blank if it has none.
      ! Arguments
      integer(int64), intent(in) :: file
         !! File id.
      character(len=*), intent(in) :: path
         !! Path of column.
      character(len=*), intent(in) :: attr
         !! Name of attribute.
      character(len=H5_NAME_LEN) :: text
      if (c_text(file, trim(path)//c_null_char, trim(attr)//c_null_char, text, int(H5_NAME_LEN, c_size_t)) /= 0) &
         error stop '[h5file] attribute '//trim(attr)//' of '//trim(path)//' is not one line of text'
      text = from_c(text)
   end function h5_text

   pure function from_c(s) result(t)
      !! Return null-terminated string blank-padded.
      ! Arguments
      character(len=*), intent(in) :: s
         !! String holding a null.
      character(len=len(s)) :: t
      t = s(1:index(s, c_null_char) - 1)
   end function from_c

end module h5file
