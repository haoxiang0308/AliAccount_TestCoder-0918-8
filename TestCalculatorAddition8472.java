import org.junit.Test;
import static org.junit.Assert.*;

public class TestCalculatorAddition8472 {
    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        assertEquals("5 + 3 should equal 8", 8, result);
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -3);
        assertEquals("-5 + (-3) should equal -8", -8, result);
    }
    
    @Test
    public void testAddZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, 0);
        assertEquals("10 + 0 should equal 10", 10, result);
    }
    
    @Test
    public void testAddPositiveAndNegativeNumber() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, -5);
        assertEquals("10 + (-5) should equal 5", 5, result);
    }
}