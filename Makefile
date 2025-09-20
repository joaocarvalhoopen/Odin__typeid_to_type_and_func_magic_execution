all:
	odin build . -out:typeid_to_type_func_magic_execution.exe -o:speed

clean:
	rm -f ./typeid_to_type_func_magic_execution.exe

run:
	./typeid_to_type_func_magic_execution.exe
