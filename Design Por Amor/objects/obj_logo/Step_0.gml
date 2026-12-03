if (state = 1){
    image_angle += 0.08
    if (image_angle >= 12){state = 0}
}
if (state = 0){
    image_angle -= 0.08
    if(image_angle <= -12){state = 1}
}