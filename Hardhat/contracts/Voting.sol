// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    // --- State Variables ---
    struct Candidate {
        string name;
        uint256 voteCount;
    }

    Candidate[] public candidates;
    address owner;
    mapping(address => bool) public hasVoted;
    uint256 public votingEnd;
    bool public electionStarted;

    // --- Events ---
    event CandidateAdded(string name);
    event Voted(address indexed voter, uint256 candidateIndex);
    event ElectionStarted(uint256 endTime);

    // --- Modifiers ---
    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    modifier activeElection() {
        require(electionStarted, "Election not active");
        require(block.timestamp < votingEnd, "Election ended");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // --- Functions ---

    // 1. Add a candidate (Only before election starts)
    function addCandidate(string memory _name) public onlyOwner {
        require(!electionStarted, "Election already started");
        candidates.push(Candidate({
            name: _name,
            voteCount: 0
        }));
        emit CandidateAdded(_name);
    }

    // 2. Start the election (Sets the timer)
    function startElection(uint256 _durationInMinutes) public onlyOwner {
        require(!electionStarted, "Election already started");
        require(candidates.length > 0, "No candidates to vote for");
        
        electionStarted = true;
        votingEnd = block.timestamp + (_durationInMinutes * 1 minutes);
        emit ElectionStarted(votingEnd);
    }

    // 3. Cast a vote
    function vote(uint256 _candidateIndex) public activeElection {
        require(!hasVoted[msg.sender], "You already voted");
        require(_candidateIndex < candidates.length, "Invalid candidate");

        candidates[_candidateIndex].voteCount++;
        hasVoted[msg.sender] = true;

        emit Voted(msg.sender, _candidateIndex);
    }

    // 4. View function to get all candidates
    function getAllCandidates() public view returns (Candidate[] memory) {
        return candidates;
    }

    // 5. Check remaining time
    function getRemainingTime() public view returns (uint256) {
        if (block.timestamp >= votingEnd) return 0;
        return votingEnd - block.timestamp;
    }
}