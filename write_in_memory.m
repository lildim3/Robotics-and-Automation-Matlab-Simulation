
Ps.t(i) = i*dt; 

Ps.q(:,i) = q.*(180/pi);        
Ps.dq(:,i) = dq.*(180/pi);      
Ps.ddq(:,i) = ddq;

Ps.q_ref(:,i) = q_ref(:,i).*(180/pi);   
Ps.dq_ref(:,i) = dq_ref(:,i).*(180/pi); 
Ps.ddq_ref(:,i) = ddq_ref(:,i);

Ps.X(:,i) = X;                       
Ps.dX(:,i)=dX;    

Ps.X_ref(:,i) = X_ref;   
Ps.dX_ref(:,i)=dX_ref;

Ps.Fint(:,i) = Fint; 
Ps.Tau(:,i)=Tau(:);                   
Ps.Tau_FF(:,i)= Tau_FF(:);     
Ps.Tau_FB(:,i)= Tau_FB(:);    