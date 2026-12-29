public class LeadProcessor implements Database.Batchable<sObject>
{
public Database.QueryLocator start(Database.BatchableContext bc) {
    List<Lead> Leadlist = [Select id ,name ,LeadSource from lead ];
    
    return Database.getQueryLocator('Select id ,name ,LeadSource from lead');
    }
    public void execute(Database.BatchableContext bc, List<Lead> scope){
        List<Lead> addlead= New List<Lead>();
        For(lead l :scope)
        {
            l.LeadSource = 'Dreamforce';
            addlead.add(l);
        }
        update addlead;
        system.debug('addlead'+addlead);
            
    }
    public void finish(Database.BatchableContext bc){
       AsyncApexJob job = [SELECT Id, Status, NumberOfErrors,
            JobItemsProcessed,
            TotalJobItems, CreatedBy.Email
            FROM AsyncApexJob
            WHERE Id = :bc.getJobId()];
        
        system.debug('job'+job);
    }
}