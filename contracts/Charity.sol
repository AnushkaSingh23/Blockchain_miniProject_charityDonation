// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Charity {

    address public owner;

    constructor() {
        owner = msg.sender;
    }

    enum Status { Pending, Completed }

    struct NGO {
        address ngoAddress;
        bool verified;
    }

    struct Donation {
        uint id;
        address donor;
        address ngo;
        uint amount;
        Status status;
    }

    uint public donationCount;

    mapping(address => NGO) public ngos;
    mapping(uint => Donation) public donations;

    event NGOVerified(address ngo);
    event DonationMade(uint id, address donor, address ngo, uint amount);
    event DonationCompleted(uint id);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier onlyVerified(address _ngo) {
        require(ngos[_ngo].verified, "NGO not verified");
        _;
    }

    function verifyNGO(address _ngo) public onlyOwner {
        ngos[_ngo] = NGO(_ngo, true);
        emit NGOVerified(_ngo);
    }

    function donate(address _ngo) public payable onlyVerified(_ngo) {
        require(msg.value > 0, "Send ETH");

        donationCount++;

        donations[donationCount] = Donation(
            donationCount,
            msg.sender,
            _ngo,
            msg.value,
            Status.Completed
        );

        payable(_ngo).transfer(msg.value);

        emit DonationMade(donationCount, msg.sender, _ngo, msg.value);
        emit DonationCompleted(donationCount);
    }

    function getDonation(uint _id) public view returns (Donation memory) {
        return donations[_id];
    }
}