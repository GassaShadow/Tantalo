view_enabled = true;
view_visible[0] = true;
camera = camera_create_view(0, 0, 1280, 720);
view_set_camera(0, camera);
//Screen shake
shakePower = 5;
shakeValue = 0;

global.camera = id;