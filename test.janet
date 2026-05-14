(defn mytest [n]
  (var i n)
  (while (> i 0)
    (-- i))
  (print "Done"))

(mytest 100000000)
