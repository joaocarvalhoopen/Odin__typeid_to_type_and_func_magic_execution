package main

import "core:fmt"
// import "base:intrinsics"
// import "base:runtime"

import ty "./typeid_to_type"




main :: proc (  ) {
   
    fmt.printfln( "\n\nBegin execute_func_magic_with_any_var( ) ...\n\n" )
   
    ty.test_execute_func_magic_with_any_var( )
    
    fmt.printfln( "\n\n...end execute_func_magic_with_any_var( ) .\n\n" )
    
}
    
    
    
    
    
    
/*   
    
    a : int = 1
    b : any = a

    
    
    ```
    a_1 : #type( int  ) 
    b_1 :intrinsics.type_core_type(  int )
    
    format_basic :: proc(value: any) -> string { // {{{
         data := mem.any_to_bytes(value)
         return format_bytes(data)
    }
    
    // []^Type_Info
    runtime.type_table   <--- the compiler type table
     
    type_of()
    typeid_of()
    type_info_of()
    
    and 
    
    the_type := reflect.type_info_base(type_info_of(value.id))
    switch real_type in the_type.variant {
    case reflect.Type_Info_Any:              text = format_value_small(value, level + 1)

    ```
    
    Then we "just" a way to trick the compiler into thinking that a specific dynamic type is one of the types of the type_table, but we can do that because that is runtime and the compiler executes before, or better at compile time, and the asm code that has to be written to interpret the correct type memory bytes is not generated and not written into the program  so it cannot interpret the type.
    
    Thank you very much @ulti
    Best regards,   
        
        
    
    c : Bla
    
    // a2 := runtime.Type_Info
    
    f : intrinsics.type_core_type(  int )
    
    
    for type_info_ptr in runtime.type_table { 
    
        // []^Type_Info
    
        fmt.printfln( "%v\n", type_info_ptr )
    
    }
    
    //  fmt.printfln( "%v", typeid_of( type_of( bla ) ) )
  
*/
