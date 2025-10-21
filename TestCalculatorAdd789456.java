public class TestCalculatorAdd789456 {
    
    public static void main(String[] args) {
        TestCalculatorAdd789456 test = new TestCalculatorAdd789456();
        test.runTests();
    }
    
    public void runTests() {
        System.out.println("Running Calculator add method tests...");
        
        testAddPositiveNumbers();
        testAddNegativeNumbers();
        testAddZero();
        testAddPositiveAndNegative();
        
        System.out.println("All tests completed!");
    }
    
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        int expected = 8;
        if (result == expected) {
            System.out.println("PASS: testAddPositiveNumbers - 5 + 3 = " + result);
        } else {
            System.out.println("FAIL: testAddPositiveNumbers - Expected: " + expected + ", Got: " + result);
        }
    }
    
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -3);
        int expected = -8;
        if (result == expected) {
            System.out.println("PASS: testAddNegativeNumbers - (-5) + (-3) = " + result);
        } else {
            System.out.println("FAIL: testAddNegativeNumbers - Expected: " + expected + ", Got: " + result);
        }
    }
    
    public void testAddZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, 0);
        int expected = 10;
        if (result == expected) {
            System.out.println("PASS: testAddZero - 10 + 0 = " + result);
        } else {
            System.out.println("FAIL: testAddZero - Expected: " + expected + ", Got: " + result);
        }
    }
    
    public void testAddPositiveAndNegative() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, -3);
        int expected = 7;
        if (result == expected) {
            System.out.println("PASS: testAddPositiveAndNegative - 10 + (-3) = " + result);
        } else {
            System.out.println("FAIL: testAddPositiveAndNegative - Expected: " + expected + ", Got: " + result);
        }
    }
}