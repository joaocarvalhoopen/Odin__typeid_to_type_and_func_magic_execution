// you have to fill your own func_magic( ) with the same parameters.

package typeid_to_type

import "core:fmt"
import "base:intrinsics"
import "core:reflect"
import "base:runtime"


func_magic :: proc ( // Primitive part,
                     var_name : string,
                     $T       : typeid,
                     val      : T,
                     
                     // Field of struct part.
                     struct_any      : any = nil,
                     is_struct_field : bool = false,
                     struct_name     : string = "",
                     field_name      : string = "",
                     
                     // Base struct part.
                     base_struct_any  : any = nil,
                     base_struct_name : string = "",
                     base_field_name  : string = "" 
                    ) ->
                   ( res : any ) {
    
    if !is_struct_field {
        
        fmt.printfln( "var_name : %v", var_name )
        fmt.printfln( "var_type : %v", typeid_of( type_of( val ) ) )
        fmt.printfln( "val      : %v\n", val )
    } else {

        // Base struct in a hierarquical struct iwth structs inside structs.
        fmt.printfln( "base_struct_name         : %v", base_struct_name )
        fmt.printfln( "base_struct_type         : %v", base_struct_any.id )
        fmt.printfln( "base_struct_type derefed : %v", reflect.deref( base_struct_any ).id )
        fmt.printfln( "base_struct_field_name   : %v", base_field_name )

        // The current struct info
        fmt.printfln( "struct_var_name     : %v", struct_name )
        fmt.printfln( "struct_type         : %v", struct_any.id )
        fmt.printfln( "struct_type derefed : %v", reflect.deref( struct_any ).id )
        
        // The primitive fields inside the current struct info.
        fmt.printfln( "field_name  : %v", field_name )        
        fmt.printfln( "field_type  : %v", typeid_of( type_of( val ) ) )
        fmt.printfln( "field_val   : %v\n", val )

    }
    
    // res is can´t be a pointer to the stack, has to be a pointer to something on the heap.
    // That's the nature of any data type.
    res_val := new( bool )
    res_val^ = true
    res = res_val^
    return res
}

