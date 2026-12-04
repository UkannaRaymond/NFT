// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

import {Test, console} from "forge-std/Test.sol";
import {MoodNft} from "src/MoodNFT.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract MoodNftTest is Test {
    MoodNft moodNft;

    string public happySvgURI;
    string public sadSvgURI;

    address USER = makeAddr("user");

    function setUp() public {
        string memory happySvg = vm.readFile("images/dynamicNft/happy.svg");
        string memory sadSvg = vm.readFile("images/dynamicNft/sad.svg");

        happySvgURI = string(
            abi.encodePacked(
                "data:image/svg+xml;base64,",
                Base64.encode(bytes(happySvg))
            )
        );

        sadSvgURI = string(
            abi.encodePacked(
                "data:image/svg+xml;base64,",
                Base64.encode(bytes(sadSvg))
            )
        );

        moodNft = new MoodNft(sadSvgURI, happySvgURI);
    }

    function testViewTokenURI() public {
        vm.prank(USER);
        moodNft.mintNft();
        console.log(moodNft.tokenURI(0));
    }
}
