import Tunes.Basic

namespace Tunes

theorem S0_1_2 : IsLongest [0, 1, 2] 22 :=
  isLongest [1, 1, 2, 0, 2, 1, 1, 0, 2, 0, 2, 2, 0, 2, 0, 1, 1, 2, 0, 2, 1, 1] (include_str "../../certs/S0_1_2.lrat") (by decide) (by native_decide)

end Tunes
