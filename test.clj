(defn mytest [n]
  (let [i (atom n)]
    (while (> @i 0)
      (swap! i dec))
    (println "Done")))

(mytest 100000000)
