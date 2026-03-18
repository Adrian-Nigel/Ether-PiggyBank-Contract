// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

contract etherPiggyBank{
    address public bankManager;
    address[] members;
    mapping (address=>bool)public registeredmembers;
    mapping (address=>uint256) balance;

    constructor(){
        bankManager=msg.sender;
        balance[msg.sender]=0;
        members.push(msg.sender);
    }

    modifier onlyBankManager(){
        require  (bankManager == msg.sender,"You are not the bank manager");
    _;
    }

    modifier onlyRegisteredMembers(){
        require(registeredmembers[msg.sender],"You are not a member.");
        _;
    }

    function addMembers(address _member) public onlyBankManager{
        require(_member != address(0),"Invalid address.");
        require(_member != msg.sender,"Bank manager is already a member.");
        require(!registeredmembers[_member],"Member is already registered.");
        registeredmembers[_member] = true;
        members.push(_member);
    }

    function getMembers() public view returns (address[] memory){
        return members;
    }

    function depositAmount(uint256 _amount) public onlyRegisteredMembers{
        require(_amount>0,"Invalid amount");
        balance[msg.sender]+=_amount;
        // balance[msg.sender] = balance[msg.sender]+_amount;
        
    }


    function depositEther() public payable onlyRegisteredMembers{
        require(msg.value>0,"Invalid amount");
        balance[msg.sender]==msg.value;
    }

    function getbalance(address _member) public view returns(uint256){
        require(_member != address(0),"Invalid address.");
        return balance[msg.sender];
    }

    function withdraw(uint256 _amount) public onlyRegisteredMembers{
        require(_amount>0,"Invalid amount");
        require(balance[msg.sender]>=_amount,"Insufficient funds.");
        balance[msg.sender]-=_amount;
}



}