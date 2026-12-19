// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

library ValidationLibrary {
   
   function isPositve(uint number) internal pure returns(bool) {
        return number % 2 != 0;
   }

   function isEven(uint even) internal pure returns(bool) {
        return even % 2 == 0;
   }
   function isGreater(uint num1 , uint num2) internal pure returns(bool) {
        if(num1 > num2) {
            return true;
        }else {
            return false;
        }
   } 
}
contract TestValidate {
    function test(uint num) public pure  returns(bool) {
        return ValidationLibrary.isEven(num);
    }
    function test1(uint num1, uint num2) public pure returns(bool) {
        return ValidationLibrary.isGreater(num1, num2);
    }
    function test2 (uint num) public pure returns(bool){
        return ValidationLibrary.isPositve(num);
    }
}