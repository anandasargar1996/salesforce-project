trigger AccountTriggers on Account (before insert, before update) {
    if(Trigger.isInsert){
        if(Trigger.isBefore){
            UpdateTriggerHandler.accountCreationOrUpdation(Trigger.New, null);
        }
    }
    if(Trigger.isupdate){
        if(Trigger.isBefore){
            UpdateTriggerHandler.accountCreationOrUpdation(Trigger.New, Trigger.oldMap);
        }
    }

}