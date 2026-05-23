
%cmd window call: name = student("___",___,__,__)


classdef student
    %student - class that stores the students name and thier test scores
    %for test 1,2,3

    properties
        %independent variables
        name
        test1
        test2
        test3
        %dependent variable 
        testAverage
    end

    methods
        function obj = student(name,test1,test2,test3)
            %student - saves the data of the students test scores
            obj.test1 = test1;
            obj.test2 = test2;
            obj.test3 = test3;
            obj.name = name;
        end

        function average = get.testAverage(obj)
            %get.student - calculates the students test score average
            average =  (obj.test1+obj.test2+obj.test3)/3;
        end
        function display(obj)
            fprintf("Name:\t\t%s\n",obj.name)
            fprintf("Test #1:\t\t%.2f\n",obj.test1)
            fprintf("Test #2:\t\t%.2f\n",obj.test2)
            fprintf("Test #3:\t\t%.2f\n",obj.test3)
            fprintf("The test average for %s is %.2f.\n",obj.name,obj.testAverage)
        end
    end
end