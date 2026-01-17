SHELL = /bin/sh

# Disable old-fashioned suffix rules.
.SUFFIXES :

# Turn on -fopenmp option by default.
OPENMP := on

CC           = cc
CXX          = c++
ifneq (,$(filter on yes 1 true,$(OPENMP)))
  CXXFLAGS   = -fopenmp
  CFLAGS     = -fopenmp
else
  CXXFLAGS   =
  CFLAGS     =
endif
ALL_CXXFLAGS = $(CXXFLAGS) -Wall -Wextra -g3 -O3
ALL_CFLAGS   = $(CFLAGS) -Wall -Wextra -g3 -O3
RMFLAGS      = -f

%.o : %.c
	$(CC) -c $(CPPFLAGS) $(ALL_CFLAGS) $<

%.o : %.cc
	$(CXX) -c $(CPPFLAGS) $(ALL_CXXFLAGS) $<

executable := conduct_experiment

.PHONY : all
all: $(executable) 

$(executable) : conduct_experiment.o sums.o conf_thrd_pool.o pthreads_sum_fs.o
	$(CXX) $(ALL_CXXFLAGS) -o $@ $^

sums.c : sums.h
conf_thrd_pool.cc : conf_thrd_pool.h

.PHONY : clean
clean :
	@echo "Cleaning..." 
	rm $(RMFLAGS) ./*.o $(executable) 
	@echo "Done."
