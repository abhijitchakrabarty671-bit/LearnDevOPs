public class OpportunityHandeler 
{
    public static void desccription(List<Opportunity>opplist)
    {
       set<id>accid = New Set<ID>();
        if(!opplist.isEmpty())
        {
             for(Opportunity opp :opplist)
        {
            IF(OPP.Amount != NULL)
            {
                  accid.add(opp.AccountID);  
            }
          
        }
        }
       List<Opportunity> restopplist = [select id , name, Amount,AccountID from Opportunity where (Accountid IN: accid  And Amount != null) order by Amount Desc limit 2];
        system.debug('restopplist---'+restopplist);
        List<Account> aclist = [Select id ,name ,Description from Account where id IN:accid];
        List<Account> updateacc = New list<Account> ();
        for(Account a1 : aclist)
        {
            a1.Description = restopplist[1].name+ 'with Amount 2nd  highest' +restopplist[1].Amount;
            updateacc.add(a1);
        }
        update updateacc;
    }
}