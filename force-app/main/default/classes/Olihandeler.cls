public class Olihandeler 
{
    public static void oliCount(List<OpportunityLineItem> olilist)
    {
        set<id> oppid = New  set<id>();
        for(OpportunityLineItem oli1 : olilist)
        {
            if(oli1.OpportunityId != null)
            {
                oppid.add(oli1.OpportunityId);
            }
        }
        system.debug('oppid----'+oppid);
        Map<id,Integer> toPutacc = New Map<id,Integer>();
        List<Opportunity> opplist = [Select id ,name, AccountId ,(select id from OpportunityLineItems)from opportunity where id In:oppid ];
        system.debug('opplist----'+opplist);
        if(!opplist.isEmpty())
            
        {
            for(Opportunity opp1 :opplist)
            {
                toPutacc.put(opp1.AccountId,opp1.OpportunityLineItems.size());
                system.debug('opp1.OpportunityLineItems.size()----'+opp1.OpportunityLineItems.size());
            }
        }
        system.debug('toPutacc----'+toPutacc);
        system.debug('toPutacc----'+toPutacc.values());
        List<Account> acclist1 = New List<Account>();
        List<Account> acclist =[select id ,name, No_of_Products__c from Account where id In:toPutacc.keySet()];
        if(!acclist.isEmpty())
        {
            for(Account acc: acclist)
            {
                If(toPutacc.containskey(acc.id))
                {
                    acc.No_of_Products__c = toPutacc.get(acc.id); 
                    system.debug('No_of_Products__c ----'+ toPutacc.get(acc.id));
                    acclist1.add(acc);
                }
                // acc.No_of_Products__c =toPutacc.values();
            }
        }
        update acclist1;
    }
}