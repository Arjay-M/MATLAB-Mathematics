classdef process
    %a technique for processing a new individua solvent

    properties
        temperature
        pressure
        mass
        volume
        density
        difference
    end

    methods
        function obj = process(temperature,pressure,mass,volume)
            %Construct an instance of this class
            obj.temperature = temperature;
            obj.pressure = pressure;
            obj.mass = mass;
            obj.volume = volume;
        end

          function density = get.density(obj)
            %METHOD1 function to calcualte the density
            density = obj.mass/obj.volume;
          end 

          function diff = get.difference(obj)
            %METHOD1 fucntion for absolute value of the difference between
            %that density and the 
            diff = abs(obj.density-2);
        end 
    end
end