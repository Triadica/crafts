
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |touch-control/ |respo.calcit/ |triadica-space/ |quaternion/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        '*triangle-counter $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *triangle-counter 0
          :examples $ []
          :schema $ quote $ Ref Number
        'RollingVertexAttribute $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion RollingVertexAttribute Number (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'TabField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion TabField Tag (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'build-connections $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn build-connections (dots)
            -> dots
              mapcat $ fn (d1)
                -> dots $ map $ fn (d2) ([] d1 d2)
              filter $ fn (ab)
                not= (nth ab 0) (nth ab 1)
          :examples $ []
          :schema $ quote $ Fn
            List $ List Number
            -> $ List $ List (List Number)
        'comp-3d-cycloid-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-3d-cycloid-demo ()
            let
                r1 $ * 120 $ js-ffi.browser/random
                r2 $ * 100 $ js-ffi.browser/random
                r3 $ * 80 $ js-ffi.browser/random
                v1 $ * 0.04 $ js-ffi.browser/random
                v2 $ * 0.08 $ js-ffi.browser/random
                v3 $ * 0.16 $ js-ffi.browser/random
              group ({})
                comp-segments-curves $ triadica.comp.segments/SegmentsCurvesProps :fragment-shader
                  Some $ inline-shader |3d-cycloid.frag
                  , :curves $ []
                    -> (range 2400)
                      map $ fn (idx)
                        let
                            t1 $ * v1 idx
                            t2 $ * v2 idx
                            t3 $ * v3 idx
                            p1 $ []
                              * r1 $ cos t1
                              , 0 $ * r2 (sin t1)
                            p2 $ []
                              * r2 $ cos t2
                              , 0 $ * r2 (sin t2)
                            p3 $ [] 0
                              * r3 $ cos t3
                              * r3 $ sin t3
                          assert-type
                            {}
                              :position $ v+ p1 p2 p3
                              :width 0.8
                            Map Tag triadica.alias/PackedValue
                comp-button
                  {} (:size 2)
                    :position $ [] 0 40 0
                    :color $ [] 0.24 0.8 0.5
                  fn (e d!)
                    d! (triadica.global/DispatchOp :action :inc) (any:box &unit)
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi :state)
        'comp-calcite-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-calcite-demo ()
            let
                size 12
                step 200
                inserted 24
                ss $ sin $ * &PI (/ 78 180)
                cs $ cos $ * &PI (/ 78 180)
                step-ss $ * step ss
                from -2000
                to 2000
                delta $ * (- to from)
                  cos $ * &PI $ / 78.5 180
                base $ range size
              group ({}) (comp-axis)
                comp-tube $ triadica.comp.line/TubeProps :circle-step (Some 5) :radius (Some 2.4) :vertex-shader
                  Some $ inline-shader |calcit.vert
                  , :fragment-shader
                    Some $ inline-shader |calcit.frag
                    , :normal0
                      Some $ [] 1 2 0
                      , :curve $ triadica.comp.line/CurveInput :multi
                        concat
                          -> base $ mapcat $ fn (z-idx)
                            -> base $ map $ fn (y-idx)
                              interpolate-line-positions
                                [] from (* step y-idx) (* step z-idx)
                                [] to (* step y-idx) (* step z-idx)
                                , inserted
                          -> base $ mapcat $ fn (x-idx)
                            -> base $ map $ fn (y-idx)
                              interpolate-line-positions
                                []
                                  +
                                    + (* step x-idx) 0
                                    * (/ size 10)
                                      * y-idx $ / delta size
                                  * step y-idx
                                  , from
                                []
                                  +
                                    - (* step x-idx) 0
                                    noted "|magic value..." $ * (/ size 10)
                                      * y-idx $ / delta size
                                  * step y-idx
                                  , to
                                , inserted
                          -> base $ mapcat $ fn (x-idx)
                            -> base $ map $ fn (z-idx)
                              interpolate-line-positions
                                []
                                  - (* step x-idx) delta
                                  , from $ * step z-idx
                                []
                                  + (* step x-idx) delta
                                  , to $ * step z-idx
                                , inserted
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-christmas-tree-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-christmas-tree-demo ()
            comp-strip-light $ triadica.comp.bunch/StripLightProps :dot-radius (Some 1) :gravity
              Some $ [] 0 -0.004 0
              , :lines $ strip-group
                ->
                  [] ([] 0 0 0) ([] 600 0 100) ([] 200 0 500) ([] -100 0 -400) ([] 400 0 700)
                  map $ fn (base)
                    let
                        level $ + 7 $ floor
                          * 5 $ js-ffi.browser/random
                        size0 6
                        r0 50
                        top 400
                        down 50
                        thickness 120
                      strip-group $ -> (range level)
                        mapcat $ fn (l-idx)
                          let
                              size $ + size0 $ * 3 l-idx
                            -> (range size)
                              map $ fn (idx)
                                let
                                    angle $ * 2 &PI $ / idx size
                                    up $ - top $ * l-idx down
                                    r $ + r0 $ * l-idx 20
                                  strip-leaf $ triadica.comp.bunch/StripEndpoints :from
                                    &v+ base $ [] 0 up 0
                                    , :to $ &v+ base
                                      []
                                        * r $ cos angle
                                        - up thickness
                                        * r $ sin angle
                        conj $ strip-leaf $ triadica.comp.bunch/StripEndpoints :from
                          v+ base $ [] 0 -200 0
                          , :to
                            v+ base $ [] 0 top 0
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-city-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-city-demo ()
            let
                base-list $ range 14
                block 600
                x-width 200
                z-width 300
                y-width 20
                mk-v $ fn (pos left)
                  fn-type $ Fn (List Number) Number $ -> triadica.alias/PackedTree
                  packed-node $ assert-type
                    {} (:position pos) (:left left)
                    Map Tag triadica.alias/PackedValue
              object $ triadica.alias/ObjectSpec :draw-mode :triangles :vertex-shader (inline-shader |city.vert) :fragment-shader (inline-shader |city.frag) :packed-attrs $ Some
                packed-list $ -> base-list $ map
                  fn (x-idx)
                    packed-list $ -> base-list $ map
                      fn (z-idx)
                        let
                            n $ floor $ pow
                              * 20 $ js-ffi.browser/random
                              , 1.5
                            height $ * n y-width
                          packed-list $ -> (range n)
                            map $ fn (level)
                              let
                                  h $ * level y-width
                                  p0 $ [] (* block x-idx) h $ * block z-idx
                                  p1 $ []
                                    + x-width $ * block x-idx
                                    , h $ * block z-idx
                                  p2 $ [] (* block x-idx) h $ + z-width (* block z-idx)
                                  p3 $ []
                                    + x-width $ * block x-idx
                                    , h $ + z-width (* block z-idx)
                                  p4 $ update p0 1 $ fn (a) (+ a y-width)
                                  p5 $ update p1 1 $ fn (a) (+ a y-width)
                                  p6 $ update p2 1 $ fn (a) (+ a y-width)
                                  p7 $ update p3 1 $ fn (a) (+ a y-width)
                                packed-list $ []
                                  packed-list $ []
                                    mk-v p0 $ .unwrap $ nth p0 0
                                    mk-v p1 $ .unwrap $ nth p1 0
                                    mk-v p4 $ .unwrap $ nth p4 0
                                    mk-v p1 $ .unwrap $ nth p1 0
                                    mk-v p4 $ .unwrap $ nth p4 0
                                    mk-v p5 $ .unwrap $ nth p5 0
                                  packed-list $ []
                                    mk-v p1 $ .unwrap $ nth p1 2
                                    mk-v p3 $ .unwrap $ nth p3 2
                                    mk-v p5 $ .unwrap $ nth p5 2
                                    mk-v p3 $ .unwrap $ nth p3 2
                                    mk-v p5 $ .unwrap $ nth p5 2
                                    mk-v p7 $ .unwrap $ nth p7 2
                                  packed-list $ []
                                    mk-v p3 $ .unwrap $ nth p3 0
                                    mk-v p2 $ .unwrap $ nth p2 0
                                    mk-v p7 $ .unwrap $ nth p7 0
                                    mk-v p2 $ .unwrap $ nth p2 0
                                    mk-v p7 $ .unwrap $ nth p7 0
                                    mk-v p6 $ .unwrap $ nth p6 0
                                  packed-list $ []
                                    mk-v p2 $ .unwrap $ nth p2 2
                                    mk-v p0 $ .unwrap $ nth p0 2
                                    mk-v p6 $ .unwrap $ nth p6 2
                                    mk-v p0 $ .unwrap $ nth p0 2
                                    mk-v p6 $ .unwrap $ nth p6 2
                                    mk-v p4 $ .unwrap $ nth p4 2
                                  packed-list $ []
                                    mk-v p4 $ .unwrap $ nth p4 1
                                    mk-v p5 $ .unwrap $ nth p5 1
                                    mk-v p7 $ .unwrap $ nth p7 1
                                    mk-v p4 $ .unwrap $ nth p4 1
                                    mk-v p7 $ .unwrap $ nth p7 1
                                    mk-v p6 $ .unwrap $ nth p6 1
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :js-ffi)
        'comp-connections-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-connections-demo ()
            let
                connections $ build-connections $ map dots
                  fn (d) (v-scale d 100)
              comp-tube $ triadica.comp.line/TubeProps :circle-step (Some 20) :radius (Some 1) :vertex-shader
                Some $ inline-shader |connections.vert
                , :fragment-shader
                  Some $ inline-shader |connections.frag
                  , :normal0
                    Some $ [] 1 2 0
                    , :curve $ triadica.comp.line/CurveInput :multi
                      -> connections $ map $ fn (line)
                        []
                          packed-pos $ .unwrap $ nth line 0
                          packed-pos $ v-scale
                            &v+
                              .unwrap $ nth line 0
                              .unwrap $ nth line 1
                            , 0.5
                          packed-pos $ .unwrap $ nth line 1
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-container (store)
            group ({})
              if (not hide-tabs?)
                comp-demo-tabs $ :tab store
                group $ {}
              match (:tab store)
                :axis $ comp-axis
                :wave $ object $ triadica.alias/ObjectSpec :draw-mode :line-strip :vertex-shader (inline-shader |wave.vert) :fragment-shader (inline-shader |wave.frag) :attributes
                  Some $ {} $ :idx (range 100000)
                :tube $ comp-tube-demo
                :mesh $ comp-mesh-demo
                :fibers $ comp-fibers-demo
                :connections $ comp-connections-demo
                :rolling-light $ comp-rolling-light
                :plastic $ comp-plastic-demo
                :rings $ comp-rings-demo
                :mooncake $ comp-mooncake-demo
                :calcite $ comp-calcite-demo
                :city $ comp-city-demo
                :dianthus $ comp-dianthus-demo
                :christmas-tree $ comp-christmas-tree-demo
                :wistaria $ comp-wistaria-demo
                :spiral-tree $ comp-spiral-tree-demo
                :spiral-branches $ comp-spiral-branches-demo
                :jakc-tree $ comp-jakc-tree
                :snowflakes $ comp-snowflakes-demo
                :dense-tree $ comp-dense-tree-demo
                :dandelions $ comp-dandelions-demo
                :whirlpool $ comp-whirlpool
                :3d-cycloid $ comp-3d-cycloid-demo
                _ $ do
                  js/console.warn "|Unknown tab:" $ :tab store
                  comp-axis
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> triadica.global/SceneTree) (:features :io :js-ffi :state)
        'comp-demo-tabs $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-demo-tabs (selected)
            comp-tabs tab-entries
              triadica.comp.tabs/TabsProps :position ([] -40 0 0) :selected $ Some selected
              , on-tab-change
          :examples $ []
          :schema $ quote $ Fn Tag (-> triadica.global/SceneTree) (:features :io :js-ffi :state)
        'comp-dianthus-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-dianthus-demo ()
            let
                mk-v $ fn (pos a)
                  fn-type $ Fn (List Number) Number $ -> triadica.alias/PackedTree
                  packed-node $ assert-type
                    {} (:position pos) (:a a)
                    Map Tag triadica.alias/PackedValue
              object $ triadica.alias/ObjectSpec :draw-mode :triangles :vertex-shader (inline-shader |dianthus.vert) :fragment-shader (inline-shader |dianthus.frag) :packed-attrs $ Some
                let
                    dr 0.1
                    da 0.06
                    s-step 80
                  packed-list $ -> (range 600)
                    map $ fn (idx)
                      packed-list $ -> (range s-step)
                        map $ fn (s-idx)
                          let
                              radius $ * dr idx
                              radius-next $ + radius dr
                              angle $ * da idx
                              angle-next $ + angle da
                              s-r $ &/ s-idx s-step
                              a $ + 1 $ * 0.02
                                noise-2d radius $ * 8 angle
                              a-next $ + 1 $ * 0.02
                                noise-2d radius-next $ * 8 angle-next
                              v0 $ []
                                * radius $ cos angle
                                , 100 $ * radius (sin angle)
                              v1 $ []
                                * radius-next $ cos angle-next
                                , 100 $ * radius-next (sin angle-next)
                              p0 $ v-scale v0 $ * a (/ s-idx s-step)
                              p1 $ v-scale v1 $ * a-next (/ s-idx s-step)
                              p2 $ v-scale v0 $ * a
                                / (inc s-idx) s-step
                              p3 $ v-scale v1 $ * a-next
                                / (inc s-idx) s-step
                            packed-list $ [] (mk-v p0 a) (mk-v p1 a-next) (mk-v p2 a) (mk-v p1 a-next) (mk-v p2 a) (mk-v p3 a-next)
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :js-ffi)
        'comp-fibers-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-fibers-demo ()
            let
                segments 20
              comp-tube $ triadica.comp.line/TubeProps :circle-step (Some 20) :radius (Some 1) :vertex-shader
                Some $ inline-shader |fibers.vert
                , :fragment-shader
                  Some $ inline-shader |fibers.frag
                  , :curve $ triadica.comp.line/CurveInput :multi
                    -> fibers-grid $ map $ fn (xy)
                      -> (range segments)
                        map $ fn (idx)
                          let
                              x $ .unwrap $ nth xy 0
                              y $ .unwrap $ nth xy 1
                              ratio $ / idx segments
                              rr $ + 0.1 $ * ratio ratio
                              decay $ - 1 $ /
                                + (pow x 2) (pow y 2)
                                , 500
                            assert-type
                              {}
                                :position $ [] (* 40 idx decay)
                                  +
                                    * 0.4 $ * idx idx
                                    * x 20 rr
                                  +
                                    * 40 $ sin $ * 0.1 idx
                                    * y 20 rr
                                :idx ratio
                                :xy xy
                              Map Tag triadica.alias/PackedValue
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-mesh-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-mesh-demo ()
            let
                r 100
                da $ * &PI 0.01
                pieces 4
                d-theta $ / (* &PI 2) pieces
                segments 16
                lines-grid $ ->
                  range
                    inc $ negate pieces
                    , pieces
                  mapcat $ fn (i)
                    ->
                      range
                        inc $ negate pieces
                        , pieces
                      map $ fn (j) ([] i j)
                curves $ -> lines-grid $ map
                  fn (base)
                    -> (range segments)
                      map $ fn (idx)
                        let
                            a0 0
                            angle $ + a0 $ * idx da
                            ri $ + 16 $ / (* r idx) segments
                          packed-pos $ []
                            + $ * 80 $ .unwrap (nth base 0)
                            * idx 10
                            + $ * 80 $ .unwrap (nth base 1)
                vertices $ -> curves $ mapcat
                  fn (curve)
                    ->
                      triadica.comp.line/build-tube-points curve 16 ([] 0 0 1) 7
                      mapcat identity
                      mapcat identity
              object $ triadica.alias/ObjectSpec :draw-mode :triangles :vertex-shader (inline-shader |mesh.vert) :fragment-shader (inline-shader |mesh.frag) :packed-attrs $ Some
                packed-list $ map vertices $ fn (di)
                  let
                      idx $ triangle-idx!
                    packed-node $ assoc di :idx $ floor
                      - (/ idx 3) 3
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi :state)
        'comp-mooncake-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-mooncake-demo ()
            object $ triadica.alias/ObjectSpec :draw-mode :triangles :vertex-shader (inline-shader |mooncake.vert) :fragment-shader (inline-shader |mooncake.frag) :packed-attrs $ Some
              let
                  dots 800
                  r 200
                  twine-r $ * r 0.06
                  down-face $ ->
                    range $ inc dots
                    map $ fn (d-idx)
                      let
                          angle $ * 2 &PI $ / d-idx dots
                          twine-angle $ * 16 angle
                        &v+
                          []
                            * r $ cos angle
                            , 0 $ * r $ sin angle
                          []
                            * twine-r $ cos twine-angle
                            , 0 $ * twine-r $ sin twine-angle
                  up-face $ map down-face $ fn (p)
                    &v+ p $ [] 0 80 0
                packed-list $ []
                  packed-list $ map (wind-pieces up-face down-face)
                    fn (quad)
                      packed-list $ map quad pos-map->packed
                  packed-list $ map
                    connect-pieces down-face $ [] 0 0 0
                    fn (tri)
                      packed-list $ map tri pos-map->packed
                  packed-list $ map
                    connect-pieces-dense up-face $ [] 0 80 0
                    fn (part)
                      packed-list $ map part $ fn (quad)
                        packed-list $ map quad pos-map->packed
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :js-ffi)
        'comp-plastic-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-plastic-demo ()
            let
                base 4000
                bound 200
                triangles $ -> (range 4000)
                  map $ fn (i)
                    let
                        p0 $ map (rand-point base)
                          fn (p)
                            - p $ * 0.5 base
                      []
                        &v+ p0 $ rand-point bound
                        &v+ p0 $ rand-point bound
                        &v+ p0 $ rand-point bound
              object $ triadica.alias/ObjectSpec :draw-mode :triangles :vertex-shader (inline-shader |plastic.vert) :fragment-shader (inline-shader |plastic.frag) :packed-attrs $ Some
                packed-list $ -> triangles $ map
                  fn (triangle)
                    let
                        p1 $ .unwrap $ nth triangle 0
                        p2 $ .unwrap $ nth triangle 1
                        p3 $ .unwrap $ nth triangle 2
                        normal $ v-normalize $ v-cross (&v- p2 p1) (&v- p3 p1)
                      packed-list $ []
                        packed-node $ assert-type
                          {} (:position p1) (:normal normal)
                          Map Tag triadica.alias/PackedValue
                        packed-node $ assert-type
                          {} (:position p2) (:normal normal)
                          Map Tag triadica.alias/PackedValue
                        packed-node $ assert-type
                          {} (:position p3) (:normal normal)
                          Map Tag triadica.alias/PackedValue
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-rings-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-rings-demo ()
            comp-brush $ triadica.comp.line/BrushProps :draw-mode (Some :triangles) :vertex-shader
              Some $ inline-shader |rings.vert
              , :fragment-shader
                Some $ inline-shader |rings.frag
                , :brush
                  Some $ [] 6 6
                  , :curve $ triadica.comp.line/CurveInput :multi
                    let
                        segments 80
                      -> (range 24)
                        map $ fn (idx)
                          let
                              r $ + 24 $ * (js-ffi.browser/random) 320
                            ->
                              range $ inc segments
                              map $ fn (s-idx)
                                let
                                    angle $ / (* s-idx 2 &PI) segments
                                  assert-type
                                    {}
                                      :position $ []
                                        * r $ cos angle
                                        * r $ sin angle
                                        * 80 idx
                                      :idx idx
                                    Map Tag triadica.alias/PackedValue
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :js-ffi)
        'comp-rolling-light $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-rolling-light ()
            let
                rings $ map
                  [] ([] 1 1 1) ([] 1 -1 2) ([] -1 -2 2) ([] -1 4 2) ([] -3 10 -2) ([] -3 1 -7) ([] -1 8 -7) ([] -5 1 -2) ([] 1 9 7) ([] 4 9 7) ([] -4 9 12) ([] 1 9 2) ([] 19 1 2)
                  , v-normalize
                normal0 $ [] 0 0 1
                r1 100
                r2 101
                ring-step 80
                create-ring $ fn (arm color radius thick)
                  fn-type $ Fn (List Number) Number Number Number $ -> triadica.alias/PackedTree
                  let
                      va $ v-normalize $ v-cross arm normal0
                      vb $ v-normalize $ v-cross va arm
                      ds $ / (* 2 &PI) ring-step
                    packed-list $ -> (range ring-step)
                      map $ fn (r-idx)
                        let
                            angle $ * r-idx ds
                            angle-next $ + angle ds
                            p0 $ &v+
                              &v+
                                v-scale va $ * radius $ cos angle
                                v-scale vb $ * radius $ sin angle
                              v-scale arm thick
                            p1 $ &v+
                              &v+
                                v-scale va $ * radius $ cos angle-next
                                v-scale vb $ * radius $ sin angle-next
                              v-scale arm thick
                            p2 $ &v+
                              &v+
                                v-scale va $ * radius $ cos angle
                                v-scale vb $ * radius $ sin angle
                              v-scale arm $ negate thick
                            p3 $ &v+
                              &v+
                                v-scale va $ * radius $ cos angle-next
                                v-scale vb $ * radius $ sin angle-next
                              v-scale arm $ negate thick
                          packed-list $ []
                            packed-node $ rolling-vertex p0 color
                            packed-node $ rolling-vertex p1 color
                            packed-node $ rolling-vertex p2 color
                            packed-node $ rolling-vertex p1 color
                            packed-node $ rolling-vertex p2 color
                            packed-node $ rolling-vertex p3 color
              group ({})
                object $ triadica.alias/ObjectSpec :draw-mode :triangles :vertex-shader (inline-shader |rolling-light.vert) :fragment-shader (inline-shader |rolling-light.frag) :packed-attrs $ Some
                  packed-list $ []
                    packed-list $ -> rings $ map
                      fn (arm) (create-ring arm 1 r1 2)
                    packed-list $ -> rings $ map
                      fn (arm) (create-ring arm 0 r2 1.6)
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-spiral-branches-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-spiral-branches-demo ()
            comp-strip-light $ triadica.comp.bunch/StripLightProps :step (Some 1) :offset (Some 10) :dot-radius (Some 0.8) :gravity
              Some $ [] 0 -0.002 0
              , :lines $ strip-group
                []
                  strip-group $ let
                      total-down 400
                      total-radius 160
                      total-angle $ * 16 &PI
                      n 280
                      down-step $ / total-down n
                      angle-step $ / total-angle n
                      r-step $ / total-radius n
                      h0 400
                    -> (range n)
                      map $ fn (i)
                        let
                            angle $ * i angle-step
                            down $ * i down-step
                            r $ + 20 $ * i r-step
                            r2 $ * r 0.5
                          strip-leaf $ triadica.comp.bunch/StripEndpoints :from
                            []
                              * r2 $ cos angle
                              - 400 $ * 0.9 down
                              * r2 $ sin angle
                            , :to $ []
                              * r $ cos angle
                              - 400 down
                              * r $ sin angle
                  strip-leaf $ triadica.comp.bunch/StripEndpoints :from ([] 0 400 0) :to $ [] 0 -120 0
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-spiral-tree-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-spiral-tree-demo ()
            comp-strip-light $ triadica.comp.bunch/StripLightProps :step (Some 4) :offset (Some 6) :dot-radius (Some 1) :gravity
              Some $ [] 0 0 0
              , :lines $ strip-group
                []
                  strip-group $ let
                      n 40
                      d-angle $ / (* 2 &PI) n
                      r 200
                    -> (range n)
                      map $ fn (i)
                        let
                            angle $ * i d-angle
                          strip-leaf $ triadica.comp.bunch/StripEndpoints :from ([] 0 400 0) :to $ []
                            * r $ cos angle
                            , -200
                              * r $ sin angle
                  strip-group $ let
                      n 60
                      step 10
                      r0 3.5
                      d-angle $ * 6 $ / (* 2 &PI) n
                    -> (range n)
                      map $ fn (i)
                        let
                            angle $ * i d-angle
                            down $ * i step
                            angle-next $ * (inc i) d-angle
                            down-next $ * (inc i) step
                            r $ * r0 i
                          strip-leaf $ triadica.comp.bunch/StripEndpoints :from
                            []
                              * r $ cos angle
                              - 400 down
                              * r $ sin angle
                            , :to $ []
                              * r $ cos angle-next
                              - 400 down-next
                              * r $ sin angle-next
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-tube-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-tube-demo ()
            let
                r 420
                da $ * &PI 0.01
                pieces 24
                d-theta $ / (* &PI 2) pieces
                segments 8
              comp-tube $ triadica.comp.line/TubeProps :circle-step (Some 20) :radius (Some 6) :vertex-shader
                Some $ inline-shader |vortex.vert
                , :fragment-shader
                  Some $ inline-shader |vortex.frag
                  , :curve $ triadica.comp.line/CurveInput :multi
                    -> (range pieces)
                      map $ fn (p-idx)
                        -> (range segments)
                          map $ fn (idx)
                            let
                                a0 $ * p-idx d-theta
                                angle $ + a0 $ * idx da
                                ri $ + 16 $ / (* r idx) segments
                              assert-type
                                {}
                                  :position $ []
                                    * ri $ cos angle
                                    * ri $ sin angle
                                    , 0
                                  :angle angle
                                  :radius ri
                                Map Tag triadica.alias/PackedValue
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'comp-wistaria-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-wistaria-demo ()
            let
                arc-radius 260
                z-from -400
                z-to 400
                lattice-step 20
                lattice-arc-size 20
                vine-z-step 16
                vine-arc-size 32
              group ({})
                comp-tube $ triadica.comp.line/TubeProps :vertex-shader
                  Some $ inline-shader |wistaria-lattice.vert
                  , :fragment-shader
                    Some $ inline-shader |wistaria-lattice.frag
                    , :circle-step (Some 4) :radius (Some 1) :normal0
                      Some $ [] 1 1 0
                      , :curve $ triadica.comp.line/CurveInput :multi
                        concat
                          ->
                            range z-from (inc z-to) lattice-step
                            map $ fn (z)
                              ->
                                range $ inc lattice-arc-size
                                map $ fn (idx)
                                  let
                                      angle $ * &PI $ / idx lattice-arc-size
                                    packed-pos $ []
                                      * arc-radius $ cos angle
                                      * arc-radius $ sin angle
                                      , z
                          ->
                            range $ inc lattice-arc-size
                            map $ fn (idx)
                              let
                                  angle $ * &PI $ / idx lattice-arc-size
                                  x $ * arc-radius $ cos angle
                                  y $ * arc-radius $ sin angle
                                []
                                  packed-pos $ [] x y z-from
                                  packed-pos $ [] x y z-to
                comp-strip-light $ triadica.comp.bunch/StripLightProps :fragment-shader
                  Some $ inline-shader |wistaria.frag
                  , :dot-radius (Some 0.4) :offset (Some 4) :step (Some 1) :gravity
                    Some $ [] 0 -0.004 0
                    , :color
                      Some $ [] 0.7 0.6 0.45
                      , :lines $ strip-group
                        ->
                          range z-from (inc z-to) vine-z-step
                          map $ fn (z)
                            strip-group $ ->
                              range 3 $ - (inc vine-arc-size) 3
                              map $ fn (idx)
                                let
                                    angle $ * &PI $ / idx vine-arc-size
                                    x $ +
                                      * arc-radius $ cos angle
                                      * 10 $ noise-2d idx $ * 2 z
                                    y $ * arc-radius $ sin angle
                                    za $ + z $ * 20
                                      noise-2d (* 2 idx) z
                                  strip-leaf $ triadica.comp.bunch/StripEndpoints :from ([] x y z) :to $ [] x
                                    - y $ + 100 $ * 60 (noise-2d idx z)
                                    , z
                object $ triadica.alias/ObjectSpec :draw-mode :lines :vertex-shader (inline-shader |lines.vert) :fragment-shader (inline-shader |lines.frag) :packed-attrs $ Some
                  packed-list $ []
                    packed-list $ ->
                      range z-from (inc z-to) vine-z-step
                      map $ fn (z)
                        packed-list $ []
                          packed-node $ packed-pos $ [] (negate arc-radius) 0 z
                          packed-node $ packed-pos $ [] arc-radius 0 z
                    packed-list $ ->
                      range (negate arc-radius) (inc arc-radius) 10
                      map $ fn (x)
                        packed-list $ []
                          packed-node $ packed-pos $ [] x 0 z-from
                          packed-node $ packed-pos $ [] x 0 z-to
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'connect-pieces $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn connect-pieces (dots middle)
            ->
              range $ dec $ .len dots
              map $ fn (idx)
                []
                  {} $ :position $ .unwrap (nth dots idx)
                  {} $ :position $ .unwrap
                    nth dots $ inc idx
                  {} $ :position middle
          :examples $ []
          :schema $ quote $ Fn
            List $ List Number
            List Number
            -> $ List $ List
              Map Tag $ List Number
          :tests $ [] $ %{} 'TestEntry (:name |triangle-keeps-endpoints-and-center)
            :code $ quote $ assert=
              connect-pieces
                [] ([] 100 0 0) ([] 0 0 100)
                [] 0 0 0
              [] $ []
                {} $ :position $ [] 100 0 0
                {} $ :position $ [] 0 0 100
                {} $ :position $ [] 0 0 0
        'connect-pieces-dense $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn connect-pieces-dense (dots center)
            ->
              range $ dec $ .len dots
              map $ fn (idx)
                let
                    pa $ .unwrap $ nth dots idx
                    pb $ .unwrap $ nth dots (inc idx)
                    step 400
                  -> (range step)
                    map $ fn (r-idx)
                      let
                          step-inverted $ &/ 1 step
                          pai $ v-scale-xz pa (&* r-idx step-inverted) (&list:nth pa 1)
                          pbi $ v-scale-xz pb (&* r-idx step-inverted) (&list:nth pb 1)
                          pai-next $ v-scale-xz pa
                            &* (inc r-idx) step-inverted
                            &list:nth pa 1
                          pbi-next $ v-scale-xz pb
                            &* (inc r-idx) step-inverted
                            &list:nth pb 1
                        []
                          {} $ :position pai
                          {} $ :position pbi
                          {} $ :position pai-next
                          {} $ :position pbi
                          {} $ :position pai-next
                          {} $ :position pbi-next
          :examples $ []
          :schema $ quote $ Fn
            List $ List Number
            List Number
            -> $ List $ List
              List $ Map Tag $ List Number
          :tests $ [] $ %{} 'TestEntry (:name |dense-strip-retains-400-steps-and-first-quad)
            :code $ quote $ let
                segments $ .unwrap $ first
                  connect-pieces-dense
                    [] ([] 100 2 0) ([] 0 3 100)
                    [] 0 0 0
              assert= (.len segments) 400
              assert=
                .unwrap $ first segments
                []
                  {} $ :position $ [] 0 2 0
                  {} $ :position $ [] 0 3 0
                  {} $ :position $ [] 0.25 2 0
                  {} $ :position $ [] 0 3 0
                  {} $ :position $ [] 0.25 2 0
                  {} $ :position $ [] 0 3 0.25
        'dots $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dots
            [] ([] 1 1 1) ([] 1 1 -1) ([] 1 -1 1) ([] 1 -1 -1) ([] -1 1 1) ([] -1 1 -1) ([] -1 -1 1) ([] -1 -1 -1) ([] 0 0 1.414) ([] 0 0 -1.414) ([] 0 1.414 0) ([] 0 -1.414 0) ([] 1.414 0 0) ([] -1.414 0 0)
          :examples $ []
          :schema $ quote $ List (List Number)
        'empty-rolling-vertex $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def empty-rolling-vertex ({})
          :examples $ []
          :schema $ quote $ Map Tag triadica.alias/PackedValue
        'fibers-grid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def fibers-grid
            let
                size 8
              ->
                range
                  inc $ negate size
                  , size
                mapcat $ fn (x)
                  ->
                    range
                      inc $ negate size
                      , size
                    map $ fn (y) ([] x y)
                filter $ fn (xy)
                  <=
                    +
                      pow
                        .unwrap $ nth xy 0
                        , 2
                      pow
                        .unwrap $ nth xy 1
                        , 2
                    * 8 8
          :examples $ []
          :schema $ quote $ List (List Number)
        'interpolate-line-positions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn interpolate-line-positions (a b n)
            let
                ratio $ / 1 n
              ->
                range $ inc n
                map $ fn (idx)
                  packed-pos $ &v+
                    v-scale a $ * ratio idx
                    v-scale b $ * ratio $ - n idx
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number) Number
            -> $ List $ Map Tag triadica.alias/PackedValue
        'make-noise-2d $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn make-noise-2d ()
            let
                factory $ js-cast createNoise2D $ Fn
                  -> $ Fn Number Number (-> Number) (:features :js-ffi)
                  :features :js-ffi
              factory
          :examples $ []
          :schema $ quote $ Fn
            -> $ Fn Number Number (-> Number) (:features :js-ffi)
            :features :js-ffi
        'noise-2d $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn noise-2d (x y) (noise-2d-fn x y)
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Number) (:features :js-ffi)
        'noise-2d-fn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def noise-2d-fn (make-noise-2d)
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Number) (:features :js-ffi)
        'on-tab-change $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def on-tab-change
            fn (key d!)
              d! (triadica.global/DispatchOp :action :tab) (any:box key)
          :examples $ []
          :schema $ quote $ Fn Tag
            Fn triadica.global/DispatchOp Any (-> Unit) (:features :io :js-ffi :state)
            -> Unit
            :features :io :js-ffi :state
        'packed-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn packed-list (xs) xs
          :examples $ []
          :schema $ quote $ Fn (List triadica.alias/PackedTree) (-> triadica.alias/PackedTree)
        'packed-node $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn packed-node (x) x
          :examples $ []
          :schema $ quote $ Fn (Map Tag triadica.alias/PackedValue) (-> triadica.alias/PackedTree)
        'packed-pos $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn packed-pos (p)
            assert-type
              {} $ :position p
              Map Tag triadica.alias/PackedValue
          :examples $ []
          :schema $ quote $ Fn (List Number)
            -> $ Map Tag triadica.alias/PackedValue
        'pos-map->packed $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn pos-map->packed (m)
            packed-pos $ .unwrap $ get m :position
          :examples $ []
          :schema $ quote $ Fn
            Map Tag $ List Number
            -> triadica.alias/PackedTree
        'rand-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-point (r)
            []
              * r $ js-ffi.browser/random
              * r $ js-ffi.browser/random
              * r $ js-ffi.browser/random
          :examples $ []
          :schema $ quote $ Fn Number
            -> $ List Number
            :features :js-ffi
        'rolling-vertex $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rolling-vertex (position color)
            .assoc (.assoc empty-rolling-vertex :position position) :color_v color
          :examples $ []
          :schema $ quote $ Fn (List Number) Number
            -> $ Map Tag triadica.alias/PackedValue
        'start-time $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def start-time
            :timestamp $ shared/date-now-snapshot
          :examples $ []
          :schema $ quote Number
        'strip-group $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn strip-group (xs) xs
          :examples $ []
          :schema $ quote $ Fn (List triadica.comp.bunch/StripSource) (-> triadica.comp.bunch/StripSource)
        'strip-leaf $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn strip-leaf (x) x
          :examples $ []
          :schema $ quote $ Fn triadica.comp.bunch/StripEndpoints (-> triadica.comp.bunch/StripSource)
        'tab-entries $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def tab-entries
            []
              triadica.comp.tabs/TabEntry :key :axis :position $ [] -200 180 0
              triadica.comp.tabs/TabEntry :key :wave :position $ [] -200 140 0
              triadica.comp.tabs/TabEntry :key :tube :position $ [] -200 100 0
              triadica.comp.tabs/TabEntry :key :mesh :position $ [] -200 60 0
              triadica.comp.tabs/TabEntry :key :fibers :position $ [] -200 20 0
              triadica.comp.tabs/TabEntry :key :connections :position $ [] -200 -20 0
              triadica.comp.tabs/TabEntry :key :rolling-light :position $ [] -200 -60 0
              triadica.comp.tabs/TabEntry :key :plastic :position $ [] -200 -100 0
              triadica.comp.tabs/TabEntry :key :rings :position $ [] -280 120 0
              triadica.comp.tabs/TabEntry :key :mooncake :position $ [] -280 80 0
              triadica.comp.tabs/TabEntry :key :calcite :position $ [] -280 40 0
              triadica.comp.tabs/TabEntry :key :city :position $ [] -280 0 0
              triadica.comp.tabs/TabEntry :key :dianthus :position $ [] -280 -40 0
              triadica.comp.tabs/TabEntry :key :christmas-tree :position $ [] -280 -80 0
              triadica.comp.tabs/TabEntry :key :wistaria :position $ [] -280 -120 0
              triadica.comp.tabs/TabEntry :key :spiral-tree :position $ [] -360 100 0
              triadica.comp.tabs/TabEntry :key :spiral-branches :position $ [] -360 60 0
              triadica.comp.tabs/TabEntry :key :jakc-tree :position $ [] -360 20 0
              triadica.comp.tabs/TabEntry :key :snowflakes :position $ [] -360 -20 0
              triadica.comp.tabs/TabEntry :key :dense-tree :position $ [] -360 -60 0
              triadica.comp.tabs/TabEntry :key :dandelions :position $ [] -360 -100 0
              triadica.comp.tabs/TabEntry :key :whirlpool :position $ [] -360 -140 0
              triadica.comp.tabs/TabEntry :key :3d-cycloid :position $ [] -360 -180 0
          :examples $ []
          :schema $ quote $ List triadica.comp.tabs/TabEntry
        'triangle-idx! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn triangle-idx! ()
            let
                v @*triangle-counter
              swap! *triangle-counter inc
              , v
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :state)
        'v-scale-xz $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn v-scale-xz (xyz r y)
            []
              &* (&list:nth xyz 0) r
              , y $ &* (&list:nth xyz 2) r
          :examples $ []
          :schema $ quote $ Fn (List Number) Number Number
            -> $ List Number
        'wind-pieces $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn wind-pieces (a b)
            let
                c $ dec $ .len a
              -> (range c)
                map $ fn (idx)
                  []
                    {} $ :position $ .unwrap (nth a idx)
                    {} $ :position $ .unwrap (nth b idx)
                    {} $ :position $ .unwrap
                      nth a $ inc idx
                    {} $ :position $ .unwrap (nth b idx)
                    {} $ :position $ .unwrap
                      nth a $ inc idx
                    {} $ :position $ .unwrap
                      nth b $ inc idx
          :examples $ []
          :schema $ quote $ Fn
            List $ List Number
            List $ List Number
            -> $ List $ List
              Map Tag $ List Number
          :tests $ [] $ %{} 'TestEntry (:name |quad-keeps-six-vertex-order)
            :code $ quote $ assert=
              wind-pieces
                [] ([] 0 0 0) ([] 1 0 0)
                [] ([] 0 1 0) ([] 1 1 0)
              [] $ []
                {} $ :position $ [] 0 0 0
                {} $ :position $ [] 0 1 0
                {} $ :position $ [] 1 0 0
                {} $ :position $ [] 0 1 0
                {} $ :position $ [] 1 0 0
                {} $ :position $ [] 1 1 0
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require (|twgl.js :as twgl)
            app.config :refer $ inline-shader hide-tabs?
            triadica.config :as t-config
            triadica.alias :refer $ object group
            triadica.core :refer $ >>
            triadica.comp.line :refer $ comp-tube comp-brush
            triadica.comp.bunch :refer $ comp-strip-light
            triadica.comp.tabs :refer $ comp-tabs
            triadica.comp.axis :refer $ comp-axis
            triadica.comp.drag-point :refer $ comp-button
            |simplex-noise :refer $ createNoise2D
            app.comp.jakc-tree :refer $ comp-jakc-tree
            triadica.comp.segments :refer $ comp-segments comp-segments-curves
            app.comp.snowflakes :refer $ comp-snowflakes-demo
            app.comp.dense-tree :refer $ comp-dense-tree-demo
            app.comp.dandelions :refer $ comp-dandelions-demo
            app.comp.whirlpool :refer $ comp-whirlpool
            triadica.vector :refer $ &v+ &v- v+ v-scale v-cross v-normalize v-length
            js-ffi.shared :as shared
    'app.comp.dandelions $ %{} 'FileEntry
      :defs $ {}
        'comp-dandelions-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-dandelions-demo ()
            let
                large-globe $ fibo-grid-range 60
                rand-fn $ js-cast rand $ Fn Number (-> Number) (:features :js-ffi)
                rand-shift-fn $ js-cast rand_shift $ Fn Number Number (-> Number) (:features :js-ffi)
              group ({})
                comp-segments $ triadica.comp.segments/SegmentsProps :fragment-shader
                  Some $ inline-shader |dandelions.frag
                  , :width (Some 0.3) :segments $ triadica.comp.segments/SegmentTree :branch
                    []
                      triadica.comp.segments/SegmentTree :branch $ -> large-globe $ map
                        fn (p)
                          draw-umbrella ([] 0 0 0) p
                      triadica.comp.segments/SegmentTree :branch $ -> (range 600)
                        map $ fn (idx)
                          let
                              origin $ [] (rand-shift-fn 0 2400) (rand-shift-fn 0 1200) (rand-shift-fn 0 2000)
                            draw-umbrella origin $ v-normalize $ [] (rand-shift-fn 80 100) (rand-fn 100) (rand-fn 2)
                comp-segments $ triadica.comp.segments/SegmentsProps :width (Some 6) :segments $ triadica.comp.segments/SegmentTree :leaf
                  triadica.comp.segments/SegmentLine :from ([] 0 0 0) :to $ [] 30 -400 0
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'draw-umbrella $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn draw-umbrella (origin p)
            let
                rot-direction $ v-normalize $ v-cross p up
                h-direction $ v-cross rot-direction p
                p0 $ v-scale p 14
                p1 $ v-scale p 120
              triadica.comp.segments/SegmentTree :branch $ []
                triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :from origin :to (v+ origin p1) :color-index $ Some 0
                triadica.comp.segments/SegmentTree :branch $ -> (range 60)
                  map $ fn (idx0)
                    let
                        idx $ + idx0 40
                        spin $ * idx 0.4
                        pitch $ * idx 0.0068
                        r 62
                        v $ v+
                          v-scale rot-direction $ * r $ cos spin
                          v-scale h-direction $ * r $ sin spin
                        v2 $ v+
                          v-scale p $ * r $ sin pitch
                          v-scale v $ cos pitch
                      triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :from
                        v+ origin p1 $ v-scale v2 0.01
                        , :to (v+ origin p1 v2) :color-index $ Some 1
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number) (-> triadica.comp.segments/SegmentTree) (:features :io)
        'up $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def up ([] 0 1 0)
          :examples $ []
          :schema $ quote $ List Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.dandelions
          :require
            triadica.math :refer $ fibo-grid-range
            triadica.core :refer $ >>
            triadica.comp.line :refer $ comp-tube comp-brush comp-strip-light
            triadica.comp.segments :refer $ comp-segments
            triadica.alias :refer $ object group
            app.config :refer $ inline-shader
            triadica.vector :refer $ &v+ &v- v+ v-scale v-cross v-normalize v-length
            |@calcit/std :refer $ rand rand_shift
    'app.comp.dense-tree $ %{} 'FileEntry
      :defs $ {}
        'comp-dense-tree-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-dense-tree-demo ()
            comp-segments $ triadica.comp.segments/SegmentsProps :width (Some 0.5) :segments $ triadica.comp.segments/SegmentTree :branch
              []
                make-dense-branch ([] 0 -200 0) ([] 0 400 0) ([] 1 0 0) 0.5 161 1.5 151 1.6 1
                triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :from ([] 0 -200 0) :to $ [] 0 200 0
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'make-dense-branch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn make-dense-branch
            origin base v0 branch-ratio size total-pitch total-angle r1 level
            let
                base-length $ v-length base
                base-direction $ v-normalize base
                branch-length $ * branch-ratio base-length
                v0-direction $ v-normalize v0
                h-direction $ v-normalize $ v-cross v0-direction base
              triadica.comp.segments/SegmentTree :branch $ []
                triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :from origin :to $ v+ origin base
                triadica.comp.segments/SegmentTree :branch $ -> (range size)
                  map $ fn (idx)
                    let
                        ratio $ + 0.2 $ * 0.8 (&/ idx size)
                        ratio-inv $ &- 1 ratio
                        pitch $ * total-pitch $ pow ratio-inv r1
                        angle $ * total-angle ratio-inv
                        from $ v+ origin $ v-scale base ratio
                        rot-direction $ v+
                          v-scale v0-direction $ cos angle
                          v-scale h-direction $ sin angle
                        v $ v+
                          v-scale base-direction $ * branch-length $ cos pitch
                          v-scale rot-direction $ * branch-length $ sin pitch
                      if (<= level 0)
                        triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :from from :to $ v+ from v
                        make-dense-branch from v base 0.24 226 1.5 141 1.6 $ dec level
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number) (List Number) Number Number Number Number Number Number (-> triadica.comp.segments/SegmentTree) (:features :io)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.dense-tree
          :require
            triadica.core :refer $ >>
            triadica.comp.line :refer $ comp-tube comp-brush comp-strip-light
            triadica.comp.segments :refer $ comp-segments fibo-grid-range
            app.config :refer $ inline-shader
            triadica.vector :refer $ &v+ &v- v+ v-scale v-cross v-normalize v-length
    'app.comp.jakc-tree $ %{} 'FileEntry
      :defs $ {}
        'comp-jakc-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-jakc-tree ()
            let
                radius 48
                globe-points $ fibo-grid-range 60
                bases $ [] ([] 0 400 0) ([] -10 350 -50) ([] -50 320 60) ([] 10 300 50) ([] 80 290 -70) ([] -50 280 -60) ([] 60 260 40) ([] 0 250 -80) ([] 50 240 -20) ([] -50 220 -60) ([] -40 200 60) ([] 24 160 -34) ([] 60 150 30) ([] -20 100 -30)
              comp-segments $ triadica.comp.segments/SegmentsProps :fragment-shader
                Some $ inline-shader |jakc-tree.frag
                , :width (Some 2) :get-uniforms
                  Some $ fn () $ calcit.js/&js-object :time
                    &* 0.001 $ -
                      :timestamp $ js-ffi.shared/date-now-snapshot
                      , start-time
                  , :segments $ triadica.comp.segments/SegmentTree :branch
                    []
                      triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :from ([] 0 -00 0) :to $ [] 0 400 0
                      triadica.comp.segments/SegmentTree :branch $ -> bases $ map
                        fn (base)
                          triadica.comp.segments/SegmentTree :branch $ []
                            triadica.comp.segments/SegmentTree :branch $ -> globe-points $ map
                              fn (p)
                                triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :from base :to $ v+ base (v-scale p radius)
                            triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :from
                              [] 0
                                .unwrap $ nth base 1
                                , 0
                              , :to base
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :js-ffi)
        'start-time $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def start-time
            :timestamp $ shared/date-now-snapshot
          :examples $ []
          :schema $ quote Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.jakc-tree
          :require
            triadica.math :refer $ fibo-grid-range
            triadica.core :refer $ >>
            triadica.comp.line :refer $ comp-tube comp-brush comp-strip-light
            triadica.comp.segments :refer $ comp-segments
            app.config :refer $ inline-shader
            triadica.vector :refer $ &v+ &v- v+ v-scale v-cross v-normalize v-length
            js-ffi.shared :as shared
    'app.comp.snowflakes $ %{} 'FileEntry
      :defs $ {}
        'Placement $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Placement
            :x $ List Number
            :y $ List Number
            :p $ List Number
            :size Number
          :examples $ []
          :schema $ quote StructDef
        'Segment2D $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Segment2D
            :from $ List Number
            :to $ List Number
          :examples $ []
          :schema $ quote StructDef
        'comp-snowflakes-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-snowflakes-demo ()
            let
                area 240
                d-size 2.2
                placements $ -> (range 8000)
                  map $ fn (i)
                    let
                        p $ []
                          + (- 0 area)
                            * 2 area $ js-ffi.browser/random
                          do
                            + (- 0 area)
                              * 2 area $ js-ffi.browser/random
                            , 0
                          + (- 0 area)
                            * 2 area $ js-ffi.browser/random
                        a $ []
                          * (js-ffi.browser/random) 100
                          * (js-ffi.browser/random) 100
                          * (js-ffi.browser/random) 100
                        b $ []
                          * (js-ffi.browser/random) 100
                          * (js-ffi.browser/random) 100
                          * (js-ffi.browser/random) 100
                        c $ v-cross a b
                        a1 $ v-normalize a
                        c1 $ v-normalize c
                      Placement :x a1 :y c1 :p p :size $ pow
                        * (js-ffi.browser/random) d-size
                        , 2
                  conj $ Placement :x ([] 1 0 0) :y ([] 0 1 0) :p ([] 0 0 0) :size 4
              comp-segments $ triadica.comp.segments/SegmentsProps :fragment-shader
                Some $ inline-shader |snowflake.frag
                , :vertex-shader
                  Some $ inline-shader |snowflake.vert
                  , :width (Some 0.12) :get-uniforms
                    Some $ fn () $ calcit.js/&js-object :time
                      &* 0.08 $ - (js-ffi.shared/performance-now) start-time
                    , :segments $ triadica.comp.segments/SegmentTree :branch
                      -> placements $ map $ fn (info)
                        let
                            x $ :x info
                            y $ :y info
                            p $ :p info
                            size $ :size info
                            picked-shape $ match
                              floor $ * (js-ffi.browser/random) 7
                              0 snowflake-shape
                              1 snowflake-shape-bare
                              2 snowflake-shape-sparse
                              3 snowflake-shape-hairy
                              4 snowflake-shape-ring
                              5 snowflake-shape-branch
                              6 snowflake-shape-star
                              _ snowflake-shape-sparse
                            seed $ * (js-ffi.browser/random) 20
                          triadica.comp.segments/SegmentTree :branch $ -> picked-shape $ map
                            fn (path)
                              let
                                  from $ :from path
                                  to $ :to path
                                triadica.comp.segments/SegmentTree :leaf $ triadica.comp.segments/SegmentLine :color-index (Some seed) :from
                                  v+ p
                                    v-scale x $ * size $ .unwrap (nth from 0)
                                    v-scale y $ * size $ .unwrap (nth from 1)
                                  , :to $ v+ p
                                    v-scale x $ * size $ .unwrap (nth to 0)
                                    v-scale y $ * size $ .unwrap (nth to 1)
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :io :js-ffi)
        'rotate-branches $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotate-branches (branch0)
            loop
                acc branch0
                template branch0
                level 5
              if (= level 0) acc $ let
                  xs $ -> template $ map
                    fn (info)
                      let
                          from $ :from info
                          to $ :to info
                        Segment2D :from (rotate-point from) :to $ rotate-point to
                recur (concat acc xs) xs $ dec level
          :examples $ []
          :schema $ quote $ Fn (List Segment2D)
            -> $ List Segment2D
        'rotate-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotate-point (point)
            let[] (x y) point $ match
              qc/&c* (qc/complex x y) snowflake-rotation
              (:complex real imaginary) ([] real imaginary)
          :examples $ []
          :schema $ quote $ Fn (List Number)
            -> $ List Number
        'snowflake-rotation $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-rotation
            qc/complex 0.5 $ * 0.5 sqrt3
          :examples $ []
          :schema $ quote qc/Complex
        'snowflake-shape $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape
            let
                branch0 $ []
                  Segment2D :from ([] 0 0) :to $ [] 1 0
                  Segment2D :from ([] 0 0) :to $ [] 0.24 0.16
                  Segment2D :from ([] 0.6 0) :to $ [] 0.84 0.34
                  Segment2D :from ([] 0.6 0) :to $ [] 0.84 -0.34
                  Segment2D :from ([] 0.3 0) :to $ [] 0.56 0.26
                  Segment2D :from ([] 0.3 0) :to $ [] 0.56 -0.26
                  Segment2D :from ([] 0.80 0) :to $ [] 0.92 0.16
                  Segment2D :from ([] 0.80 0) :to $ [] 0.92 -0.16
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List Segment2D
        'snowflake-shape-bare $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-bare
            let
                branch0 $ [] $ Segment2D :from ([] 0 0) :to ([] 0.6 0)
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List Segment2D
        'snowflake-shape-branch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-branch
            let
                branch0 $ []
                  Segment2D :from ([] 0 0) :to $ [] 0.8 0
                  Segment2D :from ([] 0 0) :to $ [] 0.4 0.16
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List Segment2D
        'snowflake-shape-hairy $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-hairy
            let
                branch0 $ []
                  Segment2D :from ([] 0 0) :to $ [] 1 0
                  Segment2D :from ([] 0.6 0) :to $ [] 0.84 0.34
                  Segment2D :from ([] 0.6 0) :to $ [] 0.84 -0.34
                  Segment2D :from ([] 0.7 0) :to $ [] 0.9 0.27
                  Segment2D :from ([] 0.7 0) :to $ [] 0.9 -0.27
                  Segment2D :from ([] 0.80 0) :to $ [] 0.92 0.16
                  Segment2D :from ([] 0.80 0) :to $ [] 0.92 -0.16
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List Segment2D
        'snowflake-shape-ring $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-ring
            let
                branch0 $ [] $ Segment2D :from ([] 0.4 0.44) :to ([] 0.4 -0.44)
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List Segment2D
        'snowflake-shape-sparse $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-sparse
            let
                branch0 $ []
                  Segment2D :from ([] 0 0) :to $ [] 0.9 0
                  Segment2D :from ([] 0.32 0) :to $ [] 0.66 0.54
                  Segment2D :from ([] 0.32 0) :to $ [] 0.66 -0.54
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List Segment2D
        'snowflake-shape-star $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def snowflake-shape-star
            let
                branch0 $ []
                  Segment2D :from ([] 0 0) :to $ [] 0.8 0
                  Segment2D :from ([] 0.42 0.12) :to $ [] 0.58 -0.12
                  Segment2D :from ([] 0.58 0.12) :to $ [] 0.42 -0.12
                branches $ rotate-branches branch0
              ; js/console.log branches
              , branches
          :examples $ []
          :schema $ quote $ List Segment2D
        'sqrt3 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def sqrt3 (sqrt 3)
          :examples $ []
          :schema $ quote Number
        'start-time $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def start-time (shared/performance-now)
          :examples $ []
          :schema $ quote Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.snowflakes
          :require
            triadica.core :refer $ >>
            triadica.comp.line :refer $ comp-tube comp-brush comp-strip-light
            triadica.comp.segments :refer $ comp-segments fibo-grid-range
            app.config :refer $ inline-shader
            |@calcit/std :refer $ rand rand-int rand-shift
            triadica.vector :refer $ &v+ &v- v+ v-scale v-cross v-normalize v-length
            quaternion.complex :as qc
            js-ffi.shared :as shared
    'app.comp.whirlpool $ %{} 'FileEntry
      :defs $ {}
        'comp-whirlpool $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-whirlpool ()
            comp-segments-curves $ triadica.comp.segments/SegmentsCurvesProps :fragment-shader
              Some $ inline-shader |whirlpool.frag
              , :get-uniforms
                Some $ fn () $ calcit.js/&js-object :time
                  &* 0.01 $ - start $ :timestamp (js-ffi.shared/date-now-snapshot)
                , :curves $ let
                    size 200
                  -> (range 400)
                    map $ fn (rot)
                      -> (range size)
                        map $ fn (idx)
                          let
                              r $ * (+ 1 idx) 20
                              theta $ + (* 0.03 rot)
                                * (pow idx 0.6) 0.3
                              pos $ []
                                * r $ cos theta
                                - 40 $ / 40000 idx
                                * r $ sin theta
                            assert-type
                              {} (:color-index idx) (:width 8) (:position pos)
                              Map Tag triadica.alias/PackedValue
          :examples $ []
          :schema $ quote $ Fn (-> triadica.global/SceneTree) (:features :js-ffi)
        'start $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def start
            :timestamp $ shared/date-now-snapshot
          :examples $ []
          :schema $ quote Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.whirlpool
          :require
            triadica.math :refer $ fibo-grid-range
            triadica.core :refer $ >>
            triadica.comp.line :refer $ comp-tube comp-brush comp-strip-light
            triadica.comp.segments :refer $ comp-segments comp-segments-curves
            triadica.alias :refer $ object group
            app.config :refer $ inline-shader
            |@calcit/std :refer $ rand-int rand rand-shift
            triadica.vector :refer $ &v+ &v- v+ v-scale v-cross v-normalize v-length
            js-ffi.shared :as shared
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'hide-tabs? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def hide-tabs?
            = |true $ .unwrap-or (get-env |hide-tabs) |false
          :examples $ []
          :schema $ quote Bool
        'inline-shader $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro inline-shader (file)
            let
                shader $ str |shaders/ file
              quasiquote $ include-text ~shader
          :examples $ []
          :schema $ quote $ Macro Syntax
            -> $ Expr String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store
            app.schema/Store :tab
              to-tag $ .unwrap-or (get-env |tab) |3d-cycloid
              , :counter 0
          :examples $ []
          :schema $ quote $ Ref app.schema/Store
        'CanvasHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait CanvasHost
            .get-context $ Fn app.main/CanvasHost String JsObject $ -> (JsNullish JsObject)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'canvas $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def canvas
            .unwrap $ js-ffi.browser/query-selector |canvas
          :examples $ []
          :schema $ quote js-ffi.browser/DomElementHost
        'decode-dispatch-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-dispatch-op (op data)
            match op
              (:action tag)
                match tag
                  :tab $ match (any:downcast data 'Tag)
                    (:some t)
                      Some $ app.schema/Op :tab t
                    (:none) None
                  :inc $ Some $ app.schema/Op :inc
                  _ None
              (:state _) None
          :examples $ []
          :schema $ quote $ Fn triadica.global/DispatchOp Any
            -> $ Option app.schema/Op
        'decode-op $ %{} 'CodeEntry
          :doc "|Validate the tagged events received from the Space renderer."
          :code $ quote $ defn decode-op (op data)
            match (try-decode-map-as op 'Tag)
              (:ok tag)
                match tag
                  :tab $ Some $ app.schema/Op :tab (decode-map-as data 'Tag)
                  :inc $ Some $ app.schema/Op :inc
                  _ None
              (:err _) None
          :examples $ []
          :schema $ quote $ Fn Operation Payload
            -> $ Option app.schema/Op
            :generics Operation Payload
          :tests $ [] $ %{} 'TestEntry (:name |keeps-tab-selection-and-click-redraw)
            :code $ quote $ let
                initial $ app.schema/Store :tab :axis :counter 0
                selected $ update-store initial $ .unwrap (decode-op :tab :wave)
                clicked $ update-store selected $ .unwrap (decode-op :inc &unit)
              assert= :wave $ :tab clicked
              assert= 1 $ :counter clicked
              assert= None $ decode-op :states $ [] ([] :unused) ({})
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op data)
            when dev? $ js/console.log |Dispatch: op data
            match (decode-dispatch-op op data)
              (:some action)
                do
                  reset! *store $ update-store @*store action
                  render-app!
              (:none) (js/console.warn "|unknown op" op)
            , &unit
          :examples $ []
          :schema $ quote $ Fn triadica.global/DispatchOp Any (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            if dev? $ calcit.js/load-console-formatter!
            twgl/setDefaults $ calcit.js/&js-object :attribPrefix |a_
            reset-canvas-size! canvas
            let
                host $ js-cast canvas 'app.main/CanvasHost
                context $ host .get-context |webgl $ calcit.js/&js-object :antialias true
              if (js-present? context)
                reset! *gl-context $ Some context
                raise |WebGL-context-unavailable
            render-app!
            render-control!
            start-control-loop! 10 on-control-event
            calcit.js/set! js/window.onresize $ fn (event)
              fn-type $ Fn JsValue (-> Unit) (:features :io :js-ffi :state)
              reset-canvas-size! canvas
              render-app!
              , &unit
            setup-mouse-events! canvas
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            let
                hud-fn $ js-cast hud! $ Fn String JsValue (-> Unit) (:features :js-ffi)
              if (js-nullish? build-errors)
                do (replace-control-loop! 10 on-control-event)
                  calcit.js/set! js/window.onresize $ fn (event)
                    fn-type $ Fn JsValue (-> Unit) (:features :io :js-ffi :state)
                    reset-canvas-size! canvas
                    render-app!
                    , &unit
                  setup-mouse-events! canvas
                  render-app!
                  hud-fn |ok~ $ js-value:from |OK
                hud-fn |error $ js-value:from build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! () (reset! *triangle-counter 0)
            load-objects!
              respo.memo/with-memo-frame $ fn () $ comp-container @*store
              , dispatch!
            paint-canvas!
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'update-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn update-store (store op)
            match op
              (:tab tab) (assoc store :tab tab)
              (:inc)
                assoc store :counter $ inc $ :counter store
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op (-> app.schema/Store)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require (|./calcit.build-errors :default build-errors) (|bottom-tip :default hud!)
            triadica.config :refer $ dev? dpr
            |twgl.js :as twgl
            touch-control.core :refer $ render-control! start-control-loop! replace-control-loop!
            triadica.core :refer $ on-control-event load-objects! paint-canvas! setup-mouse-events! reset-canvas-size!
            triadica.global :refer $ *gl-context
            app.comp.container :refer $ comp-container *triangle-counter
            triadica.comp.tabs :refer $ comp-tabs
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op (:tab Tag) (:inc)
          :examples $ []
          :schema $ quote EnumDef
        'SegmentField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion SegmentField Number (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'SegmentTree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion SegmentTree (Map Tag app.schema/SegmentField) (List SegmentTree)
          :examples $ []
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store (:tab Tag) (:counter Number)
          :examples $ []
          :schema $ quote StructDef
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
