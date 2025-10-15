C     Subroutine to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      IMPLICIT NONE
      
C     Declare variables
      INTEGER N, I
      REAL A(N), B(N), RESULT
      
C     Initialize result to zero
      RESULT = 0.0
      
C     Calculate the dot product
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      
      INTEGER, PARAMETER :: N = 3
      REAL A(N), B(N), RESULT
      
C     Initialize test vectors
      A(1) = 1.0
      A(2) = 2.0
      A(3) = 3.0
      
      B(1) = 4.0
      B(2) = 5.0
      B(3) = 6.0
      
C     Call the subroutine
      CALL DOT_PRODUCT_VEC(A, B, N, RESULT)
      
C     Print the result
      PRINT *, 'Dot product of the two vectors is: ', RESULT
      
      STOP
      END