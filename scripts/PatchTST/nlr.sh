#NEW CODE
ls /content/
cd PatchTST_Crossformer_Fusion
if [ ! -d "./logs" ]; then
    mkdir ./logs
fi

if [ ! -d "./logs/LongForecasting" ]; then
    mkdir ./logs/LongForecasting
fi
seq_len=336
model_name=PatchTST

# root_path_name=./dataset/
# data_path_name=nlr_data_cleaned.csv
#changed this to work with google colab
root_path_name=/content/
data_path_name=nlr_data_cleaned.csv
model_id_name=NLR
data_name=NLR

random_seed=2021
for pred_len in 192 336 720
do
    python -u run_longExp.py \
      --random_seed $random_seed \
      --is_training 1 \
      --root_path $root_path_name \
      --data_path $data_path_name \
      --model_id $model_id_name_$seq_len'_'$pred_len \
      --model $model_name \
      --data $data_name \
      --features M \
      --seq_len $seq_len \
      --pred_len $pred_len \
      --embed timeF \
      --target cpu1_core_W \
      --enc_in 7 \
      --e_layers 2 \
      --n_heads 2 \
      --d_model 16 \
      --d_ff 128 \
      --dropout 0.3\
      --fc_dropout 0.3\
      --head_dropout 0\
      --patch_len 16\
      --stride 8\
      --des 'Exp' \
      --train_epochs 5\
      --itr 1 --batch_size 128 --learning_rate 0.0001 >logs/LongForecasting/$model_name'_'$model_id_name'_'$seq_len'_'$pred_len.log
      cp /content/PatchTST_Crossformer_Fusion/logs/LongForecasting/$model_name'_'$model_id_name'_'$seq_len'_'$pred_len.log /content/drive/MyDrive/logs/
done