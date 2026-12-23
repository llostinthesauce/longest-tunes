import Tunes.Basic

namespace Tunes

theorem S0_2_4_6_8 : IsLongest [0, 2, 4, 6, 8] 34 :=
  isLongest [6, 6, 4, 6, 6, 8, 0, 8, 8, 2, 6, 0, 8, 2, 2, 6, 2, 0, 0, 4, 0, 0, 2, 6, 2, 2, 8, 0, 6, 2, 8, 8, 0, 8] (include_str "../../certs/S0_2_4_6_8.lrat") (by decide) (by native_decide)

end Tunes
