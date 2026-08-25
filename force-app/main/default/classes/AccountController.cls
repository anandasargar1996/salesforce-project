public class AccountController {
    
    public static List<Account> getAccountList(){
        return [select Id, Name from Account Limit 10];
    }

}