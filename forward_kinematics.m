function [X, dX] = forward_kinematics(q,dq,J,l)
    x = l*sin(q(1))+l*sin(q(1)+q(2));
    z = l*cos(q(1))+l*cos(q(1)+q(2));
    X = [x;z];
    dX = J*dq;   
end
