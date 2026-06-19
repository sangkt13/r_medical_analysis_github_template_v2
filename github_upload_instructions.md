variable,label,type,role,coding,valid_values,note
id,Mã số bệnh nhân,categorical,id,,unique,Không dùng làm biến phân tích
group,Nhóm nghiên cứu,categorical,exposure,0=Control;1=Treatment,0;1,Biến phân nhóm chính
age,Tuổi,numeric,covariate,,18-100,Tuổi theo năm
sex,Giới tính,categorical,covariate,0=Nữ;1=Nam,0;1,
bmi,BMI,numeric,covariate,,10-50,kg/m2
baseline_date,Ngày bắt đầu nghiên cứu,date,time,,YYYY-MM-DD,
followup_days,Thời gian theo dõi,numeric,time,,0-3650,Ngày theo dõi
event,Biến cố,categorical,survival_outcome,0=No;1=Yes,0;1,Dùng cho Cox/KM
vas_baseline,VAS trước điều trị,numeric,outcome_pre,,0-10,Điểm đau trước điều trị
vas_4w,VAS sau 4 tuần,numeric,outcome_post,,0-10,Dữ liệu lặp lại
vas_8w,VAS sau 8 tuần,numeric,primary_outcome,,0-10,Outcome chính
lanss,LANSS,numeric,outcome,,0-24,LANSS >=12 gợi ý đau thần kinh
syndrome,Thể bệnh YHCT,categorical,outcome,Can uat hoa;Ty hu thap;Khi tre huyet u,,
response,Đáp ứng điều trị,categorical,binary_outcome,0=No;1=Yes,0;1,Giảm VAS >=2 điểm
biomarker_crp,CRP,numeric,covariate,,0-300,Có thể lệch phải
biomarker_alt,ALT,numeric,covariate,,0-1000,
