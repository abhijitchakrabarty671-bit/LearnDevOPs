public class Acccontacthandeler
{
    public static void contacthandeler(List<Contact> conlist)
    {
        try
        {
            string emailspilit;
            set<String> emaiilsdomain =  new set<String>();
            List<Account> acclist2 = New List<Account>();
            for(Contact c1 : conlist)
            {
                if(c1.email != null)
                {
                    emailspilit = c1.Email.split('@').get(1);
                    system.debug('emailspilit---'+emailspilit);
                    
                    emaiilsdomain.add(emailspilit);
                    system.debug('emaiilsdomain---'+emaiilsdomain);
                    
                }
            }//Abhi
            Map<String, id> mapofacc = New Map<String, id>();
            List<Account> acclist = [Select id , name from Account where name IN: emaiilsdomain];
            system.debug('acclist---'+acclist);
            if(!acclist.isEmpty())
            {
                for(Account a1 : acclist)
                {
                    mapofacc.put(a1.name,a1.id);
                    system.debug('mapofacc---'+mapofacc);
                }
                for(Contact c1 : conlist)
                {
                    emailspilit = c1.Email.split('@').get(1);
                    
                    if (mapofacc.containsKey(emailspilit))
                    {
                        
                        c1.AccountId = mapofacc.get(emailspilit);
                        system.debug(' c1.AccountId--'+ c1.AccountId);
                    }
                    
                }
                
            }
            
            else 
            {
                
                Account a2 = new Account();
                a2.Name = 'Test Abhi '+emailspilit;
                acclist2.add(a2);
                //insert  acclist2;
                //system.debug('acclist2--'+ acclist2);
                database.saveresult [] acclist3  = database.insert(acclist2,false);
                id accid ;
                system.debug('acclist3'+acclist3);
                For(database.saveresult sr1 :acclist3)
                    if(!sr1.isSuccess())
                {
                    accid = sr1.getId();
                    system.debug('accid-----'+accid);
                }
                
                for(Contact c1 : conlist)
                {
                    c1.AccountId = accid; 
                }
            }
        } 
        
        catch(exception ex)
        {
            system.debug(ex.getMessage());
        }      
    }
}