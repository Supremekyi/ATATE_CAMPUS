// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CertificateRegistry {
    struct Certificate {
        string fullName;
        string lesson;
        uint256 date;
    }

    mapping(address => Certificate) public certificates;

    event CertificateIssued(address indexed user, string fullName, string lesson, uint256 date);

    function issueCertificate(string memory _fullName, string memory _lesson) public {
        certificates[msg.sender] = Certificate(_fullName, _lesson, block.timestamp);
        emit CertificateIssued(msg.sender, _fullName, _lesson, block.timestamp);
    }

    function getCertificate(address user) public view returns (string memory, string memory, uint256) {
        Certificate memory cert = certificates[user];
        return (cert.fullName, cert.lesson, cert.date);
    }
}
