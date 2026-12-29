trigger ClosedOpportunityTrigger on Opportunity (After insert,After update)
{
 If(Trigger.isAfter)
    {
        if(Trigger.isinsert || Trigger.isupdate)
{
   // accountTriggerHandeler.updateAccout(Trigger.new);
   //OpportuniytTriggerHandeler.closedopportunity(Trigger.new);
   OpportunityHandeler.desccription(trigger.new);
}
    }
}