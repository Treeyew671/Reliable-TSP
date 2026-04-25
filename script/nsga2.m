%
% Copyright (c) 2015, Yarpiz (www.yarpiz.com)
% All rights reserved. Please read the "license.txt" for license terms.
%
% Project Code: YPEA120
% Project Title: Non-dominated Sorting Genetic Algorithm II (NSGA-II)
% Publisher: Yarpiz (www.yarpiz.com)
% 
% Developer: S. Mostapha Kalami Heris (Member of Yarpiz Team)
% 
% Contact Info: sm.kalami@gmail.com, info@yarpiz.com
%

function F1=nsga2(class_probs_valid,validtarget)

%% Problem Definition
     % Cost Function

nVar=2;             % Number of Decision Variables

VarSize=[1 nVar];   % Size of Decision Variables Matrix

VarMin=[0,0];          % Lower Bound of Variables
VarMax=[1,1];          % Upper Bound of Variables

% Number of Objective Functions
% nObj=numel(CostFunction(unifrnd(VarMin,VarMax,VarSize)));
nObj=2;


%% NSGA-II Parameters

MaxIt=100;      % Maximum Number of Iterations

nPop=200;        % Population Size

pCrossover=0.7;                         % Crossover Percentage
nCrossover=2*round(pCrossover*nPop/2);  % Number of Parnets (Offsprings)

pMutation=0.4;                          % Mutation Percentage
nMutation=round(pMutation*nPop);        % Number of Mutants

mu=0.02;                    % Mutation Rate

sigma=0.1*(VarMax-VarMin);  % Mutation Step Size


%% Initialization

empty_individual.Position=[];
empty_individual.Cost=[];
empty_individual.Rank=[];
empty_individual.DominationSet=[];
empty_individual.DominatedCount=[];
empty_individual.CrowdingDistance=[];

pop=repmat(empty_individual,nPop,1);

k=1;

while(k<nPop+1)
        
    pop(k).Position=unifrnd(VarMin,VarMax,VarSize);
    
    pop(k).Cost=thresh_cost(pop(k).Position,class_probs_valid,validtarget);
    
    if pop(k).Cost(1)<0.1
        k=k+1;
    end
    
end
    
% for i=1:nPop
%     
%     pop(i).Position=unifrnd(VarMin,VarMax,VarSize);
%     
%     pop(i).Cost=thres_cost(pop(i).Position,f_validbest,validtarget);
%     
% end

% Non-Dominated Sorting
[pop, F]=NonDominatedSorting(pop);

% Calculate Crowding Distance
pop=CalcCrowdingDistance(pop,F);

% Sort Population
[pop, F]=SortPopulation(pop);


%% NSGA-II Main Loop

for it=1:MaxIt
    
    % Crossover
    popc=repmat(empty_individual,nCrossover/2,2);
    k=1;
    while(k<(nCrossover/2+1))
%     for k=1:nCrossover/2
        
        i1=randi([1 nPop]);
        p1=pop(i1);
        
        i2=randi([1 nPop]);
        p2=pop(i2);
        
        [popc(k,1).Position, popc(k,2).Position]=Crossover(p1.Position,p2.Position);
        popc(k,1).Position = max(popc(k,1).Position,VarMin);
        popc(k,1).Position = min(popc(k,1).Position,VarMax);
        
        popc(k,1).Cost=thresh_cost(popc(k,1).Position,class_probs_valid,validtarget);
        popc(k,2).Cost=thresh_cost(popc(k,2).Position,class_probs_valid,validtarget);
        
        if popc(k,1).Cost(1)<0.1 && popc(k,2).Cost(1)<0.1
            k=k+1;
        end
        
    end
    popc=popc(:);
    
    % Mutation
    popm=repmat(empty_individual,nMutation,1);
    k=1;
    while(k<nMutation+1)
        
%     for k=1:nMutation
        
        i=randi([1 nPop]);
        p=pop(i);
        
        popm(k).Position=Mutate(p.Position,mu,sigma);
        popm(k).Position = max(popm(k).Position,VarMin);
        popm(k).Position = min(popm(k).Position,VarMax);
        
        popm(k).Cost=thresh_cost(popm(k).Position,class_probs_valid,validtarget);
        
        if popm(k).Cost(1)<0.1
           k=k+1;
        end
        
    end
    
    % Merge
    pop=[pop
         popc
         popm]; %#ok
     
    % Non-Dominated Sorting
    [pop, F]=NonDominatedSorting(pop);

    % Calculate Crowding Distance
    pop=CalcCrowdingDistance(pop,F);

    % Sort Population
    pop=SortPopulation(pop);
    
    % Truncate
    pop=pop(1:nPop);
    
    % Non-Dominated Sorting
    [pop, F]=NonDominatedSorting(pop);

    % Calculate Crowding Distance
    pop=CalcCrowdingDistance(pop,F);

    % Sort Population
    [pop, F]=SortPopulation(pop);
    
    % Store F1
    F1=pop(F{1});
    
    % Show Iteration Information
    disp(['Iteration ' num2str(it) ': Number of F1 Members = ' num2str(numel(F1))]);
    
    % Plot F1 Costs
%     figure(1);
%     PlotCosts(F1);
%     pause(0.01);
    
end

%% Results

