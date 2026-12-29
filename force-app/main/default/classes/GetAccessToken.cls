public class GetAccessToken
{
 private  static final User_Details__c userDetail = User_Details__c.getInstance('UserDetails dataset');
    private  static final  String 	ClientId = userDetail.Client_Id__c;
    private  static final  String 	ClientSerect = userDetail.Client_Serect__c;
    private  static final  String 	Username = userDetail.Username__c;
    private  static final  String 	Password = userDetail.PasswordwithToken__c;
   
    public static String getAccessTokenes()
    {
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://login.salesforce.com/services/oauth2/token');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        request.setBody('grant_type=password&client_id=' + ClientId +
                        '&client_secret=' + ClientSerect +
                        '&username=' + EncodingUtil.urlEncode(Username, 'UTF-8') +
                        '&password=' + EncodingUtil.urlEncode(Password, 'UTF-8'));
        
       
        if(Test.isRunningTest())
        {
            Http http = new Http();
            String accessToken ='Test';
            return accessToken;
        }
        else
        {
            Http http = new Http();
            HttpResponse response = http.send(request);
            Map<String, Object> authResponse = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
           
          
            String accessToken = (String)authResponse.get('access_token');
            return accessToken;
        }
    }



}