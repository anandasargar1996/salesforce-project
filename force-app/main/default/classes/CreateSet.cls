public class CreateSet {
    
    public static void returncustome(){
        Set<ID> cls = new Set<ID>();
        Set<String> str = new Set<String>();
        List<class1__c> clslist = new List<class1__c>();
        
        clslist = [select Id, Name from class1__c limit 5];
        
        for (Class1__c cls1 : clslist){
            cls.add(cls1.Id);
            str.add(cls1.Name);
           
        }

        System.debug('Print cloass ' + cls + ' ' + str);
    }
    
    public static void accountId(){
        
        Set<ID> stId = new Set<ID>();
        List<Account> acc = new List<Account>();
        
        acc = [select ID, Name from Account Limit 5];
        
        for(Account accid : acc){
            stId.add(accid.Id);
        }
        
                System.debug('Print Set Values = ' + stId);
        
        

    }
    public static Set<Integer> returnIntValues(){
        
        Set<Integer> stint = new Set<Integer>{1,2,3,4,5,6};
        
            return stint;
        
    }
    
    public static void returnSet(){
        
        Set<String> strset = new Set<String>();
        
        strset.add('Ananda');
        strset.add('Sonali');
        strset.add('Shaurya');
        
        System.debug('Print Set Values = ' + strset);
        
        Set<String> checkvalues = new Set<String>();
        checkvalues.add('Ananda');
        checkvalues.add('Sonali');
        
        strset.retainAll(checkvalues);
        System.debug('Print Set Values = ' + strset);
        
        strset.removeAll(checkvalues);
        System.debug('Print Set Values = ' + strset);
       
        
        System.debug('Print Set Values = ' + checkvalues.containsAll(strset));
        
        Set<String> stset = new Set<String>();
        stset = strset.clone();
        System.debug('Print Set Values = ' + stset);
        
        System.debug('Print Set Values = ' + stset.equals(strset));
        
        System.debug('Print Set Values = ' + stset.isEmpty());
        
        stset.remove('Ananda');
        System.debug('Print Set Values = ' + stset);
        
        
        System.debug('Print Set Values = ' + stset.size());
        
         System.debug('Print Set Values = ' + stset.isEmpty());
        
        System.debug('Print Set Values = ' + stset.containsAll(strset));
        
           
        Set<ID> stid = new Set<ID>();
        Set<Integer> stint1 = new Set<Integer>();
        
        stint1 = returnIntValues();
        
        System.debug('Print Set Values = ' + stint1);
        
        System.debug('Print Set Values = ' + stint1.contains(1));
        
        
        
        
    }

}