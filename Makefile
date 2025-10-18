CXX = g++
CXXFLAGS = -std=c++11 -Wall -Wextra -O2

TARGET = max_array_finder
SOURCE = max_array_finder.cpp

$(TARGET): $(SOURCE)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SOURCE)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET) max_result_*.txt

.PHONY: run clean