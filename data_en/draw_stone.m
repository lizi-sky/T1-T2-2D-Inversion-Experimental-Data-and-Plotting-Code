clc
clear
close all

sn_data = load('./experimental_data/pressurized_oil_saturated_shale/raw_signal/accfid_2450_x2.mat');
result_data = load("./experimental_data/pressurized_oil_saturated_shale/CRGVT/accfid_2450_x2_syg.mat");
dle_data = load("./experimental_data/pressurized_oil_saturated_shale/DLEMLR/accfid_2450_x2_syox.mat");
up_data = load("./experimental_data/pressurized_oil_saturated_shale/MUPEN2D/accfid_yeyan5_upen_dan.mat");

sn_data_2 = load('./experimental_data/pressurized_oil_saturated_shale/raw_signal/yeyan5_sum_8z_0716.mat');
result_data_2 = load("./experimental_data/pressurized_oil_saturated_shale/CRGVT/yeyan5_sum_8z_0716_syg.mat");
dle_data2 = load("./experimental_data/pressurized_oil_saturated_shale/DLEMLR/yeyan5_sum_8z_0716_syox.mat");
up_data_2 = load("./experimental_data/pressurized_oil_saturated_shale/MUPEN2D/accfid_yeyan5_upen_sum8.mat");

sn_data_3 = load('./experimental_data/pressurized_oil_saturated_shale/raw_signal/yeyan5_sum_25_38_0721.mat');
result_data_3 = load("./experimental_data/pressurized_oil_saturated_shale/CRGVT/yeyan5_sum_25_38_0721_syg.mat");
dle_data3 = load("./experimental_data/pressurized_oil_saturated_shale/DLEMLR/yeyan5_sum_25_38_0721_syox.mat");
up_data_3 = load("./experimental_data/pressurized_oil_saturated_shale/MUPEN2D/accfid_yeyan5_upen_sum25.mat");


plot_stone_spectrum(sn_data, result_data, dle_data, up_data);
plot_stone_spectrum(sn_data_2, result_data_2, dle_data2, up_data_2);
plot_stone_spectrum(sn_data_3, result_data_3, dle_data3, up_data_3);
