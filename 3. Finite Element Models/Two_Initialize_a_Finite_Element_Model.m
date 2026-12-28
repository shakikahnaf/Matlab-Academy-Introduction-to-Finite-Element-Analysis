%[text]{"align":"center"} ## 3. Finite Element Models
%[text]{"align":"center"} ## b. Initialize a Finite Element Model 
%%
%[text] This code sets up the activity
L = 0.1;
W = 0.05;
H = 0.01;
gm = multicuboid(W,L,[H H],Zoffset=[0 H])
%%
%[text] ### **Task - 1** 
%[text] The 3D geometry of the bimetallic strip that you created previously is recreated in the setup code.
%[text] You can use the `femodel` function to create an empty finite element model and store your geometry using
%[text] `model` `=` `femodel``(``AnalysisType``=``analysistype``,``...`
%[text] `Geometry``=``geo``)`
%[text] Here, `AnalysisType` depends on the type of problem you want to solve, and `geo` is the geometry that you either created or imported.
%[text] Since we are modeling the mechanical deformation of the bimetallic strip, we are solving a structural static problem. 
md= femodel(AnalysisType="structuralStatic",Geometry=gm)  %[output:862bbcc2]
%%
%[text] ### Further Practice 
%[text] The output pane shows the various fields contained in the finite element model. Not all of these are relevant to every finite element analysis.
%[text] Now that you've stored the geometry in the finite element model, you can use the model `md` for all visualization purposes rather than the geometry `gm`. Try passing `md` to the `pdegplot` function. 
pdegplot(md,CellLabels="on",EdgeLabels="on",FaceLabels="on",FaceAlpha=0.5)

%[appendix]{"version":"1.0"}
%---
%[metadata:styles]
%   data: {"heading1":{"bold":true,"color":"#ff0000","fontFamily":"Times New Roman","fontSize":"20"},"heading2":{"bold":true,"color":"#3baa32","fontFamily":"Times New Roman","fontSize":"16"},"heading3":{"color":"#2fbeef","fontFamily":"Times New Roman","fontSize":"13"},"normal":{"fontFamily":"Times New Roman","fontSize":"12"},"title":{"bold":true,"fontFamily":"Times New Roman","fontSize":"24"}}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:862bbcc2]
%   data: {"dataType":"error","outputData":{"errorType":"runtime","text":"Unrecognized function or variable 'gm'."}}
%---
