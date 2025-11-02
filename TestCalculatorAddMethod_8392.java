

public class TestCalculatorAddMethod_8392 {
    
    public static void main(String[] args) {
        TestCalculatorAddMethod_8392 test = new TestCalculatorAddMethod_8392();
        
        // Run all tests
        test.testAddPositiveNumbers();
        test.testAddNegativeNumbers();
        test.testAddPositiveAndNegativeNumber();
        test.testAddWithZero();
        test.testAddWithZeroNegative();
        
        System.out.println("All tests passed!");
    }
    
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        assert result == 8 : "5 + 3 should equal 8";
        System.out.println("testAddPositiveNumbers passed");
    }
    
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -3);
        assert result == -8 : "-5 + (-3) should equal -8";
        System.out.println("testAddNegativeNumbers passed");
    }
    
    public void testAddPositiveAndNegativeNumber() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, -3);
        assert result == 7 : "10 + (-3) should equal 7";
        System.out.println("testAddPositiveAndNegativeNumber passed");
    }
    
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 0);
        assert result == 5 : "5 + 0 should equal 5";
        System.out.println("testAddWithZero passed");
    }
    
    public void testAddWithZeroNegative() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, -7);
        assert result == -7 : "0 + (-7) should equal -7";
        System.out.println("testAddWithZeroNegative passed");
    }
}