import Tunes.Basic

namespace Tunes

theorem S0_1 : IsLongest [0, 1] 8 :=
  isLongest [0, 0, 1, 1, 0, 0, 1, 1] (include_str "../../certs/S0_1.lrat") (by decide) (by native_decide)

end Tunes
