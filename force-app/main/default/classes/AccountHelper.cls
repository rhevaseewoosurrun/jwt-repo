public with sharing class AccountHelper {
    public static List<Account> getActiveAccounts() {
        return [
            SELECT Id, Name, Industry
            FROM Account
            LIMIT 10
        ];
    }

    public static Account createAccount(String accountName) {
        Account acc = new Account(Name = accountName);
        insert acc;
        return acc;
    }
}
