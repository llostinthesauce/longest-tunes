import Tunes.Basic

namespace Tunes

theorem S0_1_4_7 : IsLongest [0, 1, 4, 7] 40 :=
  isLongest [0, 7, 0, 0, 4, 4, 7, 4, 7, 0, 0, 4, 4, 0, 7, 1, 4, 1, 7, 7, 1, 0, 1, 7, 4, 0, 4, 0, 1, 4, 0, 0, 1, 4, 0, 4, 0, 1, 4, 4] (include_str "../../certs/S0_1_4_7.lrat") (by decide) (by native_decide)

end Tunes
