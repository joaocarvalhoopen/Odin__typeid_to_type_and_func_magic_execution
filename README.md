# Odin - typeid to type and func_magic execution
Some little bits of magic and more magic in Odin :-)

## Description
This allow you to execute a function with a concrete type for a any variable defined with a typeid that can be of the kind of all the primitive:

``` Odin
// ex:

int
```

all the pointer primitive types: 

``` Odin
//ex: 

^int
```

all the slices of primitive types:

``` Odin
//ex:

[ ]int
```

all the structs of primitive type:

``` Odin
// ex:

Car :: struct {
    
    brand        : string,
    color        : string,
    cc           : int,
    num_of_doors : u8,
    is_car_fast  : bool,    
}
```

all the struct of primtive types with struct inside them that also only have primitive types:

``` Odin
// ex:

Car_Pair :: struct {
    
    car_1        : Car,
    car_2        : Car,
    num_of_cars  : int,
}

```

## How can you call it

``` Odin 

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
```

## The function that is called that you can customize is as follows

``` Odin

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

```

## And the output of the previous functions is

Execution of test_execute_func_magic_with_any_var( )

``` bash

(base) joaocarvalho@soundofsilence:~/zed_editor/execute_magic_on_any_var> make run
./bla.exe


Begin execute_func_magic_with_any_var( ) ...


var_name : b
var_type : bool
val      : true

res_1.data : true
res_1.id   : bool

var_name : d
var_type : int
val      : 10

res_2 : true

var_name : f
var_type : []bool
val      : [true, false, true]

res_3 : true

var_name : h
var_type : ^bool
val      : 0x7FFD823FFE6E

res_4 : true

base_struct_name         : i
base_struct_type         : ^Car
base_struct_type derefed : Car
base_struct_field_name   : brand
struct_var_name     : i
struct_type         : ^Car
struct_type derefed : Car
field_name  : brand
field_type  : string
field_val   : Opel

base_struct_name         : i
base_struct_type         : ^Car
base_struct_type derefed : Car
base_struct_field_name   : color
struct_var_name     : i
struct_type         : ^Car
struct_type derefed : Car
field_name  : color
field_type  : string
field_val   : Gray

base_struct_name         : i
base_struct_type         : ^Car
base_struct_type derefed : Car
base_struct_field_name   : cc
struct_var_name     : i
struct_type         : ^Car
struct_type derefed : Car
field_name  : cc
field_type  : int
field_val   : 1000

base_struct_name         : i
base_struct_type         : ^Car
base_struct_type derefed : Car
base_struct_field_name   : num_of_doors
struct_var_name     : i
struct_type         : ^Car
struct_type derefed : Car
field_name  : num_of_doors
field_type  : u8
field_val   : 5

base_struct_name         : i
base_struct_type         : ^Car
base_struct_type derefed : Car
base_struct_field_name   : is_car_fast
struct_var_name     : i
struct_type         : ^Car
struct_type derefed : Car
field_name  : is_car_fast
field_type  : bool
field_val   : false

res_5 : true

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_1
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : brand
field_type  : string
field_val   : Opel

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_1
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : color
field_type  : string
field_val   : Gray

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_1
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : cc
field_type  : int
field_val   : 1000

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_1
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : num_of_doors
field_type  : u8
field_val   : 5

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_1
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : is_car_fast
field_type  : bool
field_val   : false

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_2
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : brand
field_type  : string
field_val   : Wolkswagen

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_2
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : color
field_type  : string
field_val   : Blue

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_2
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : cc
field_type  : int
field_val   : 2000

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_2
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : num_of_doors
field_type  : u8
field_val   : 3

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : car_2
struct_var_name     : field_any
struct_type         : Car
struct_type derefed : Car
field_name  : is_car_fast
field_type  : bool
field_val   : true

base_struct_name         : j
base_struct_type         : ^Car_Pair
base_struct_type derefed : Car_Pair
base_struct_field_name   : num_of_cars
struct_var_name     : j
struct_type         : ^Car_Pair
struct_type derefed : Car_Pair
field_name  : num_of_cars
field_type  : int
field_val   : 2

res_6 : true



...end execute_func_magic_with_any_var( ) .

```

## License
MIT Open Source License

## Have fun
Best regards, <br>
Joao Carvalho
