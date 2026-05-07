//player stats hp = 20, named = Ass,  defense = 10, attack = 10
//fight to the death
//monster stats 0 defense, 15 attack, 15 hp
// encounter your_attack minus monsters_defense, if it survives, monster attack minus your defense, if player hp = 0 GAMEOVER
//bonus: make the monster values random, give each monster a random name, maybe put in a boss battle after 3 encounters?\
// do {
//     System.debug(count);
//     count++;
// } while (count < 11);
// range
Integer maxValue = 15;
Integer minValue = 1;
//Player Stats
string player_name = 'Joestar';
Integer player_hp = 20;
Integer player_def = 10;
Integer player_atk = 5;
Boolean player_isAlive = true;
//Monster Stats
string monster_name = 'Dio';
Integer numberOfRounds = 0;
// Integer monster_hp = 15;
// Integer monster_def = 0;
//Integer monster_atk = 20;
//Boolean monster_isAlive = true;
//need player hp to be outside loop but monster hp to reset each loop (primitive vs non?)

while (player_isAlive ){
    
    numberOfRounds++;
    //
    
    Integer monster_hp = 5;
    Integer monster_hp =  (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
    Integer monster_def =  (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
    Integer monster_atk = (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
    System.debug('A new enemy appears!');
    system.debug('Monster Hp: ' + monster_hp + ' Monster Def: ' + monster_def + ' Monster Atk: ' + monster_atk);
    system.debug('Player Hp: ' + player_hp + ' Player Def: ' + Player_def + ' Player Atk: ' + player_atk);
    player_hp -= monster_atk;
    System.debug('Monster '+ monster_name + ' attacks ' + player_name);
    System.debug(player_name + ' has taken: ' + monster_atk + ' damage. ' + player_name + ' has ' + player_hp + ' remaining HP.');
    if (player_hp <= 0) {
        player_isAlive = false;
        System.debug(monster_name + ' won the battle.\n');
    } 
    else {
        monster_hp -= player_atk;
        System.debug('Player ' + player_name + ' attacks ' + monster_name );
        System.debug(monster_name + ' has taken: ' + player_atk + ' damage. ' + monster_name + ' has ' + monster_hp + ' remaining HP.');
    }
    if (monster_hp <= 0) {
        System.debug(player_name + ' won the battle.\n');
        
    } 
    // System.debug('Monster Hp: ' + monster_hp);
    // System.debug('Player HP: '+ player_hp);  
    
    
    
    
    
    
}
System.debug(player_name + ' went a total of: ' + numberOfRounds + ' rounds');


Integer maxValue = 15;
Integer minValue = 1;
//Player Stats
string playerName = 'Joestar';
Integer playerHp = 20;
Integer playerDef = 10;
Integer playerAtk = 5;
Boolean playerIsAlive = true;
//Monster Stats
string monsterName = 'Dio';
// Integer monsterDef = 0;
// Integer monsterAtk = 5;
// Integer monsterHp = 15;
Boolean monsterIsAlive = true;
// Integer monsterHp =  (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
// Integer monsterDef =  (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
// Integer monsterAtk = (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));

Integer numberOfTurns = 0;
System.debug('A new enemy appears!');
while (playerIsAlive){
    
    numberOfTurns++;
    Integer monsterDef = 0;
    Integer monsterAtk = 5;
    Integer monsterHp = 15;
    //Integer monsterHp =  (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
    //Integer monsterDef =  (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
    //Integer monsterAtk = (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
    // System.debug('A new enemy appears!');
    system.debug('Monster Hp: ' + monsterHp + ' Monster Def: ' + monsterDef + ' Monster Atk: ' + monsterAtk);
    system.debug('Player Hp: ' + playerHp + ' Player Def: ' + playerDef + ' Player Atk: ' + playerAtk);
    while (monsterIsAlive) {
        monsterHp -= playerAtk;
        System.debug('Player ' + playerName + ' attacks ' + monsterName );
        System.debug(monsterName + ' has taken: ' + playerAtk + ' damage. ' + monsterName + ' has ' + monsterHp + ' remaining HP.');
        if (monsterHp <= 0) {
            System.debug(playerName + ' won the battle.\n');
            monsterIsAlive = false;
        }
        else {
            playerHp -= monsterAtk;
            System.debug('Monster '+ monsterName + ' attacks ' + playerName);
            System.debug(playerName + ' has taken: ' + monsterAtk + ' damage. ' + playerName + ' has ' + playerHp + ' remaining HP.');
        }
    }          
    
    if (playerHp <= 0) {
        playerIsAlive = false;
        System.debug(monsterName + ' won the battle.\n');
    }
    // System.debug('Monster Hp: ' + monsterHp);
    // System.debug('Player HP: '+ playerHp);  
    
    
    
    
    
    
}
System.debug(playerName + ' went a total of: ' + numberOfTurns + ' rounds');
System.debug('Monster Hp: ' + monsterHp);
System.debug('Player HP: '+ playerHp);
