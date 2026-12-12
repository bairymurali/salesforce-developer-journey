System.debug('===== SCENARIO 4 START =====');

// STEP 1: Query Accounts and store in List

List<Account> accountList = [
    SELECT Id, Name, Industry
    FROM Account
    WHERE Industry = 'Technology'
    LIMIT 50
];

System.debug('Total Accounts: ' + accountList.size());

// STEP 2: Store unique Account IDs in Set

Set<Id> accountIds = new Set<Id>();

for(Account acc : accountList){
    accountIds.add(acc.Id);
}

System.debug('Unique Account IDs: ' + accountIds.size());

// STEP 3: Store Accounts in Map

Map<Id, Account> accountMap = new Map<Id, Account> (accountList);

// STEP 4: Display Account details

System.debug('===== ACCOUNT DETAILS =====');

for(Account acc : accountList){
    System.debug(
        'Account Name: ' + acc.Name +
        ' | Industry: ' + acc.Industry +
        ' | Account ID: ' + acc.Id);
}

// STEP 5: Retrieve Account using Map

if(!accountIds.isEmpty()){
    
    Id firstAccountId = accountIds.iterator().next();

    Account selectedAccount = accountMap.get(firstAccountId);

    System.debug('===== MAP RETRIEVAL =====');

    System.debug('Retrieved Account: ' + selectedAccount.Name);

    System.debug('Retrieved Industry: ' + selectedAccount.Industry);
}

System.debug('===== SCENARIO 4 END =====');

