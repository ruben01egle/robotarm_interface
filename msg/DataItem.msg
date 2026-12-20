# A finished recording or sweep run of the data_tools node: one folder on the firmware PC.

uint8 RECORDING = 0
uint8 SWEEP_RUN = 1

uint8 kind
string id               # folder name <name>_<YYYYmmdd_HHMMSS>, empty = nothing was created
string path             # absolute folder path on the firmware PC, for scp if the transfer fails
bool complete           # false: aborted, the files hold what was recorded until then
string message          # reason if not complete
FileInfo[] files
uint64 samples          # over all csv files of the item
float64 duration        # s, recorded time
uint64 missed           # samples missing in the stamps
