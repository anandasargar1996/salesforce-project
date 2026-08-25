@isTest
private class TestSetupMethod {

    @testSetup
    static void mainMethod(){
        
        List<Account> acList = new List<Account>();
        
        for(Integer i = 1; i<=3; i++){
            
            Account ac = new Account();
            ac.Name = 'Test Setup ' + i;
            
            acList.add(ac);
        }
        insert acList;
        
        //System.assertEquals('Test Setup 1', acList[0].Name);
    }
    
    @isTest
    static void testMethod1(){
        
        Account a = [select Phone from Account where Name = 'Test Setup 1'];
        
        a.Phone = '12345';
        
        update a;
        
        System.assertEquals('12345', a.Phone);
        
        Account b = [select Id from Account where Name = 'Test Setup 2'];
        
        delete b;
        
        System.assertNotEquals(null, b);
        
    }
    
    @isTest
    static void testMethod2(){
        
        Account ac = [select Phone from Account where Name = 'Test Setup 1'];
        
        System.assertEquals(null,ac.Phone);
        
        Account ac1 = [select Phone from Account where Name = 'Test Setup 2'];
        
        System.assertNotEquals(null,ac1);
        
        
        
        
    }
}