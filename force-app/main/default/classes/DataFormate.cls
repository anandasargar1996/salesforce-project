public class DataFormate {
    
    public static List<Account> insertAccount(String strname, Integer count, boolean isInsert){
        
        List<Account> ac = new List<Account>();
        
        for(Integer i = 1; i <= count; i++){
            
            Account acc = new Account();
            acc.Name = strname + i;
            
            ac.add(acc);
        }
        if(isInsert){
            insert ac;
        }
        return ac;
        
    }

}