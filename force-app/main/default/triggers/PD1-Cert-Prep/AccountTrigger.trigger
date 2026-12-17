trigger AccountTrigger on Account (before insert) {

    for(Account acc : Trigger.new){
        if(String.isBlank(acc.Industry)){
            acc.Industry = 'Technology';
        }
    }
}