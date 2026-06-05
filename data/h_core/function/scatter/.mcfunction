#> h_core:scatter/
# 命中精度を作り出す
# @input $(Spread_angle)

# 渡された角度の範囲内の乱数を作り、計算用のスコアボードに代入
$execute store result storage hitsuji:storage Angle_yaw run random value -$(Spread_angle)..$(Spread_angle)
$execute store result storage hitsuji:storage Angle_pitch run random value -$(Spread_angle)..$(Spread_angle)

# 現在の角度に代入
function h_core:scatter/apply_spread with data storage hitsuji:storage