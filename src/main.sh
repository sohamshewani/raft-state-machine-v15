#!/bin/bash

# Build the project
cmake . && make

# Run the project
./raft_state_machine
