public class CaseHandeler 
{
 public static void updateAccount(List<Case>Caid)
 {
     Set<Id>Accid = new set<id>();
     if(!caid.isEmpty())
     {
         For(Case c1 :caid)
         {
              if(c1.AccountId != null)
         {
             Accid.add(c1.AccountId);
         }    
         }
     }
      list<Account> acclist = New List<Account>();
     Account acc =[Select id ,name ,rating from Account where id =:Accid limit 1];
     List<Case> calist = [Select id , status,AccountId from Case where AccountId =: acc.id And Status = 'Closed'];
     Integer n = calist.size();
     if(n>5)
     {
        acc.Rating = 'Hot'; 
         update acc;
     }
     else if(n>2)
     {
         acc.Rating = 'Warm';
         update acc;
     }
     else
     {
          acc.Rating = 'Cold';  
         update acc;
     }
    /* if(!calist.isEmpty())
     {
         For(case c1 : calist)
         {
             
           if(c1.Status == 'Closed' && n > 5)
             {
                 acc.Rating = 'Hot';
             }
            else iF(c1.Status == 'Closed' && n > 2)
             {
                 acc.Rating = 'Warm';
             }
            else if (c1.Status == 'Closed')
             {
                 acc.Rating = 'Cold';
             }
             acclist.add(acc);
             
         }
     }if(!acclist.isEmpty())
     {
         update acclist;
     }*/
     
 }
}