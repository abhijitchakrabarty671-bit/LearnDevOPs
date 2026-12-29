@IsTest
public class LeadProcessorTest {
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
            addlead.add(l1);
            
}
        Insert addlead;
        Test.startTest();
        LeadProcessor lp = New LeadProcessor();
        Id batchid = Database.executeBatch(lp,199);
        Test.stopTest();
        
    }

}