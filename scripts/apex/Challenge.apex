Integer numberofloops = 20;
List<Integer> Even = new List<Integer>();
for(Integer i = 0; i <= numberofloops; i++) {
   //if (i == 10) {
   if (i == 0) {
    continue;
   }
   if(Math.mod(i, 2) == 0){
       system.debug('The number '+i+' is even');
       Even.add(i);

   } else {
       system.debug('The number '+i+' is odd');
   }
    
}
       system.debug(Even);
/*
two types of for loops:
1. for each
2. traditional for loop
*/
 
// List<String> myStrings = new List<String>{'John','Mary','Sue', 'John'};
 
// List<String> desiredNames = new List<String>();
 
// // for each loop
// for(String myString : myStrings) {
//     if (myString == 'John') {
//         desiredNames.add(myString);
//     }
//     // system.debug(myString);
// }
 
// // system.debug('Here\'s my full list: '+desiredNames); //(John, John)
// system.debug('myStrings size is '+myStrings.size());
// for(Integer i = 0; i < myStrings.size(); i++) {
//     system.debug('Current index: '+i);
//     system.debug(myStrings[i]);
// }

// range
Integer maxValue = 15;
Integer minValue = 1;
// you want to talk about chaining?
Integer randomNumberBetweenMaxAndMin = (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
// see the randominess for yourself
system.debug(randomNumberBetweenMaxAndMin);
 
// unit used: gallons
Integer gasTank = 20;
Integer speed = 0;
Integer speedLimit = 50;
Boolean desintationNotReached = true;
Boolean notArrested = true;
while (desintationNotReached && notArrested) {
    if (gasTank != 0) {
        speed+=5;
        gasTank-=1;
        system.debug('Our current speed is ' + speed+'\nOur current gas is '+ gasTank);
        if (speed > speedLimit) {
            system.debug('Sir, do you know how fast you were going?');
            Integer myLie = speed-10;
            system.debug('ME: yes, i was going ' + myLie);
            system.debug('No, you were going '+speed+'\nSir, you are going to jail');
            notArrested = false;
        }
    } else {
        desintationNotReached = false;
    }
}
 