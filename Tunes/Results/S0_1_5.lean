import Tunes.Basic

namespace Tunes

theorem S0_1_5 : IsLongest [0, 1, 5] 26 :=
  isLongest [1, 1, 5, 5, 0, 1, 1, 0, 1, 0, 5, 5, 0, 0, 5, 5, 0, 1, 0, 1, 1, 0, 5, 5, 1, 1] (include_str "../../certs/S0_1_5.lrat") (by decide) (by native_decide)

end Tunes
