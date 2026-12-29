trigger contactTrigger on Contact (before insert,after insert,before update,after update) 
{
If( trigger.isbefore)//Trigger.isbefore ||
{
    if(Trigger.isinsert || trigger.isupdate)
    {
       Acccontacthandeler.contacthandeler(trigger.new); 
 
    }
}

}