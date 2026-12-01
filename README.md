# PatchTST_Crossformer_Fusion 

### This is an unofficial, modified implementation of PatchTST: [A Time Series is Worth 64 Words: Long-term Forecasting with Transformers](https://arxiv.org/abs/2211.14730). 




## Getting Started

We seperate our codes for supervised learning and self-supervised learning into 2 folders: ```PatchTST_supervised``` and ```PatchTST_self_supervised```. Please choose the one that you want to work with.

### Supervised Learning

1. Install requirements. ```pip install -r requirements.txt```

2. Download data. You can download all the datasets from [Autoformer](https://drive.google.com/drive/folders/1ZOYpTUa82_jCcxIdTmyr0LXQfvaM9vIy). Create a seperate folder ```./dataset``` and put all the csv files in the directory.

3. Training. All the scripts are in the directory ```./scripts/PatchTST```. The default model is PatchTST/42. For example, if you want to get the multivariate forecasting results for weather dataset, just run the following command, and you can open ```./result.txt``` to see the results once the training is done:
```
sh ./scripts/PatchTST/weather.sh
```

You can adjust the hyperparameters based on your needs (e.g. different patch length, different look-back windows and prediction lengths.). We also provide codes for the baseline models.
```

## Acknowledgement

https://github.com/Thinklab-SJTU/Crossformer/tree/master

https://github.com/yuqinie98/PatchTST

https://data.nlr.gov/submissions/312
```

## Audit

I performed an audit on the data aggregated by Claude as I was asked, it is stored in the audit folder and contains the first 100 lines from the inference data from the final output and both the source files. There is also an xlsx file with the output data next to three columns from the input files and 3 columns comparing them to the output, all 3 columns show a difference of 0 for every element, even for very large and very small numbers.
