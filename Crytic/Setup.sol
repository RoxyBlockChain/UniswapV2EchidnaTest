//SPDX-License-Identifier: UNLICENSED

pragma solidity ^0.8.17;

import "./v2-core/contracts/UniswapV2ERC20.sol";
import "./v2-core/contracts/UniswapV2Factory.sol";
import "./v2-core/contracts/UniswapV2Pair.sol";


contract Users{
    function proxy(address target, bytes memory data) public returns (bool success, bytes memory returnData) {
        return target.call(data);
    }
}

contract Setup {
    UniswapV2Factory public factory;
    UniswapV2Pair public pair;
    UniswapV2ERC20 public token0;
    UniswapV2ERC20 public token1;
    Users public user;
    bool completed;
    

    constructor() {
        token0 = new UniswapV2ERC20();
        token1 = new UniswapV2ERC20();
        factory = new UniswapV2Factory(address(this));
        pair = UniswapV2Pair(factory.createPair(address(token0), address(token1)));
        user = new Users();
        
 
    }


    // Helper function to get mint Tokens
    function _mintTokens(uint256 amount0, uint256 amount1) public {
        token0.mint(address(user), amount0);
        token1.mint(address(user), amount1);
        completed = true;
    }

    //Helper Function to Make sure that Value is Between min and max
    function _between(uint256 value, uint256 min, uint256 max) public pure returns (uint256) {
        return (min + (value % (max - min + 1)));
    }
}