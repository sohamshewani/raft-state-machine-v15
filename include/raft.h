#ifndef RAFT_H
#define RAFT_H

#include <stdbool.h>
#include <stddef.h>

// Define Raft State
enum RaftState {
    FOLLOWER,
    CANDIDATE,
    LEADER
};

// Raft Node Structure
struct RaftNode {
    int id;
    int term;
    enum RaftState state;
    int votedFor;
    size_t lastLogIndex;
    size_t lastLogTerm;
    // Other fields for log, leader, etc.
};

// Raft API
bool raft_init(struct RaftNode *node, int id);
void raft_election(struct RaftNode *node);
void raft_append_entries(struct RaftNode *node, const char *log);
void raft_request_vote(struct RaftNode *node, const char *log);
void raft_log_compaction(struct RaftNode *node);

#endif // RAFT_H