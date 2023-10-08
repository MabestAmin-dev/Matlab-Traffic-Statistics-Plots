clear 
close all
load euelection2014.mat


votes = sum(euvalet2014, 1);


% Define election data (replace with the real data, but for now i am using an example data)
partyNames = {'M','C','FP','KD','PP','MP','SD','FI','S','V','others'}; % Party names
thresholdCountry = 4; % Threshold percentage
thresholdCounty = 3; 
totalSeats = 20; % Total number of seats to be allocated
countyVotes = zeros(size(euvalet2014, 1), 1);
countyTot = zeros(size(euvalet2014, 1), 1);


% % Visualization of Election Results
totalVotes = sum(votes);
percentages = (votes / totalVotes) * 100;
figure;
pie(percentages, partyNames);
title('Election Results');
legend(partyNames);

for row = 1:size(euvalet2014, 1)
    countyVotes(row) = sum(euvalet2014(row, :));
end



%Remove lower bound votes per county 
for row = 1:size(euvalet2014, 1)
    countyVotes(row) = sum(euvalet2014(row, :));
    for col = 1:size(euvalet2014, 2)
        if (euvalet2014(row, col)/countyVotes(row)) < thresholdCounty/100
            euvalet2014(row, col) = 0;
        end
    end
end

%Removes party from a district if its under the limit.
for row = 1:size(euvalet2014, 2)
    limitedVotes(row) = sum(euvalet2014(:, row));
end


visualizeSeatAllocation(votes, partyNames, thresholdCountry, totalSeats);

% Function to Allocate a Seat With the D’Hondt Method
function allocatedPartyIndex = allocateSeatDhondt(votes, seatsAllocated)
    quotients = votes ./ (seatsAllocated + 1);
    [~, allocatedPartyIndex] = max(quotients);
end
% Function to Allocate t Seats With the D’Hondt Method
function allocatedSeats = allocateSeatsDhondt(votes, totalSeats)
    numParties = length(votes);
    allocatedSeats = zeros(1, numParties);
    
    for i = 1:totalSeats
        partyIndex = allocateSeatDhondt(votes, allocatedSeats);
        allocatedSeats(partyIndex) = allocatedSeats(partyIndex) + 1;
    end
end
% Function to Allocate a Seat With the Sainte-Laguë Method
function allocatedPartyIndex = allocateSeatSainteLague(votes, seatsAllocated)
    quotients = votes ./ (2 * seatsAllocated + 1);
    [~, allocatedPartyIndex] = max(quotients);
end
% Function to Allocate t Seats With the Sainte-Laguë Method
function allocatedSeats = allocateSeatsSainteLague(votes, totalSeats)
    numParties = length(votes);
    allocatedSeats = zeros(1, numParties);
    
    for i = 1:totalSeats
        partyIndex = allocateSeatSainteLague(votes, allocatedSeats);
        allocatedSeats(partyIndex) = allocatedSeats(partyIndex) + 1;
    end
end
% Function to Allocate Seats Also With the Modified Sainte-Laguë Method
function allocatedSeats = allocateSeatsModifiedSainteLague(votes, totalSeats)
    numParties = length(votes);
    allocatedSeats = zeros(1, numParties);
    
    for i = 1:totalSeats
        partyIndex = allocateSeatModifiedSainteLague(votes, allocatedSeats);
        allocatedSeats(partyIndex) = allocatedSeats(partyIndex) + 1;
    end
end
% Function to Allocate a Seat With the Modified Sainte-Laguë Method
function allocatedPartyIndex = allocateSeatModifiedSainteLague(votes, seatsAllocated)
    numParties = length(votes);
    for i = 1:numParties
        if seatsAllocated(i) == 0
            quotients(i) = votes(i) / 1.4; % Threshold for parties without seats
        else
            quotients(i) = votes(i) / (2 * seatsAllocated(i) + 1);
        end
    end
    [~, allocatedPartyIndex] = max(quotients);
end
% Function to Visualize Allocation of Seats
function visualizeSeatAllocation(votes, partyNames, thresholdCountry, totalSeats)
    % Allocate seats using the D'Hondt method
    allocatedSeatsDhondt = allocateSeatsDhondt(votes, totalSeats);
    
    % Allocate seats using the Sainte-Laguë method
    allocatedSeatsSainteLague = allocateSeatsSainteLague(votes, totalSeats);
    
    % Allocate seats using the Modified Sainte-Laguë method
    allocatedSeatsModifiedSainteLague = allocateSeatsModifiedSainteLague(votes, totalSeats);
    
    fig = figure('Position', [100, 100, 800, 1200]); % Adjust the figure size as needed
    
    % Plot bar charts
    subplot(3, 1, 1); % Create the first subplot in a 3x1 grid
    bar(allocatedSeatsDhondt);
    title('D''Hondt Method');
    xlabel('Party');
    ylabel('Seats');
    xticklabels(partyNames);
    xtickangle(45);
    
    subplot(3, 1, 2); % Create the second subplot below the first one
    bar(allocatedSeatsSainteLague);
    title('Sainte-Laguë Method');
    xlabel('Party');
    ylabel('Seats');
    xticklabels(partyNames);
    xtickangle(45);
    
    subplot(3, 1, 3); % Create the third subplot below the second one
    bar(allocatedSeatsModifiedSainteLague);
    title('Modified Sainte-Laguë Method');
    xlabel('Party');
    ylabel('Seats');
    xticklabels(partyNames);
    xtickangle(45);
    

    % Plot pie charts
    fig = figure('Position', [1650, 100, 800, 1200]); % Adjust the figure size as needed
    subplot(2, 1, 1);
    pie(allocatedSeatsSainteLague, partyNames);
    title('Sainte-Laguë Method (Pie Chart)');
    
    subplot(2, 1, 2);
    pie(allocatedSeatsModifiedSainteLague, partyNames);
    title('Modified Sainte-Laguë Method (Pie Chart)');
end 
