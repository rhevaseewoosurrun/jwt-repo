@isTest
private class OpportunityTriggerHandlerTest {
    
    @isTest
    static void testHighValueOpportunity() {
        Opportunity bigOpp = new Opportunity(
            Name = 'Enterprise Deal',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30),
            Amount = 150000
        );
        
        Test.startTest();
        insert bigOpp;
        Test.stopTest();
        
        Opportunity insertedOpp = [SELECT Description FROM Opportunity WHERE Id = :bigOpp.Id];
        System.assertEquals('High-Value Opportunity - Priority Review Required', insertedOpp.Description);
    }
}