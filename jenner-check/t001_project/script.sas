/* STA402: Final Project
   Author: Karen Gaither
   Purpose: This project looks at the incomes in each neighborhood
	 	    of Manhattan to determine if it has an effect on the 
	        prices of Airbnbs in those neighborhoods.
*/


* Output to an rtf file;
ods rtf file = "proj_output.rtf"
	style = journal bodytitle; 

* Full Airbnb data;
data listings;
	infile datalines dsd;
	input id name :$55. host_id host_name :$35. borough :$20. neighborhood :$25. 
		latitude longitude room_type :$16. price min_nights reviews last_review :$10.
		monthly_reviews host_listings availability;
datalines4;
2539,Clean & quiet apt home by the park,2787,John,Brooklyn,Kensington,40.64749,-73.97237,Private room,149,1,9,10/19/2018,0.21,6,365
3831,Cozy Entire Floor of Brownstone,4869,LisaRoxanne,Brooklyn,Clinton Hill,40.68514,-73.95976,Entire home/apt,89,1,270,7/5/2019,4.64,1,194
5121,BlissArtsSpace!,7356,Garon,Brooklyn,Bedford-Stuyvesant,40.68688,-73.95596,Private room,60,45,49,10/5/2017,0.4,1,0
5803,"Lovely Room 1, Garden, Best Area, Legal rental",9744,Laurie,Brooklyn,South Slope,40.66829,-73.98779,Private room,89,4,167,6/24/2019,1.34,3,314
7322,Chelsea Perfect,18946,Doti,Manhattan,Chelsea,40.74192,-73.99501,Private room,140,1,260,7/1/2019,2.12,1,12
15396,Sunny & Spacious Chelsea Apartment,60278,Petra,Manhattan,Chelsea,40.74623,-73.9953,Entire home/apt,375,180,5,11/3/2018,0.12,1,180
502132,Beautiful Downtown Manhattan Share,48599,Anastasia,Manhattan,Chelsea,40.73942,-74.00009,Shared room,50,1,61,5/7/2017,0.71,2,0
5238,Cute & Cozy Lower East Side 1 bdrm,7549,Ben,Manhattan,Chinatown,40.71344,-73.99037,Entire home/apt,150,1,160,6/9/2019,1.33,4,188
61492,Exclusive Room with Private Bath in  LES,297769,Tunji,Manhattan,Chinatown,40.71445,-73.9908,Private room,120,4,171,6/23/2019,1.8,2,353
11544648,Sofa bed for FEMALE only on the Lower East Side,60915621,Lynn,Manhattan,Chinatown,40.71556,-73.99209,Shared room,70,1,88,6/29/2019,5.44,1,55
5022,Entire Apt: Spacious Studio/Loft by central park,7192,Laura,Manhattan,East Harlem,40.79851,-73.94399,Entire home/apt,80,10,9,11/19/2018,0.1,1,0
36647,Private Bdrm/Bathrm. New! Elevator!,157798,Irene,Manhattan,East Harlem,40.79295,-73.93997,Private room,69,2,34,5/29/2017,0.32,1,10
99070,Comfortable Cozy Space in El Barrio,522065,Liz And Melissa,Manhattan,East Harlem,40.79406,-73.94102,Shared room,65,7,131,5/26/2019,1.31,2,0
9657,Modern 1 BR / NYC / EAST VILLAGE,21904,Dana,Manhattan,East Village,40.7292,-73.98542,Entire home/apt,180,14,29,4/19/2019,0.24,1,67
12192,ENJOY Downtown NYC!,46978,Edward,Manhattan,East Village,40.7229,-73.98199,Private room,68,2,245,6/21/2019,2.08,2,96
2234100,"Coffee,Tea&Milk Astor Place Lodging",10931680,John,Manhattan,East Village,40.72672,-73.98851,Shared room,30,30,125,12/31/2017,1.88,1,304
44221,Financial District Luxury Loft,193722,Coral,Manhattan,Financial District,40.70666,-74.01374,Entire home/apt,196,3,114,6/20/2019,1.06,1,0
261344,Inspired in Historic Downtown NYC!,568103,Liah,Manhattan,Financial District,40.70523,-74.01345,Private room,101,7,51,6/2/2019,0.55,1,307
2230982,An Accomodating Apartment on Wall,11385753,Greg,Manhattan,Financial District,40.70511,-74.00943,Shared room,1000,1,0,,,1,0
57754,Stylish Large Gramercy Loft!,275578,R,Manhattan,Flatiron District,40.7403,-73.98498,Entire home/apt,305,2,108,6/30/2019,1.09,1,201
344068,21 day Chelsea Apartment rental,1745312,Steven,Manhattan,Flatiron District,40.74253,-73.9916,Private room,160,21,0,,,1,0
10609963,"Sleek Loft, Premium Location",5179817,Damien,Manhattan,Flatiron District,40.74102,-73.98961,Entire home/apt,275,1,0,,,1,0
173742,"Elegant 2-BR duplex, Union Square",829652,Donna,Manhattan,Gramercy,40.73476,-73.98452,Entire home/apt,400,2,105,6/23/2019,1.13,1,304
648047,"Cute, comfortable room in Gramercy",672510,Jernee,Manhattan,Gramercy,40.737,-73.98199,Private room,65,4,161,7/1/2019,1.92,1,182
5287414,"A BETTA share -Low maintanence guests, e20's  NYC!",27376622,Eja,Manhattan,Gramercy,40.73765,-73.98366,Shared room,65,1,49,6/19/2019,0.93,1,353
60457,Spacious Greenwich Village Apt,99212,Jessica,Manhattan,Greenwich Village,40.73194,-73.99474,Entire home/apt,225,5,10,5/11/2019,0.1,1,91
346248,Cosy apartment in West Village,1755339,Julie,Manhattan,Greenwich Village,40.72886,-74.00013,Private room,100,3,7,5/31/2015,0.09,1,0
21468762,great location for low price,61696564,Natalia,Manhattan,Greenwich Village,40.72849,-73.99987,Shared room,56,35,1,10/26/2017,0.05,2,0
3647,THE VILLAGE OF HARLEM....NEW YORK !,4632,Elisabeth,Manhattan,Harlem,40.80902,-73.9419,Private room,150,3,0,,,1,365
12343,BEST BET IN HARLEM,47727,Earl,Manhattan,Harlem,40.81175,-73.94478,Entire home/apt,150,7,97,6/13/2019,0.84,1,309
173072,Cozy Pre-War Harlem Apartment,826192,Lewis,Manhattan,Harlem,40.80827,-73.95329,Shared room,49,3,168,7/6/2019,4.6,1,248
8700,Magnifique Suite au N de Manhattan - vue Cloitres,26394,Claude & Sophie,Manhattan,Inwood,40.86754,-73.92639,Private room,80,4,0,,,1,0
454763,For Cat-Lovers ONLY,2259061,Felo,Manhattan,Inwood,40.86717,-73.9194,Entire home/apt,99,20,11,8/16/2018,0.18,1,249
11319227,A HOME AWAY FROM HOME IN NYC! UPTOWN,51025844,Kdn,Manhattan,Inwood,40.86761,-73.92718,Shared room,29,1,93,6/15/2019,2.28,3,90
61167,Colorful Private One Bedroom Apt,295760,Greta,Manhattan,Little Italy,40.71961,-73.9954,Entire home/apt,135,2,21,12/12/2015,0.2,1,0
540489,Large + Bright private bedroom in NoLiTa,2656413,Anton,Manhattan,Little Italy,40.72006,-73.99579,Private room,58,6,18,1/20/2019,0.21,1,0
11355476,Cozy studio living-room sharing in Little Italy,49621731,Angel,Manhattan,Little Italy,40.71987,-73.99729,Shared room,65,5,19,6/15/2019,0.67,1,89
12048,LowerEastSide apt share shortterm 1,7549,Ben,Manhattan,Lower East Side,40.71401,-73.98917,Shared room,40,1,214,7/5/2019,1.81,4,188
14991,"Great Location, Manhattan Bedroom!",59023,Bianca,Manhattan,Lower East Side,40.72004,-73.99104,Private room,110,5,19,5/18/2019,0.17,1,301
19169,Entire 2 Bedroom - Large & Sunny,73128,JoLynn,Manhattan,Lower East Side,40.71851,-73.98892,Entire home/apt,285,5,70,6/30/2019,0.62,1,328
6376345,!!BEAUTIFUL APARTMENT WITH GARDEN!!,33232851,Luis,Manhattan,Marble Hill,40.87494,-73.91057,Entire home/apt,40,3,2,2/1/2016,0.05,1,0
6688780,Private Room at "The Boat House",11199830,Meagan,Manhattan,Marble Hill,40.87495,-73.90982,Private room,45,2,1,11/9/2015,0.02,1,0
13412918,"Affordable, Nice, Clean 1 BR Apt, Upper Manhattan.",76397212,Utku,Manhattan,Marble Hill,40.8754,-73.91263,Entire home/apt,88,1,2,8/10/2016,0.06,1,0
2595,Skylit Midtown Castle,2845,Jennifer,Manhattan,Midtown,40.75362,-73.98377,Entire home/apt,225,1,45,5/21/2019,0.38,2,355
233662,Large Sunny Luxe Prvt Room/Midtown,1223568,Tiffany,Manhattan,Midtown,40.75575,-73.96842,Private room,110,2,61,5/18/2019,0.65,1,264
1177971,Amazing View from Contemporary Loft,6444977,Chris,Manhattan,Midtown,40.74542,-73.98205,Shared room,80,1,66,5/4/2019,0.89,1,365
45936,Couldn't Be Closer To Columbia Uni,867225,Rahul,Manhattan,Morningside Heights,40.80549,-73.95924,Private room,99,4,122,5/14/2019,1.18,2,233
742779,Upper West Side Stunner,3889339,Stacey,Manhattan,Morningside Heights,40.80529,-73.96467,Entire home/apt,125,2,7,12/15/2017,0.09,1,358
17129825,Fully furnished room on 110th St Broadway for rent,39091267,Ankit,Manhattan,Morningside Heights,40.80437,-73.96387,Shared room,35,1,0,,,1,0
5099,Large Cozy 1 BR Apartment In Midtown East,7322,Chris,Manhattan,Murray Hill,40.74767,-73.975,Entire home/apt,200,3,74,6/22/2019,0.59,1,129
133025,Midtown cozy convenient,653405,Tracy,Manhattan,Murray Hill,40.7463,-73.97926,Private room,130,4,105,6/6/2019,1.07,1,193
5557135,Beautiful Chic Studio,28809821,Michelle,Manhattan,Murray Hill,40.74444,-73.97174,Shared room,115,1,7,11/6/2016,0.15,1,0
55668,"NOHO/EAST VILLAGE, PRIVATE 1/2 BATH",88209,Jason,Manhattan,NoHo,40.72773,-73.99134,Private room,130,2,115,12/5/2018,1.17,1,75
647520,Charming 1br in of NYC's best Neighborhood!,3245431,Jon,Manhattan,NoHo,40.7256,-73.99445,Entire home/apt,234,20,29,4/30/2019,0.37,1,302
13992742,Cozy Studio in the Heart of Soho,83549989,Ezgi,Manhattan,NoHo,40.72618,-73.99523,Entire home/apt,215,3,2,9/17/2016,0.06,1,0
58467,"17 Flr. Manhattan Views, Nr. Subway",279797,Dave,Manhattan,Roosevelt Island,40.76193,-73.9501,Private room,120,7,17,5/8/2019,0.3,1,341
1994548,luxury bldg for the coming holiday,10280728,Uri,Manhattan,Roosevelt Island,40.77,-73.94285,Entire home/apt,150,1,0,,,1,0
8174397,Roosevelt Island-great location,9511935,Jocelyn,Manhattan,Roosevelt Island,40.76641,-73.94561,Shared room,45,1,1,9/13/2015,0.02,1,0
15341,**Bright Nolita Apt w Doorman/Elevators/Gym**,60049,Ted,Manhattan,SoHo,40.7221,-73.99775,Entire home/apt,180,30,21,6/29/2019,0.3,1,154
164989,"*SoHo: Clean, Safe, Private, Peaceful Bedroom (A)*",69439,Jade,Manhattan,SoHo,40.72351,-73.99683,Private room,140,2,54,6/16/2019,0.56,1,221
633950,1-Bd Apt in PRIME Soho - NYC- July,2354167,Paul,Manhattan,SoHo,40.72625,-74.0018,Shared room,195,2,13,4/22/2014,0.16,1,0
1839818,"1B in NYC - East Village, Manhattan",9615574,Gwen,Manhattan,Stuyvesant Town,40.73196,-73.97932,Entire home/apt,139,5,27,7/21/2017,0.48,1,0
4854552,Apartment Downtown New York ,24973819,Wen,Manhattan,Stuyvesant Town,40.73001,-73.97579,Private room,600,1,0,,,1,0
36095625,Comfortable cosy room,115939890,Ant,Manhattan,Stuyvesant Town,40.73143,-73.97549,Shared room,56,1,0,,,1,3
221618,Gorgeous PermaGO Private Room in FiDi - 1/2,4887492,Gershwyn,Manhattan,Tribeca,40.71193,-74.00817,Private room,150,3,82,5/21/2019,0.87,2,90
471758,TriBeCa Amazing River View Loft 3BR,2339722,Francesca,Manhattan,Tribeca,40.72203,-74.00988,Entire home/apt,500,10,3,6/19/2018,0.05,1,0
10002428,The authentic TriBeCa artist loft experience!,5885714,Micheal,Manhattan,Tribeca,40.71742,-74.00396,Entire home/apt,485,3,14,1/1/2019,0.36,1,54
15711,2 bedroom - Upper East Side-great for kids,61491,D,Manhattan,Upper East Side,40.77065,-73.95269,Entire home/apt,250,2,66,3/30/2019,0.57,2,231
18152,Manhattan Room,69942,Victoria,Manhattan,Upper East Side,40.76865,-73.95058,Private room,200,1,142,7/6/2019,1.5,1,322
200645,Best Manhattan Studio Deal!   ,933378,Edo,Manhattan,Upper East Side,40.76739,-73.9557,Shared room,90,1,0,,,1,0
5203,Cozy Clean Guest Room - Family Apt,7490,MaryEllen,Manhattan,Upper West Side,40.80178,-73.96723,Private room,79,2,118,7/21/2017,0.99,1,0
5295,Beautiful 1br on Upper West Side,7702,Lena,Manhattan,Upper West Side,40.80316,-73.96545,Entire home/apt,135,5,53,6/22/2019,0.43,1,6
564751,Artist space for creative nomads.,2777672,Kalae,Manhattan,Upper West Side,40.80165,-73.96287,Shared room,76,2,158,5/5/2019,1.91,3,324
17693,"HARLEM, NEW YORK WELCOMES YOU!!",68428,Tye And Etienne,Manhattan,Washington Heights,40.83139,-73.94095,Private room,65,2,49,6/18/2019,1.6,2,336
71010,All That Jazz. Uptown style on Sugar Hill.,361855,Kurt,Manhattan,Washington Heights,40.83494,-73.93869,Entire home/apt,250,3,32,5/24/2019,0.43,2,276
851130,Nice Furnished Short Term in NY,4444170,Tiziana,Manhattan,Washington Heights,40.84764,-73.93875,Shared room,100,1,31,10/8/2018,0.4,1,364
6090,West Village Nest - Superhost,11975,Alina,Manhattan,West Village,40.7353,-74.00525,Entire home/apt,120,90,27,10/31/2018,0.22,1,0
35526,Sun Filled Classic West Village Apt,120291,Karen,Manhattan,West Village,40.73474,-74.00101,Private room,156,4,79,6/22/2019,0.74,1,307
774899,Unique West Village Loft with Deck,266210,Charles,Manhattan,West Village,40.73461,-74.00594,Shared room,350,2,13,10/19/2015,0.17,1,0
6848,Only 2 stops to Manhattan studio,15991,Allen & Irina,Brooklyn,Williamsburg,40.70837,-73.95352,Entire home/apt,140,2,148,6/29/2019,1.2,1,46
7097,Perfect for Your Parents + Garden,17571,Jane,Brooklyn,Fort Greene,40.69169,-73.97185,Entire home/apt,215,2,198,6/28/2019,1.72,1,321
7726,Hip Historic Brownstone Apartment with Backyard,20950,Adam And Charity,Brooklyn,Crown Heights,40.67592,-73.94694,Entire home/apt,99,3,53,6/22/2019,4.44,1,21
7801,Sweet and Spacious Brooklyn Loft,21207,Chaya,Brooklyn,Williamsburg,40.71842,-73.95718,Entire home/apt,299,3,9,12/28/2011,0.07,1,0
8024,CBG CtyBGd HelpsHaiti rm#1:1-4,22486,Lisel,Brooklyn,Park Slope,40.68069,-73.97706,Private room,130,2,130,7/1/2019,1.09,6,347
8025,CBG Helps Haiti Room#2.5,22486,Lisel,Brooklyn,Park Slope,40.67989,-73.97798,Private room,80,1,39,1/1/2019,0.37,6,364
8110,CBG Helps Haiti Rm #2,22486,Lisel,Brooklyn,Park Slope,40.68001,-73.97865,Private room,110,2,71,7/2/2019,0.61,6,304
8490,"MAISON DES SIRENES1,bohemian apartment",25183,Nathalie,Brooklyn,Bedford-Stuyvesant,40.68371,-73.94028,Entire home/apt,120,2,88,6/19/2019,0.73,2,233
;;;;
run;
proc print data=listings (obs=10);
run;

