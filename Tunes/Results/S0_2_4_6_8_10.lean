import Tunes.Basic

namespace Tunes

theorem S0_2_4_6_8_10 : IsLongest [0, 2, 4, 6, 8, 10] 36 :=
  isLongest [4, 10, 8, 10, 6, 4, 6, 0, 10, 0, 0, 10, 0, 6, 4, 6, 10, 8, 10, 4, 2, 4, 0, 10, 0, 6, 4, 6, 6, 4, 6, 0, 10, 0, 4, 2] (include_str "../../certs/S0_2_4_6_8_10.lrat") (by decide) (by native_decide)

end Tunes
