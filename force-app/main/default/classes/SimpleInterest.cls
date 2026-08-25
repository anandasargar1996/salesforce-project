public class SimpleInterest {
    
    public static void calculateInterest(Integer Principle, Integer RateOfInterest, Integer Duration){
        
        Decimal SI = (Principle * RateOfInterest * Duration) / 100;
        
        System.debug('Calculate Simple Interest = ' + SI);
        
    }
    
    public static void calculations(Double a, Double b){
        
        Double adds = a + b;
        Double sub = a - b;
        
        System.debug('Addition of a and b = ' + adds + ' Substraction of a and b =' + sub);
       
    }
    
    public static void calculations1(){
        Double a =10 , b = 20;
        Double mult = a * b;
        Double div = a / b;
        
        System.debug('Multiplication of a and b = ' + mult + ' Division of a and b =' + div);
       
    }

}