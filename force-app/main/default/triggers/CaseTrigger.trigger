trigger CaseTrigger on Case (After insert,After update,After undelete,After delete) 
{
 If(Trigger.isAfter)
 {
     if(Trigger.isinsert || trigger.isupdate)
 {
     CaseHandeler.updateAccount(Trigger.new);
 }
}
}