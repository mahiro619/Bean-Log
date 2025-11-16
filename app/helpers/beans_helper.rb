module BeansHelper
  # 評価の数値(1~5)を、星の幅のパーセント(20%~100%)に変換する
  def get_percent(rating)
    # ratingがnil（評価なし）の場合は0を返す
    return 0 unless rating.present?

    # 5段階評価を100%満点に変換して、整数で返す
    percent = (rating / 5.0) * 100
    return percent.round
  end
end
