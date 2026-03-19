function [H,C,G] = matrix_dyn(q,dq,m,l,I,g)
    H11 = 1.5*m*l^2+m*l^2*cos(q(2))+1*I;
    H12 = 0.25*l^2*m+0.5*m*l^2*cos(q(2));
    H21 = H12;
    H22 = 0.25*m*l^2 + I;
    H = [H11 H12; H21 H22];
    
    C11 = -sin(q(2))*dq(2)*m*l^2;
    C12 = -0.5*m*l^2*sin(q(2))*dq(2);
    C21 = 0.5*m*l^2*dq(1)*sin(q(2));
    C22 = 0;
    C = [C11 C12; C21 C22];

    G1 = -1.5*m*g*l*sin(q(1))-0.5*m*g*l*sin(q(1)+q(2));
    G2 = -0.5*m*g*l*sin(q(1)+q(2));  
    G = [G1; G2];
end