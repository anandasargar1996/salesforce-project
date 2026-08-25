@isTest
private class TaskUtilTest {
    @isTest
    static void checkcondition(){
       String a = TaskUtil.getTaskPriority('CA'); 
       System.assertEquals('Video', a);
    }
}