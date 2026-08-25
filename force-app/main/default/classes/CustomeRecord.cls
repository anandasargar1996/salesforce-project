public class CustomeRecord {
    
    public static void insertRecord(){
        
        class1__c cls = new class1__c();
        cls.Fees__c = 200;
        cls.Name = 'Salesforce';
        
        insert cls;
    }

}