execute_func_magic_with_any_var :: proc ( var_any  : any,
                                          
                                          // struct part
                                          struct_any      : any = nil,
                                          is_struct_field : bool = false,
                                          struct_name     : string = "",
                                          field_name      : string = "", 

                                          base_struct_any  : any = nil,
                                          base_struct_name : string = "",
                                          base_field_name  : string = "",
                                          
                                          var_name := #caller_expression( var_any ) ) ->
                                        ( res : any ) {

    // fmt.printfln( "var_name : %s", var_name )
    
    switch type in var_any {
    
    // booleans
    case bool :
            // fmt.printfln( "in bool\n",  )
            value := ( ^bool )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case b8 :
            value := ( ^b8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case b16 :
            value := ( ^b16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case b32 : 
            value := ( ^b32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case b64 :
            value := ( ^b64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
    // integers
    case int :
            value := ( ( ^int )( var_any.data ) )^
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
   
    case i8 :
            value := ( ^i8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i16 :
            value := ( ^i16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i32 :
            value := ( ^i32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i64 :
            value := ( ^i64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i128 :
            value := ( ^i128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
    case uint :
            value := ( ^uint )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u8 :
            value := ( ^u8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u16 :
            value := ( ^u16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u32 :
            value := ( ^u32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u64 :
            value := ( ^u64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u128 :
            value := ( ^u128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case uintptr :
            value := ( ^uintptr )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // endian specific integers
    // little endian
    case i16le :
            value := ( ^i16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i32le :
            value := ( ^i32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i64le :
            value := ( ^i64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i128le :
            value := ( ^i128le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u16le :
            value := ( ^u16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u32le :
            value := ( ^u32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u64le :
            value := ( ^u64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u128le :
            value := ( ^u128le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // big endian
    case i16be :
            value := ( ^i16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i32be :
            value := ( ^i32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i64be :
            value := ( ^i64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case i128be :
            value := ( ^i128be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u16be :
            value := ( ^u16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u32be :
            value := ( ^u32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u64be :
            value := ( ^u64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case u128be : 
            value := ( ^u128be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // floating point numbers
    case f16 :
            value := ( ^f16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case f32 :
            value := ( ^f32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case f64 :
            value := ( ^f64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // endian specific floating point numbers
    // little endian
    case f16le :
            value := ( ^f16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case f32le :
            value := ( ^f32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case f64le : 
            value := ( ^f64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // big endian
    case f16be :
            value := ( ^f16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case f32be :
            value := ( ^f32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case f64be :
            value := ( ^f64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // complex numbers
    case complex32 :
            value := ( ^complex32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case complex64 :
            value := ( ^complex64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case complex128 : 
            value := ( ^complex128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // quaternion numbers
    case quaternion64 :
            value := ( ^quaternion64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case quaternion128 :
            value := ( ^quaternion128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case quaternion256 :
            value := ( ^quaternion256 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // signed 32 bit integer
	// represents a Unicode code point
	// is a distinct type to `i32`    
    case rune :
            value := ( ^rune )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
    // strings
    case string :
            value := ( ^string )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case cstring :
            value := ( ^cstring )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
    // raw pointer type
    case rawptr :
            value := ( ^rawptr )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
    // runtime type information specific type
    case typeid :
            value := ( ^typeid )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case any :
            value := ( ^any )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
        
        
        
        
    //
    //   [ ]primitive_types
    // 
        
    
    
    
    
    
    // booleans
    case [ ]bool :
            value := ( ^[ ]bool )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]b8 :
            value := ( ^[ ]b8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]b16 :
            value := ( ^[ ]b16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]b32 : 
            value := ( ^[ ]b32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]b64 :
            value := ( ^[ ]b64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
    // integers
    case [ ]int :
            value := ( ( ^[ ]int )( var_any.data ) )^
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
   
    case [ ]i8 :
            value := ( ^[ ]i8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i16 :
            value := ( ^[ ]i16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i32 :
            value := ( ^[ ]i32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i64 :
            value := ( ^[ ]i64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i128 :
            value := ( ^[ ]i128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
    case [ ]uint :
            value := ( ^[ ]uint )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u8 :
            value := ( ^[ ]u8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u16 :
            value := ( ^[ ]u16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u32 :
            value := ( ^[ ]u32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u64 :
            value := ( ^[ ]u64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u128 :
            value := ( ^[ ]u128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]uintptr :
            value := ( ^[ ]uintptr )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
    // endian specific integers
    // little endian
    case [ ]i16le :
            value := ( ^[ ]i16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i32le :
            value := ( ^[ ]i32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i64le :
            value := ( ^[ ]i64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i128le :
            value := ( ^[ ]i128le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u16le :
            value := ( ^[ ]u16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u32le :
            value := ( ^[ ]u32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u64le :
            value := ( ^[ ]u64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u128le :
            value := ( ^[ ]u128le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    // big endian
    case [ ]i16be :
            value := ( ^[ ]i16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i32be :
            value := ( ^[ ]i32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i64be :
            value := ( ^[ ]i64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]i128be :
            value := ( ^[ ]i128be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u16be :
            value := ( ^[ ]u16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u32be :
            value := ( ^[ ]u32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u64be :
            value := ( ^[ ]u64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]u128be : 
            value := ( ^[ ]u128be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // floating point numbers
    case [ ]f16 :
            value := ( ^[ ]f16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]f32 :
            value := ( ^[ ]f32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]f64 :
            value := ( ^[ ]f64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // endian specific floating point numbers
    // little endian
    case [ ]f16le :
            value := ( ^[ ]f16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]f32le :
            value := ( ^[ ]f32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]f64le : 
            value := ( ^[ ]f64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // big endian
    case [ ]f16be :
            value := ( ^[ ]f16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]f32be :
            value := ( ^[ ]f32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]f64be :
            value := ( ^[ ]f64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // complex numbers
    case [ ]complex32 :
            value := ( ^[ ]complex32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]complex64 :
            value := ( ^[ ]complex64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]complex128 : 
            value := ( ^[ ]complex128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // quaternion numbers
    case [ ]quaternion64 :
            value := ( ^[ ]quaternion64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]quaternion128 :
            value := ( ^[ ]quaternion128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]quaternion256 :
            value := ( ^[ ]quaternion256 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // signed 32 bit integer
	// represents a Unicode code point
	// is a distinct type to `i32`    
    case [ ]rune :
            value := ( ^[ ]rune )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
    // strings
    case [ ]string :
            value := ( ^[ ]string )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]cstring :
            value := ( ^[ ]cstring )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
    // raw pointer type
    case [ ]rawptr :
            value := ( ^[ ]rawptr )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
        // runtime type information specific type
    case [ ]typeid :
            value := ( ^[ ]typeid )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case [ ]any :
            value := ( ^[ ]any )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
    
        
        
        
        
        
    //
    //   ^primitive_types
    // 
        
    
    
    
    
    
    // booleans
    case ^bool :
            value := ( ^^bool )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^b8 :
            value := ( ^^b8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^b16 :
            value := ( ^^b16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^b32 : 
            value := ( ^^b32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^b64 :
            value := ( ^^b64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
    // integers
    case ^int :
            value := ( ^^int )( var_any.data )^
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
   
    case ^i8 :
            value := ( ^^i8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i16 :
            value := ( ^^i16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i32 :
            value := ( ^^i32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i64 :
            value := ( ^^i64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i128 :
            value := ( ^^i128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
    case ^uint :
            value := ( ^^uint )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u8 :
            value := ( ^^u8 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u16 :
            value := ( ^^u16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u32 :
            value := ( ^^u32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u64 :
            value := ( ^^u64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u128 :
            value := ( ^^u128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^uintptr :
            value := ( ^^uintptr )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // endian specific integers
    // little endian
    case ^i16le :
            value := ( ^^i16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i32le :
            value := ( ^^i32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i64le :
            value := ( ^^i64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i128le :
            value := ( ^^i128le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u16le :
            value := ( ^^u16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u32le :
            value := ( ^^u32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u64le :
            value := ( ^^u64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u128le :
            value := ( ^^u128le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // big endian
    case ^i16be :
            value := ( ^^i16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i32be :
            value := ( ^^i32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i64be :
            value := ( ^^i64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^i128be :
            value := ( ^^i128be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u16be :
            value := ( ^^u16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u32be :
            value := ( ^^u32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u64be :
            value := ( ^^u64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^u128be : 
            value := ( ^^u128be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // floating point numbers
    case ^f16 :
            value := ( ^^f16 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^f32 :
            value := ( ^^f32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^f64 :
            value := ( ^^f64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // endian specific floating point numbers
    // little endian
    case ^f16le :
            value := ( ^^f16le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^f32le :
            value := ( ^^f32le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^f64le : 
            value := ( ^^f64le )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // big endian
    case ^f16be :
            value := ( ^^f16be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^f32be :
            value := ( ^^f32be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^f64be :
            value := ( ^^f64be )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // complex numbers
    case ^complex32 :
            value := ( ^^complex32 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^complex64 :
            value := ( ^^complex64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^complex128 : 
            value := ( ^^complex128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // quaternion numbers
    case ^quaternion64 :
            value := ( ^^quaternion64 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^quaternion128 :
            value := ( ^^quaternion128 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^quaternion256 :
            value := ( ^^quaternion256 )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    
    // signed 32 bit integer
	// represents a Unicode code point
	// is a distinct type to `i32`    
    case ^rune :
            value := ( ^^rune )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
    
    // strings
    case ^string :
            value := ( ^^string )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^cstring :
            value := ( ^^cstring )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
    // raw pointer type
    case ^rawptr :
            value := ( ^^rawptr )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
        // runtime type information specific type
    case ^typeid :
            value := ( ^^typeid )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )

    case ^any :
            value := ( ^^any )( var_any.data )^ 
            return func_magic( var_name, type_of( value ), value, struct_any, is_struct_field, struct_name, field_name, base_struct_any, base_struct_name, base_field_name )
        
    
    
    // default
    case:
        {

            /*
            execute_func_magic_with_any_var :: proc ( var_any  : any,
                                                    
                                                    // struct part
                                                    struct_any      : any = nil,
                                                    is_struct_field : bool = false,
                                                    struct_name     : string = "",
                                                    field_name      : string = "", 
            
                                                    base_struct_any  : any = nil,
                                                    base_struct_name : string = "",
                                                    base_field_name  : string = "",
                                                    
                                                    var_name := #caller_expression( var_any ) ) ->
                                                    ( res : any )
            */


            // var_any.data

            // fmt.printfln( "reflected type var_any name   : %v", var_name )
            // fmt.printfln( "reflected type var_any typeid : %v", var_any.id )

            
            the_type := reflect.type_info_base( type_info_of( var_any.id ) )
            #partial switch real_type_ptr in the_type.variant {
            
            case reflect.Type_Info_Pointer:
            
                // fmt.printfln( "inside case reflect.Type_Info_Pointer .\n" )
                var_any_deref := reflect.deref( var_any )
                
                the_type_deref := reflect.type_info_base( type_info_of( var_any_deref.id ) )
                
                #partial switch real_type in the_type_deref.variant {
            
                    case reflect.Type_Info_Struct:
                        
                        // fmt.printfln( "inside case reflect.Type_Info_Struct .\n" )
                        fields_slice : #soa [ ]reflect.Struct_Field = reflect.struct_fields_zipped( var_any_deref.id )
                        for field in fields_slice {
                            
                            struct_name     : string             = var_name
                            struct_typeid   : typeid             = var_any.id 
                            field_name      : string             = field.name
                            field_type_info : ^runtime.Type_Info = field.type
                            field_type_id   : typeid             = field_type_info.id
                            
                            field_any : any = reflect.struct_field_value_by_name( var_any_deref, field_name )
                            
                            is_struct_field := true
                            
                            base_struct_any  : any    = var_any
                            base_struct_name : string = struct_name
                            base_field_name  : string = field_name

                            execute_func_magic_with_any_var( field_any,
                                                                
                                                            // struct part
                                                            var_any,
                                                            is_struct_field,
                                                            struct_name,
                                                            field_name,
                           
                                                            base_struct_any,
                                                            base_struct_name,
                                                            base_field_name
                                                            )
                        
                        } 
            
                        
                        // res is can´t be a pointer to the stack, has to be a pointer to something on the heap.
                        // That's the nature of any data type.
                        res_val := new( bool )
                        res_val^ = true
                        res = res_val^
                        return res
                    
                    
                    case:
                        fmt.printfln( "\nreflected type var_any_deref.id : %v not supported\n", var_any_deref.id )
                }
            
            case reflect.Type_Info_Struct:
                
                // fmt.printfln( "inside case reflect.Type_Info_Struct without pointer .\n" )
                fields_slice : #soa [ ]reflect.Struct_Field = reflect.struct_fields_zipped( var_any.id )
                for field in fields_slice {
                    
                    struct_name     : string             = var_name
                    struct_typeid   : typeid             = var_any.id 
                    field_name      : string             = field.name
                    field_type_info : ^runtime.Type_Info = field.type
                    field_type_id   : typeid             = field_type_info.id
                    
                    field_any : any = reflect.struct_field_value_by_name( var_any, field_name )
                    
                    is_struct_field := true
                    
                    execute_func_magic_with_any_var( field_any,
                                                        
                                                    // struct part
                                                    var_any,
                                                    is_struct_field,
                                                    struct_name,
                                                    field_name,
                                                    
                                                    base_struct_any,
                                                    base_struct_name,
                                                    base_field_name
                                                   )
                
                } 
    
                
                // res is can´t be a pointer to the stack, has to be a pointer to something on the heap.
                // That's the nature of any data type.
                res_val := new( bool )
                res_val^ = true
                res = res_val^
                return res
    
                
            case:
                fmt.printfln( "\nreflected type var_any.id : %v not supported 2\n", var_any.id )
            
/*
            case reflect.Type_Info_Union:
                text = format_union(value)
     
            case reflect.Type_Info_Map:           
                text = format_map(value)
*/          
            
            }



            fmt.printfln( "\nERROR: Type for any value not found %v \n", var_any.id )

            // res is can´t be a pointer to the stack, has to be a pointer to something on the heap.
            // That's the nature of any data type.
            res_val := new( bool )
            res_val^ = false
            
            res = res_val^
            return res
        }
        
    }

}


Car :: struct {
    
    brand        : string,
    color        : string,
    cc           : int,
    num_of_doors : u8,
    is_car_fast  : bool,    
}

Car_Pair :: struct {
    
    car_1        : Car,
    car_2        : Car,
    num_of_cars  : int,
}

test_execute_func_magic_with_any_var :: proc ( ) {
    
    
    a : bool = true
    b : any = a
    
    res_1 := execute_func_magic_with_any_var( b )

    fmt.printfln( "res_1.data : %v", ( ^bool )( res_1.data )^ )
    fmt.printfln( "res_1.id   : %v\n", res_1.id )
    
    c : int = 10
    d : any = c
    
    res_2 := execute_func_magic_with_any_var( d )

    fmt.printfln( "res_2 : %v\n", res_2 )
    
    e : [ ]bool = { true, false, true }
    f : any = e
    
    res_3 := execute_func_magic_with_any_var( f )

    fmt.printfln( "res_3 : %v\n", res_3 )
    
    g : bool = true 
    h : any = & g
    
    res_4 := execute_func_magic_with_any_var( h )
    
    fmt.printfln( "res_4 : %v\n", res_4 )
    
    
    car_1 := Car{
        
        brand        = "Opel",
        color        = "Gray",
        cc           = 1000,
        num_of_doors = 5,
        is_car_fast  = false,    
    }

    i : any = & car_1
    
    res_5 := execute_func_magic_with_any_var( i )
    
    fmt.printfln( "res_5 : %v\n", res_5 )

    
    car_2 := Car{
        
        brand        = "Wolkswagen",
        color        = "Blue",
        cc           = 2000,
        num_of_doors = 3,
        is_car_fast  = true,    
    }
    
    car_pair := Car_Pair {
        
        car_1 = car_1,
        car_2 = car_2,
        num_of_cars = 2,
    }
    
    j : any = & car_pair
    
    res_6 := execute_func_magic_with_any_var( j )
        
    fmt.printfln( "res_6 : %v\n", res_6 )
    
}
