; x86_64 System V ABI:
; parameters:
; 1st	RDI
; 2nd	RSI
; 3rd	RDX
; 4th	RCX
; 5th	R8
; 6th	R9
; return: RAX

; param: none
; return: handle (void*)
extern window_create_handle
; param: handle
; return: none
extern window_destroy
; param: handle, width, height, title
; return: result (int, 0 == SUCCESS)
extern window_create
; param: handle, title
; return: result
extern window_set_title
; param: handle, width, height
; return: result
extern window_set_size
; param: handle
; return: boolean (0 == should close)
extern window_is_open
; param: handle
; return: result
extern window_poll_events
; param: handle
; return: result
extern window_make_opengl_context
; param: handle
; return: result
extern window_swap_buffers
; param: handle, interval
; return: result
extern window_swap_interval
; param: handle
; return: backend (0 == WIN32, 1 == X11, 2 == WL)
extern window_get_backend
; param: handle, data (void*)
; returns: previous data (void*)
extern window_set_user_data

; event callback handler:
; see: window-c/include/window_input_c.h

; param: handle, callback 
; returns: none
extern window_set_key_event
extern window_set_button_event
extern window_set_dblclk_event
extern window_set_mouse_event
extern window_set_vscroll_event
extern window_set_hscroll_event
extern window_set_size_event

; param: handle, const char*
; returns: none
extern window_set_appname
; param: handle, int major, int minor
; returns: none
extern window_set_glversion
