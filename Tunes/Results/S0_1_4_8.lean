import Tunes.Basic

namespace Tunes

theorem S0_1_4_8 : IsLongest [0, 1, 4, 8] 30 :=
  isLongest [0, 0, 1, 0, 4, 1, 4, 1, 0, 0, 1, 1, 4, 8, 1, 4, 4, 8, 8, 4, 8, 4, 1, 0, 1, 1, 0, 0, 8, 1] (include_str "../../certs/S0_1_4_8.lrat") (by decide) (by native_decide)

end Tunes
