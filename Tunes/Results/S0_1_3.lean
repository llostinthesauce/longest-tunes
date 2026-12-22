import Tunes.Basic

namespace Tunes

theorem S0_1_3 : IsLongest [0, 1, 3] 26 :=
  isLongest [1, 1, 3, 3, 0, 1, 1, 0, 1, 0, 3, 3, 0, 0, 3, 3, 0, 1, 0, 1, 1, 0, 3, 3, 1, 1] (include_str "../../certs/S0_1_3.lrat") (by decide) (by native_decide)

end Tunes
