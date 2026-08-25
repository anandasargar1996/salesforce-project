@isTest
public class AccountTriggerTest {
    @isTest
    static void updateRating(){
        
        /*List<Account> acList = new List<Account>();
        
        for (Integer i=0; i<=10; i++){
            Account ac = new Account();
            ac.Name = 'Test Rating';
            ac.Industry = 'Media';
            
            acList.add(ac);
        }
        
        Test.startTest();
        insert acList;
        Test.stopTest();*/
        
        List<Account> acList1 = DataFormate.insertAccount('Test', 5, false);
        
        for(Account ac1 : acList1){
            ac1.Industry = 'Media';
        }
        
        
        //List<Account> aList = [select Rating from Account where Id = :acList[0].id];
        
        System.assertEquals('Media',acList1[4].Industry);
    }
}