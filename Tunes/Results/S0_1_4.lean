import Tunes.Basic

namespace Tunes

theorem S0_1_4 : IsLongest [0, 1, 4] 26 :=
  isLongest [1, 1, 4, 4, 0, 1, 1, 0, 1, 0, 4, 4, 0, 0, 4, 4, 0, 1, 0, 1, 1, 0, 4, 4, 1, 1] (include_str "../../certs/S0_1_4.lrat") (by decide) (by native_decide)

end Tunes
