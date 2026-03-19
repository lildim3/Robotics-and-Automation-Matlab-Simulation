function [Tau, u_ff, u_fb] =...
         controller(q, dq, q_ref, dq_ref, ddq_ref, H, G,Kp, Kd)

    u_ff = [ H(1,1)*ddq_ref(1) + G(1);
             H(2,2)*ddq_ref(2) + G(2) ];
    
    u_fb = [ Kp(1)*(q_ref(1)-q(1)) + Kd(1)*(dq_ref(1)-dq(1));
             Kp(2)*(q_ref(2)-q(2)) + Kd(2)*(dq_ref(2)-dq(2)) ];
    
    Tau = u_ff + u_fb;
end
