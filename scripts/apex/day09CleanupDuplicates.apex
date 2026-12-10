

/**
 * This script is designed to clean up duplicate Account records created during the Day09 Bulk Test. It identifies duplicates based on the Account Name and retains only the earliest-created record for each unique name, deleting any subsequent duplicates.
 */

 /*
List<Account> accounts = [
    SELECT Id, Name, CreatedDate
    FROM Account
    WHERE Name LIKE 'Day09 Bulk Test%'
    ORDER BY CreatedDate ASC
];

Map<String, Id> originalAccounts = new Map<String, Id>();
List<Account> duplicateAccounts = new List<Account>();

for (Account acc : accounts) {

    if (!originalAccounts.containsKey(acc.Name)) {
        // Keep the earliest-created Account
        originalAccounts.put(acc.Name, acc.Id);
    } else {
        // Mark subsequent Accounts as duplicates
        duplicateAccounts.add(acc);
    }
}

if (!duplicateAccounts.isEmpty()) {
    delete duplicateAccounts;
}

System.debug('Original Accounts retained: ' + originalAccounts.size());
System.debug('Duplicate Accounts deleted: ' + duplicateAccounts.size());
*/

/**
 * This script is designed to update the Rating field of Account records created during the Day09 Bulk Test. It sets the Rating to 'Hot' for all Accounts with the Industry set to 'Technology'.
 */
List<Account> accounts = [
    SELECT Id, Name, Industry, Rating
    FROM Account
    WHERE Name LIKE 'Day09 Bulk Test%'
    ORDER BY CreatedDate ASC
    LIMIT 200
];

update accounts;

System.debug('Updated Accounts: ' + accounts.size());