public class AccountTriggerHandler {
    
    public static boolean checktriggermethod(List<Account> ac1List){
        
        if(Trigger.isExecuting){
            System.debug('Trigger is Executing');
        }else{
            System.debug('Without Trigger');
        }
        return Trigger.isExecuting;
    }
    
    public static void updateOpportunityWithAccount(List<Account> acnList){
        
        List<Opportunity> opppList = new List<Opportunity>();
        
        for(Account accc : acnList){
            
            Opportunity o = new Opportunity();
            o.AccountId = accc.Id;
            o.Name = accc.Name;
            o.StageName = 'Prospecting';
            o.CloseDate = System.today();
            o.Amount = 1000;
            
            opppList.add(o);
            
        }
        
        Database.SaveResult[] strResult = Database.insert(opppList, false);
        for(integer i = 0; i<strResult.size();i++){
            if(!strResult[i].isSuccess()){
                String errors = '';
                for(Database.Error err : strResult[i].getErrors()){
                    errors = errors + err.getMessage();
                }
                acnList[i].addError(errors);
            }
            
        }
    }
    
    public static void updateDescription(List<Account> acList){
       
        For (Account ac : acList){
            ac.Description = 'Account is Created With AccountTriggerHandler';
        }
    }
    
    public static void updateRating(List<Account> accList){
        for(Account acc : accList){
            if(acc.Industry != null && acc.Industry == 'Media'){
                acc.Rating = 'Hot';
            }
        }
    }
    
    public static void insertAccountRelatedOpp(List<Account> acList){
        List<Opportunity> oppList = new List<Opportunity>();
        
        for(Account ac : acList){
            Opportunity op = new Opportunity();
            op.Name = ac.Name;
            op.CloseDate = System.today();
            op.StageName = 'Qulification';
            op.Amount = 100000;
            op.AccountId = ac.Id;
            oppList.add(op);
            
            
        }
        if(!oppList.isEmpty()){
            insert oppList;
        }
    }

}