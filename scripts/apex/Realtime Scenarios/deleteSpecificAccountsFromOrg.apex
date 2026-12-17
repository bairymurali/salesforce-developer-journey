Set<String> accountNames = new Set<String>{
    'Trigger Test - Empty Industry',
    'Trigger Test - Blank Industry',
    'Trigger Test - Finance Industry'
};

// Retrieve matching accounts
List<Account> accountsToDelete = [
    SELECT Id, Name
    FROM Account
    WHERE Name IN :accountNames
];

System.debug('Total records in accountsToDelete list: ' + accountsToDelete.size());

if(!accountsToDelete.isEmpty()){
    delete accountsToDelete;
}

System.debug('Successfully deleted: ' + accountsToDelete.size());