// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract BaseConstractions {

    event LogMessage(string msg);
    event LogUint(uint val);

    constructor()  {
        
        uint8 age = 20;

        //if 
        if(age>=18){
            emit LogMessage("Your age > 18. You are eligible for voting.");
        }

        if(age<18){
        //2
        }
        else if (age==18){
                //2
        }
        else{
            //3
        }
        //Тернарний оператор: умова ? якщо_правда : якшо_неправда
        string memory status = (age >= 18) ? "Adult" : "Minor";
        age >= 18 ? "Adult" :  "Minor";
        //if-else-if + enum
        Color color = Color.Red;
        if (color == Color.Red){
            //1
        }
        else if (color == Color.Green){
            //2
        }
        else if (color == Color.Blue){
            //3
        }
        // ЦИКЛИ
        //while
        uint w = 0;
        while(w < 10){
            w++;
        }
        emit LogUint(w);

        //do-while
        uint d = 0;
        do{
            d++;
        }while(d < 10);
        emit LogUint(d);

        //for
        for(uint i = 0; i < 10; i++){
            emit LogUint(i);
        }

        // for
        for(;;){

        }
        //  break, continue
        for(uint i = 0; i < 10; i++){
            if(i == 5){
                break;
            }
            if(i % 2 == 0){
                continue;
            }
            emit LogUint(i);
        }
        //  break, continue , while
        uint i;
        while (true) {
            if (i == 5) {
                break;
            }
            if (i % 2 == 0) {
                continue;
            }
            emit LogUint(i);
        }

        //unchecked
        for (uint i = 0; i < 10; i++) {
            unchecked {
                i++;
                i = i + 1;
                i += 1;
            }
        }

        //for + array
        uint[] memory arr = new uint[](10);
        for(uint i = 0; i < arr.length; i++){
            arr[i] = i;
        }

        //Оптимізований варіант перебирання масиву
        uint8[10] memory arr2;
        uint len = arr2.length;
        for(uint i = 0; i < len;){
            arr2[i] = uint8(i);
        }

    }
    enum Color{
        Red,
        Green,
        Blue
    }
}