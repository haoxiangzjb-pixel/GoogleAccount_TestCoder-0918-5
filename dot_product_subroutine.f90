! Fortran subroutine to calculate the dot product of two vectors
      subroutine calculate_dot_product(vec1, vec2, n, result)
          implicit none
          
          ! Input parameters
          integer, intent(in) :: n                    ! Size of vectors
          real, intent(in) :: vec1(n), vec2(n)       ! Input vectors
          real, intent(out) :: result                ! Result of dot product
          
          ! Local variables
          integer :: i
          
          ! Initialize result
          result = 0.0
          
          ! Calculate dot product
          do i = 1, n
              result = result + vec1(i) * vec2(i)
          end do
          
      end subroutine calculate_dot_product

! Example program to demonstrate the subroutine
      program test_dot_product
          implicit none
          
          integer, parameter :: n = 3
          real :: vector1(n) = [1.0, 2.0, 3.0]
          real :: vector2(n) = [4.0, 5.0, 6.0]
          real :: dot_product
          
          ! Call the subroutine
          call calculate_dot_product(vector1, vector2, n, dot_product)
          
          ! Print the result
          print *, 'Dot product of vectors: ', dot_product
          
      end program test_dot_product