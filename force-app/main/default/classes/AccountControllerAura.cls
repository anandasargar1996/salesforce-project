public class AccountControllerAura {
    
    @AuraEnabled
    public static List<Account> getAccountList(){
        return [select ID, Name from Account limit 10];
    }

}