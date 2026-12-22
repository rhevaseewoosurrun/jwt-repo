public with sharing class ContactDomainHelper {
    private static final Set<String> PERSONAL_DOMAINS = new Set<String>{
        'gmail.com', 'yahoo.com', 'hotmail.com', 'outlook.com'
    };

    public static Boolean isCorporateEmail(String email) {
        if (String.isBlank(email) || !email.contains('@')) {
            return false;
        }
        String domain = email.substringAfter('@').toLowerCase().trim();
        return !PERSONAL_DOMAINS.contains(domain);
    }
}