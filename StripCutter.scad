// Platform with KNIFE

// bottom
bottomWidth_Knife = 230;
bottomDepth_Knife = 80;
bottomHeight_Knife = 10;

// front
frontWidth_Knife = 10;
frontDepth_Knife = 80;
frontHeight_Knife = 80;

// middle
middleWidth_Knife = 230;
middleDepth_Knife = 10;
middleHeight_Knife = 80;


// graduated mark on the ruler
firstGrade = 10; // 1 cm
maxGrade = 20;
// holes
holeRadius =  3;
// dashes
dashThickness =  3;


// ---------------------------------------------------------------//
// REGULATORY platform
// bottom
bottomWidth_Reg = 100;
bottomDepth_Reg = 240;
bottomHeight_Reg = 4;

// middle
middleWidth_Reg = 100;
middleDepth_Reg = 240;
middleHeight_Reg = 15;

// top
topWidth_Reg = bottomWidth_Reg; //100
topDepth_Reg = 30;
topHeight_Reg = frontHeight_Knife + 10; // 80 + 10 ?

module getDetail(width, depth, height) {
	cube([width, depth, height]);
}


// ---------------------------------------------------------------//
// creating base-knife details
module rulerMarks() {
			
	dashHeight = 10 - dashThickness;
	//echo(dashHeight); // 7mm

	for (i = [2 : 1 : maxGrade]) {
		translate([firstGrade * i, 0, dashHeight])
		//rotate([-90, 0, 0])
		getDetail(1, bottomDepth_Knife, dashThickness);
	}
}


// Bottom detail with ruler marks
difference() {
		
// color("DarkViolet")
	getDetail(bottomWidth_Knife, bottomDepth_Knife, bottomHeight_Knife);
	rulerMarks();
}


// front detail with knife 
// color("Pink")
getDetail(frontWidth_Knife, frontDepth_Knife, frontHeight_Knife);

// Middle detail with holes
difference() {

//	color("Olive")
	translate([0, (frontDepth_Knife - middleDepth_Knife) / 2, 0])
			
	getDetail(middleWidth_Knife, middleDepth_Knife, middleHeight_Knife);

	holeHeight = middleHeight_Knife / 2 - holeRadius;
	//echo(holeHeight); // 37mm

	for (i = [2 : 1 : maxGrade]) {
		translate([firstGrade * i, 0, holeHeight])
		rotate([-90, 0, 0])
		cylinder(80, d1 = holeRadius * 2, d2 = holeRadius * 2, $fn = 300);
	}
}


// ---------------------------------------------------------------//
// creating reg. details
module baseReg() {
	
	union() {
		
		color("Gray")
		// first layer
		translate([50, -(bottomDepth_Reg-bottomDepth_Knife)/2, -4]) // 250 -> 50
		getDetail(bottomWidth_Reg, bottomDepth_Reg, bottomHeight_Reg);

		// second layer
		color("Gray")
		translate([50, -(bottomDepth_Reg-bottomDepth_Knife)/2, 0]) // 250 -> 50
		getDetail(bottomWidth_Reg, bottomDepth_Reg, middleHeight_Reg);

		// top layer
		color("Gray")
		translate([50, (frontDepth_Knife - 30) / 2, 0]) // 250 -> 50
		getDetail(bottomWidth_Reg, 30, topHeight_Reg);
		
		}
		
}

module getFullResult() {
// Cutting T-hole
	difference() {
		
		baseReg();
		// T-hole
		bonus = 0.5;
		translate([40, -bonus, -bonus]) // 240 -> 40
		color("White")
		getDetail(bottomWidth_Reg + 20, bottomDepth_Knife + bonus  * 2, bottomHeight_Knife + bonus  * 2);
		
		color("Green")
		translate([40, (frontDepth_Knife - middleDepth_Knife) / 2 - bonus / 2, 0]) // 240 -> 40
		getDetail(bottomWidth_Reg + 20, middleDepth_Knife + bonus, middleHeight_Knife + bonus);
				
		// echo((frontDepth_Knife - middleDepth_Knife) / 2 - bonus / 2); // 34.75
			
		// Cutting holes for screw
		holeHeight = middleHeight_Knife / 2 - holeRadius;
		translate([100, 0, holeHeight])
		//echo(holeHeight); // 37mm
		rotate([-90, 0, 0])
		cylinder(80, d1 = holeRadius * 2, d2 = holeRadius * 2, $fn = 300);
		
	}	

}


//translate([-20, 0, 0]) // OX = 0 --> [-40, 0, 0]
getFullResult();
