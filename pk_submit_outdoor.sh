#!/bin/bash 



#SBATCH --job-name=out_EvLight_L40           # 作业名
#SBATCH --comment="evlight 1st try "    # 作业描述

#SBATCH --partition=L40   # 使用哪个分区
#SBATCH --gres=gpu:l40:1     # 使用哪个分区

#SBATCH --output=outdoor_%j.out       # 输出文件
#SBATCH --error=outdoor_%j.err        # 错误输出文件

#SBATCH --time=2-00:00:00        # 时间限制5分钟
#SBATCH --nodes=1                # 申请1个节点
#SBATCH --ntasks=1               # 申请2个任务(进程)
#SBATCH --cpus-per-task=4        # 每个任务用1个cpu
#SBATCH --mem=32G                # 每个cpu用10G内存

echo 'pls work '              # 开始你的表演，编写或调用你自己的代码。

set -e #stop script if error

source ~/miniconda3/etc/profile.d/conda.sh
conda activate evlight

cd /share/home/u23034/pkazlova/EvLight

# videocard info to log
python -c "import torch; print('CUDA:', torch.cuda.is_available()); print('Device:', torch.cuda.get_device_name(0))"


# Добавляем путь к проекту в систему
export PYTHONPATH=$PYTHONPATH:/share/home/u23034/pkazlova/EvLight
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True
# Отключаем избыточный бенчмаркинг свёрток, который жрет память
export CUBLAS_WORKSPACE_CONFIG=:4096:8

python egllie/main.py --yaml_file options/train/sde_out_vid.yaml --log_dir="./logs/outdoor_sde_run"