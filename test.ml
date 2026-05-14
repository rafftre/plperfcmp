let counter = ref 100000000 in

while !counter > 0 do
  decr counter
done

let () = print_endline "Done"
