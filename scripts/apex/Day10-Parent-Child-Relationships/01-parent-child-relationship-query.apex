// Day 10 - Parent-to-Child Relationship Query
// Retrieve Technology Accounts and their related Contacts

Integer totalAccounts = 0;
Integer totalContacts = 0;

// Query Accounts with related Contacts
List<Account> technologyAccounts = [ 
    SELECT Id, Name, Industry,
    (
        SELECT Id, FirstName, LastName, Email
        FROM Contacts
    )
    FROM Account
    WHERE Industry = 'Technology'
];

// Display Account and Contact details
for(Account acc : technologyAccounts){
    totalAccounts++;
    System.debug('====================================');
    System.debug('Account Name: ' + acc.Name);
    System.debug('Industry: ' + acc.Industry);

    if(acc.Contacts.isEmpty()){
        System.debug('No related Contacts found.');
    }else{
        for(Contact con : acc.Contacts){
            totalContacts++;

            System.debug('First Name: ' + con.FirstName + ' Last Name: ' + con.LastName + ' Email: ' + con.Email);
        }
    }
}

// Display totals
System.debug('====================================');
System.debug('TOTAL ACCOUNTS: ' + totalAccounts);
System.debug('TOTAL CONTACTS: ' + totalContacts);
System.debug('====================================');