
PFont font;

// each string = one tile, 6 chars = which of the 6 shapes are filled (1=on)
String[] fills = {
    "000110", "001111", "111010", "000010", "000100",
    "001111", "110000", "111001", "001110", "101100",
    "111100", "111001", "011110", "000110", "011001",
    "000100", "001110", "000110", "101001", "001110",
    "000010", "101010", "011001", "001110", "000111"
};

// rotation per tile, 0-3 = number of 90 degree turns
int[] rotations = {
    2, 1, 2, 1, 0,
    3, 0, 1, 2, 3,
    2, 3, 0, 3, 0,
    3, 2, 1, 0, 1,
    0, 1, 0, 3, 0
};


// 0=black 1=white for the tiles, 2 and 3 = border colors
color[] colors={
    #000000,
    #ffffff,
    #51a2ff,
    #374677
};

void setup(){
    //surface.setLocation(0, -1000);   // move window to second monitor
    size(500, 500);
    font = createFont("/System/Library/Fonts/Supplemental/Georgia Bold.ttf", 24);
    textFont(font);
}


void draw(){

    // loop the grid, i=row j=column
    for(int i = 0; i < 5; i++){


        for(int j = 0; j < 5; j++){
            // place each tile, flatten i/j into 1d index
            drawPattern((j*100), (i*100), 100, fills[i*5 +j], rotations[i*5 +j]);

        }
    }

    makeBorder();
    // fill(colors[1]);
    // noStroke();
    // rect(300, 445, 200, 40);
    fill(colors[0]);
    text("Nevan Shively", 307, 90);
    

    save("Su26_NevanShively_A2.jpeg");   // export the frame as an image


}

void drawPattern(float x, float y, float size, String fills, int turns){

    // read each char of the strings in fill array into a true/false for each shape
    boolean fill1 = fills.charAt(0) == '1';
    boolean fill2 = fills.charAt(1) == '1';
    boolean fill3 = fills.charAt(2) == '1';
    boolean fill4 = fills.charAt(3) == '1';
    boolean fill5 = fills.charAt(4) == '1';
    boolean fill6 = fills.charAt(5) == '1';

    pushMatrix();                 
    translate(x, y);               // move to tile position
    scale(size/500.0);             // shrink 500 space down to tile size
    translate(250, 250);           // rotate around center not corner
    rotate(radians(turns * 90));
    translate(-250, -250);

    strokeWeight(3);       

    //blob shape - 1
    beginShape();
    if(fill1 == true){             // true = black, else white
        stroke(colors[0]);
        fill(colors[0]);

    }
    else{
        fill(colors[1]);
        stroke(colors[1]);

    }
    vertex(300, 500);       
    vertex(450, 500);
    vertex(375, 375);
    vertex(500, 450);
    vertex(500, 300);
    vertex(375, 300);
    bezierVertex(420, 180, 252, 78, 165, 165);
    bezierVertex(78, 252, 180, 420, 300, 375);

    endShape();

    //bottom trangle - 2
    beginShape();
    if(fill2 == true){
        fill(colors[0]);
        stroke(colors[0]);

    }
    else{
        fill(colors[1]);
        stroke(colors[1]);

    }

    vertex(500, 500);
    vertex(450, 500);
    vertex(375, 375);
    vertex(500, 450);
    endShape();

    // small square notch - 3
    beginShape();
    if(fill3 == true){
        fill(colors[0]);
        stroke(colors[0]);

    }
    else{
        fill(colors[1]);
        stroke(colors[1]);

    }

    vertex(0, 0);
    vertex(75, 0);
    vertex(75, 75);
    vertex(0, 75);
    endShape();


    //upper bg fill - 4
    beginShape();
    if(fill4 == true){
        fill(colors[0]);
        stroke(colors[0]);

    }
    else{
        fill(colors[1]);
        stroke(colors[1]);

    }

    vertex(75, 0);
    vertex(500, 0);
    vertex(500, 300);
    vertex(375, 300);
    bezierVertex(420, 180, 252, 78, 165, 165);
    vertex(225, 225);
    endShape();

    // lower bg fill - 5
    beginShape();
    if(fill5 == true){
        fill(colors[0]);
        stroke(colors[0]);

    }
    else{
        fill(colors[1]);
        stroke(colors[1]);

    }

    vertex(0, 75);
    vertex(0, 500);
    vertex(300, 500);
    vertex(300, 375);
    bezierVertex(180, 420, 78, 252, 165, 165);  
    vertex(225, 225);
    endShape();

    // arrow at top - 6
    beginShape();
    if(fill6 == true){
        fill(colors[0]);
        stroke(colors[0]);

    }
    else{
        fill(colors[1]);
        stroke(colors[1]);

    }

    vertex(0, 75);
    vertex(225, 225);
    vertex(75, 0);
    vertex(75, 75);
    endShape();

    popMatrix();                   

}

void makeBorder(){
    // grid of small squares, only keep the outer ones
    for(int i = 0; i < 50; i++){
        for(int j = 0; j < 50; j++){
            // only draw the outer ring: top/bottom row or left/right column
            if(i == 0 || i == 49 || j == 0 || j == 49){
                // alternate the two colors like a checkerboard around the ring
                if((i + j) % 2 == 0){
                    fill(colors[2]);
                    stroke(colors[2]);
                }
                else{
                    fill(colors[3]);
                    stroke(colors[3]);
                }
                rect(j * 10, i * 10, 10, 10);
            }
        }
    }
}