* Drops Airbnb listings outside Manhattan and only keeps
   relevant variables;
data listings_manhat;
	set listings;
	if borough ne "Manhattan" then delete;
	keep name borough neighborhood room_type price;
run;
proc print data=listings_manhat (obs=10);
run;

* Median income in Manhattan neighborhoods data;
data income;
	infile datalines dsd;
	input neighborhood :$30. income;
datalines4;
Battery Park,164700
Chelsea,98100
Chinatown,36900
East Harlem,37500
East Village,61700
Financial District,124300
Flatiron District,129500
Gramercy,100400
Greenwich Village,120700
Harlem,46900
Inwood,48900
Little Italy,85500
Lower East Side,44900
Marble Hill,36300
Midtown,126800
Morningside Heights,82300
Murray Hill,121200
NoHo,138900
Roosevelt Island,92900
SoHo,121400
Stuyvesant Town,96200
Tribeca,193900
Upper East Side,130300
Upper West Side,119500
Washington Heights,44900
West Village,124200
;;;;
run;
proc print data=income (obs=10);
run;

* Percentage of people on food stamps in each Manhattan neighborhood;
data foodstamps;
	infile datalines dsd;
	input neighborhood :$30. stamps_rate;
datalines4;
Battery Park,1.4
Chelsea,8.7
Chinatown,27.8
East Harlem,31.2
East Village,16.5
Financial District,2.6
Flatiron District,4.3
Gramercy,4.6
Greenwich Village,2.3
Harlem,22.5
Inwood,35
Little Italy,16.8
Lower East Side,32.7
Marble Hill,40.4
Midtown,9.6
Morningside Heights,8.6
Murray Hill,1.6
NoHo,2.4
Roosevelt Island,11.7
SoHo,3.8
Stuyvesant Town,1
Tribeca,3.6
Upper East Side,3.3
Upper West Side,7.2
Washington Heights,35.2
West Village,3.2
;;;;
run;

