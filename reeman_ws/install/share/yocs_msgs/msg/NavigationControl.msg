# control the way point/trajectory navigation
int8 control
int8 mode

float32 x
float32 y
float32 z

int8 STOP  = 0
int8 START = 1
int8 PAUSE = 2
int8 RESUME = 3

int8 POINT = 4
int8 GOAL = 5
int8 PATH = 6
int8 PLAN = 7
int8 LIST = 8

# name of the way point(s) / trajectory to be execute
# leave empty, when stopping or pausing
string goal_name
string set_points