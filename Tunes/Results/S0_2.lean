import Tunes.Basic

namespace Tunes

theorem S0_2 : IsLongest [0, 2] 8 :=
  isLongest [0, 0, 2, 2, 0, 0, 2, 2] (include_str "../../certs/S0_2.lrat") (by decide) (by native_decide)

end Tunes
