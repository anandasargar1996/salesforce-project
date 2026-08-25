public class ApexCloass {
    
    public static void relation(){
        List<Account> accList = new List<Account>();
        
        accList = [select Id , Name, (select Id, FirstName, LastName from Contacts) from Account Limit 10];
        
        for (Account acc : accList){
            System.debug('Account Name = ' + acc.Name);
            for (Contact ct : acc.Contacts){
                System.debug('First Name = ' + ct.FirstName + ' Last Name = ' + ct.LastName );
            }
        }
    }
    
    public static void testfun(){
        AggregateResult[] agr = [select SUM(Amount) amt, Account.Name from Opportunity group by Account.Name];
        
        System.debug(agr);
        
       for (AggregateResult ag : agr){
            System.debug('Account Id ' + ag.get('Name'));
            System.debug('Total Sum ' + ag.get('amt'));
        }
        
    }

    public static void accountLoop(){
        
        List<Account> acclist = [select Id from Account Limit 10];
        
        Set<ID> stid = new Set<ID>();
        Map<Id, Account> mp = new Map<Id, Account>();
        
        If(!accList.isEmpty()){
        for(Account ac : acclist){
            
            stid.add(ac.Id);
            mp.put(ac.Id, ac);
    
        }
        }
        
        if(!stid.isEmpty()){
            for (ID accid : stid){
                System.debug('Set of ID ' + accid);
            }
        }
        
        if(!mp.isEmpty()){
            for(ID mpid : mp.KeySet()){
                System.debug(mpid);
            }
            
        }
        if(!mp.isEmpty()){
            for(Account ac1 : mp.values()){
                System.debug(ac1);
            }
            
        }
    }
}