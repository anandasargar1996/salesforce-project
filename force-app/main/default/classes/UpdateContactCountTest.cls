@isTest
public class UpdateContactCountTest {

    @isTest
    static void checkCount(){
        
        List<Account> accList = new List<Account>();
        
        for (Integer i = 1; i<=250; i++){
            Account ac = new Account();
            ac.Name = 'Today-Test' + i;
            
            accList.add(ac);
        }
        
        Test.startTest();
        insert accList;
        
        List<Contact> conList = new List<Contact>();
        List<Id> idList = new List<ID>();
        
        for(Account ac : accList){
            Contact con = new Contact();
            con.LastName = ac.Name;
            con.AccountId = ac.Id;
            
            conList.add(con);
            idList.add(ac.Id);
        }
        
        insert conList;
        UpdateContactCount.getTheCountOfContact(idList);
        Test.stopTest();
        
        List<Account> aList = [select Id, Count0_Number_Of_Contacts__c from Account];
        
        System.assertEquals(1, aList[0].Count0_Number_Of_Contacts__c);
        
    }
}