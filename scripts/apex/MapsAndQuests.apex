/*
    List:
    0: Tim
    1: Alayna
    2: Tim
 
    Set:
    oifjhw03940234ffwe: Tim
    0293fj9fuw24143242: Alayna
 
*/
List<String> names = new List<String>{'Tim', 'Alayna', 'Tim'};
Set<String> uniqueNames = new Set<String>();
 
for (String name : names ) {
    uniqueNames.add(name);
}
 

// Map<T1,T2>()
// system.debug(uniqueNames);
// Map<Integer, String> m1 = new Map<Integer, String>();
// m1.put(1, 'First item');
// m1.put(2, 'Second item');

// Map<T1,T2>(mapToCopy)
// Map<Integer, String> m1 = new Map<Integer, String>();
// m1.put(1, 'First item');
// m1.put(2, 'Second item');
// Map<Integer, String> m2 = new Map<Integer, String>(m1);
// // The map elements of m2 are copied from m1
// System.debug(m2);


String name = 'Tim';
Integer age = 24;
Boolean hasKids = true;
 
// key : value
List<Map<String, Object>> persons = new List<Map<String, Object>>();
final String NAME_KEY = 'name';
final String AGE_KEY = 'age';
final String HAS_KIDS_KEY = 'hasKids';
final String NUMBER_OF_CHILDREN_KEY = 'numberOfChildren';
for (Integer i = 0; i < 20; i++){
    String name = 'test'+i;
    Integer age = 20+i;
    Integer numberOfChildren = 0+i;
    Boolean hasKids = false;
    if (numberOfChildren > 0) {
        hasKids = true;
    }
    Map<String, Object> person = new Map<String, Object>{
        NAME_KEY => name,
        AGE_KEY => age,
        HAS_KIDS_KEY => hasKids,
        NUMBER_OF_CHILDREN_KEY => numberOfChildren
    };
    system.debug('I have added a person with the following values:\n'+person);
    persons.add(person);
    system.debug('Current list: ' + persons);
}
/*
    Standard: ******MOST IMPORTANT******
    [
        {name: tim, age=20},
        {name: rich}
    ]    
    Records:
    {
        name:[],
        age:[],
        hasKids:[]
    }
*/
 
Map<String,List<String>> mapOfLists = new Map<String,List<String>>();
mapOfLists.put('This is Entry One',new List<String>{'Entry one','contents of entry one'});
system.debug(mapOfLists);
 
 
Map<String,List<String>> persons = new Map<String, List<String>>{
 
'names' => new List<String>{'Tim', 'Rich'},
 
'hairColor' => new List<String>{'Brown', 'Brown'}
 
};

system.debug(persons);
 
// challenge: loop through names and hair colors and print them
     
// Integer longi = 69+i + '°N';
// Integer lati = 11+i + '°W';
// Integer loot = 58+i + '% chance of loot';
 
// Challenge - Where's the fking Map
//  [ Map1, Map2, Map3 ]
// this is the structure were going for
// Have 3 treasure maps that give information like longitude, latitude, probability of loot
// Hold those 3 treasure maps in a list called treasureMaps
// Loop through the maps and if you find one with a probability >60%, print the long and lat and say something a pirate would say

//list containting each treasuremap
List<Map<String, Object>> treasureMaps = new List<Map<String, Object>>();
//map keys
String NAME_KEY = 'Map Name';
String LONGI_KEY = 'Longitude';
String LATI_KEY = 'Latitude';
String CHANCE_OF_LOOT_KEY = 'Chance of Loot';
//creates map
for (Integer i = 0; i <= 2; i++){
    String name = 'treasuremap #'+i;
    Integer longi = 69+i ;
    Integer lati = 11+i ;
    Integer loot = 59+i ;
Map<String, Object> treasureMap = new Map<String, Object>{
    
    LONGI_KEY => longi,
    LATI_KEY => lati,
    CHANCE_OF_LOOT_KEY => loot,
    NAME_KEY => name
};
system.debug(name);
treasureMaps.add(treasureMap);
    if (treasureMaps.size() < 2) {
        System.debug('The fucking map in question: ' + treasureMaps);   
    }
    else {
     System.debug('The fucking maps in question: ' + treasureMaps);   
     }  
}
for (Map<String,Object> treasuremap : treasureMaps) {
    if (treasuremap.get('Map Name') == 'treasuremap #2') {
        System.debug('This map is #2');
    }
    System.debug(treasuremap.get('Chance of Loot') );
    System.debug(treasureMap);
    if (Integer.valueOf(treasuremap.get('Chance of Loot')) > 60) {
        System.debug('Theres loot in this MF');
    }
    // if (lootstring > 60) {
    //     System.debug(treasuremap.get('Map Name' + ' has loot'));  
    // }   
    // else {
    //     System.debug(treasuremap.get('Map Name' + ' has not loot'));
    // }
}
// Map<String, Object> treasureMap2 = new Map<String, Object>{
    // if (treasureMaps.size() < 2) {
    //     System.debug('The fucking map in question: ' + treasureMaps);   
    // }
    // else {
    // System.debug('The fucking maps in question: ' + treasureMaps);   
    // }    
//     LONGI_KEY => '78.5°S',
//     LATI_KEY => '151°W',
//     CHANCE_OF_LOOT_KEY => 24,
//     NAME_KEY => 'Fungus Island'
// };
// system.debug(treasureMap2);
// treasureMaps.add(treasureMap2);
// System.debug(treasureMaps);
// Map<String, Object> treasureMap3 = new Map<String, Object>{
    
//     LONGI_KEY => '24.1°N',
//     LATI_KEY => '120°E',
//     CHANCE_OF_LOOT_KEY => 85,
//     NAME_KEY => 'Barren bay'
// };
// system.debug(treasureMap3);
// treasureMaps.add(treasureMap3);
// System.debug(treasureMaps);

for (Object maps : treasureMaps) {
    
        system.debug(maps.get);

}
