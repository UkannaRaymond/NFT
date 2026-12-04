// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

import {DeployMoodNFT} from "script/DeployMoodNFT.s.sol";
import {Test, console} from "forge-std/Test.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract DeployMoodNftTest is Test {
    DeployMoodNFT public deployer;

    function setUp() public {
        deployer = new DeployMoodNFT();
    }

    function testConvertSvgToURI() public view {
        string
            memory svg = '<svg viewBox="0 0 200 200" width="400"  height="400" xmlns="http://www.w3.org/2000/svg">  <circle cx="100" cy="100" fill="yellow" r="78" stroke="black" stroke-width="3"/>  <g class="eyes">    <circle cx="70" cy="82" r="12"/>    <circle cx="127" cy="82" r="12"/>  </g>  <path d="m136.81 116.53c.69 26.17-64.11 42-81.52-.73" style="fill:none; stroke: black; stroke-width: 3;"/></svg>';

        string memory expectedURI = string(
            abi.encodePacked(
                "data:image/svg+xml;base64,",
                Base64.encode(bytes(svg))
            )
        );

        string memory actualURI = deployer.svgToImageURI(svg);
        assertEq(actualURI, expectedURI);
    }
}
