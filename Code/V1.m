clear all
t=readtable("data.xlsx",'Range','A2:H7');
T=table2array(t);
a=T(:,4);
for i=1:length(a)
    z0(i,i)=a(i);
    y0(i,i)=-1/a(i);
end
z0(4,5)=T(4,7);z0(5,4)=z0(4,5);
zt=z0(4:5,4:5);
zt=inv(zt);
%y0(4:5,4:5)=-zt;
A=[];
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
A(1,:)=[];A(:,5)=[];A(:,4)=[]
y0(1,:)=[];y0(:,1)=[];
YH=(A')*y0*A