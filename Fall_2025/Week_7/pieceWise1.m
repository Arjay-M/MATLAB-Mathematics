%
function[func] = pieceWise1(t)

if (t <= -10)
    func = t^2-5*t;

elseif(t>-10 && t<-2) %(t<-2)
        func = t+19;

else   
        func =(t.^3)/(t+9);
end