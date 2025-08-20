# 1 关闭所有终端。启动一个新终端，启动roscore
```bash
roscore
```

# 2 启动一个新终端、启动遥操作


cobot_magic上电后，启动下面代码即可

## 2.1 打开终端，启动roscore
```bash
roscore
```

## 2.2 检查机械臂网口通讯线


## 2.3 新启动一个终端，启动遥操作程序
```bash
cd ~/cobot_magic/remote_control
sudo ./tools/remote.sh
```
启动后会出现机械臂终端，在masterl与master2窗口下，如下图，按一次`i`键

**注意：** 在 `cobot_magic/remote_control` 路径下启动, 运行时，一定要加 `sudo` 运行该脚本

即可进入遥操作模式

**注：**

2. 如果按多次 `i`，机械臂无法切换到遥操作模式，需要将机械臂归零位，然后关闭4个机械臂启动终端窗口，重启 `sudo ./tools/remote.sh` 脚本，最后在 `master1` 与 `master2` 窗口下输入一次 `i` 进入遥操作
3. 运行时 `./tools/remote.sh`，一定要加 `sudo` 运行该脚本
4. 遥操作模式，操作人员操作主臂，从臂就会随动，注意安全
5. 切记所有人员请远离机械臂工作空间，切勿暴力操作机械臂


# 3 启动一个新终端，启动相机
```bash
# cd /home/agilex/cobot_magic/camera_ws
roslaunch astra_camera multi_camera.launch
```


**注意：** 查看rostopic是否能收到数据，如果没有内容输出请检查相机是否连接正常，或者重启机器解决
```
rostopic echo /camera_f/color/image_raw
```



# 4 采集数据
采集数据前需要保证相机和机械臂都启动成功

## 4.1 启动一个新终端、进入collect_data目录
```bash
cd collect_data
```

## 4.2 激活虚拟环境
```bash
conda activate aloha
```

## 4.3 收集数据
## 注意运行代码时的路径
```bash
python collect_data.py -max_timesteps 500 -dataset_dir ./data -episode_idx 0
```

## 4.3 批量采集
```
# 采集50次数据, 
sh collect_batch.sh 50  <TASK_NAME>  
```
开始会等待10s做准备，手放在机械臂上并摆放置初始状态，等待终端打印
```
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@开始 cup_on_plate 第 1 次数据收集@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
syn fail
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ 开始采集数据
syn fail
Frame data:  2
Frame data:  3
...
```
出现`Frame data:` 后，开始进行任务动作并采集数据

任务完成时，要么等待超过`max_timesteps`数，要么将机械臂摆放置初始状态，机械臂会自动停止数据采集

完成后采集程序不会自动进入下一次采集，出现
```
wait for scene reset, push enter to start...
```

中间的时间可以重新布置场景或者休息

等待场景重置完成后，重新按下键盘`Enter`键，开始下一次采集，还是会等待10s做准备

 

## 4.4 可视化
```bash
python visualize_episodes.py --dataset_dir ./data --task_name aloha_mobile_dummy -episode_idx 0
```
