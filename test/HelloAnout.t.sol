// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/HelloAnout.sol";

contract HelloAnoutTest is Test {
    HelloAnout hello;
    address alice = address(0xA11CE);

    function setUp() public {
        vm.prank(alice);
        hello = new HelloAnout();
    }

    function test_InitialState() public view {
        assertEq(hello.owner(), alice);
        assertEq(hello.message(), "Hello, Arc! - anout");
        assertEq(hello.greetCount(), 0);
    }

    function test_Greet_UpdatesAndEmits() public {
        vm.expectEmit(true, false, false, true);
        emit HelloAnout.Greeted(alice, "gm Arc", 1);

        vm.prank(alice);
        hello.greet("gm Arc");

        assertEq(hello.message(), "gm Arc");
        assertEq(hello.greetCount(), 1);
    }

    function test_Greet_AnyoneCanCall() public {
        vm.prank(address(0xBEEF));
        hello.greet("hi from bob");
        assertEq(hello.greetCount(), 1);
    }
}
