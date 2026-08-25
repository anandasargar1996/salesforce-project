public class AccountRecordWithConAndOpp {
    
    public static void insertRecord(String name, String rating, String active){
        Account acc = new Account();
        acc.Name = name;
        acc.Rating = rating;
        acc.Active__c = active;
        
        insert acc;
        
        Contact con = new Contact();
        con.FirstName = 'Pramod';
        con.LastName = 'Patil';
        con.AccountId = acc.Id;
        
        insert con;
        
        Opportunity opp = new Opportunity(Name = 'HDFC Opp', CloseDate = System.Today(), StageName = 'Qualification');
        opp.AccountId = acc.Id;
        
        insert opp;
        
    }
   
}