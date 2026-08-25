public class CreateMap {
    
    public static void uselist(){
        List<Account> acclist = new List<Account>();
        Map<Id, Account> sfid =new Map<Id, Account>();
        acclist = [select Id, Name from Account Limit 5];
        
        sfid.putAll(acclist);
        
       
        
        System.debug('List of account ' +  sfid.toString());
        
        Set<ID> sett = new Set<ID>();
        sett = sfid.keySet();
        System.debug('List of account ' +  sett);
        
        Map<Id, Account> str = new Map<Id, Account>();
        str = sfid.deepclone();
        
        System.debug('List of account ' + str);
        System.debug('are both Map Same ' + str.equals(sfid));
        
    }

    public static void returnmap(){
        
        Map<Integer, String> mp = new Map<Integer, String>();
        mp.put(1,'Red');
        mp.put(2,'White');
        mp.put(3,'Blue');
        mp.put(4,'Black');
        
        
        
        System.debug('Map Key and values ' + mp.toString());
        
        System.debug('Map Key and values ' + mp.get(4));
        
        mp.remove(1);
        
        System.debug('Map Key and values ' + mp.values());
        
        Map<Integer, String> mp1 = new Map<Integer, String>();
        mp1 = mp.clone();
        
         System.debug('Map Key and values ' + mp1);
        
        //mp.clear();
        
        System.debug('Map Key and values ' + mp.containsKey(3));
        
        
        
        

        
        
        
    }
}