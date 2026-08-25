@restResource(urlMapping='/accountmgmt/*')
global class AccountManagmentAPI {
    @httpGet
    global static AccountWrapper getAccountDetails(){
        
        Map<String, String> strMap = RestContext.request.params;
        String accIndustry = strMap.get('Industry');
        set<Id> stId = new Set<Id>();
        List<Account> acList = [select Id, Name, Industry, Rating from Account where Industry =: accIndustry];
        
        for(Account ac : acList){
            stId.add(ac.Id);
        }
        
        List<Contact> conList = [select Id, firstname, lastname from Contact where accountId =: stId];
        List<Case> caseList = [select Id from Case where accountId =: stId];
        
        AccountWrapper awrapper = new AccountWrapper();
        
        awrapper.accList = acList;
        awrapper.connList = conList;
        awrapper.caseList = caseList;
        
        return awrapper;
    }
    
    @httpPost
    /*global static String insertAccount(String accName, String accRating, String accIndustry){
        
        Account ac = new Account();
        
        ac.Name = accName;
        ac.Rating = accRating;
        ac.Industry = accIndustry;
        
        try{
            insert ac;
            return 'Account created Successfully';
        }catch(exception e){
            return e.getMessage();
        }
        
        
    }*/
    
    global static String getAccountAndContactInfo(AccountInformation acInfo){
        
        Account acRecord = acInfo.accountRecord;
        Contact conRecord = acInfo.contactRecord;
        
        try{
            insert acRecord;
            conRecord.AccountId = acRecord.Id;
            insert conRecord;
                     
            return 'Account and Contact record Inserted Successfully';
            
        }catch(exception e){
            return e.getMessage();
        }
    }
    @httpDelete
    global static String deleteAccountRecord(){
        Map<String, String> mp = RestContext.request.params;
        String str = mp.get('accid');
        
        List<Account> acL = [select Id from Account where Id =: str];
        
        if(!acL.isEmpty()){
            try{
                delete acL;
                return 'Account record deleted Successfully';
            }catch(exception e){
                return e.getMessage();
            }
        }else{
            return 'Record Not Found To Delete';
        }
    }
    
    global class AccountWrapper {
        
        global List<Account> accList;
        global List<Contact> connList;
        global List<Case> caseList;
        
    }
    global class AccountInformation{
        global Account accountRecord {get;set;}
        global Contact contactRecord {get;set;}
    }

}