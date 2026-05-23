%class for 16.5 classes and objects
classdef machine
    %Analyzing and testing new properties of a button producing machine

    properties
        numButtons
        time
        numDefective
        rate
        percentDefect
        successful
    end

    methods
        function obj = machine(number,time,Defective)
            %Construct for the class properties machine
            obj.numButtons = number;
            obj.time = time;
            obj.numDefective = Defective;

        end

        function buttonRate = get.rate(obj)
            %Function to 
            buttonRate = obj.numButtons/obj.time;
        end

        function percent = get.percentDefect(obj)
            percent = obj.numDefective/obj.numButtons*100;
        end
        
        function success = get.successful(obj)
            %function for success/nor successful
            if obj.rate>=10 && obj.percentDefect<5
                success = True;
            else
                success = false;
            end
        end 

        function output(obj)
            if obj.successful 
                fprintf("The prototpe is successful. It produces buttons at a rate of \n")
                fprinf("%f buttons/minutes with only %f% defective.\n",obj.rate,obj.percentDefect)
            else 
                fprintf("The prototype was not successful. It produced buttons at a rate of \n ")
                fprintf("%f buttons/minute with %f% defective",obj.rate,obj.percentDefect)
            end
        end


    end

end