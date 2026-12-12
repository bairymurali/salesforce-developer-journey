/*
trigger AccountIndustryTrigger on Account (before insert, after insert) {

    System.debug('===== TRIGGER EXECUTION STARTED =====');

    System.debug('Is Insert: ' + Trigger.isInsert);
    System.debug('Is Before: ' + Trigger.isBefore);
    System.debug('Is After: ' + Trigger.isAfter);

    System.debug('Number of records: ' + Trigger.new.size());

    // Collection to store Contacts
    List<Contact> contactsToInsert = new List<Contact>();

    for (Account acc : Trigger.new) {

        System.debug('Account Name: ' + acc.Name);
        System.debug('Account ID: ' + acc.Id);

        if (Trigger.isBefore) {
            acc.Description = 'Created through Before Insert Trigger';
        }

        if (Trigger.isAfter) {

            System.debug('After Insert - Account ID: ' + acc.Id);

            Contact newContact = new Contact(
                LastName = 'Trigger Contact',
                AccountId = acc.Id
            );

            contactsToInsert.add(newContact);
        }
    }

    // Single DML statement outside the loop
    if (!contactsToInsert.isEmpty()) {
        insert contactsToInsert;
    }

    System.debug('===== TRIGGER EXECUTION COMPLETED =====');
}
*/


// Below version of trigger contains logic for before insert, after insert, and before update events. Especially focus on the before update part

/*
trigger AccountIndustryTrigger on Account (before insert, after insert, before update) {

    System.debug('===== TRIGGER EXECUTION STARTED =====');

    System.debug('Is Insert: ' + Trigger.isInsert);
    System.debug('Is Update: ' + Trigger.isUpdate);
    System.debug('Is Before: ' + Trigger.isBefore);
    System.debug('Is After: ' + Trigger.isAfter);

    System.debug('Number of records: ' + Trigger.new.size());

    // Collection for related Contacts
    List<Contact> contactsToInsert = new List<Contact>();

    for (Account acc : Trigger.new) {

        System.debug('Account Name: ' + acc.Name);
        System.debug('Account ID: ' + acc.Id);

        // BEFORE INSERT
        if (Trigger.isBefore && Trigger.isInsert) {

            acc.Description = 'Created through Before Insert Trigger';
        }

        // AFTER INSERT
        if (Trigger.isAfter && Trigger.isInsert) {

            System.debug('After Insert - Account ID: ' + acc.Id);

            Contact newContact = new Contact(
                LastName = 'Trigger Contact',
                AccountId = acc.Id
            );

            contactsToInsert.add(newContact);
        }

        // BEFORE UPDATE
        if (Trigger.isBefore && Trigger.isUpdate) {

            // Retrieve the old Account version
            Account oldAcc = Trigger.oldMap.get(acc.Id);

            System.debug('Old Industry: ' + oldAcc.Industry);
            System.debug('New Industry: ' + acc.Industry);

            // Check whether Industry has changed
            if (acc.Industry != oldAcc.Industry) {

                acc.Description = 'Industry changed from '
                    + oldAcc.Industry + ' to ' + acc.Industry;

                System.debug('Industry changed!');
            }
        }
    }

    // Insert all related Contacts in one DML operation
    if (!contactsToInsert.isEmpty()) {

        insert contactsToInsert;
    }

    System.debug('===== TRIGGER EXECUTION COMPLETED =====');
}

*/

trigger AccountIndustryTrigger on Account (before insert, before update) {
    if(Trigger.isBefore) {
        Day09AccountIndustryTriggerHandler.handleBefore(Trigger.new);
    }
}
