clear 
close all
load euelection2014.mat

for i  = 1:size(euvalet2014, 2)
    votes(i) = sum(euvalet2014(i, :));
end

% Define election data (replace with the real data, but for now i am using an example data)
partyNames = {'Party1', 'Party2', 'Party3', 'Party4', 'Party5', 'Party6', 'Party7', 'Party8', 'Party9', 'Party10', 'Party11'}; % Party names
threshold = 4; % Threshold percentage
totalSeats = 20; % Total number of seats to be allocated

% Visualization of Election Results
totalVotes = sum(votes);
percentages = (votes / totalVotes) * 100;

figure;
pie(percentages, partyNames);
title('Election Results');
legend(partyNames);

visualizeSeatAllocation(votes, partyNames, threshold, totalSeats);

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
function visualizeSeatAllocation(votes, partyNames, threshold, totalSeats)
    % Allocate seats using the D'Hondt method
    allocatedSeatsDhondt = allocateSeatsDhondt(votes, totalSeats);
    
    % Allocate seats using the Sainte-Laguë method
    allocatedSeatsSainteLague = allocateSeatsSainteLague(votes, totalSeats);
    
    % Allocate seats using the Modified Sainte-Laguë method
    allocatedSeatsModifiedSainteLague = allocateSeatsModifiedSainteLague(votes, totalSeats);
    
    % Plot bar charts
    subplot(2, 2, 3);
    bar(allocatedSeatsDhondt);
    title('D''Hondt Method');
    xlabel('Party');
    ylabel('Seats');
    xticklabels(partyNames);
    xtickangle(45);
    
    subplot(2, 2, 4);
    bar(allocatedSeatsSainteLague);
    title('Sainte-Laguë Method');
    xlabel('Party');
    ylabel('Seats');
    xticklabels(partyNames);
    xtickangle(45);
    
    % Plot pie charts
    figure;
    subplot(2, 1, 1);
    pie(allocatedSeatsSainteLague, partyNames);
    title('Modified Sainte-Laguë Method (Pie Chart)');
    
    subplot(2, 1, 2);
    pie(allocatedSeatsModifiedSainteLague, partyNames);
    title('Modified Sainte-Laguë Method (Pie Chart)');
end
