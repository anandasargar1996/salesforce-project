public with sharing class GCSIntegration {

    private static String getAccessToken() {
        StaticResource sr = [SELECT Body FROM StaticResource WHERE Name='GCP_SA_JSON' LIMIT 1];
        Map<String,Object> sa = (Map<String,Object>) JSON.deserializeUntyped(sr.Body.toString());

        String clientEmail = (String) sa.get('client_email');
        String privateKey = (String) sa.get('private_key');

        String jwt = JWTUtil.buildSignedJWT(clientEmail, privateKey);

        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://oauth2.googleapis.com/token');
        req.setMethod('POST');
        req.setHeader('Content-Type','application/x-www-form-urlencoded');
        req.setBody('grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer&assertion=' + EncodingUtil.urlEncode(jwt,'UTF-8'));

        Http http = new Http();
        HttpResponse resp = http.send(req);

        // 🔹 Debug log token response
        System.debug('Token Response: ' + resp.getBody());

        Map<String,Object> tokenResp = (Map<String,Object>) JSON.deserializeUntyped(resp.getBody());
        return (String) tokenResp.get('access_token');
    }

    @AuraEnabled
    public static String uploadFile(String bucketName, String fileName, String fileContent) {
        String accessToken = getAccessToken();

        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://storage.googleapis.com/upload/storage/v1/b/' + bucketName + '/o?uploadType=media&name=' + fileName);
        req.setMethod('POST');
        req.setHeader('Authorization','Bearer ' + accessToken);
        req.setHeader('Content-Type','text/plain');
        req.setBody(fileContent);

        Http http = new Http();
        HttpResponse resp = http.send(req);

        System.debug('Upload Response: ' + resp.getBody());

        return resp.getBody();
    }

    @AuraEnabled
    public static String downloadFile(String bucketName, String fileName) {
        String accessToken = getAccessToken();

        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://storage.googleapis.com/storage/v1/b/' + bucketName + '/o/' + fileName + '?alt=media');
        req.setMethod('GET');
        req.setHeader('Authorization','Bearer ' + accessToken);

        Http http = new Http();
        HttpResponse resp = http.send(req);

        System.debug('Download Response: ' + resp.getBody());

        return resp.getBody();
    }
}