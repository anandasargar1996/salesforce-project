public class ListPractice {

    public static void listcreate(){
        List<String> color = new List<String>();
        color.add('Red');
        color.add('Green');
        color.add('White');
        color.add('Pink');
        
        
        System.debug('List of Colors = ' + color);
        
        color.add(3,'Black');
        
        System.debug('List of Colors = ' + color);
        
        List<String> extraColor = new List<String>();
        extraColor.add('blue');
        extraColor.add('yellow');
        
        color.addAll(extraColor);
        
        System.debug('List of Colors = ' + color);
        
        color.clear();
        
        System.debug('List of Colors = ' + color);
        
    }
}