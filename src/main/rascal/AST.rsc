module AST

data Planning = planning(Persons persons, list[Task] tasks);
data Persons = persons(list[Person] personList);
data Person = person(str name, Role role, int age);
data Role = manager() | employee();
data Task = task(Action action, str name, int prio, Duration? duration);
data Duration = duration(int dl, TimeUnit unit);
data Action = lunch(LunchAction lunchAction) 
            | meeting(MeetingAction meetingAction)
            | paper(PaperAction paperAction) 
            | payment(PaymentAction paymentAction);
data LunchAction = lunchAction(str location);
data MeetingAction = meetingAction(str topic);
data PaperAction = paperAction(str report);
data PaymentAction = paymentAction(int amount);
data TimeUnit = minute(Minute minute)
              | hour(Hour hour)
              | day(Day day)
              | week(Week week);
data Minute = minute();
data Hour = hour();
data Day = day();
data Week = week();
data DefInfo = defInfo(set[Person] person);
