trigger Olitrigger on OpportunityLineItem (after insert, after update )
{
 if  (trigger.isafter && trigger.isinsert || trigger.isupdate)
 {
     Olihandeler.oliCount(trigger.new);
 }
}