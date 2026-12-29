@isTest
public class AccountProcessorTest {

    @isTest
    static void testCountContacts() {
        // Create test accounts
        List<Account> testAccounts = new List<Account>();
        for (Integer i = 0; i < 5; i++) {
            testAccounts.add(new Account(Name='Test Account ' + i));
        }
        insert testAccounts;

        // Create test contacts
        List<Contact> testContacts = new List<Contact>();
        for (Integer i = 0; i < 10; i++) {
            testContacts.add(new Contact(AccountId=testAccounts[0].Id, FirstName='Test', LastName='Contact ' + i));
        }
        insert testContacts;

        // Call the method being tested
        Test.startTest();
        AccountProcessor.countContacts(new List<Id>{testAccounts[0].Id});
        Test.StopTest();

        // Verify the results
        List<Account> updatedAccounts = [SELECT Id, Number_Of_Contacts__c FROM Account WHERE Id IN :new Map<Id, Account>(testAccounts).keySet()];
        //System.assertEquals(10, updatedAccounts[0].Number_Of_Contacts__c, );
    }
}