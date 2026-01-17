#ifndef CONF_THRD_POOL_H 
#  define CONF_THRD_POOL_H


//  function decoration
#ifdef __cplusplus
extern "C" {
#endif

unsigned get_num_threads ();

unsigned set_num_threads (unsigned);

#ifdef __cplusplus
}
#endif


#endif  /*  !CONF_THRD_POOL_H  */
