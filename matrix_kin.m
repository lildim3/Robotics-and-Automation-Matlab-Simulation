function J = matrix_kin(q,l)
    J11 = l*cos(q(1))+l*cos(q(1)+q(2));
    J12 = l*cos(q(1)+q(2));
    J21 = -l*sin(q(1))-l*sin(q(1)+q(2));
    J22 = -l*sin(q(1)+q(2));
    J = [J11 J12; J21 J22];
end
