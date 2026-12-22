@IsTest
private class ContactDomainHelperTest {
    @IsTest
    static void testCorporateEmailReturnsTrue() {
        System.assertEquals(true, ContactDomainHelper.isCorporateEmail('rheva@spoonconsulting.com'));
    }

    @IsTest
    static void testPersonalAndInvalidEmailsReturnFalse() {
        System.assertEquals(false, ContactDomainHelper.isCorporateEmail('user@gmail.com'));
        System.assertEquals(false, ContactDomainHelper.isCorporateEmail('invalid-email'));
        System.assertEquals(false, ContactDomainHelper.isCorporateEmail(''));
    }
}