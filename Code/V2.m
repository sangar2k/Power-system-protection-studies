clear all
f=60;
%t=readtable("data1.xlsx",'Range','A2:G20');
%T=table2array(t);
a=2*pi*f*1.0e-03*T(:,7);b=2*pi*f*T(:,5)*1.0e-03;
a=[77.3963  108.3548  152.6814  152.6814  232.1888   46.4378  185.7511  309.5851  154.7926  696.5665   85.1359  154.7926  185.7511  116.0944   61.9170   68.9894  155.1695  316.2202   61.9170];
b1=[29.3865   41.1410   46.1437   46.1437   88.1594   17.6319   70.5275  117.5458   58.7729  130.2504   32.3251   58.7729   70.5275   44.0797   44.0797   23.5092   36.3506   47.0183   23.5092];
for i=1:length(a)
    z0(i,i)=a(i);
    y0(i,i)=-1/a(i);
    y1(i,i)=-1/b(i);
end
z0(4,3)=2*pi*f*207*0.001;z0(3,4)=z0(4,3);
zt=z0(3:4,3:4);
zt=inv(zt);
y0(3:4,3:4)=-zt;
A=[];
yx=y0;
k=size(T);
for i=1:k(1)
    if T(i,2)<T(i,3)
  A(i,T(i,2))=1;
   A(i,T(i,3))=-1;
    else
  A(i,T(i,2))=-1;
   A(i,T(i,3))=1;
    end
end
A1=A;
A(:,1)=[];A(:,1)=[];

YH0=(A')*y0*A;
YH1=(A')*y1*A;

%fault current calculation
f=5;
yff0=YH0(f,f);yfl0=YH0(f,:);yfl0(5)=[];yll0=YH0;yll0(f,:)=[];yll0(:,f)=[];ylf0=YH0(:,f);ylf0(f)=[];
If0=(yff0-yfl0*inv(yll0)*ylf0)

yff1=YH1(f,f);yfl1=YH1(f,:);yfl1(5)=[];yll1=YH1;yll1(f,:)=[];yll1(:,f)=[];ylf1=YH1(:,f);ylf1(f)=[];
If1=(yff1-yfl1*inv(yll1)*ylf1)

c=complex(1 * cos(2*pi/3), 1* sin(2*pi/3));
AC = [1,   1,    1;
      1,   c,    c^2;
      1,  c^2,    c];
Iphase=AC*[If0;If1;If1]
