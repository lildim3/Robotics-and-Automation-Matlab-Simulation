function dydt_Q_4 = int_2DoF(t,Q_4)
    global m I l g Fint Tau
    % Function that defines model of 2DOF robot manipulator    
    % Q_4(1) = q(1)  Q_4(2) = q(2)   Q_4(3) = dq(1)  Q_4(4) = dq(2)  
    J = matrix_kin([Q_4(1); Q_4(2)],l);  
    [H, C, G] = matrix_dyn([Q_4(1); Q_4(2)], [Q_4(3); Q_4(4)],m,l,I,g);  
    
    dydtQ_2 = H\(Tau + J'*Fint - C*[Q_4(3);Q_4(4)]-1*G);  
    dydt_Q_4(1:2) = Q_4(3:4);  
    dydt_Q_4(3:4) = dydtQ_2;  
    dydt_Q_4 = dydt_Q_4';  
end
