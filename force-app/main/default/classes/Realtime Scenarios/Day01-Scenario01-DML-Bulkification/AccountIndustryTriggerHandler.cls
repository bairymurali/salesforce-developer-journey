public with sharing class Day09AccountIndustryTriggerHandler {
    public static void handleBefore(List<Account> accounts) {

        for (Account acc : accounts) {

            if (acc.Industry == 'Technology') {
                acc.Rating = 'Hot';
            }
        }
    }
}