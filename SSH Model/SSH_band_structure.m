clear
clf

parameters;

X=linspace(-pi,pi);
E_1=zeros(length(X),1);
E_2=zeros(length(X),1);
for i=1:length(X)
    x=X(i);
    H=[0,-v-w*exp(-1i*x);-v-w*exp(1i*x),0];
    E=eig(H);
    E_1(i)=E(1);
    E_2(i)=E(2);
end


hold on
plot(X,E_1)
plot(X,E_2)
hold off