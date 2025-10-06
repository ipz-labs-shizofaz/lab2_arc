# Simple Makefile: builds static library libgreet.a and executable bin/app

CXX = g++
AR = ar
CXXFLAGS = -std=c++17 -O2 -I./src
SRCDIR = src
OBJDIR = obj
BINDIR = bin
LIBDIR = lib

SRCS = $(SRCDIR)/greet.cpp $(SRCDIR)/main.cpp
OBJS = $(OBJDIR)/greet.o $(OBJDIR)/main.o
LIB = $(LIBDIR)/libgreet.a
TARGET = $(BINDIR)/app

.PHONY: all clean dirs

all: dirs $(TARGET)

dirs:
	mkdir -p $(OBJDIR) $(BINDIR) $(LIBDIR)

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(LIB): $(OBJDIR)/greet.o
	$(AR) rcs $@ $^

$(TARGET): $(OBJDIR)/main.o $(LIB)
	$(CXX) $(CXXFLAGS) -o $@ $(OBJDIR)/main.o -L$(LIBDIR) -lgreet

clean:
	rm -rf $(OBJDIR) $(BINDIR) $(LIBDIR)