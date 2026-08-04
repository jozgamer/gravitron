global.botao[0] = keyboard_check_pressed(vk_enter) 
    or gamepad_button_check_pressed(0,gp_face1)
    or joystick_check_button(1,2)
global.direcao[0] = keyboard_check_pressed(vk_right) 
    or gamepad_axis_value(0,0) > 0.75  
    or gamepad_axis_value(0,2) > 0.75
    or gamepad_button_check_pressed(0,gp_padr)
    //or joystick_direction(1) = vk_numpad6
    or joystick_xpos(1) > 0.75
    or joystick_zpos(1) > 0.75
global.direcao[1] = keyboard_check_pressed(vk_up) 
    or gamepad_axis_value(0,1) > 0.75  
    or gamepad_axis_value(0,3) > 0.75
    or gamepad_button_check_pressed(0,gp_padu)
    //or joystick_direction(1) = vk_numpad8
    or joystick_ypos(1) < -0.75
    or joystick_rpos(1) < -0.75
global.direcao[2] = keyboard_check_pressed(vk_left) 
    or gamepad_axis_value(0,0) < -0.75  
    or gamepad_axis_value(0,2) < -0.75
    or gamepad_button_check_pressed(0,gp_padl)
    //or joystick_direction(1) = vk_numpad4
    or joystick_xpos(1) < -0.75
    or joystick_zpos(1) < -0.75
    
global.direcao[3] = keyboard_check_pressed(vk_down) 
    or gamepad_axis_value(0,1) < -0.75 
    or gamepad_axis_value(0,3) < -0.75
    or gamepad_button_check_pressed(0,gp_padd)
    //or joystick_direction(1) = vk_numpad2
    or joystick_ypos(1) > 0.75
    or joystick_rpos(1) > 0.75
    
global.botaoPressionado[0] = global.botao[0] and !global.botaoAnterior[0] 
global.botaoAnterior[0] = global.botao[0] 

for (i = 0; i < 4; i++) {
    global.direcaoPressionada[i] = global.direcao[i] and !global.direcaoAnterior[i]
    global.direcaoAnterior[i] = global.direcao[i]
}
