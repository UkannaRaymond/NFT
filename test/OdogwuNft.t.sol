// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

import {Test} from "forge-std/Test.sol";
import {DeployOdogwuNft} from "script/DeployOdogwuNft.s.sol";
import {OdogwuNft} from "src/OdogwuNFT.sol";

contract OdogwuNftTest is Test {
    DeployOdogwuNft public deployer;
    OdogwuNft public odogwuNft;
    address public USER = makeAddr("user");
    string public constant ODG1 =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    function setUp() public {
        deployer = new DeployOdogwuNft();
        odogwuNft = deployer.run();
    }

    function testNameIsCorrect() public view {
        string memory expectedName = "Odogwu";
        string memory actualName = odogwuNft.name();

        assert(
            keccak256(abi.encodePacked(expectedName)) ==
                keccak256(abi.encodePacked(actualName))
        );
        // assertEq(odogwuNft.name(), "Odogwu");
    }

    function testSymbolIsCorrect() public view {
        string memory expectedSymbol = "ODG";
        string memory actualSymbol = odogwuNft.symbol();

        assert(
            keccak256(abi.encodePacked(expectedSymbol)) ==
                keccak256(abi.encodePacked(actualSymbol))
        );
        // assertEq(odogwuNft.symbol(), "ODG");
    }

    function testCanMintAndHaveABalance() public {
        vm.prank(USER);
        odogwuNft.mintNFT(ODG1);

        assert(odogwuNft.balanceOf(USER) == 1);
        assert(
            keccak256(abi.encodePacked(ODG1)) ==
                keccak256(abi.encodePacked(odogwuNft.tokenURI(0)))
        );
    }
}
