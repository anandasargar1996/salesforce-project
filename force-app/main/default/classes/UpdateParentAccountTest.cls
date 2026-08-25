@isTest
public class UpdateParentAccountTest {

    @testSetup
    private static void setup(){
        
        List<Account> acList = new List<Account>();
        Account ac = new Account();
        
        ac.Name = 'Parent';
        acList.add(ac);
        
        for(Integer i = 0; i<100; i++){
            Account ac1 = new Account();
            ac1.Name = 'Test Account' + i;
            
            acList.add(ac1);
        }
        insert acList;
    }
    @isTest
    public static void testQueueable(){
        
        Id parent = [select Id from Account where Name = 'Parent'][0].id;
        
        List<Account> accList = [select Id from Account where Name Like 'Test Account%'];
        
        UpdateParentAccount up = new UpdateParentAccount(accList, parent);
        
        Test.startTest();
        System.enqueueJob(up);
        Test.stopTest();
        
        System.assertEquals(100,[select count() from account where parentId =: parent]);
        
    }
}