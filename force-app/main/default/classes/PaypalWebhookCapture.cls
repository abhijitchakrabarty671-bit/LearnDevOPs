@RestResource (urlmapping= '/Paypal/Webhook/*')
global class PaypalWebhookCapture 
{
 global static void getwebhoookevent()
 {
   RestRequest req = RestContext.request;
      system.debug('restcontext req;;;;'+req);
        RestResponse res = RestContext.response;
      system.debug('restcontext req;;;' +res);
        String requestBody = req.requestBody.toString();
      system.debug('String requestBod;;;;'+requestBody);
        Map<String, Object> event = (Map<String, Object>)JSON.deserializeUntyped(requestBody);  
     system.debug('MAP of EVENT;;;;'+event);
 }
}