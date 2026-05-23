%this is part 1 of 15.6 - sales data

%cmd window call: name = salesItem("___",___,__)

classdef salesItem
    %SalesItem  - sotres the information about items foe sales at the sotre

    properties
        %Independent Vairables
        name
        prices
        numbersold
        %dependent varaible
        revenue
    end

    methods
        function obj = salesItem(name,prices,numbersold)
            %DSaleItem - saves the data about the slaes item
           
            obj.name= name;
            obj.prices = prices;
            obj.numbersold = numbersold;
        
        end

        function rev = get.revenue(obj) %the get.(name) is from the dependent variable
            %get.revenue - caculates the revenue from thte sles items
            rev = obj.prices*obj.numbersold;
        end
        function display(obj) %an alternative for display is output, they return the same thing
  
            fprintf("Name of object:\t\t%s\n ",obj.name)
            fprintf("Price:\t\t\t$%.2f\n ",obj.prices)
            fprintf("NUmber Sold:\t\t%2g\n",obj.numbersold)
            fprintf("Revenue:\t\t$%.2f\n",obj.revenue)
           
        end
    end
end

