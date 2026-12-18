public with sharing class ContactHelper {
    public static Contact createContact(String firstName, String lastName, String email) {
        Contact con = new Contact(
            FirstName = firstName,
            LastName = lastName,
            Email = email
        );
        insert con;
        return con;
    }

    public static List<Contact> getRecentContacts() {
        return [
            SELECT Id, FirstName, LastName, Email
            FROM Contact
            ORDER BY CreatedDate DESC
            LIMIT 5
        ];
    }
}
