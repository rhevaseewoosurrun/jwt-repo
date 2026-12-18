@isTest
private class ContactHelperTest {
    @isTest
    static void testContactHelper() {
        Test.startTest();
        Contact created = ContactHelper.createContact('Jane', 'Doe', 'jane.doe@example.com');
        List<Contact> results = ContactHelper.getRecentContacts();
        Test.stopTest();

        System.assertNotEquals(null, created.Id, 'Contact should be inserted');
        System.assert(!results.isEmpty(), 'Should return recent contacts');
    }
}
