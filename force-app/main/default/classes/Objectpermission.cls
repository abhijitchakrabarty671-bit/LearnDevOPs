public class Objectpermission {
        
        public class UserobjectmissionWrapper {
        @AuraEnabled public String username;
        @AuraEnabled public String Profilename;
        @AuraEnabled public String Objects;
        @AuraEnabled public Boolean IsCreate;
        @AuraEnabled public Boolean Isedit;
        @AuraEnabled public Boolean IsRead;
        @AuraEnabled public Boolean Isdelete;
        @AuraEnabled public Boolean Isviewall;
        @AuraEnabled public Boolean Ismodifyall;
        }
        @Auraenabled
        Public static List<ObjectPermissions> profilewiseobectpermission()
        { List<UserobjectmissionWrapper> wraplist =New List<UserobjectmissionWrapper>();
            Set<id> profname = new Set<id>();
             Set<id> profId = new Set<id>();
            List<ObjectPermissions> psalist = [SELECT Id,SObjectType,PermissionsRead,PermissionsCreate,PermissionsDelete,
                                               PermissionsViewAllrecords,parentid,PermissionsModifyAllrecords FROM ObjectPermissions 
                                               where parentid in (select id from permissionset) limit 10];
            system.debug('ObjectPermissions'+psalist);
            For(ObjectPermissions pl1 : psalist)
            {
                profname.add(pl1.parentid);
            }
            
            List<permissionset> proflist = [Select id ,name,Profile.name,Profile.id from permissionset where ID In:profname];
            system.debug('profile list'+proflist);
            For(permissionset pm:proflist )
            {
                profId.add(pm.Profile.id);
            }
            List<User> userlist =[Select id ,name,ProfileId,Profile.name from user];
            Map<User, string> Usermap = new Map<user, string>();
    
    for(User u1 : userlist){
        String username = u1.name; 
        String Profilename = u1.Profile.name;
        Usermap.put(u1, username);
        Usermap.put(u1, Profilename);
    } 
        // system.debug('map get'+Usermap.get( 'u1.name'));
      //   system.debug('map get'+Usermap.get('Profilename'));
         system.debug('map value'+Usermap.values());
          system.debug('map keySet();'+Usermap.keySet());
          system.debug('userlist'+userlist);
           system.debug('userlist'+Usermap);
              
             For(ObjectPermissions pl1 : psalist)
            {
               UserobjectmissionWrapper  wrap = New UserobjectmissionWrapper();
                wrap.IsCreate = pl1.PermissionsCreate;
                wrap.Isedit = pl1.PermissionsCreate;
                wrap.Isdelete = pl1.PermissionsCreate;
                wrap.Isviewall = pl1.PermissionsCreate;
                wrap.Ismodifyall = pl1.PermissionsCreate;
                wrap.Objects = pl1.SobjectType;
            //    wrap.Profilename =Usermap.get('Profilename');
             //   wrap.username = Usermap.get('username');
                wraplist.add(wrap);
            }
         System.debug('wraplist'+wraplist);
         return psalist;
        }
           
       
    
    }