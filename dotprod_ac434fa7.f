C     Fortran subroutine to calculate vector dot product
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
      IMPLICIT NONE
      INTEGER N, I
      REAL A(N), B(N), RESULT
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 3)
      REAL VEC1(N), VEC2(N), DOT_RESULT
      INTEGER I
      
C     Initialize test vectors
      DO I = 1, N
        VEC1(I) = REAL(I)
        VEC2(I) = REAL(I * 2)
      END DO
      
C     Calculate dot product
      CALL DOT_PRODUCT_VEC(N, VEC1, VEC2, DOT_RESULT)
      
C     Print result
      PRINT *, 'Vector 1: '
      DO I = 1, N
        PRINT *, VEC1(I)
      END DO
      
      PRINT *, 'Vector 2: '
      DO I = 1, N
        PRINT *, VEC2(I)
      END DO
      
      PRINT *, 'Dot Product: ', DOT_RESULT
      
      STOP
      END