open Ppx_enumerate_lib.Export
open Ppx_sexp_conv_lib.Conv

module type Abstract = sig
  type t [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Abstract = struct
  type t [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()
  let all = ([] : t list)
  let _ = all

  [@@@end]
end

module Variant = struct
  type t =
    | Nullary
    | Tuple_args of bool * bool
    | Inline_record of
        { a : bool
        ; b : bool
        }
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()

  let all =
    (Nullary
     :: Ppx_enumerate_lib.List.append
          (let enumerate__010_ = all_of_bool in
           let enumerate__011_ = all_of_bool in
           let rec loop acc enumerate__014_ enumerate__015_ =
             match enumerate__014_, enumerate__015_ with
             | _, [] -> Ppx_enumerate_lib.List.rev acc
             | enumerate__012_ :: enumerate__016_, enumerate__013_ :: _ ->
               loop
                 (Tuple_args (enumerate__012_, enumerate__013_) :: acc)
                 enumerate__016_
                 enumerate__015_
             | [], _ :: enumerate__016_ -> loop acc enumerate__010_ enumerate__016_
           in
           loop [] enumerate__010_ enumerate__011_)
          (let enumerate__017_ = all_of_bool in
           let enumerate__018_ = all_of_bool in
           let rec loop acc enumerate__021_ enumerate__022_ =
             match enumerate__021_, enumerate__022_ with
             | _, [] -> Ppx_enumerate_lib.List.rev acc
             | enumerate__019_ :: enumerate__023_, enumerate__020_ :: _ ->
               loop
                 (Inline_record { a = enumerate__019_; b = enumerate__020_ } :: acc)
                 enumerate__023_
                 enumerate__022_
             | [], _ :: enumerate__023_ -> loop acc enumerate__017_ enumerate__023_
           in
           loop [] enumerate__017_ enumerate__018_)
     : t list)
  ;;

  let _ = all

  [@@@end]
end

module Record = struct
  type t =
    { x : bool
    ; y : bool
    }
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()

  let all =
    (let enumerate__029_ = all_of_bool in
     let enumerate__030_ = all_of_bool in
     let rec loop acc enumerate__033_ enumerate__034_ =
       match enumerate__033_, enumerate__034_ with
       | _, [] -> Ppx_enumerate_lib.List.rev acc
       | enumerate__031_ :: enumerate__035_, enumerate__032_ :: _ ->
         loop
           ({ x = enumerate__031_; y = enumerate__032_ } :: acc)
           enumerate__035_
           enumerate__034_
       | [], _ :: enumerate__035_ -> loop acc enumerate__029_ enumerate__035_
     in
     loop [] enumerate__029_ enumerate__030_
     : t list)
  ;;

  let _ = all

  [@@@end]
end

module Tuple = struct
  type t = bool * bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()

  let all =
    (let enumerate__040_ = all_of_bool in
     let enumerate__041_ = all_of_bool in
     let rec loop acc enumerate__044_ enumerate__045_ =
       match enumerate__044_, enumerate__045_ with
       | _, [] -> Ppx_enumerate_lib.List.rev acc
       | enumerate__042_ :: enumerate__046_, enumerate__043_ :: _ ->
         loop ((enumerate__042_, enumerate__043_) :: acc) enumerate__046_ enumerate__045_
       | [], _ :: enumerate__046_ -> loop acc enumerate__040_ enumerate__046_
     in
     loop [] enumerate__040_ enumerate__041_
     : t list)
  ;;

  let _ = all

  [@@@end]
end

module Parameterized = struct
  type 'a t = 'a * bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : 'a t) -> ()

  let all : 'a. 'a list -> 'a t list =
    fun _all_of_a ->
    let enumerate__052_ = _all_of_a in
    let enumerate__053_ = all_of_bool in
    let rec loop acc enumerate__056_ enumerate__057_ =
      match enumerate__056_, enumerate__057_ with
      | _, [] -> Ppx_enumerate_lib.List.rev acc
      | enumerate__054_ :: enumerate__058_, enumerate__055_ :: _ ->
        loop ((enumerate__054_, enumerate__055_) :: acc) enumerate__058_ enumerate__057_
      | [], _ :: enumerate__058_ -> loop acc enumerate__052_ enumerate__058_
    in
    loop [] enumerate__052_ enumerate__053_
  ;;

  let _ = all

  [@@@end]
end

module Alias = struct
  type t = bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()
  let all = (all_of_bool : t list)
  let _ = all

  [@@@end]
end

module Custom = struct
  type t = (int[@enumerate.custom [ 0; 1 ]]) * bool
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()

  let all =
    (let enumerate__063_ = [ 0; 1 ] in
     let enumerate__064_ = all_of_bool in
     let rec loop acc enumerate__067_ enumerate__068_ =
       match enumerate__067_, enumerate__068_ with
       | _, [] -> Ppx_enumerate_lib.List.rev acc
       | enumerate__065_ :: enumerate__069_, enumerate__066_ :: _ ->
         loop ((enumerate__065_, enumerate__066_) :: acc) enumerate__069_ enumerate__068_
       | [], _ :: enumerate__069_ -> loop acc enumerate__063_ enumerate__069_
     in
     loop [] enumerate__063_ enumerate__064_
     : t list)
  ;;

  let _ = all

  [@@@end]
end

module Named = struct
  type foo = bool option [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : foo) -> ()
  let all_of_foo = (all_of_option all_of_bool : foo list)
  let _ = all_of_foo

  [@@@end]
end

module Base = struct
  type t =
    [ `A
    | `B of bool
    ]
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()

  let all =
    (`A
     ::
     (let rec map l acc =
        match l with
        | [] -> Ppx_enumerate_lib.List.rev acc
        | enumerate__072_ :: l -> map l (`B enumerate__072_ :: acc)
      in
      map all_of_bool [])
     : t list)
  ;;

  let _ = all

  [@@@end]
