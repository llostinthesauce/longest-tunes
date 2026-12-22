import Tunes.Basic

namespace Tunes

theorem S0 : IsLongest [0] 2 :=
  isLongest [0, 0] (include_str "../../certs/S0.lrat") (by decide) (by native_decide)

end Tunes
