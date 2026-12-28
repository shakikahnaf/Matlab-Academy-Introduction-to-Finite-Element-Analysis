%[text]{"align":"center"} ## 5. Set Material Properties, Boundary Conditions & Loads  
%[text]{"align":"center"} ## a. Specify Material Properties 
%%
%[text] Since we're interested in simulating how real materials will react to stimuli like changes in temperature, we need to tell MATLAB about the physical properties of the material that are relevant to the analysis.
%[text] These include:
%[text] - **Young's Modulus** — A measure of stiffness of a material \[Pa\]
%[text] - **Poisson's Ratio** — A measure of the deformation that occurs in the transverse direction when a material is stretched \[unitless\]
%[text] - **Coefficient of Thermal Expansion** — A measure of how much the material's dimensions change in response to a change in temperature \[1/C*o*\]  \
%%
%[text] This code sets up the interaction.
load materialProperties.mat %[output:43668889]
props 

L = 0.1;
W = 0.05;
H = 0.01;
gm = multicuboid(W,L,[H H],Zoffset=[0 H]);
pdegplot(gm,CellLabels="on",FaceAlpha=0.5)

md = femodel(AnalysisType="structuralStatic",Geometry=gm);
md = generateMesh(md); 
%%
%[text] ### **Task - 1** 
%[text] #### Background
%[text] An array containing the material properties relevant to this analysis has been loaded into your Workspace for steel, copper, brass, and aluminum.
%[text] You can access the properties using dot-notation: 
%[text] `props.Steel.YoungsModulus`
%[text] You now need to store these in the `MaterialProperties` field of your finite element model. This can be done using the `materialProperties` function.
%[text] `model.MaterialProperties``(``RegionID``)` `=` `...`
%[text] `materialProperties``(``Name``=``Value1``,``...`
%[text] `Name``=``Value2``)`
%[text] In this example, we have two regions, so `RegionID` will either be `1` for the bottom metal or `2` for the top as indicated by the `CellLabel` in the plot in the output pane.
%[text] **Task**
%[text] Set the material properties for the bottom metal to those of copper. Include the values for `YoungsModulus`, `PoissonsRatio`, and the `CTE` (the Coefficient of Thermal Expansion). 
md.MaterialProperties(1) = materialProperties(YoungsModulus=props.Copper.YoungsModulus, ...
    PoissonsRatio=props.Copper.PoissonsRatio, ...
    CTE=props.Copper.CTE)
%%
%[text] ### **Task - 2** 
%[text] Set the material properties for the top metal to those of steel. Again, include the values for Young's Modulus, Poisson's Ratio, and the Coefficient of Thermal Expansion (CTE). 
md.MaterialProperties(2) = materialProperties(YoungsModulus=props.Steel.YoungsModulus, ...
    PoissonsRatio=props.Steel.PoissonsRatio, ...
    CTE=props.Steel.CTE) 
%%
%[text] ### Further Practice 
%[text] You can verify that the material properties were properly stored in your finite element model using dot-notation:
%[text] `md.MaterialProperties`.
%[text] The properties you set in this activity are all in International System (S.I.) units. However, MATLAB allows you to use any system. You just have to make sure you're consistent! 
md.MaterialProperties

%[appendix]{"version":"1.0"}
%---
%[metadata:styles]
%   data: {"heading1":{"bold":true,"color":"#ff0000","fontFamily":"Times New Roman","fontSize":"20"},"heading2":{"bold":true,"color":"#3baa32","fontFamily":"Times New Roman","fontSize":"16"},"heading3":{"color":"#2fbeef","fontFamily":"Times New Roman","fontSize":"13"},"normal":{"fontFamily":"Times New Roman","fontSize":"12"},"title":{"bold":true,"fontFamily":"Times New Roman","fontSize":"24"}}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:43668889]
%   data: {"dataType":"error","outputData":{"errorType":"runtime","text":"Error using <a href=\"matlab:matlab.lang.internal.introspective.errorDocCallback('load')\" style=\"font-weight:bold\">load<\/a>\nUnable to find file or directory \"materialProperties.mat\"."}}
%---
