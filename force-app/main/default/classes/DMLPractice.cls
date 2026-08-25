public class DMLPractice {
    
    public static void insertrecords(){
        
        List<Account> accList = new List<Account>();
        Account ac = new Account();
        ac.Name = 'Today-230326 - 2';
        
        Account ac1 = new Account();
        ac1.Name = 'Today-230326 - 2';
        
        accList.add(ac);
        accList.add(ac1);
        insert accList;
        
        
        System.debug('Account ID = ' + ac.Id + ' Account Name = ' + ac.Name);
        System.debug('Account ID = ' + ac1.Id + ' Account Name = ' + ac1.Name);
        
        List<Contact> cont = new List<Contact>();
        Contact con = new Contact();
        con.FirstName = 'FDMS - 230326 - 1';
        con.LastName = 'FD-One - 230326 -1';
        con.AccountId = ac.Id;
        
        Contact con1 = new Contact();
        con1.FirstName = 'FDMS - 230326 - 2';
        con1.LastName = 'FD-One - 230326 -2';
        con1.AccountId = ac1.Id;
        
        cont.add(con);
        cont.add(con1);
        
        insert cont;
        
        
        System.debug('Account ID = ' + con.AccountId + ' First Name = ' + con.FirstName + ' Last Name = ' + con.LastName);
        System.debug('Account ID = ' + con1.AccountId + ' First Name = ' + con1.FirstName + ' Last Name = ' + con1.LastName);
        
    }
    
    public static void updaterecords(){
        
        List<Account> acList = new List<Account>();
        
        acList = [select Id, Name, Rating, Industry from Account where Rating = 'Cold'];
        
        if(!acList.isEmpty()){
            for(Account ac : acList){
                ac.Industry = 'Media';
            }
            update acList;
        }
        
        
    }
    
    public static void upsertMethod(){
        
        List<Opportunity> opList = new List<Opportunity>();
        
        opList = [select Id, StageName, Description from Opportunity where CreatedDate = Last_Week];
        
        for (Opportunity op : opList){
            if(op.StageName == 'Closed Won'){
                System.debug('Opportunity is closed won');
            }else if(op.StageName == 'Closed Lost'){
                System.debug('Opportunity is closed Lost');
            }else{
                System.debug('Opportunity is Open');
            }
        }    
    }
    public static void checkcontact(){
        Integer TotalContact;
        List<Account> ls = new List<Account>();

        ls = [select Name, (select Id from Contacts) from Account where CreatedDate = This_Year];

        for (Account ac : ls){
            TotalContact = ac.Contacts.size();
            System.debug('Account Name ' + ac.Name + ' Total Contacts ' + TotalContact );
        }

    }
    
}