if (!PaneGetMinimized())
{
    UIFrameDraw();
}

/// REMOVE ON FINAL BUILD
if (keyboard_check_pressed(vk_f2))
{
    screen_save($"screenshots/screenshot_{current_year}_{current_month}_{current_day}_{current_hour}_{current_minute}_{current_second}_{current_time}.png");
}