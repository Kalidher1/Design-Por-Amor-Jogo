if (state = 1){
    image_angle += 0.04
    if (image_angle >= 6){state = 0}
}
if (state = 0){
    image_angle -= 0.04
    if(image_angle <= -6){state = 1}
}