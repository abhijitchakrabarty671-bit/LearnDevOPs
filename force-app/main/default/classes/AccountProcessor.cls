public class AccountProcessor
{
    @future
public static void countContacts(List<Id> accid)
{
    List<Account> accids = [Select id , name,(Select id ,name from Contacts) from Account where id IN: accid]; 
    for(Account ac:accids )
    {
        ac.Number_Of_Contacts__c = ac.Contacts.size();
      // accids.add(ac);
    }
     update accids;
}
}