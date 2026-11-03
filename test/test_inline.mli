module type Abstract = sig
  type t [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Abstract : Abstract

module Variant : sig
  type t =
    | Nullary
    | Tuple_args of bool * bool
    | Inline_record of
        { a : bool
        ; b : bool
        }
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Record : sig
  type t =
    { x : bool
    ; y : bool
    }
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Tuple : sig
  type t = bool * bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Parameterized : sig
  type 'a t = 'a * bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S1 with type 'a t := 'a t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Alias : sig
  type t = bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Custom : sig
  type t = int * bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Named : sig
  type foo = bool option [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    val all_of_foo : foo list
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Base : sig
  type t =
    [ `A
    | `B of bool
    ]
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Rinherit_basic : sig
  type t =
    [ Base.t
    | `C
    ]
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module No_exhaust : sig
  type t =
    { f1 : bool
    ; f2 : bool
    ; f3 : bool
    }
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module No_exhaust_variant : sig
  type t =
    | Args of bool * bool
    | Fields of
        { a : bool
        ; b : bool
        }
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Custom_record : sig
  type t =
    { n : int
    ; b : bool
    }
  [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S with type t := t
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Phantom : sig
  type 'a phantom = unit [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    val all_of_phantom : 'a list -> 'a phantom list
  end
  [@@ocaml.doc "@inline"]

  [@@@end]
end

module Underscore_param : sig
  type _ t = bool [@@deriving sexp_of] [@@deriving_inline enumerate]

  include sig
    [@@@ocaml.warning "-32"]

    include Ppx_enumerate_lib.Enumerable.S1 with type 'a__002_ t := 'a__002_ t
  end
  [@@ocaml.doc "@inline"]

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
