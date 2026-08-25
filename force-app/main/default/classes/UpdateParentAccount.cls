public class UpdateParentAccount implements Queueable {
    
    private List<Account> acList;
    private Id parentAccId;
    
    public UpdateParentAccount(List<Account> accRecords, ID acId){
        this.acList = accRecords;
        this.parentAccId = acId;
    }
    
    public void execute(QueueableContext context){
        for(Account ac : acList){
            ac.ParentId = parentAccId;
        }
        update acList;
    }
    
    

}