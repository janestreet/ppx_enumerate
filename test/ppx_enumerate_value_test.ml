open! Base
open Expect_test_helpers_base
open Ppx_enumerate_lib.Export

let test (module M : Test_inline.Abstract) = print_s [%sexp (M.all : M.t list)]

module _ : module type of Test_inline = struct
  module type Abstract = Test_inline.Abstract
  module type Portable = Test_inline.Portable

  module Abstract = Test_inline.Abstract

  let%expect_test _ =
    test (module Abstract);
    [%expect {| () |}]
  ;;

  module Variant = struct
    include Test_inline.Variant

    type nonrec t = t =
      | Nullary
      | Tuple_args of bool * bool
      | Inline_record of
          { a : bool
          ; b : bool
          }
    [@@deriving sexp_of]
  end

  let%expect_test _ =
    test (module Variant);
    [%expect
      {|
      (Nullary
        (Tuple_args false false)
        (Tuple_args true  false)
        (Tuple_args false true)
        (Tuple_args true  true)
        (Inline_record (a false) (b false))
        (Inline_record (a true)  (b false))
        (Inline_record (a false) (b true))
        (Inline_record (a true)  (b true)))
      |}]
  ;;

  module Record = struct
    include Test_inline.Record

    type nonrec t = t =
      { x : bool
      ; y : bool
      }
    [@@deriving sexp_of]
  end

  let%expect_test _ =
    test (module Record);
    [%expect
      {|
      (((x false) (y false))
       ((x true)  (y false))
       ((x false) (y true))
       ((x true)  (y true)))
      |}]
  ;;

  module Tuple = Test_inline.Tuple

  let%expect_test _ =
    test (module Tuple);
    [%expect
      {|
      ((false false)
       (true  false)
       (false true)
       (true  true))
      |}]
  ;;

  module Parameterized = Test_inline.Parameterized

  let%expect_test _ =
    test
      (module struct
        type t = bool Parameterized.t [@@deriving enumerate, sexp_of]
      end);
    [%expect
      {|
      ((false false)
       (true  false)
       (false true)
       (true  true))
      |}]
  ;;

  module Alias = Test_inline.Alias

  let%expect_test _ =
    test (module Alias);
    [%expect {| (false true) |}]
  ;;

  module Custom = Test_inline.Custom

  let%expect_test _ =
    test (module Custom);
    [%expect
      {|
      ((0 false)
       (1 false)
       (0 true)
       (1 true))
      |}]
  ;;

  module Named = Test_inline.Named

  let%expect_test _ =
    test
      (module struct
        type t = Named.foo [@@deriving enumerate, sexp_of]
      end);
    [%expect
      {|
      (()
       (false)
       (true))
      |}]
  ;;

  module Base = Test_inline.Base

  let%expect_test _ =
    test (module Base);
    [%expect
      {|
      (A
        (B false)
        (B true))
      |}]
  ;;

  module Rinherit_basic = Test_inline.Rinherit_basic

  let%expect_test _ =
    test (module Rinherit_basic);
    [%expect
      {|
      (A
        (B false)
        (B true)
        C)
      |}]
  ;;

  module No_exhaust = struct
    include Test_inline.No_exhaust

    type nonrec t = t =
      { f1 : bool
      ; f2 : bool
      ; f3 : bool
      }
    [@@deriving sexp_of]
  end

  let%expect_test _ =
    test (module No_exhaust);
    [%expect
      {|
      (((f1 false) (f2 false) (f3 false))
       ((f1 true)  (f2 false) (f3 false))
       ((f1 false) (f2 true)  (f3 false))
       ((f1 true)  (f2 true)  (f3 false))
       ((f1 false) (f2 false) (f3 true))
       ((f1 true)  (f2 false) (f3 true))
       ((f1 false) (f2 true)  (f3 true))
       ((f1 true)  (f2 true)  (f3 true)))
      |}]
  ;;

  module No_exhaust_variant = struct
    include Test_inline.No_exhaust_variant

    type nonrec t = t =
      | Args of bool * bool
      | Fields of
          { a : bool
          ; b : bool
          }
    [@@deriving sexp_of]
  end

  let%expect_test _ =
    test (module No_exhaust_variant);
    [%expect
      {|
      ((Args false false)
       (Args true  false)
       (Args false true)
       (Args true  true)
       (Fields (a false) (b false))
       (Fields (a true)  (b false))
       (Fields (a false) (b true))
       (Fields (a true)  (b true)))
      |}]
  ;;

  module Custom_record = struct
    include Test_inline.Custom_record

    type nonrec t = t =
      { n : int
      ; b : bool
      }
    [@@deriving sexp_of]
  end

  let%expect_test _ =
    test (module Custom_record);
    [%expect
      {|
      (((n 7) (b false))
       ((n 7) (b true)))
      |}]
  ;;

  module Phantom = Test_inline.Phantom

  let%expect_test _ =
    test
      (module struct
        type t = bool Phantom.phantom [@@deriving enumerate, sexp_of]
      end);
    [%expect {| (()) |}]
  ;;

  module Underscore_param = Test_inline.Underscore_param

  let%expect_test _ =
    test
      (module struct
        type t = bool Underscore_param.t [@@deriving enumerate, sexp_of]
      end);
    [%expect {| (false true) |}]
  ;;
end

(* Tests of the [%all] extension. *)

let%expect_test _ =
  print_s ([%sexp_of: (bool * bool) list] [%all: bool * bool]);
  [%expect
    {|
    ((false false)
     (true  false)
     (false true)
     (true  true))
    |}]
;;

let%expect_test _ =
  print_s ([%sexp_of: [ `A | `B of bool | `C ] list] [%all: [ Test_inline.Base.t | `C ]]);
  [%expect
    {|
    (A
      (B false)
      (B true)
      C)
    |}]
;;

let%expect_test _ =
  print_s ([%sexp_of: int option list] [%all: (int[@enumerate.custom [ 3; 4 ]]) option]);
  [%expect
    {|
    (()
     (3)
     (4))
    |}]
;;
