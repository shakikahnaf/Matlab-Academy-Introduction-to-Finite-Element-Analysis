%[text]{"align":"center"} ## 7. Analyze Results  
%[text]{"align":"center"} ## b. Performing a Parametric Sweep 
%%
%[text] ### Further Practice
%[text] Now that you've solved a finite element analysis for a single combination of metals, what is next? You could try many different combinations by performing a parametric sweep.
%[text] The code to the right is mostly the code you wrote up to this point in the course, just edited slightly. This code loops over the unique combinations of the metals stored in the `materialProperties.mat`, performs an FEA and computes the maximum deflection for each.
%[text] Run the script to see which combination results in the largest deflection given the thermal load you specified previously. The code should take about 5 seconds to run. 
% Create the geometry and load material properties
load materialProperties.mat
L = 0.4;
W = 0.05;
H = 0.01;
gm = multicuboid(W,L,[H H],Zoffset=[0 H])

% Initialize a matrix to store the maximum deflection for each combination
materialNames = fieldnames(props); % Get the names of all materials
numMaterials = numel(materialNames);
maxDeflections = zeros(numMaterials); % Matrix to store max deflections

% Loop over each unique combination of materials
for i = 1:numMaterials
    for j = i+1:numMaterials % Start from the next material to avoid duplicates
        % Create the finite element model
        md = femodel(AnalysisType="structuralStatic", Geometry=gm);
        md = generateMesh(md);

        % Assign material properties to the two materials in the strip
        md.MaterialProperties(1) = materialProperties(CTE = props.(materialNames{i}).CTE, ...
            PoissonsRatio = props.(materialNames{i}).PoissonsRatio, ...
            YoungsModulus = props.(materialNames{i}).YoungsModulus);
        md.MaterialProperties(2) = materialProperties(CTE = props.(materialNames{j}).CTE, ...
            PoissonsRatio = props.(materialNames{j}).PoissonsRatio, ...
            YoungsModulus = props.(materialNames{j}).YoungsModulus);

        % Apply boundary conditions and loads
        md.FaceBC([4, 9]) = faceBC(Constraint="fixed");
        md.CellLoad(:) = cellLoad(Temperature = 30);
        md.ReferenceTemperature = 20;

        % Solve the finite element model
        sol = solve(md);

        % Find the maximum deflection
        displacementMagnitude = sqrt(sol.Displacement.ux.^2 + sol.Displacement.uy.^2 + sol.Displacement.uz.^2);
        maxDeflection = max(displacementMagnitude(:))*1000;

        % Store the maximum deflection for this material combination
        maxDeflections(i, j) = maxDeflection;

    end
end

imagesc(maxDeflections)
c = colorbar;
ylabel(c,"Max Deflection [mm]")
xticks(1:4)
yticks(1:4)
xticklabels(materialNames)
yticklabels(materialNames) 
%[text] This script runs the bimetallic strip analysis for every unique pairing of materials (steel, copper, brass, aluminum) and visualizes which combination deflects the most.
%[text] **Setup (lines 1-6):** Loads the material properties and builds the geometry once (`L=0.4`), since the geometry doesn't change between material combinations — only the material assigned to each cell does.
%[text] **Initialization (lines 8-11):** `materialNames` pulls the field names out of the `props` struct (e.g. `{'Steel','Copper','Brass','Aluminum'}`). `maxDeflections` is a 4×4 matrix (since there are 4 materials) pre-filled with zeros, which will store results.
%[text] **Nested loop (lines 13-14):** `i` runs through all materials, and `j` starts at `i+1` rather than 1. This avoids two kinds of redundancy:
%[text] - Pairing a material with itself (i=j)
%[text] - Computing the same pair twice (e.g. Steel-Copper and Copper-Steel), since a bimetallic strip of Steel+Copper behaves the same as Copper+Steel \
%[text] So only the upper triangle of the matrix gets filled in.
%[text] **Inside the loop (lines 16-29):** For each `(i,j)` pair:
%[text] - A fresh `femodel` and mesh are created
%[text] - Material 1 gets `materialNames{i}`'s properties, Material 2 gets `materialNames{j}`'s
%[text] - The same boundary conditions and thermal load as before are applied
%[text] - `solve(md)` runs the FEA \
%[text] **Deflection calculation (lines 31-33):** Instead of just taking `uz` as before, this computes the full displacement magnitude at each node using all three components (`ux`, `uy`, `uz`), then takes the max across the whole mesh. Multiplying by 1000 converts meters to millimeters. This is stored in `maxDeflections(i,j)`.
%[text] **Visualization (lines 36-41):** `imagesc` displays the matrix as a heatmap, where cell color represents deflection magnitude. The colorbar is labeled "Max Deflection \[mm\]". The x and y tick labels are set to the material names so you can read off, for example, that row "Copper" and column "Steel" gives the deflection for that pairing. Since only the upper triangle was filled, the lower triangle and diagonal will show as zero (likely the darkest color), while the upper triangle shows the actual comparative results.

%[appendix]{"version":"1.0"}
%---
%[metadata:styles]
%   data: {"heading1":{"bold":true,"color":"#ff0000","fontFamily":"Times New Roman","fontSize":"20"},"heading2":{"bold":true,"color":"#3baa32","fontFamily":"Times New Roman","fontSize":"16"},"heading3":{"color":"#2fbeef","fontFamily":"Times New Roman","fontSize":"13"},"normal":{"fontFamily":"Times New Roman","fontSize":"12"},"title":{"bold":true,"fontFamily":"Times New Roman","fontSize":"24"}}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
