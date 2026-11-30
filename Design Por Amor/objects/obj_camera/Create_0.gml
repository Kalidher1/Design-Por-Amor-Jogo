view_width = 1920/4
view_height = 1080/4

window_scale = global.resolutionScale

new_view_width = view_width*window_scale
new_view_height = view_height*window_scale

window_set_size(new_view_width,new_view_height)
window_center()

surface_resize(application_surface,new_view_width,new_view_height)

cur_x = 0
cur_y = 0