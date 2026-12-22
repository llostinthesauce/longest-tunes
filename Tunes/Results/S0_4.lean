import Tunes.Basic

namespace Tunes

theorem S0_4 : IsLongest [0, 4] 8 :=
  isLongest [0, 0, 4, 4, 0, 0, 4, 4] (include_str "../../certs/S0_4.lrat") (by decide) (by native_decide)

end Tunes
