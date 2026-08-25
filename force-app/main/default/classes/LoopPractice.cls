public class LoopPractice {
    
    public static void loopvalue(){
        for(Integer i=0; i <= 5; i++){
            System.debug('Print each iteration value ' + i);
        }
    }
    public static void printtable(Integer num){
        for (Integer i = 1; i <= 10; i++){
            System.debug(num * i);
        }
    }
    
    public static void even(Integer n){
        
        
        for (Integer i = 1; i <=n ; i++){
            if(Math.mod(i,2) == 0){
                System.debug(i);
            }
        }
    }
    public static void sumOfNaturalNumbers(Integer num){
        
        Integer sum = 0;
        for (Integer i = 1; i <=num; i++){
            
            sum = sum + i;
            System.debug('Sum = ' + sum);      
        }
        System.debug('Sum = ' + sum);  
    }
    
    public static void whileloop(Integer n){
        
        Integer i = 1, sum = 0;
        while(i<=n){
            sum = sum + i;
            i++;
            System.debug('Sum = ' + sum);
        }
        System.debug('Sum = ' + sum);
    }
    public static void tablewhileloop(Integer num){
        Integer i = 1;
        while(i<=10){
            
            System.debug(num * i);
            
            i++;
        }
    }
    
}