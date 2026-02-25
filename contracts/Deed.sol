pragma solidity ^0.5.0;

contract Deed {
    address public lawyer;
    address payable public beneficiory;
    uint public earliest; 

    constructor(
        address _lawyer,
        address payable _beneficiory,
        uint fromNow)
        payable
        public {
        lawyer = _lawyer;
        beneficiory = _beneficiory;
        earliest = now + fromNow;
    }
    function withdraw() public {
        require(msg.sender == lawyer, 'lawyer only');
        require(now >= earliest, 'too early');
        beneficiory.transfer(address(this).balance);
    }
}
