trigger AccountAddressTrigger on Account (before insert,before update,after insert,after update)
{
   /*set<id> accids = New set<id>();
    If(Trigger.isafter)
    {
        if(Trigger.isinsert || Trigger.isupdate)
        {
         for(Account ac :Trigger.new)
                {
                    accids.add(ac.id);
                }
      //  AccountProcessor.countContacts(accids);   
        }
            
    }
  If(Trigger.isbefore)
    {
        if(Trigger.isinsert || Trigger.isupdate)      
{
    accountTriggerHandeler.updateAccout(Trigger.new);
   
}
    }
    If(Trigger.isafter && Trigger.isupdate)
    {
        AccountHandeler.accmethod(Trigger.new, Trigger.oldmap);
    }*/

}