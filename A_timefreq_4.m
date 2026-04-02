clc;clear all;close all
ft_defaults
% http://www.fieldtriptoolbox.org/tutorial/timefrequencyanalysis/

%% 小波变换
% C条件
load('E:\inhibition_data\All\preprocessing_batch\7_clean_CAR_ZC&WZF\C_CAR_eeg.mat')
for subj = 1:length(C_CAR_eeg) 
    EEG = C_CAR_eeg{subj}; 

    data = eeglab2fieldtrip(EEG, 'preprocessing');

    if isfield(data, 'trialinfo')
        data = rmfield(data, 'trialinfo');
    end

    % 配置参数
    cfg = [];
    cfg.method     = 'wavelet'; 
    cfg.keeptrials = 'no';
    cfg.output     = 'pow';	
    cfg.foi        = 1:1:100;
    cfg.width      = linspace(3,7,length(cfg.foi)); 
    cfg.toi        = -1.0:0.002:2.0;
    cfg.pad        = 'nextpow2';

    % 计算时频分析
    TFRwave_C_CAR_94_3s{1, subj} = ft_freqanalysis(cfg, data);
end

save('TFRwave_C_CAR_94_3s.mat', 'TFRwave_C_CAR_94_3s', '-v7.3')



% IC条件
load('E:\inhibition_data\All\preprocessing_batch\7_clean_CAR_ZC&WZF\IC_CAR_eeg.mat')
for subj = 1:length(IC_CAR_eeg)

    EEG = IC_CAR_eeg{subj}; 
    data = eeglab2fieldtrip(EEG, 'preprocessing');

    if isfield(data, 'trialinfo')
        data = rmfield(data, 'trialinfo');
    end

    % 配置参数
    cfg = [];
    cfg.method     = 'wavelet'; 
    cfg.keeptrials = 'no';
    cfg.output     = 'pow';	
    cfg.foi        = 1:0.1:30;
    cfg.width      = linspace(3,7,length(cfg.foi)); 
    cfg.toi        = -1.0:0.002:2.0;
    cfg.pad        = 'nextpow2';

    % 计算时频分析
    TFRwave_IC_CAR_94_3s{1, subj} = ft_freqanalysis(cfg, data);
end

save('TFRwave_IC_CAR_94_3s.mat', 'TFRwave_IC_CAR_94_3s', '-v7.3')

