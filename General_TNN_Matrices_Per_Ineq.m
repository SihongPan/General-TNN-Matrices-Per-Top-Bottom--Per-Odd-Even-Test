n = 10; 
% n is the size of the matrix we want to test. The program will say 'no' if
% there is a Bruhat incomparablility. 
% In the result, A refers to \mathfrak A_n and B refers to \mathfrak B_n
% and a_ij gets mapped to b_ij by f_n
m=n+ceil(n/2)-2;
A = Find_A(m); 
B = Find_B(m);


for j = 1:(m-3)
     non_empty_num = sum(~cellfun(@isempty, A(:,j)));
        for i = 1:non_empty_num
            if Bruhat_compare(A{i,j},B{i,j}) == 0
                disp('no');
            end
        end
end




function Res = ins(A,p)
% If A = [1 3 2 4] and p = 2; then Res = [1 5 3 2 4] 
n = length(A);
Res = [A(1:p-1) n+1 A(p:n)];
end


function Res = inss(A,p)
%If A = [1 3 2 4 5 7 8 6] and p = 3, Res = [1 3 9 4 2 7 5 6 8] and n-p must
%be odd 
if p <= length(A)
B = ins(A,p);
for i = p+1:2:length(B)
    j = i+1;
    temp = B(i);
    B(i) = B(j);
    B(j) = temp;
    Res = B;
end
else
    Res = ins(A,p);
end
end


function ResA = Find_A(m)
A{1,1} = [1 2 3 4];
A{2,1} = [1 2 4 3]; 
A{3,1} = [2 1 3 4]; 
A{4,1} = [2 1 4 3];

for j = 2:(m-3)
    if mod(j,3) == 2
    slotnumber2 = (length(A{1,(j-1)}))/2 + 1;
    for i = 1:slotnumber2:(factorial(ceil((length(A{1,(j-1)})+1)/2))*factorial(floor((length(A{1,(j-1)})+1)/2)))-slotnumber2+1
        for k = 0:1:slotnumber2-1
            A{i+k,j} = ins(A{(i+slotnumber2-1)/slotnumber2,(j-1)},k+slotnumber2);
        end
    end
    elseif mod(j,3) == 1
            slotnumber1 = ceil(length(A{1,(j-1)})/2);
            for l = 1:slotnumber1:factorial(ceil((length(A{1,(j-1)})+1)/2))*factorial(floor((length(A{1,(j-1)})+1)/2))-slotnumber1+1
                for m = 0:1:slotnumber1-1
                    A{l+m,j} = ins(A{(l+slotnumber1-1)/slotnumber1,(j-1)},m+slotnumber1+1);
                end
            end
    elseif mod(j, 3) == 0
        lastcolnum = factorial(ceil((2*ceil((j-1)/3)+3)/2))*factorial(floor((2*ceil((j-1)/3)+3)/2));
        for r = 1:lastcolnum
        A{r,j} = up_side_down_reverse(A{r,(j-1)});
        end
    end
end
ResA = A;
end



function ResB = Find_B(m)
B{1,1} = [1 2 3 4]; 
B{2,1} = [1 4 3 2]; 
B{3,1} = [3 2 1 4]; 
B{4,1} = [3 4 1 2];

for j = 2:(m-3)
    if mod(j,3) == 2
    slotnumberb2 = (length(B{1,(j-1)}))/2 + 1;
    for i = 1:slotnumberb2:(factorial(ceil((length(B{1,(j-1)})+1)/2))*factorial(floor((length(B{1,(j-1)})+1)/2)))-slotnumberb2+1
        for k = 0:1:slotnumberb2-1
            B{i+k,j} = inss(B{(i+slotnumberb2-1)/slotnumberb2,(j-1)},2*k+1);
        end
    end
    elseif mod(j,3) == 1
            slotnumberb1 = ceil(length(B{1,(j-1)})/2);
            for l = 1:slotnumberb1:factorial(ceil((length(B{1,(j-1)})+1)/2))*factorial(floor((length(B{1,(j-1)})+1)/2))-slotnumberb1+1
                for m = 0:1:slotnumberb1-1
                    B{l+m,j} = inss(B{(l+slotnumberb1-1)/slotnumberb1,(j-1)},2*m+2);
                end
            end
    elseif mod(j, 3) == 0
        lastcolnum = factorial(ceil((2*ceil((j-1)/3)+3)/2))*factorial(floor((2*ceil((j-1)/3)+3)/2));
        for r = 1:lastcolnum
        B{r,j} = up_side_down_reverse(B{r,(j-1)});
        end
    end
end
ResB = B;
end


function UR = up_side_down_reverse(A)
% Given A = [1 3 2 4], then UR = [1 3 2 4]
dim = length(A);
B = ones(1,dim)*(dim+1);
U = B-A;
UR = fliplr(U); 
end


function x = Bruhat_compare(X,Y) 
%Input X and Y must be a row vector = one line notation of w \in S_n.
%If the result is 1, X<=Y in the Bruhat order of S_n, if the result is 0, X
%not less than Y in the Bruhat order of S_n
n=length(X);
%get all sorted first i words of X
for i=1:n
    for j = 1:i 
        Xi(1,j) = X(1,j); 
    end
    Vx{i,1} = sort(Xi);
end
%get all sorted first i words of Y
for i=1:n
    for j = 1:i 
        Yi(1,j) = Y(1,j); 
    end
    Vy{i,1} = sort(Yi);
end

% compare sorted first i words of X and Y
for i = 1:n
    if Vx{i,1}<=Vy{i,1}
       com(1,i)=1;
    else com=0;
    end
end
if all(com>=1)
    x=1;
else x=0;
end
end

