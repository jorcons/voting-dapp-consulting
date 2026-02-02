// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Test.sol";
import "../src/Voting.sol";

contract VotingTest is Test {
    Voting public voting;
    string[] public options;

    function setUp() public {
        options.push("Option 1");
        options.push("Option 2");
        // Contract Options
        voting = new Voting(options); 
    }

    function test_InitialProposals() public view {
        Voting.Proposal[] memory proposals = voting.getProposals();
        assertEq(proposals.length, 2);
        assertEq(proposals[0].name, "Option 1");
    }
}