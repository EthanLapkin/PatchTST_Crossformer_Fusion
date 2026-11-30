#this is a tiny little python script to cut some unnecessary columns added by claude when it was being "helpful"
#added functionality to cut remaining context from dataset for use in PatchTST-supervised
#I just moved this into the dataset folder to make changes
import pandas as pd

# df = pd.read_csv("nlr_data.csv")
# df = df.drop(columns=['split', 'rapl_w_filled', 'sync_offset_ms'])
# df.to_csv("nlr_data_cleaned.csv", index=False)
df = pd.read_csv("nlr_data_cleaned.csv")
df = df.drop(columns=['model', 'task_type', 'node', 'slurm_id'])
df.to_csv("nlr_data_no_context.csv", index=False)