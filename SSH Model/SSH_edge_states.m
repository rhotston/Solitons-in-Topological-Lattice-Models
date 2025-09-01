



n=10;



v=1;
w=2;
H_0=zeros(n);
H_0(1,2)=-v;
H_0(2,1)=-v;
H_0(2,3)=-w;
for i=2:n-1
    H_0(2*i-1,2*i-2)=-w;
    H_0(2*i-1,2*i)=-v;
    H_0(2*i,2*i-1)=-v;
    H_0(2*i,2*i+1)=-w;
end
H_0(2*n,2*n-1)=-v;
H_0(2*n-1,2*n)=-v;
H_0(2*n-1,2*n-2)=-w;
H=H_0;


[V,E]=eig(H);
eigenvalues = diag(E);                
[~, sorted_indices] = sort(abs(eigenvalues));  


idx1 = sorted_indices(1);
idx2 = sorted_indices(2);
idx3=sorted_indices(3);

psi1 = V(:, idx1);
psi2 = V(:, idx2);
psi_left  = (psi1 + psi2) / sqrt(2);
psi_right = (psi1 - psi2) / sqrt(2);

rho_left  = abs(psi_left).^2;
rho_right = abs(psi_right).^2;



figure
hold on
stem(1:length(rho_left), rho_left, 'filled', 'Color',"b",'MarkerSize',12);
stem(1:length(rho_right), rho_right, 'filled', 'Color',"r",'MarkerSize',12);
hold off
xlabel('Lattice Site','FontSize',15)
ylabel('$|\psi_n|^2$', 'Interpreter','latex', 'FontSize',15)
title('Edge States in the SSH model', 'FontSize',15)
