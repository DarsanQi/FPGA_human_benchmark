vlib work
vlog ../src/MouseWithKeyboard/Keyboard_Code_To_Signals.v
vsim code_to_signal

add wave last_data_received key_pressed reset enter_pressed

proc send_byte {code} {
    force last_data_received $code
    force key_pressed 0
    run 10ns
    force key_pressed 1
    run 10ns
    force key_pressed 0
    run 10ns
}

force reset 1
send_byte 16#00
force reset 0

# Enter make, then its two-byte break. Inspect enter_pressed after each byte.
send_byte 16#5A
send_byte 16#F0
send_byte 16#5A
