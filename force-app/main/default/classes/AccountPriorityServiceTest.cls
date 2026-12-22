@isTest
private class AccountPriorityServiceTest {
    @isTest
    static void testPromoteHighValueAccounts_PositiveAndNegative() {
        Account highValueAcc = new Account(
            Name = 'Acme Enterprise',
            AnnualRevenue = 250000,
            Rating = 'Warm'
        );
        Account lowValueAcc = new Account(
            Name = 'Small Shop',
            AnnualRevenue = 25000,
            Rating = 'Cold'
        );
        insert new List<Account>{ highValueAcc, lowValueAcc };

        List<Account> queried = [
            SELECT Id, Name, AnnualRevenue, Rating
            FROM Account
            WHERE Id IN :new List<Id>{ highValueAcc.Id, lowValueAcc.Id }
        ];

        Test.startTest();
        Integer updatedCount = AccountPriorityService.promoteHighValueAccounts(queried);
        Test.stopTest();

        System.assertEquals(1, updatedCount, 'Only the high-value account should be updated.');

        Map<Id, Account> results = new Map<Id, Account>([
            SELECT Id, Rating
            FROM Account
            WHERE Id IN :new List<Id>{ highValueAcc.Id, lowValueAcc.Id }
        ]);
        System.assertEquals('Hot', results.get(highValueAcc.Id).Rating);
        System.assertEquals('Cold', results.get(lowValueAcc.Id).Rating);
    }

    @isTest
    static void testPromoteHighValueAccounts_Bulk() {
        List<Account> bulkAccounts = new List<Account>();
        for (Integer i = 0; i < 200; i++) {
            bulkAccounts.add(new Account(
                Name = 'Bulk Account ' + i,
                AnnualRevenue = AccountPriorityService.HIGH_VALUE_THRESHOLD,
                Rating = 'Warm'
            ));
        }
        insert bulkAccounts;

        List<Account> queried = [
            SELECT Id, AnnualRevenue, Rating
            FROM Account
            WHERE Id IN :bulkAccounts
        ];

        Test.startTest();
        Integer updatedCount = AccountPriorityService.promoteHighValueAccounts(queried);
        Test.stopTest();

        System.assertEquals(200, updatedCount, 'All 200 accounts at threshold should be promoted.');
    }

    @isTest
    static void testPromoteHighValueAccounts_EmptyAndNull() {
        Test.startTest();
        Integer nullResult = AccountPriorityService.promoteHighValueAccounts(null);
        Integer emptyResult = AccountPriorityService.promoteHighValueAccounts(new List<Account>());
        Test.stopTest();

        System.assertEquals(0, nullResult);
        System.assertEquals(0, emptyResult);
    }
}