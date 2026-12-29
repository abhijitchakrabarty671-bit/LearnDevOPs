public class LWCscenarioQuestion 
{
    @AuraEnabled(cacheable=true)   
    public static List<Lead> getCaseesRelatedWithUser()
    {
        String getCurrentUserID = Userinfo.getUserId();
        List<GroupMember> listofmember = [select id ,groupId,UserOrGroupID from GroupMember where  UserOrGroupID=: getCurrentUserID  ];
        system.debug('listofmember'+listofmember);
        Set<id> grpids = New Set<id>();
          Set<id> grpids1 = New Set<id>();
        for(GroupMember grp : listofmember)
        {
            grpids.add(grp.groupId);
          
        }
         List<GroupMember> listofmember2 = [select id ,groupId,UserOrGroupID from GroupMember where  groupId IN: grpids  ];
        system.debug('listofmember2'+listofmember2);
         for(GroupMember grp1 : listofmember2)
        {
            //grpids.add(grp.groupId);
               grpids1.add(grp1.UserOrGroupID);
        }
         system.debug('grpids---'+grpids);
        List<Lead> LeadList = [Select id ,Name, Status, owner.Name,ownerid from Lead where OwnerID  IN: grpids1 ];
        return LeadList;
        
    }
}