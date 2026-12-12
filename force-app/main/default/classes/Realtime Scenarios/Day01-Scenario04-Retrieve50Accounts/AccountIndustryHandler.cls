public with sharing class AccountIndustryHandler {
    
    public static void displayTechnologyAccounts(){

        // STEP 1: Query Accounts
        List<Account> accountList = [
            SELECT Id, Name, Industry
            FROM Account
            WHERE Industry = 'Technology'
            LIMIT 50
        ];

        // STEP 2: Create Set
        Set<Id> accountIds = new Set<Id>();

        for(Account acc : accountList){
            accountIds.add((acc.Id));
        }

        // STEP 3: Create Map
        Map<Id, Account> accountMap = new Map<Id, Account>(accountList);

        // STEP 4: Display results
        System.debug('Total Accounts: ' + accountList.size());

        System.debug('Unique IDs: ' + accountIds.size());

        System.debug('Map Size: ' + accountMap.size());

        // STEP 5: Display Account information
        for(Account acc : accountList){
            System.debug(
                'Account: ' + acc.Name +
                ' | Industry: ' + acc.Industry
            );
        }   

        // STEP 6: Demonstrate Map retrieval
        for(Id accountId : accountIds){
            Account selectedAccount = accountMap.get(accountId);

            System.debug('Map Retrieved Account: ' + selectedAccount.Name);
        }
    }
}