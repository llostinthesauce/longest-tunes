import Tunes.Basic

namespace Tunes

theorem S0_4_8 : IsLongest [0, 4, 8] 8 :=
  isLongest [4, 0, 4, 4, 8, 4, 8, 8] (include_str "../../certs/S0_4_8.lrat") (by decide) (by native_decide)

end Tunes
