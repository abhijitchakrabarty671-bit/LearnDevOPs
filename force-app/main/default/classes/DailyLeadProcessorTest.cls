@isTest
public class DailyLeadProcessorTest {
     @isTest
    Public static void exbacthes ()
    {
       List<Lead> addlead= New List<Lead>();
        For(Integer i=0;i<199;i++)
        {
            Lead l1 = New Lead();
            l1.LastName = 'lead'+i;
            l1.Company = 'TestCompany'+i;
            l1.Status = 'Working - Contacted';
            l1.LeadSource = '';
            addlead.add(l1);
            
}
        Insert addlead;
       /*List<Lead> addlead1 =  [Select id ,name,LeadSource from lead where LeadSource = ' ' And Id In:addlead limit 200] ; 
        For(Lead l :addlead1)
        {
            l.LeadSource = 'Dreamforce';
               addlead.add(l);
            
        }
 update addlead;
*/

        Test.startTest();
        String sch = '20 30 8 10 2 ?';
String jobID = System.schedule('DailyLeadProcessor', sch,new DailyLeadProcessor() );
        Test.stopTest();
}
}