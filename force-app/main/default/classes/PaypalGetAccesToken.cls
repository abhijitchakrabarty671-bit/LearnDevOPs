public class PaypalGetAccesToken
{
    public class PayPalLink {
        public String paylinks; 
        public String rel ;
        public String method ;
    }
    
    @testVisible
    private  static final Paypals_Integartion__c testPub = Paypals_Integartion__c.getInstance('Paypal Dataset');
    private  static final  String Username = testPub.Paypal_Username__c;
    private  static final  String Password = testPub.Paypal_Password__c;
    // private  static final urlEndPoint__c testUrl =urlEndPoint__c.getInstance('EndPoints');
    private  static final  String oauthendpoint = testPub.OAuth_EndPoint__c;
    private static final string paymnetlink = testPub.Paypal_payment__c;
    public static string getAccesstokenfrompaypal()
    {
        Http h = new Http();
        Blob bodypfpaypal = Blob.valueOf(Username + ':' + Password);// use of bolb;
        HttpRequest req = new HttpRequest();
        req.setEndpoint(oauthendpoint);
        //  req.setEndpoint('https://api.paypal.com/v1/vault/credit-card');
        // Blob headerValuereqProduct = Blob.valueOf(Username + ':' + Publish_Key);
        String authorizationHeaderProduct = 'BASIC ' + EncodingUtil.base64Encode(bodypfpaypal);
        req.setHeader('Authorization', authorizationHeaderProduct);
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setMethod('POST');
        req.setbody('grant_type=client_credentials');
        
        if(Test.isRunningTest())
        {
            Http http = new Http();
            String accessToken ='Test';
            return accessToken;
        }
        else
        {
            Http http = new Http();
            HttpResponse response = http.send(req);
            Map<String, Object> authResponse = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
            
            
            String accessToken = (String)authResponse.get('access_token');
            string  var = response.getBody();
            system.debug('response//'+ var);
            //accessToken ;A21AAJSsNwXlhXuRhOitHUcAMIqSugtYJ1O35C49_QjNK3b7cMXfUmmG0zTPhmbaI-VTCH1LtDeh0Vs9PgaNqq79fvtdbxLjQ
            system.debug('accessToken  --'+accessToken);
            return accessToken;
        }
        
    }
    public static void paymentlink()
    {
        // here in the test ; have to give amount & otherdeatils;
        String test = '{"intent":"sale","payer":{"payment_method":"paypal"},"transactions":[{"amount":{"total":"30.11","currency":"USD","details":{"subtotal":"30.00","tax":"0.07","shipping":"0.03","handling_fee":"1.00","shipping_discount":"-1.00","insurance":"0.01"}},"description":"The payment transaction description.","payment_options":{"allowed_payment_method":"INSTANT_FUNDING_SOURCE"},"soft_descriptor":"ECHI5786786","item_list":{"items":[{"name":"AB","description":"Brown hat.","quantity":"5","price":"3","tax":"0.01","sku":"1","currency":"USD"},{"name":"handbag","description":"Black handbag.","quantity":"1","price":"15","tax":"0.02","sku":"product34","currency":"USD"}],"shipping_address":{"recipient_name":"Brian Robinson","line1":"4th Floor","line2":"Unit #34","city":"San Jose","country_code":"US","postal_code":"95131","phone":"011862212345678","state":"CA"}}}],"redirect_urls":{"return_url":"https://login.salesforce.com/?locale=in","cancel_url":"https://www.youtube.com/n"}}';
        Http h = new Http();
        Blob bodypfpaypal = Blob.valueOf(Username + ':' + Password);// use of bolb;
        HttpRequest req = new HttpRequest();
        //req.setEndpoint(paymnetlink);
        req.setEndpoint('https://api.sandbox.paypal.com/v1/payments/payment');
        
        String authorizationHeaderProduct = 'BASIC ' + EncodingUtil.base64Encode(bodypfpaypal);
        req.setHeader('Authorization', authorizationHeaderProduct);
        req.setHeader('Content-Type', 'application/json');
        req.setMethod('POST');
        req.setbody(test);
        
        
        Http http = new Http();
        HttpResponse response = http.send(req);
        string  var = response.getBody();
        system.debug('response//'+ var);
        //Explaination response;;
        Map<String, Object> deserializedJson = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
        system.debug('response//'+ var);
        List<PayPalLink> links = new List<PayPalLink>();
        for (Object linkObj : (List<Object>) deserializedJson.get('links')) 
        {
            Map<String, Object> linkMap = (Map<String, Object>) linkObj;
            system.debug('linkMap//'+ linkMap);
            PayPalLink link = new PayPalLink();
            link.paylinks = (String) linkMap.get('href');
            link.rel = (String) linkMap.get('rel');
            link.method = (String) linkMap.get('method');
            links.add(link);
        }
        system.debug('List of link //'+ links);
        string plink = links[1].paylinks;
         system.debug('Link 89//'+ plink);
        sendEmailwithattachment(plink);
       
    }
     Public static void sendEmailwithattachment(string paylink)
        {
           List<Messaging.SingleEmailMessage> emailList = new List<Messaging.SingleEmailMessage>();
        List<String> address = new List<String>{'abhijit.delipat@gmail.com'};
        // List<String> address = new List<String>{'rajesh@delipat.com'};   
       	Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setSubject('PayPal Payment Link');
        mail.setplaintextbody('Test by abhijit   '+paylink);
        mail.setToAddresses(address);
        emailList.add(mail);
        
        if(!emailList.isEmpty()){
            Messaging.SendEmailResult[] results = Messaging.sendEmail(emailList);
            
            if (results[0].success) {
                System.debug('The email was sent successfully.');
            } else {
                System.debug('The email failed to send: '+results[0].errors[0].message);
            }
        }

    } 
        
}