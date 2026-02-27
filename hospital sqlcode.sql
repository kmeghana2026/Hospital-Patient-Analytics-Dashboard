-- create database projects;
use projects;
show tables;
rename table hospital_patients_500_records to hospital;
select * from hospital;
desc hospital;
alter table hospital change ï»¿PatientID  ID varchar(20);
select distinct Id from hospital;
set sql_safe_updates=0;

select * from hospital where age="" or age is null;
alter table  hospital modify column age int;
select * from hospital where ID="" or ID is null;
update hospital set age=(
case 
 when ID="PN-4656204" then 34
 when id="PN-8112305" then 44
 else age
 end);
select * from hospital;
select age from hospital;
select distinct gender from hospital;
update hospital set gender="Female" where gender="Other";
update hospital set gender="Male" where gender="Unknown";
select * from hospital where gender="" or gender is null;
update hospital set gender="male" where gender="";
 select * from hospital where diagnosis="" or diagnosis is null;
 update hospital set diagnosis="Influenza" where diagnosis is null or diagnosis="";
 select  distinct diagnosis  from hospital;
 select  gender from hospital;
 select diagnosis from hospital;
 start transaction;
 update hospital set diagnosis=concat(upper(left(diagnosis,1)),lower(substr(diagnosis,2)));
 rollback;
 select * from hospital;
 commit;
 update hospital set admissiondate=date_format(str_to_date(admissiondate,"%d-%m-%Y"),"%Y-%m-%d");
update hospital set dischargedate=date_format(str_to_date(dischargedate,"%d-%m-%Y"),"%Y-%m-%d");
alter table hospital modify admissiondate date;
alter table hospital modify dischargedate date;
select dischargedate from hospital;
select * from hospital where admissiondate<dischargedate;
update hospital set admissiondate=dischargedate,dischargedate=admissiondate where admissiondate>dischargedate ;
rollback;
update hospital set dischargedate=date_add(dischargedate, interval 5 day) where admissiondate=dischargedate;
commit;
select * from hospital where admissiondate<dischargedate;
select * from hospital where hospitalid="" or hospitalid is null;
select hospitalid from hospital;
alter table hospital modify hospitalid varchar(20);
desc hospital;

 
 
 

 



