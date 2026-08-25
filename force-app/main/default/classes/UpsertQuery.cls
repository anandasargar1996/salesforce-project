public class UpsertQuery {
    
    public static void upsertMethod(){
        
        List<Account> accList1 = new List<Account>();
        
        accList1 = [select Id, Name, Rating, Industry from Account where Rating = 'Hot'];
        
        if(!accList1.isEmpty()){
        for(Account ac : accList1){
            ac.Industry = 'Media';
        }
        }
        
        Account act = new Account();
        act.Name = 'HDFC - 230326';
        
        accList1.add(act);
        
        upsert accList1;
        
    }
    
    public static void deleteRecords(){
        
        List<Account> accList2 = new List<Account>();
        
        accList2 = [select Id, Name,Industry from Account where Industry = 'Media'];
        
        if(!accList2.isEmpty()){
        delete accList2;
    }
    }

}