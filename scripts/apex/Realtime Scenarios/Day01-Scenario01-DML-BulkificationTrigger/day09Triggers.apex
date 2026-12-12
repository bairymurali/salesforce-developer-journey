List<Account> accounts = new List<Account>();

for (Integer i = 1; i <= 5; i++) {
    accounts.add(new Account(
        Name = 'Day10 Handler Test ' + i
    ));
}

insert accounts;

System.debug('Accounts inserted: ' + accounts.size());