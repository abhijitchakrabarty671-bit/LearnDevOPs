public class OpportuniytTriggerHandeler
{
 Public static void closedopportunity(List<Opportunity> oppids)
 {
     List<id> opp2 = New List<id>();
     List<Task> t2 = New List<Task>();
     For(Opportunity op1:oppids)
     {
         opp2.add(op1.id);
     } 
     List<Opportunity> opp1 = [Select id ,StageName,OwnerId from Opportunity where id =:opp2];
     System.debug('Opp'+opp1);
         For(Opportunity ops:opp1)
         {
              if(ops.StageName == 'Closed Won')
         {
              System.debug('Opp'+opp1);
           Task t1 = New Task();
             t1.Subject = 'Follow Up Test Task';
             t1.WhatId = ops.id;
             t1.Priority = 'High';
             t1.Status = 'In Progress';
             t1.OwnerId = ops.OwnerId;
             t2.add(t1);
         }
         }
        
         insert t2;
     }
 }