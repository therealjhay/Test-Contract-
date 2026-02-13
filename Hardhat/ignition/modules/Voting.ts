import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const VotingModule = buildModule("VotingModule", (m) => {
  const voting = m.contract("Voting");

  // 1. Add First Candidate (Python)
  m.call(voting, "addCandidate", ["Python"], { 
    id: "AddPython" // Unique ID required here
  });

  // 2. Add Second Candidate (Rust)
  m.call(voting, "addCandidate", ["Rust"], { 
    id: "AddRust" // Different unique ID here
  });

  return { voting };
});

export default VotingModule;