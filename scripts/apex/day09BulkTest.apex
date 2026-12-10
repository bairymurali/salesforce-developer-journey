List<Account> accountList = new List<Account>();

for(Integer i = 0; i < 200; i++){
    accountList.add(new Account(Name = 'Day09 Bulk Test ' + i, Industry = 'Technology'));
}

insert accountList;

System.debug( 'Total Accounts inserted: ' + accountList.size());