public class RandomContactFactory {
    
    public static List<Contact> generateRandomContacts(Integer numberOfContacts, String lastName) {
        List<Contact> contactsToCreate = new List<Contact>();
        
        for(Integer i = 1; i <= numberOfContacts; i++) {
            Contact newContact = new Contact();
            newContact.FirstName = 'AbhiCPQ ' + i;
            newContact.LastName = lastName;
            contactsToCreate.add(newContact);
        }
        
        //insert contactsToCreate;
        
        return contactsToCreate;
    }
    
}