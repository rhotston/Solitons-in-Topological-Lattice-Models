clear
clf
parameters;
n=0.5*N; % number of cells
x0=zeros(N,1);

x0(n-1)=1/sqrt(2); % II+ %
x0(n)=1/sqrt(2);

% x0(n-1)=1/sqrt(2); % II- %
% x0(n)=-1/sqrt(2);

% x0(n-1)=sqrt((1+sqrt(1-(4*v^2)/(U^2)))/2); % I+ %
% x0(n)=-sqrt((1-sqrt(1-(4*v^2)/(U^2)))/2);

% x0(n-1)=-sqrt((1-sqrt(1-(4*v^2)/(U^2)))/2); % I- %
% x0(n)=sqrt((1+sqrt(1-(4*v^2)/(U^2)))/2);



%mu=U+(v^2+w^2)/U; % large |U| % below and above bands % I+/I- %

mu=-v-w-(U^2)/(8*(v+w)); % small negative U % below bands % II+ %

%mu=v+w+(U^2)/(8*(v+w)); % small positive U % above bands % II- %



x=x0;
x_diff=1;
it=0;
while norm(x_diff)>1e-08
it=it+1;
F=zeros(N,1);
F(1)=-v*x(2)+U*x(1)^3-mu*x(1);
F(N)=-v*x(N-1)+U*x(N)^3-mu*x(N);
F(2)=-v*x(1)-w*x(3)+U*x(2)^3-mu*x(2);
F(N-1)=-w*x(N-2)-v*x(N)+U*x(N-1)^3-mu*x(N-1);
for i=2:n-1
    F(2*i)=-v*x(2*i-1)-w*x(2*i+1)+U*x(2*i)^3-mu*x(2*i);
    F(2*i-1)=-w*x(2*i-2)-v*x(2*i)+U*x(2*i-1)^3-mu*x(2*i-1);
end


J=zeros(N); 
for i=1:N
    J(i,i)=3*U*x(i)^2-mu;
end

J(1,2)=-v;
J(2,1)=-v;
J(2,3)=-w;
for i=2:n-1
    J(2*i-1,2*i-2)=-w;
    J(2*i-1,2*i)=-v;
    J(2*i,2*i-1)=-v;
    J(2*i,2*i+1)=-w;
end
J(2*n,2*n-1)=-v;
J(2*n-1,2*n)=-v;
J(2*n-1,2*n-2)=-w;

x_diff=linsolve(J,-F);
x=x_diff+x;
end
X=x./norm(x);
chain=linspace(1,N,N);
hold on
plot(chain,X)
scatter(chain,X,'filled','MarkerFaceColor',"b","MarkerEdgeColor","b")
hold off
