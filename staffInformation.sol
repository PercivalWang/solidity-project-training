// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract staffInformation{
    struct Info{
        uint256 id;
        string name;
        string department;
        uint256 phone_number;
        string email;
        string home_address;
        uint256 salary;
        uint256 date_of_;
    }

    mapping(address => Info) public staffInfo;

    function setOrUpdateStaffInfo(Info memory _info) public {
    }

    function getStaffInfo(address _address) public view returns(Info memory){
        return staffInfo[_address];
    }

    function getStaffName(address _address) public view returns(string memory){
        return staffInfo[_address].name;
    }

    function getStaffDepartment(address _address) public view returns(string memory){
        return staffInfo[_address].department;
    }

    function getStaffPhoneNumber(address _address) public view returns(uint256){
        return staffInfo[_address].phone_number;
    }

    function createOrUpdateNewInfo(uint256 _id, string memory _name, string memory _department, uint256 _phone_number, string memory _email) private {
          
    }


}