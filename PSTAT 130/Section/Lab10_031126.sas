/* 1 */
data investment;
    format Value dollar10.2;
    rate = 0.0425;
    Principal = 1000;
    do Year = 1 to 5;
        Value = Principal * (1 + rate)**Year;
        output;
    end;
    title "Value of $1000 Invested at 4.25% for 5 Years";
run;

proc print data=investment noobs;
   var Year Principal rate Value;
run;





/* 2 */
data baseball;
    infile datalines truncover;
    length FullLine $100 Team $30 RawDate $10 DateWithYear $12;
    input FullLine $100.;
    
    /* Extract parts from the end */
    Runs = input(scan(FullLine, -1, ' '), 8.);
    Hits = input(scan(FullLine, -2, ' '), 8.);
    RawDate = scan(FullLine, 1, ' ');
    
    /* Construct full date with year (assuming 2024) */
    DateWithYear = catt(RawDate, '-2024');
    GameDate = input(DateWithYear, mmddyy10.);
    format GameDate mmddyy10.;
    
    /* Extract team name */
    TeamStart = index(FullLine, ' ') + 1;
    /* index(FullLine, ' '): This finds the position of the first space in the line — which occurs right after the date. */
    /* +1 : Since we don’t want the space itself, we add 1 to move to the first character of the team name. */
    TeamEnd = length(FullLine) - length(scan(FullLine, -2, ' ')) - length(scan(FullLine, -1, ' ')) - 2;
    /* -2 : minus two spaces' positions. One between the team name and Hits. One between Hits and Runs. */ 
    Team = substr(FullLine, TeamStart, TeamEnd - TeamStart + 1);
    
/*     retain Cum_Runs 0 Max_Runs 0; */
/*     Cum_Runs + Runs; */
/*     if Runs > Max_Runs then Max_Runs = Runs; */

    drop FullLine RawDate DateWithYear TeamStart TeamEnd;
datalines;
06-19 Columbia Peaches 8 3
06-20 Columbia Peaches 10 5
06-23 Plains Peanuts 3 4
06-24 Plains Peanuts 7 2
06-25 Plains Peanuts 12 8
06-30 Gilroy Garlics 4 4
07-01 Gilroy Garlics 9 4
07-04 Sacramento Tomatoes 15 9
07-04 Sacramento Tomatoes 10 10
07-05 Sacramento Tomatoes 2 3
;
run;

title "Walla Walla Sweets Game Statistics with Cumulative and Max Runs";
proc print data=baseball noobs;
    var GameDate Team Hits Runs Cum_Runs Max_Runs;
run;
