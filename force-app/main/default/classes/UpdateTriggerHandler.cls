public class UpdateTriggerHandler {
    
    public static void updateAccountDescription(List<Account> aList, Map<Id, Account> mAc){
        
        List<Account> toBeUpate = new List<Account>();
        
        for (Account ac : aList){
            
            Account ac1 = new Account();
            ac1.Id = ac.Id;
            ac1.Description = 'Test Recursion';
            
            toBeUpate.add(ac1);
        }
        
        if(!toBeUpate.isEmpty()){
            update toBeUpate;
        }
        
    }
    
    public static void restrictdelete(List<Account> listAc){
        
        for (Account accc : listAc){
            if(accc.Active__c == 'Yes'){
                accc.addError('Active account cannot be delete');
            }
        }
        
    }
   public static void updateContactPhoneUsingSOQL(List<Account> aList, Map<Id, Account> mpOld){
    
        List<Contact> cnList = new List<Contact>();
        Set<ID> st = new Set<Id>();
        
        if(!aList.isEmpty()){
            for(Account an : aList){
                if(an.Phone != mpOld.get(an.Id).Phone){
                   st.add(an.Id); 
                }
            }
        }
       for (Account accou : [select Id,Phone, (select Phone from Contacts) from Account where Id IN: st]){
           If(accou.Contacts != null){
               for (Contact cnn : accou.Contacts){
                   cnn.Phone = accou.Phone;
                   cnList.add(cnn);
               }
           }
           
       }
       if(!cnList.isEmpty()){
           update cnList;
       }
        
    }

    
    public static void updateContactPhone(List<Account> acnList, Map<Id, Account> oldMp){
        
        List<Contact> conList = new List<Contact>();
        Map<Id, Account> mpcon = new Map<Id, Account>();
        
        if(!acnList.isEmpty()){
            for (Account acn : acnList){
                if(acn.Phone != oldMp.get(acn.Id).Phone){
                    mpcon.put(acn.Id, acn);
                }
            }
        }
        for (Contact cn : [select Id, Phone, AccountId from Contact where AccountId IN: mpcon.keySet()]){
            if(mpcon.containsKey(cn.AccountId)){
                cn.Phone = mpcon.get(cn.AccountId).Phone;
                conList.add(cn);
            }
            
        }
        if(!conList.isEmpty()){
            update conList;
        }
        
    }
    
    public static void updateAccount(List<Account> acList, Map<Id, Account> oldMapMp){
        
        if(!acList.isEmpty()){
            for(Account ac : acList){
                if(ac.Phone != oldMapmp.get(ac.Id).Phone){
                    ac.Description = 'Phone is updated From Old Value = ' + oldMapmp.get(ac.Id).Phone + ' To New Value = ' + ac.Phone; 
                }
                
                
            }
        }
    }
        
        public static void accountCreationOrUpdation(List<Account> accList, Map<Id, Account> mpAc){
            if(!accList.isEmpty()){
                for(Account acc: accList){
                    if(acc.Industry == null){
                        acc.Rating = 'Worm';
                    }else if((mpAc == null && acc.Industry != null && acc.Industry == 'Media') || (acc.Industry != mpAc.get(acc.Id).Industry && acc.Industry == 'Media') ){
                        acc.Rating = 'Hot';
                    }
                }
            }
        }


}