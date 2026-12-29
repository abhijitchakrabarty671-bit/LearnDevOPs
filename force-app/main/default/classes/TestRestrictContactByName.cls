@IsTest
public class TestRestrictContactByName
{
 @IsTest
    Public static void testclass()
    {
        Contact con = New Contact();
        con.LastName = 'INVALIDNAME'; 
        Insert con;
         Test.startTest();
        Database.saveresult result = Database.insert(con, false);
        Test.stopTest();
        
    }
}