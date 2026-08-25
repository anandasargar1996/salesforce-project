public class NewClass {
    public static void deleteRecords(){
        
        try{
            Account acc = new Account();
            
            acc.Rating = 'Hot';
            
            insert acc;
        }
        catch(DMLException e){
            System.debug(e);
        }
        
        
    }
    public static void checkdatabsemethods(){
        
        List<Account> accList = new List<Account>{ new Account (Name = 'FDMS - 230326'),
            new Account (Name = 'FDMS - 230326 - 1'),
            new Account ()};
                
                Database.SaveResult[] sv = Database.insert(accList, false);
        
        for(Database.SaveResult st : sv){
            if(st.isSuccess()){
                System.debug('Record is inserted successfully ' + st.getId());    
            }
            else{
                for(Database.Error er : st.getErrors()){
                    System.debug('The following errors has occured');
                    System.debug(er.getStatusCode() + ' ' + er.getMessage());
                    System.debug('The field is ' + er.getFields());
                }
                
            }
        }
    }
    
}