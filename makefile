CC=g++
HS=http_server
PS=Parse
.PHONY:all
all:$(PS) $(HS)
$(PS):Parse.cc
	$(CC) -o $@ $^ -std=c++14  -lboost_system -lboost_filesystem

$(HS):http_server.cc
	$(CC) -o $@ $^ -std=c++14 -lboost_system -lboost_filesystem -lpthread -ljsoncpp -licuuc -licui18n

.PHONY:clean
clean:
	rm $(PS) $(HS)