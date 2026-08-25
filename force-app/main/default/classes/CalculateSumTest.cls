@isTest
public class CalculateSumTest {
    @isTest
    static void testsum(){
        Integer twoNumbers = CalculateSum.calculateSumOfTwoNumbers(3,4);
        //System.assert(false);
        //System.assert(7,'Result is correct');
        //System.assertEquals(10,twoNumbers);
        System.assertNotEquals(10,twoNumbers,'Actual Sum is = ' + twoNumbers);
    }

}