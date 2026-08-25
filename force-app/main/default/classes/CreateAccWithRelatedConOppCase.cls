public class CreateAccWithRelatedConOppCase {
    
    public static void createAccount(){
        
        Account ac = new Account(Name = 'HDFC latest Account');
        
        insert ac;
        
        Contact con = new Contact(LastName = 'Sargar Sir');
        con.AccountId = ac.Id;
        insert con;
        
        Opportunity opp = new Opportunity(Name = 'Opp HDFC', CloseDate = System.Today(), StageName = 'Prospect');
        opp.AccountId = ac.Id;
        insert opp;
        
        Case cs = new Case(Origin = 'Phone');
        cs.AccountId = ac.Id;
        
        insert cs;
    }

}