public with sharing class ContactController {
    
    @AuraEnabled(cacheable=true)
    public static List<Contact> getContactList(String accId) {
        return [SELECT AccountId, Id, FirstName, LastName FROM Contact
                 WHERE AccountId = :accId
                 with security_enforced ];
    }
}