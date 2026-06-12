/* QueueSimulation.sas — discrete-event queue simulation
   Source: DataAnalyticsExcercises/SAS/QueueSimulation.sas
   Core simulation and event-timeline sections included.
   Second simulation variant (type=1 service=0 branch) omitted
   as it produces an empty queue dataset under obs=100 limit. */

data queue;
retain arrive 0;
retain finish 0;
do i=1 to 200;
rand=ranuni(1);
type=1;
if rand<0.7 then type=2;
between=ranexp(5);
arrive=arrive+between;
service=2*ranexp(5);
if type=1 then service=5;
if i=1 then finish=arrive+service;
if i>1 then finish=max(arrive,finish)+service;
total=finish-arrive;
output;
end;
proc print data=queue;
run;



data arrive;
set queue;
evtype=1;
events=arrive;
keep evtype events;
output;
data finish;
set queue;
evtype=2;
events=finish;
keep evtype events;
output;
data events;
set arrive finish;
proc sort data=events;
by events;
proc print data=events;
run;



data length;
set events;
retain length -1;
if evtype=2 then length=length-1;
else length=length+1;
if evtype=1 then output;
keep length;
proc print data=length;
run;



data queue;
set queue;
merge length;
queue=total-service;
proc means data=queue mean max min;
var queue length;
run;
