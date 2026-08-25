public class AccountRecords {
    
    public static void insertAccountRecords(){
        
        List<Account> acc = new List<Account>();
        
        Account acc1 = new Account();
        acc1.Name = 'Ananda18';
        acc1.Active__c = 'Yes';
        
        acc.add(acc1);
        
        Account acc2 = new Account();
        acc2.Name = 'Pravin18';
        
        
        acc.add(acc2);
                
        insert acc;
        
    }
    
}