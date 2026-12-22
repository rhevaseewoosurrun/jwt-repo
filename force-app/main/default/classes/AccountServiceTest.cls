@isTest
private class AccountServiceTest {
    
    @isTest
    static void testSetDefaultRating_BlankRating() {
        // Arrange: Create test accounts without a Rating
        List<Account> testAccounts = new List<Account>{
            new Account(Name = 'Acme Corp'),
            new Account(Name = 'Global Tech')
        };
        
        // Act: Run the method
        Test.startTest();
        AccountService.setDefaultRating(testAccounts);
        Test.stopTest();
        
        // Assert: Verify the Rating defaulted to 'Warm'
        for (Account acc : testAccounts) {
            System.assertEquals('Warm', acc.Rating, 'Blank rating should default to Warm');
        }
    }

    @isTest
    static void testSetDefaultRating_ExistingRating() {
        // Arrange: Create an account that already has a Rating
        Account hotAccount = new Account(Name = 'Hot Lead Inc', Rating = 'Hot');
        
        // Act: Run the method
        Test.startTest();
        AccountService.setDefaultRating(new List<Account>{ hotAccount });
        Test.stopTest();
        
        // Assert: Verify the existing Rating was not overwritten
        System.assertEquals('Hot', hotAccount.Rating, 'Existing rating should remain unchanged');
    }
}
