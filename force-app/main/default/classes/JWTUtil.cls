public class JWTUtil {

    public static String buildSignedJWT(String clientEmail, String privateKey) {
        // Use seconds since epoch, not milliseconds
        Long now = DateTime.now().getTime() / 1000;
        Long exp = DateTime.now().addSeconds(3600).getTime() / 1000;

        // JWT Header
        String headerJson = '{"alg":"RS256","typ":"JWT"}';
        String header = base64UrlEncode(Blob.valueOf(headerJson));

        // JWT Claim Set
        String claimJson = '{"iss":"' + clientEmail + '","scope":"https://www.googleapis.com/auth/devstorage.read_write","aud":"https://oauth2.googleapis.com/token","exp":' + exp + ',"iat":' + now + '}';
        String claim = base64UrlEncode(Blob.valueOf(claimJson));

        String unsignedJwt = header + '.' + claim;

        // Clean PEM private key before decoding
        String cleanKey = privateKey.replace('-----BEGIN PRIVATE KEY-----','')
                                    .replace('-----END PRIVATE KEY-----','')
                                    .replace('\n','')
                                    .replace('\r','');

        Blob privateKeyBlob = EncodingUtil.base64Decode(cleanKey);

        // Sign JWT
        Blob signature = Crypto.sign('RSA-SHA256', Blob.valueOf(unsignedJwt), privateKeyBlob);

        // Encode signature in URL-safe Base64
        String signedJwt = unsignedJwt + '.' + base64UrlEncode(signature);

        // Debug log JWT
        System.debug('JWT: ' + signedJwt);

        return signedJwt;
    }

    // Helper: URL-safe Base64 encoding
    private static String base64UrlEncode(Blob input) {
        String base64 = EncodingUtil.base64Encode(input);
        base64 = base64.replace('+','-').replace('/','_');
        while (base64.endsWith('=')) {
            base64 = base64.substring(0, base64.length()-1);
        }
        return base64;
    }
}