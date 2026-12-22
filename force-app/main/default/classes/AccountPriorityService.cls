public with sharing class AccountPriorityService {
    public static final Decimal HIGH_VALUE_THRESHOLD = 100000;

    /**
     * Updates Rating to 'Hot' for Accounts whose AnnualRevenue meets or exceeds
     * the threshold. Returns the number of records updated.
     */
    public static Integer promoteHighValueAccounts(List<Account> accountsToCheck) {
        if (accountsToCheck == null || accountsToCheck.isEmpty()) {
            return 0;
        }

        List<Account> recordsToUpdate = new List<Account>();

        for (Account acc : accountsToCheck) {
            if (acc.Id != null && acc.AnnualRevenue != null && acc.AnnualRevenue >= HIGH_VALUE_THRESHOLD) {
                if (acc.Rating != 'Hot') {
                    Account updatedAcc = new Account(
                        Id = acc.Id,
                        Rating = 'Hot'
                    );
                    recordsToUpdate.add(updatedAcc);
                }
            }
        }

        if (!recordsToUpdate.isEmpty()) {
            update recordsToUpdate;
        }

        return recordsToUpdate.size();
    }
}