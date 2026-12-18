all: main

main: src/main.o src/raft.o src/state_machine.o src/election.o src/log_compaction.o
	gcc -o raft-state-machine src/main.o src/raft.o src/state_machine.o src/election.o src/log_compaction.o -lm

src/%.o: src/%.c
	gcc -c -o $@ $< -Iinclude

src/%.o: include/%.h
	gcc -c -o $@ $< -Iinclude

src/%.o: src/%.c include/%.h
	gcc -c -o $@ $< -Iinclude

test-unit: tests/test_raft tests/test_state_machine
	./tests/test_raft && ./tests/test_state_machine

test-integration: tests/test_integration
	./tests/test_integration

clean:
	rm -f raft-state-machine src/*.o tests/*.o

clean-tests:
	rm -f tests/*.o
