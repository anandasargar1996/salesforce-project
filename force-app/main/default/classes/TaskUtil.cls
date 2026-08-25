public class TaskUtil {

    public static String getTaskPriority(String lead){
        if(String.isEmpty(lead) || lead.length() > 2){
            return null;
        }
        String taskChange = '';
        if(lead == 'CA'){
            taskChange = 'High';
        }else{
            taskChange = 'Normal';
        }
        return taskChange;
    }
}