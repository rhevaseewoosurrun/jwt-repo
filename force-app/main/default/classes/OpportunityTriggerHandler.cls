public with sharing class OpportunityTriggerHandler {
    
    public static void handleBeforeInsert(List<Opportunity> newOpps) {
        for (Opportunity opp : newOpps) {
            if (opp.Amount != null && opp.Amount >= 100000) {
                opp.Description = 'High-Value Opportunity - Priority Review Required';
            }
        }
    }
}