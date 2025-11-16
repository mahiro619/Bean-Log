class Bean < ApplicationRecord
  mount_uploader :image, ImageUploader
  has_many :comments, dependent: :destroy  
  def self.search(keyword)
    if keyword.present? # もし検索キーワードが入力されていたら
      # 'beans_name' または 'origin' カラムに、keywordが部分一致するものを検索
      where('beans_name LIKE ? OR origin LIKE ? OR shop_name LIKE ? OR roast_level LIKE ? OR process LIKE ? OR about LIKE ?',
      "%#{keyword}%", "%#{keyword}%", "%#{keyword}%", "%#{keyword}%", "%#{keyword}%", "%#{keyword}%")
  else
    all
    end
  end
end


