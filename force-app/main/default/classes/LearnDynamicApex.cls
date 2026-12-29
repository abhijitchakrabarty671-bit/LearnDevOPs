public  with sharing class LearnDynamicApex 
{
 public static void schemaClass()
{
    Schema.DescribeSObjectResult dsr = Account.sObjectType.getDescribe();
    system.debug('dsr---'+dsr);
    Schema.sObjectType t = Account.sObjectType;
      system.debug('sObjectType---'+t);
}
}