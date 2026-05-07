//player stats hp = 20, named = Ass,  defense = 10, attack = 10
//fight to the death
//monster stats 0 defense, 15 attack, 15 hp
// encounter your_attack minus monsters_defense, if it survives, monster attack minus your defense, if player hp = 0 GAMEOVER
//bonus: make the monster values random, give each monster a random name, maybe put in a boss battle after 3 encounters?\
//range
Integer maxValue = 15;
Integer minValue = 1;
//Monster Def Random range
Integer mDefMaxValue = 8;
Integer mDefMinValue = 1;
//Monster Atk Random range
Integer mAtkMaxValue = 15;
Integer mAtkMinValue = 10;
//Player Stats
String playerName = 'Hero';
Integer playerHp = 20;
Integer playerDef = 10;
Integer playerAtk = 10;
Boolean playerIsAlive = true;
//List containing monster names
List<String> monsterNames = new List<String>{'Ass Goblin','Turdmancer','Enchanted Fart', 'John', 'Poo Lord'};
// Range for myRandomIndex
Integer indexMaxValue = 4;
Integer indexMinValue = 0;
// Counts the number of while loops for battles
Integer numberOfRounds = 0;
    while (playerisAlive) {
        numberOfRounds++;
        Integer monsterDef = (Integer) Math.abs(Math.floor((Math.random() * (mDefMaxValue - mDefMinValue + 1) + mDefMinValue)));
        Integer monsterAtk = (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
        Integer monsterHp = (Integer) Math.abs(Math.floor((Math.random() * (maxValue - minValue + 1) + minValue)));
        Integer myRandomIndex = (Integer) Math.abs(Math.floor((Math.random() * (indexMaxValue - indexMinValue + 1) + indexMinValue)));
        String monsterName = monsterNames.get(myRandomIndex);
        Boolean battle = true;
        Boolean playerTurn = true;
        Boolean monsterTurn = false;
        Integer playerDamageDone = playerAtk - monsterDef;
        Integer monsterDamageDone = monsterAtk - playerDef;
        System.debug('A new enemy appears!' + ' It\'s a wild ' + monsterName + '!');
        system.debug(monsterName+ ' Hp: ' + monsterHp + ' Def: ' + monsterDef + ' Atk: ' + monsterAtk);
        system.debug(playerName+ ' Hp: '+ playerHp + ' Def: ' + playerDef + ' Atk: ' + playerAtk);
            while (battle) {
            
                    if (playerTurn && monsterHp > 0 ) {
                        System.debug('Player ' + playerName + '\'s Turn');
                        monsterHp = monsterHp - (playerAtk - monsterDef);     
                        System.debug(playerName + ' attacks ' + monsterName + ' for ' + playerDamageDone + ' damage. ' + monsterName + ' has ' + monsterHp + ' HP remaining.');
                        
                        if (monsterHp <= 0 ) {
                            System.debug(monsterName + ' has been defeated.');
                            System.debug(playerName + ' won the battle.\n');
                        battle = false;               
                        }
                        else {
                        playerTurn = false;
                        monsterTurn = true;
                        }

                    }
                    if (monsterTurn && playerHp > 0) {
                        System.debug('Enemy ' + monsterName + '\'s Turn');
                        playerHp -= monsterAtk;
                        //playerHp = playerHp - (monsterAtk - playerDef);
                        System.debug(monsterName + ' attacks ' + playerName + ' for ' + monsterAtk + ' damage. ' + playerName + ' has ' + playerHp + ' HP remaining.');
                        if (playerHp <= 0) {
                            playerIsAlive = false;
                            battle = false;
                            System.debug('GAMEOVER\n');
                        }
                        else {
                            playerTurn = true;
                            monsterTurn = false;
                        }
                    } 
            }
    }
System.debug(playerName + ' died on round: ' + numberOfRounds );

