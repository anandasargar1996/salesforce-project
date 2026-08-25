public class CreateList {
    
    public static List<String> returnCloneValues(){
        
        List<String> values1 = new List<String>{'Men','Women'};
            
            return values1;
        
    }
    
    public static List<String> valuepass(String first, String Second){
        
        List<String> numbers = new List<String>();
        numbers.add(first);
        numbers.add(Second);
        
        return numbers;
        
    }
    
    public static void returncolors(){
        
        List<String> colors = new List<String>();
        colors.add('Red');
        colors.add('White');
        colors.add('Blue');
        colors.add('Green');
        
        System.debug('Colors List = ' + colors);
        
        colors.add(1,'Black');
        System.debug('Colors List = ' + colors);
        
        List<String> addcolors = new List<String>();
        addcolors.addAll(colors);
        System.debug('addcolors List = ' + addcolors);
        
        addcolors.clear();
        System.debug('addcolors List = ' + addcolors);
        
        List<String> returnMethodValues = new List<String>();
        returnMethodValues = returnCloneValues();
        
        addcolors = returnMethodValues.Clone();
        System.debug('addcolors List = ' + addcolors);
        
        List<String> addValuesatMethod = new List<String>();
        
        addValuesatMethod = valuepass('Hello', 'How are you');
        
        addcolors = addValuesatMethod.Clone();
        
        System.debug('addcolors List = ' + addcolors);
        
        System.debug('addcolors List = ' + addcolors.contains('Hello'));
        
        System.debug('addcolors List = ' + addcolors.equals(addValuesatMethod));
        
        System.debug('addcolors List = ' + addcolors.get(1));
        
        System.debug(addcolors.indexOf('Hello'));
        
        System.debug(addcolors.isEmpty());
        
        System.debug('removed 1st place ' + addcolors.remove(1));
        
        addcolors.sort();
            
        System.debug('Sorted' + addcolors);
        
        colors.set(0,'Pink');
        
        System.debug('Seted' + colors);
        
         System.debug('Size' + colors.size());
        
    }
    
}