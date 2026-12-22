import Tunes.Basic

namespace Tunes

theorem S0_2_4_6 : IsLongest [0, 2, 4, 6] 31 :=
  isLongest [0, 4, 0, 0, 4, 4, 6, 0, 4, 2, 4, 2, 6, 4, 6, 0, 0, 2, 2, 0, 0, 6, 2, 4, 2, 6, 4, 6, 2, 2, 4] (include_str "../../certs/S0_2_4_6.lrat") (by decide) (by native_decide)

end Tunes
