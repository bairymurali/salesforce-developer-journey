Integer totalContacts = 0;

List<Contact> technologyContacts = [
    SELECT Id, FirstName, LastName, Email,
    Account.Name, Account.Industry
    FROM Contact
    WHERE Account.Industry = 'Technology'
];

for(Contact con : technologyContacts){
    totalContacts++;

    System.debug('====================================');
    System.debug(
        'Contact Name: ' +
        con.FirstName + ' ' + con.LastName
    );

    System.debug('Email: ' + con.Email);

    if(con.Account != null){
        System.debug('Account Name: ' + con.Account.Name);
        System.debug('Account Industry: ' + con.Account.Industry);
    }

    System.debug('====================================');
    System.debug('TOTAL TECHNOLOGY CONTACTS: ' + totalContacts);
    System.debug('====================================');
}