age += 1;

y -= float_speed * (delta_time / 1000000);

if (age <= fade_in_frames) {
    alpha = age / fade_in_frames;
} else if (age >= lifetime_total - fade_out_frames) {
    alpha = clamp((lifetime_total - age) / fade_out_frames, 0, 1);
} else {
    alpha = 1;
}

if (age >= lifetime_total) {
    instance_destroy();
}