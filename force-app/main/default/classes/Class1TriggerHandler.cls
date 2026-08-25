public class Class1TriggerHandler {
    
    public static void customeObjects(List<class1__c> cls){
        
        if(!cls.isEmpty()){
            for(class1__c cs : cls){
                if(cs.Name == 'IT'){
                    cs.Course_Duration__c = '12 Months';
                    cs.Fees__c = 20000;
                }
            }
        }
    }

}