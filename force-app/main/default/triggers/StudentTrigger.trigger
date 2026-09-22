trigger StudentTrigger on Student__c (before insert) {

    for (Student__c student : Trigger.new) {
        if (String.isBlank(student.Name)) {
            student.Name = 'New Student';
        }
    }
}