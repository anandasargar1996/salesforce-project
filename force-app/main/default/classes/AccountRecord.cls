public class AccountRecord {
    
    public static ID insertRecord(String name, String rating, String active){
        Account acc = new Account();
        acc.Name = name;
        acc.Rating = rating;
        acc.Active__c = active;
        
        insert acc;
        
        return acc.Id;
    }
    
    public static void createContact(String fname, String lname){
        
        ID accId;
        accId = insertRecord('HDFC-6','Hot','Yes');
        Contact con = new Contact();
        con.FirstName = fname;
        con.LastName = lname;
        con.AccountId = accId;
        
        insert con;
    }
}