end

module Rinherit_basic = struct
  type t =
    [ Base.t
    | `C
    ]
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()
  let all = (Ppx_enumerate_lib.List.append (Base.all :> t list) [ `C ] : t list)
  let _ = all

  [@@@end]
end

module No_exhaust = struct
  type t =
    { f1 : bool
    ; f2 : bool
    ; f3 : bool
    }
  [@@deriving sexp_of] [@@deriving_inline enumerate ~no_exhaustiveness_check]

  let _ = fun (_ : t) -> ()

  let all =
    (let enumerate__081_ = all_of_bool in
     let enumerate__082_ = all_of_bool in
     let enumerate__083_ = all_of_bool in
     let rec loop acc enumerate__087_ enumerate__088_ enumerate__089_ =
       match[@ocaml.warning "-11"] enumerate__087_, enumerate__088_, enumerate__089_ with
       | _, _, [] -> Ppx_enumerate_lib.List.rev acc
       | enumerate__084_ :: enumerate__090_, enumerate__085_ :: _, enumerate__086_ :: _ ->
         loop
           ({ f1 = enumerate__084_; f2 = enumerate__085_; f3 = enumerate__086_ } :: acc)
           enumerate__090_
           enumerate__088_
           enumerate__089_
       | [], _ :: enumerate__090_, _ ->
         loop acc enumerate__081_ enumerate__090_ enumerate__089_
       | _, [], _ :: enumerate__090_ ->
         loop acc enumerate__081_ enumerate__082_ enumerate__090_
       | _ -> assert false
     in
     loop [] enumerate__081_ enumerate__082_ enumerate__083_
     : t list)
  ;;

  let _ = all

  [@@@end]
end

module No_exhaust_variant = struct
  type t =
    | Args of bool * bool
    | Fields of
        { a : bool
        ; b : bool
        }
  [@@deriving sexp_of] [@@deriving_inline enumerate ~no_exhaustiveness_check]

  let _ = fun (_ : t) -> ()

  let all =
    (Ppx_enumerate_lib.List.append
       (let enumerate__100_ = all_of_bool in
        let enumerate__101_ = all_of_bool in
        let rec loop acc enumerate__104_ enumerate__105_ =
          match[@ocaml.warning "-11"] enumerate__104_, enumerate__105_ with
          | _, [] -> Ppx_enumerate_lib.List.rev acc
          | enumerate__102_ :: enumerate__106_, enumerate__103_ :: _ ->
            loop
              (Args (enumerate__102_, enumerate__103_) :: acc)
              enumerate__106_
              enumerate__105_
          | [], _ :: enumerate__106_ -> loop acc enumerate__100_ enumerate__106_
          | _ -> assert false
        in
        loop [] enumerate__100_ enumerate__101_)
       (let enumerate__107_ = all_of_bool in
        let enumerate__108_ = all_of_bool in
        let rec loop acc enumerate__111_ enumerate__112_ =
          match[@ocaml.warning "-11"] enumerate__111_, enumerate__112_ with
          | _, [] -> Ppx_enumerate_lib.List.rev acc
          | enumerate__109_ :: enumerate__113_, enumerate__110_ :: _ ->
            loop
              (Fields { a = enumerate__109_; b = enumerate__110_ } :: acc)
              enumerate__113_
              enumerate__112_
          | [], _ :: enumerate__113_ -> loop acc enumerate__107_ enumerate__113_
          | _ -> assert false
        in
        loop [] enumerate__107_ enumerate__108_)
     : t list)
  ;;

  let _ = all

  [@@@end]
end

module Custom_record = struct
  type t =
    { n : (int[@enumerate.custom [ 7 ]])
    ; b : bool
    }
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : t) -> ()

  let all =
    (let enumerate__119_ = [ 7 ] in
     let enumerate__120_ = all_of_bool in
     let rec loop acc enumerate__123_ enumerate__124_ =
       match enumerate__123_, enumerate__124_ with
       | _, [] -> Ppx_enumerate_lib.List.rev acc
       | enumerate__121_ :: enumerate__125_, enumerate__122_ :: _ ->
         loop
           ({ n = enumerate__121_; b = enumerate__122_ } :: acc)
           enumerate__125_
           enumerate__124_
       | [], _ :: enumerate__125_ -> loop acc enumerate__119_ enumerate__125_
     in
     loop [] enumerate__119_ enumerate__120_
     : t list)
  ;;

  let _ = all

  [@@@end]
end

module Phantom = struct
  type 'a phantom = unit [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : 'a phantom) -> ()
  let all_of_phantom : 'a. 'a list -> 'a phantom list = fun _all_of_a -> all_of_unit
  let _ = all_of_phantom

  [@@@end]
end

module Underscore_param = struct
  type _ t = bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  let _ = fun (_ : _ t) -> ()

  let all : 'a__129_. 'a__129_ list -> 'a__129_ t list =
    fun _all_of_a__129_ -> all_of_bool
  ;;

  let _ = all

  [@@@end]
end

module type Portable = sig
  type t [@@deriving sexp_of] [@@deriving_inline enumerate ~portable]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t @@ portable
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end