* Merges the datasets using an inner join so it only keeps 
   neighborhoods that are in both;
proc sql;
create table airbnb_half as
	select listings_manhat.name, listings_manhat.neighborhood,
			listings_manhat.price, listings_manhat.room_type, income.income
	from listings_manhat, income
	where listings_manhat.neighborhood = income.neighborhood;
quit;

* Uses another inner join to merge the food stamps data;
proc sql;
create table airbnb as
	select airbnb_half.name, airbnb_half.neighborhood, airbnb_half.price,
		   airbnb_half.room_type, airbnb_half.income, foodstamps.stamps_rate
	from airbnb_half, foodstamps
	where airbnb_half.neighborhood = foodstamps.neighborhood;
quit;
proc print data=airbnb (obs=10);
run;

* Scatter plots of price vs. income of the different room types;
proc sgplot data=airbnb;
	scatter x=income y=price;
	where room_type = "Private room";
run;
proc sgplot data=airbnb;
	scatter x=income y=price;
	where room_type = "Shared room";
run;
proc sgplot data=airbnb;
	scatter x=income y=price;
	where room_type = "Entire home/apt";
run;

* Looks at the mean price in each neighborhood;
proc means data=airbnb;
	class neighborhood;
	var price;
	types neighborhood;
	output out=avg_prices mean=avg_price min=min_price max=max_price;
