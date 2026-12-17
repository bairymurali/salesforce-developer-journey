Integer totalAccounts = [
    SELECT COUNT()
    FROM Account
];

System.debug('Total Accounts: ' + totalAccounts);