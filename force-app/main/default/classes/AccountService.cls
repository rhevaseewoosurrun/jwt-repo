public with sharing class AccountService {
    
    /**
     * Sets the Rating to 'Warm' if it is currently blank.
     */
    public static void setDefaultRating(List<Account> accounts) {
        for (Account acc : accounts) {
            if (String.isBlank(acc.Rating)) {
                acc.Rating = 'Warm';
            }
        }
    }
}
