/** 
 * This Apex code demonstrates the use of an after insert trigger on the Account object. 
 */

 /* 1. 
Account acc = new Account(
    Name = 'Murali Trigger Test3'
);

insert acc;

System.debug('Account Id: ' + acc.Id);

Account insertedAcc = [
    SELECT Id, Name, Description
    FROM Account
    WHERE Id = :acc.Id
];

System.debug('Account Name: ' + insertedAcc.Name);
System.debug('Account Description: ' + insertedAcc.Description);
*/

/* 2. 
Account acc = new Account(
    Name = 'Murali After Insert Test 2'
);

insert acc;

System.debug('Anonymous Apex - Insert completed');
System.debug('Inserted Account ID: ' + acc.Id);
*/

/* 3. 
Account insertedAcc = [
    SELECT Id, Name, Description
    FROM Account
    WHERE Name = 'Bulk Test Account 1'
];

// Update Industry field from Technology to Finanace 
insertedAcc.Industry = 'Finance';

update insertedAcc;

*/

// Below version of apex code contains logic for before update event. Especially focus on the before update part
/* 4.
Account testAccount = [
    SELECT Id, Name, Industry, Description
    FROM Account
    WHERE Name = 'Bulk Test Account 2'
    LIMIT 1
];

System.debug('Before Update Industry: ' + testAccount.Industry);

// Change Industry
testAccount.Industry = 'Finance';

update testAccount;

// Query the saved values
Account updatedAccount = [
    SELECT Id, Name, Industry, Description
    FROM Account
    WHERE Id = :testAccount.Id
];

System.debug('After Update Industry: ' + updatedAccount.Industry);
System.debug('Updated Description: ' + updatedAccount.Description);
*/