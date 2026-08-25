public with sharing class ContactList {
    
    
    public static List<Contact> returnListOfContacts(){
     return [select Id, FirstName, LastName from Contact];

    }

}