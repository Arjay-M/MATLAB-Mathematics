%This is part 1 of creating and working with classes 15.5


%cmd window call: name = box(_,_,_)

classdef box
    %Box - each box is defined by the length, width, and height
    %Surface area and volume are calculated for each box
    properties
       % Three stored properties as input
       length
       height
       width
       
       %dependependent properties - calculated form the stored properties
       surfaceArea
       volume
    end

    methods                       %THIS NAME MUST MATCH THE TITLE OF FILE
        function obj = box(l,w,h) %box is the accutal object, l,w,h is what it is represented by. 
            %This construction will create an object of the box class
            %length, width, and height are the inputs
            obj.length = l;
            obj.width = w;
            obj.height = h;

        end

        function surfaceArea = get.surfaceArea(obj)
            %Surface - Calculate surface area of the box
           % formula of a rectangle: A = 2(w*l+*l+h*l+h*w)
            surfaceArea = 2*obj.height*obj.width + 2*obj.length*obj.width + 2*obj.length*obj.height; 
        end
        function volume = get.volume(obj)
            %volume - calulate the volume of the box
            volume = obj.length*obj.height*obj.width;
        end
        function display(obj) 
            fprintf("Box Information:\n")
            fprintf("Length:\t\t\t%g m\n",obj.length)
            fprintf("Width:\t\t\t%3g m\n",obj.width)
            fprintf("Height:\t\t\t%2g m\n",obj.height)
            fprintf("Surface Area:\t\t%1g m^2\n",obj.surfaceArea)
            fprintf("Volume:\t\t\t%3g m^3g\n",obj.volume)
        end
    end
end