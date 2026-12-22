import Tunes.Basic

namespace Tunes

theorem S0_2_4_8 : IsLongest [0, 2, 4, 8] 22 :=
  isLongest [8, 2, 2, 4, 0, 2, 2, 4, 0, 4, 0, 0, 4, 0, 4, 2, 2, 0, 4, 2, 2, 8] (include_str "../../certs/S0_2_4_8.lrat") (by decide) (by native_decide)

end Tunes
