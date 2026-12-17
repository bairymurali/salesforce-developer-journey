// Test Account Before Insert Trigger

List<Account> accountsToInsert = new List<Account>();

// Account 1 industry is blank
accountsToInsert.add(
    new Account(
        Name = 'Trigger Test - Blank Industry'
    )
);

// Account 2 - Industry is blank
accountsToInsert.add(
    new Account(
        Name = 'Trigger Test - Empty Industry'
    )
);

// Account 3 - Industry is already populated
accountsToInsert.add(
    new Account(
        Name = 'Trigger Test - Finance Industry',
        Industry = 'Finance'
    )
);

// Insert Accounts
insert accountsToInsert;

System.debug('=================Inseert Results=====================');
List<Account> insertedAccounts = [
    SELECT Id, Name, Industry
    FROM Account
    WHERE Id IN :accountsToInsert
];

for(Account acc : insertedAccounts){
    System.debug('Account Name: ' +acc.Name);
    System.debug('Account Industry: ' +acc.Industry);
}

System.debug('Total accounts inserted: ' + insertedAccounts.size());

System.debug('===============================================');