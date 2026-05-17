#!/bin/bash
#SBATCH -A MST112145               # 計畫代號 (Account)
#SBATCH -p dev                     # 佇列名稱 (Partition)
#SBATCH -J VARestorer_infer        # 工作名稱 (Job Name)
#SBATCH -N 1                       # 申請的節點數量 (Nodes)
#SBATCH --gres=gpu:1               # 申請的 GPU 數量 (Task Resource)
#SBATCH -t 01:00:00                # 最大執行時間限制 1 小時 (Wall Time)
#SBATCH --mail-type=BEGIN,END,FAIL # 當任務開始、結束、失敗時都寄信通知我
#SBATCH --mail-user=b11901070@ntu.edu.tw # 接收通知的信箱

# --- 以下指令將會在後台的 GPU 計算節點自動執行 ---

# 1. 確保計算節點載入與你編譯時完全一致的環境
ml purge
ml load miniconda3 gcc/12.5.0 cuda/12.4
conda activate varestorer

# 2. 鎖定編譯器路徑與工作路徑
export CC=$(which gcc)
export CXX=$(which g++)
cd /home/b11901070/VARestorer

# 3. 正式發動推論程式
echo "================= [Slurm Job Start] ================="
bash scripts/infer.sh
echo "================= [Slurm Job End] ==================="