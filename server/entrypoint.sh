#!/bin/bash

#./entrypoint.sh -h etcd,mysql,redis -p 3306,2379,6379 -c '/im/bin/file_server -flagfile=./xx.conf'

# 1. 编写一个端口探测函数，端口连接不上则循环等待
# wait_for etcd 2379
wait_for() {
    while ! nc -z $1 $2
    do
        echo "$1:$2 端口连接失败，休眠等待！";
        sleep 1;
    done
    echo "$1:$2 检测成功！";
}
# 2. 对脚本运行参数进行解析，获取到hosts，ports，command
declare hosts
declare ports
declare command
while getopts "h:p:c:" arg
do
    case $arg in
        h)
            hosts=$OPTARG;;
        p)
            ports=$OPTARG;;
        c)
            command=$OPTARG;;
    esac
done
# 3. 通过执行脚本进行端口检测
# ${hosts//,/ } 针对hosts中的内容，以空格替换字符串中的,  shell中数组--一种以空格间隔的字符串
# 将hosts和ports转换为数组
IFS=',' read -ra host_array <<< "$hosts"
IFS=',' read -ra port_array <<< "$ports"

# 检测每个host:port组合
for i in "${!host_array[@]}"
do
    wait_for "${host_array[$i]}" "${port_array[$i]}"
done
# 4. 执行command
#  eval 对一个字符串进行二次检测，将其当作命令进行执行
eval $command