function [q] = inverse_kinematics(x,z,l)
    q = [0;0];
    q(2) = acos((x^2+z^2-2*l^2)/(2*l^2));
    q(1) = atan(x/z)-atan((l*sin(q(2)))/(l+l*cos(q(2))));
end

