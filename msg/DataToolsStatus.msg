# State of the data_tools node, latched on /data_tools/status, published on change and at 2 Hz while active.

uint8 IDLE = 0
uint8 RECORDING = 1
uint8 RUNNING = 2               # a RunSweeps goal is executing

uint8 state
string item_id                  # active item, empty in IDLE
string segment                  # current segment label
uint64 samples
float64 duration                # s
uint64 missed
bool hw_diagnostics             # the hardware exports the drive's pid_* terms
