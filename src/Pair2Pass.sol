=// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;


import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract Pair2PassSBT is ERC721, Ownable {

    // Errors
    error Pair2PassSBT__BadgeNameNotSet();
    error Pair2PassSBT__InvalidBadgeName(string badgeName);



    // Events
    event Pair2PassSBTMinted (address owner, uint256 tokenId);



    uint256 private s_tokenCounter;
    mapping(string => string) badgeUris;
    mapping(uint256 => string) s_tokenIdToUri;
    mapping(address => uint256[]) private userTokens;
    mapping(address => uint256[]) private badgeTokens;
    mapping(address => uint256) private profileTokens;

            
    constructor(address initialOwner)ERC721("Pair2PassSBT", "P2PSBT")Ownable(initialOwner) {
            s_tokenCounter = 1;
    }
    

    function mintProfileNft(string memory badgeName) external {

        if (bytes(badgeUris[badgeName]).length == 0){
            revert Pair2PassSBT__BadgeNameNotSet();
        }
        if (keccak256(bytes(badgeUris[badgeName])) == keccak256(bytes(""))){
            revert Pair2PassSBT__InvalidBadgeName(badgeName);    
        }

        _safeMint(msg.sender, s_tokenCounter);
        s_tokenIdToUri[s_tokenCounter]= badgeUris[badgeName];
        userTokens[address(msg.sender)].push(s_tokenCounter);
        profileTokens[address(msg.sender)] =  s_tokenCounter;
        emit Pair2PassSBTMinted(msg.sender, s_tokenCounter); 
        s_tokenCounter++;
    
    }

      function mintBadgeNft(string memory badgeName) external {

        if (bytes(badgeUris[badgeName]).length == 0){
            revert Pair2PassSBT__BadgeNameNotSet();
        }
        if (keccak256(bytes(badgeUris[badgeName])) == keccak256(bytes(""))){
            revert Pair2PassSBT__InvalidBadgeName(badgeName);    
        }

        _safeMint(msg.sender, s_tokenCounter);
        s_tokenIdToUri[s_tokenCounter]= badgeUris[badgeName];
        userTokens[address(msg.sender)].push(s_tokenCounter);
        badgeTokens[address(msg.sender)].push(s_tokenCounter);
        emit Pair2PassSBTMinted(msg.sender, s_tokenCounter); 
        s_tokenCounter++;
    
    }


    function transferFrom(address, address, uint256) public pure override {
        revert("Pair2PassSBT: transfer disabled");
    }


    // Allow burn if needed
    function burn(uint256 tokenId) external {
        require(ownerOf(tokenId) == msg.sender || msg.sender == owner(), "Not authorized");
        _burn(tokenId);
    }

    function setBadgeUri(string memory badgeName, string memory uri) external onlyOwner {
        badgeUris[badgeName] = uri;
    }

    function _baseURI() internal pure override returns(string memory){
        return "https://ipfs.io/ipfs/";
    }


    function getUserTokens(address user) external view returns(uint256[] memory){
        return userTokens[user];
    }

    function getBadgeTokens(address user) external view returns(uint256[] memory){
        return badgeTokens[user];
    }

    function getUserProfileBadge(address user) external view returns (uint256 tokenId){
        return  profileTokens[user];
    }

    function tokenURI(uint256 tokenId) public view virtual override returns (string memory) {
        _requireOwned(tokenId);

        string memory baseURI = _baseURI();
        return bytes(baseURI).length > 0 ? string.concat(baseURI, s_tokenIdToUri[tokenId]) : "";
    }

   

}