run;

* Merges the average prices data with the income data to see 
   the values side by side;
data averages;
	merge avg_prices income foodstamps;
	by neighborhood;
	drop _type_ _freq_;
run;

proc sort data=averages;
	by avg_price;
run;
proc print data=averages;
run;


* Linear model with room type and income;
proc glm data=airbnb plots(maxpoints=20000)=diagnostics;
	class room_type;
	model price = room_type income / solution;
	output out=resid p=yhat r=residual;
run;
quit;

* "Residuals vs. Fitted Values Plot";
proc sgplot data = resid;
	scatter x=yhat y=residual;
run;

* Log transformation to deal with nonconstant variance;
data airbnb;
	set airbnb;
	log_price = log(price);
run;

* Fitted model with the log transformation of price;
proc glm data = airbnb plots(maxpoints=20000)=diagnostics;
	class room_type;
	model log_price = room_type income / solution;
	output out = logresid p=yhat r=residual;
run;
quit;

* Residuals plot with log transformation;
proc sgplot data = logresid;
	scatter x=yhat y=residual;
run;


* Scatterplot of food stamps rate vs. Airbnb price;
proc sgplot data=airbnb;
	scatter x=price y=stamps_rate;
run;

 * Tests if the food stamps rate is a significant predictor of price;
proc glm data=airbnb;
	model price = stamps_rate / solution;
run;
quit;



ods rtf close;








