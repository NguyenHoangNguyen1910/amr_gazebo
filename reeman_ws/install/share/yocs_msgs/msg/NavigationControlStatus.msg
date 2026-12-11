# Control the way point/trajectory navigation
int8 status

int8 ERROR     = -1
int8 IDLING    = 0
int8 RUNNING   = 1
int8 PAUSED    = 2
int8 COMPLETED = 3
int8 CANCELLED = 4
int8 RESUME	   = 5
int8 START	   = 6

int8 ERROR_DOCKING   = -1
int8 ERROR_STOPBTN   = -2
int8 ERROR_ADAPTER   = -3
int8 ERROR_NOFIND    = -4 
int8 ERROR_AGVING    = -5

# -6~-9 used
int8 ERROR_COMMANDING    = -10

# Human-readable status description
string status_desc