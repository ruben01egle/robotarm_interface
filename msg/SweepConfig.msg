# A sweep config of the motion runner, installed on the firmware PC.

string name             # file stem, used in RunSweeps.config
string description
string file             # path on the firmware PC
string[] sweeps         # sweep names, in run order
string[] axes           # axis per sweep
float64[] durations     # s, estimated per sweep including the approach move
string error            # not empty: the config is invalid and can't run
