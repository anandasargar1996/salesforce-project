public class SOQLClass {

    public static void test(){
        List<Account> acclist = new List<Account>();
        accList = [select Id from Account Limit 10];
        List<ID> lstid = new List<ID>();
        for(Account ac : accList){
            lstid.add(ac.Id);
        }
        
        List<Account> aclist = [select Id, Name, Rating, AnnualRevenue from Account where Id IN: lstid];
        System.debug(aclist);
    }
}