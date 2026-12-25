
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :native)
      :modules $ []
  :files $ {} $ 'app.main
    %{} 'FileEntry
      :defs $ {}
        '*words $ %{} 'CodeEntry
          :code $ quote $ defref *words
            ->
              let
                  path |./target/words_alpha.txt
                match
                  .read-text $ fs:path path
                  (:ok text) text
                  (:err message)
                    raise $ str-spaced "|Could not read dictionary" path message
              , trim split-lines
          :schema $ quote $ Ref (List String)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (println |Started.) (run-task!)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (println |Reloaded.) (run-task!)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'run-task! $ %{} 'CodeEntry
          :code $ quote $ defn run-task! ()
            -> @*words
              filter $ fn (word)
                if
                  < (.len word) 7
                  let
                      i-pos $ .unwrap-or (.find-index word |i) -1
                      p-pos $ .unwrap-or (.find-index word |p) -1
                      c-pos $ .unwrap-or (.find-index word |c) -1
                    <= 0 i-pos p-pos c-pos
                  , false
              join-string &newline
              println
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main
