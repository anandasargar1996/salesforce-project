trigger Class1Trigger on class1__c (before insert) {
    if(Trigger.isBefore){
        if(Trigger.isInsert){
            Class1TriggerHandler.customeObjects(Trigger.New);
        }
    }

}