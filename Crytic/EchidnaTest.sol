//SPDX-License-Identifier: UNLICENSED

pragma solidity ^0.8.17;

import "./Setup.sol";

contract EchidnaTest is Setup{
    function testProvideLiquidity(uint256 amount0, uint256 amount1) public {
        amount0 = _between(amount0, 1e3, 1e24);
        amount1 = _between(amount1, 1e3, 1e24);
        if(!completed){
            _mintTokens(amount0, amount1);
        }

        //Pre Conditions:
        uint256 lpTokensBefore = pair.balanceOf(address(user));
        (uint256 reserve0Before, uint256 reserve1Before, ) = pair.getReserves();
        uint256 kBefore = reserve0Before * reserve1Before;

        bytes memory data = abi.encodeWithSelector("transfer(address,uint256)", address(pair), amount0);
        (bool success0, ) = user.proxy(address(token0), data);
        require(success0, "Token0 transferFrom failed");

        data = abi.encodeWithSelector("transfer(address,uint256)", address(pair), amount1);
        (bool success1, ) = user.proxy(address(token1), data);
        require(success1, "Token1 transferFrom failed");

        data = abi.encodeWithSignature("mint(address)", address(user));
        (bool success2, ) = user.proxy(address(pair), data);
        if(success2){
            //Post Conditions:
            uint256 lpTokensAfter = pair.balanceOf(address(user));
            (uint256 reserve0After, uint256 reserve1After, ) = pair.getReserves();
            uint256 kAfter = reserve0After * reserve1After;

            //LP tokens should be minted to user
            assert(lpTokensAfter > lpTokensBefore);
            //Reserves should increase
            assert(reserve0After > reserve0Before);
            assert(reserve1After > reserve1Before);
            //Invariant should hold
            assert(kAfter >= kBefore);
        }

    }

}