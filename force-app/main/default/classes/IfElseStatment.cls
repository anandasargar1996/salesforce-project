public class IfElseStatment {
    
    public static void bigger(Integer a, Integer b){
        Integer first = a;
        Integer second = b;
        
        If (first > second){
            System.debug('first is greater');
        }else{
            System.debug('second is greater'); 
        }
    }
    
    public static void checkage(Integer age){
        Integer a = 18;
        //Integer b = age;
        
        if(age >= a){
            System.debug('You are eligible for Vote');
        }else{
            System.debug('You are not eligible for Vote ' + age + 'you are below 18');
        }
    }
    
    public static void checkevenoddnumber(Integer num){
        
        
        
        Integer result = Math.mod(num,2) == 0 ? num : num;
        
        System.debug(' Number' + result);
    }
    
    public static void checknum(Integer num1){
        
       /* if(num1 <= 0){
            if(num1 < 0){
                System.debug('Number is Negative');
            }else{
                System.debug('Number is Zero');
            }
        }else{
            System.debug('Number is Positive');
        }*/
        if(num1 < 0){
            System.debug('Number is negative');
        }else if(num1 == 0){
            System.debug('Number is Zero');
        }else{
            System.debug('Number is positive');
        }
    }
    
    public static void checknull(){
        /*List<Account> ls = [select Id from Account Limit 10];
        if(!ls.isEmpty()){
            System.debug('List is Not Null ' + ls);
        }
        if(ls.size() > 0){
            System.debug('List is Not Null ' + ls);
        }*/

        /*Set<ID> st = new Set<ID>();
        List<Account> lstid = [select Id from Account Limit 2];
        
        for (Account ac : lstid){
            st.add(ac.Id);
        }
        
        if(st.isEmpty()){
            System.debug('Set is null ' + st);
        }
        else{
            System.debug('Set is Not null ' + st);
        }*/
        
        Map<ID, List<Account>> mp = new Map<ID, List<Account>>();
        List<Account> ac = [select ID from Account Limit 5];
        
        for (Account a : ac){
            if (!mp.containsKey(a.Id)){
                mp.put(a.Id, new List<Account>());
            }
            mp.get(a.Id).add(a);
        }
        System.debug(mp);
       
    }
        
    
}