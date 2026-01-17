#ifndef SUMS_H
# define SUMS_H

#include	<omp.h>
#include	<strings.h>
#include 	<stdlib.h>
#include	<stddef.h>
#include	"conf_thrd_pool.h"

#define CACHE_SIZE 64

struct partial_t {
	unsigned v;
	char __padding[CACHE_SIZE - sizeof(unsigned)];
};

unsigned sum_seq(const unsigned *V, size_t n);

unsigned sum_autoreduce(const unsigned *V, size_t n);

unsigned sum_rr_fs(const unsigned *V, size_t n);

unsigned sum_rr_fs_partial_t(const unsigned *V, size_t n);

#endif /* !SUMS_H */
