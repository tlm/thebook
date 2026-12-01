{
  description = "Agent harness and personal agent rules";

  outputs =
    { self }:
    {
      # A path, not a function: other flakes install this file as an
      # agent's global instructions.
      lib.agentRules = ./profile/agent-rules.md;
    };
}
