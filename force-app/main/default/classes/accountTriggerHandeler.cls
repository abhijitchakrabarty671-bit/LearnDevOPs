public class accountTriggerHandeler 
{
 Public static void updateAccout(List<Account> accid)
 {
    For(Account acc:accid) 
    {
        if(acc.Match_Billing_Address__c == true)
        {
            
            acc.ShippingPostalCode = acc.BillingPostalCode;
        }
    }
 }
}