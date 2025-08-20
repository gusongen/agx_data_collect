time_stamp=$(date +%Y%m%d%H%M%S)
# ${time_stamp}
echo "wait for 10s ..."
sleep 10

N_collect=${1:-1}  #default 1

task_name=${2:-cup_on_plate}

for i in $(seq 1 $N_collect)
do
# TODO filter failed episode by push button
# TODO wait for scene reset, push button to start
    echo "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@开始 ${task_name} 第 ${i} 次数据收集@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@"
    python collect_data.py --dataset_dir ~/gse/data  --task_name $task_name --max_timesteps 500 --episode_idx $i --use_auto_stop
    python -c "input('wait for scene reset, push enter to start...')"
    sleep 10 # wait for scene reset
done
