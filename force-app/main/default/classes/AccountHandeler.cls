//mail Account owner whrn it update with contacts details which update in between  account last update & current update.
public with sharing class AccountHandeler 
{
    public static void accmethod(List<Account>accnew, Map<Id, Account> accoldmap)
    {
        
        
        Map<Id,Datetime> lastModifyAcc =  new Map<Id,Datetime>();
        Account toHolOldMapID = New Account();
        Set<ID> Accid = new Set<ID>();
        Set<ID> ownerid = new Set<ID>();
        list<datetime> dt1  = new list<datetime>();
        system.debug('new'+accnew);
        system.debug('oldmap'+accoldmap);
        for(Account a1: accnew)
        {
            Accid.add(a1.id);
            ownerid.add(a1.ownerid);
            toHolOldMapID =accoldmap.get(a1.id);
              system.debug('toHolOldMapID'+toHolOldMapID);
            if(a1.LastModifiedDate !=toHolOldMapID.LastModifiedDate)  
            {
               lastModifyAcc.put(a1.id,toHolOldMapID.LastModifiedDate);
                system.debug('lastModifyAcc'+lastModifyAcc);
            }
            dt1.add(a1.LastModifiedDate);
            system.debug('dt1'+dt1);
        }
        system.debug('keyset'+lastModifyAcc.keyset());
        system.debug(' mapvalue'+lastModifyAcc.values());
        List<Contact> conlist = [select id,name ,lastModifiedDate,createddate ,Accountid from contact 
                                 where Accountid In: lastModifyAcc.keyset()
                                 and lastModifiedDate <=: dt1
                                 and lastModifiedDate >: lastModifyAcc.values()];
        system.debug('conlist'+conlist);      
        Map<string,Datetime> addcondetails = New  Map<string,Datetime>();
        for(Contact c1 : conlist)
        {
            addcondetails.put( c1.name,c1.lastModifiedDate);
           
        }
        
        List<User> ownerlist = [select id,username,email from user where id IN:ownerid  limit 1];
        List<string>  toAddress = new List<string>{'abhijit.delipat@gmail.com'};//{ownerlist[0].email};
            system.debug('ownerlist'+ownerlist);
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        // mail.setTemplateId(et.Id);
        mail.setToAddresses(toAddress);
        mail.setSubject('Abhi LOVE Salesforce');
        mail.setHTMLBody('This contacts with update time' +' '+addcondetails.Keyset()  +' time'+' ' + addcondetails.values());
        // mail.setTargetObjectId(con.Id);
        //  mail.setWhatId();
        mail.setSaveAsActivity(false);
        mail.setUseSignature(false);
        
        try {
            Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
            
            System.debug('Email send Sucess');
        } 
        catch (Exception e)
        {
            System.debug('Email Failed'+e.getMessage());
        }        
    }
}