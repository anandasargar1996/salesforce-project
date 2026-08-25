public class Practice {
    
    public static void returnaccount(){
        
       List<Account> accList = [select Id, Rating from Account where Rating = Null];
        
        for (Account ac : accList){
            ac.Rating = 'Hot';
        }
        update accList;
        
    }
}