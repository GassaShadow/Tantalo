
var camX = camera_get_view_x(camera);
var camY = camera_get_view_y(camera);
//Apply shake
var shake = power(shakeValue, 2) * shakePower;
camX += random_range(-shake, shake);
camY += random_range(-shake, shake);

camera_set_view_angle(camera, random_range(-shake, shake) * 0.5)
//Reduce shake
if (shakeValue > 0) shakeValue -= 0.1;