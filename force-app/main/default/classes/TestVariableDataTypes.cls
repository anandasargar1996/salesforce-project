public class TestVariableDataTypes {
    
    public static final integer values1 = 3;
    public static final Double d = 321.345;
    public static final Long l = 12345678L;
    public static final Decimal dec = 3.144;
    public static final String str = 'Salesforce';
    
    public static String strs;
    
    public static void dataTypes(){
     String st = 'Hello';
     Blob b = Blob.valueOf(st);
        
     System.debug(b);
     
     String str = b.toString();
     System.debug(str);
     
     Blob bs = Blob.valueOf('Ananda Mohan Sargar');
     strs = EncodingUtil.base64Encode(bs);
        
     System.debug(strs);
        
     Blob bs1 = EncodingUtil.base64Decode(strs);
      System.debug(bs1.tostring());   
     
        Blob bs2 = Blob.valueOf('Password@123');
        Blob hash = Crypto.generateDigest('SHA1', bs2);
        System.debug(EncodingUtil.base64Encode(hash));
    }

}