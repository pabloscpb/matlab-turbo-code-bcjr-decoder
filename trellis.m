function [ output ] = trellis( T, in )
N = length(in);
st = 1;
output = zeros(2, N);

for i = 1:N
    input_bit = in(i);
    idx = st + input_bit * 4;
    output(1,i) = T(idx, 2);  % sistemático
    output(2,i) = T(idx, 3);  % paridad
    st = T(idx, 1);           % nuevo estado
end
end
