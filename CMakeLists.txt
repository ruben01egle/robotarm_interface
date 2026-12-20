cmake_minimum_required(VERSION 3.8)
project(robotarm_interface)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(builtin_interfaces REQUIRED)
find_package(trajectory_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "srv/RequestAction.srv"
  "msg/SystemStatus.msg"
  "msg/CartesianIncrement.msg"
  "srv/SetFloat64.srv"
  "msg/MotionGoal.msg"
  "msg/MotionStep.msg"
  "msg/MotionProgram.msg"
  "srv/GetGoals.srv"
  "srv/TeachGoal.srv"
  "srv/RemoveGoal.srv"
  "srv/SetGoal.srv"
  "srv/SetProgram.srv"
  "srv/RemoveProgram.srv"
  "action/RunMotion.action"
  "msg/RobotarmMode.msg"
  "msg/ModeState.msg"
  "srv/SetMode.srv"
  "srv/SmoothTrajectory.srv"
  "msg/FileInfo.msg"
  "msg/DataItem.msg"
  "msg/DataToolsStatus.msg"
  "msg/SweepConfig.msg"
  "srv/StartRecording.srv"
  "srv/StopRecording.srv"
  "srv/MarkRecording.srv"
  "srv/ReadFileChunk.srv"
  "srv/ListSweepConfigs.srv"
  "action/RunSweeps.action"
  DEPENDENCIES builtin_interfaces std_msgs geometry_msgs trajectory_msgs
)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  set(ament_cmake_copyright_FOUND TRUE)
  set(ament_cmake_cpplint_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()
endif()

ament_export_dependencies(rosidl_default_runtime)
ament_export_dependencies(rosidl_default_generators)

ament_package()