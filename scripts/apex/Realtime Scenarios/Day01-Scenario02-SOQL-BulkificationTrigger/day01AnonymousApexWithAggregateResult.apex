List<AggregateResult> aggregateResults = [
    SELECT AccountId, COUNT(Id) contactCount 
    FROM Contact 
    WHERE AccountId != null 
    GROUP BY AccountId
];

System.debug('Accounts having Contacts: ' + aggregateResults.size());

for(AggregateResult result : aggregateResults) {
    System.debug('AccountId: ' + result.get('AccountId') + ', Contact Count: ' + result.get('contactCount'));
}

