public class forEachLoop {

    public static void accountLoop(){
        
        List<Account> acclist = [select Id, Name from Account Limit 10];
        
        List<ID> intlst = new List<ID>();
        List<String> strlst = new List<String>();
        
        for(Account ac : acclist){
            strlst.add(ac.Name);
            intlst.add(ac.Id);
            System.debug('Account Info ' + strlst);
            System.debug('Account Info ' + intlst);
        }
    }
}