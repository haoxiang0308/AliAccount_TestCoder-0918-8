C     Subroutine to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program to test the subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      
      INTEGER I
      
C     Initialize test vectors
      DO I = 1, N
         A(I) = I * 1.0
         B(I) = I * 2.0
      END DO
      
C     Call the subroutine
      CALL DOT_PRODUCT_VEC(N, A, B, RESULT)
      
C     Print the result
      PRINT *, 'Dot product result: ', RESULT
      
      STOP
      END