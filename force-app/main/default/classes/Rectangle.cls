public class Rectangle {
    
    Decimal length=8, breadth=5;
    
    public void area(){
        
        Decimal length=5.5, breadth=6;
        Decimal a = length * breadth;
        System.debug('Area = ' + a);   
    }
    
    public void perimeter(){
        
        
        Decimal b = 2 * (length + breadth);
        System.debug('Perimeter = ' + b);   
    }

}