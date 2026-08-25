public class UpdateContactCount {
    @future
    public static void getTheCountOfContact(List<Id> accId){
        
        List<Account> acList = [select Id, Count0_Number_Of_Contacts__c, (select Id from Contacts) from 
                                Account where Id IN: accId];
        
        for(Account ac : acList){
            ac.Count0_Number_Of_Contacts__c = ac.Contacts.size();
        }
        
        if(!acList.isEmpty()){
           update acList; 
        }
    }

}