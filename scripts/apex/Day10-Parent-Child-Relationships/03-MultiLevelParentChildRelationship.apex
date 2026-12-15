// Day 10 - Exercise 3
// Multi-level Parent-to-Child Relationship Query

Integer totalAccounts = 0;
Integer totalContacts = 0;

List<Account> technologyAccounts = [
    SELECT Id, Name, Industry,
    (
        SELECT Id, FirstName, LastName, Email
        FROM Contacts
    )
    FROM ACCOUNT
    WHERE Industry = 'Technology'
];

for (Account acc : technologyAccounts){
    totalAccounts++;

    System.debug('====================================');
    System.debug('Account Name: ' + acc.Name);
    System.debug('Account Industry: ' + acc.Industry);

    if(acc.Contacts.isEmpty()){
        System.debug('No related contacts found..');
    }else {
        for(Contact con : acc.Contacts){
            totalContacts++;
            System.debug(
                'Contact: ' + con.FirstName + ' ' + con.LastName +
                ' | Email: ' + con.Email +
                ' | Parent Account: ' + acc.Name
            );
        }
    }
}

System.debug('====================================================');
System.debug('Total Contacts: ' + totalContacts);
System.debug('Total Accounts: '+ totalAccounts);
System.debug('====================================================');