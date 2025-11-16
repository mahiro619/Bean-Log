class BeansController < ApplicationController
 
 before_action :authenticate_user!, only: [:new, :create]

  def index
    @beans = Bean.search(params[:keyword]).order(rating: :desc)
  end
   

  def new
    @bean = Bean.new
  end

  def create
    @bean = Bean.new(bean_params)
    
    if @bean.save
      redirect_to beans_path
    else
      render :new, status: :unprocessable_entity
    end
  end # <- createメソッドのend

  def show
    @bean = Bean.find(params[:id])
    @comments = @bean.comments
    @comment = Comment.new
  end

  def edit
    @bean = Bean.find(params[:id])
  end

  def update
    @bean = Bean.find(params[:id])

    if @bean.update(bean_params)
      redirect_to beans_path 
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @bean = Bean.find(params[:id])
    @bean.destroy
    redirect_to beans_path, status: :see_other, notice: "評価を削除しました。"
  end
    

  private

  def bean_params
    params.require(:bean).permit(:beans_name, :shop_name, :price, :roast_level, :origin, :process, :about, :rating, :image)
  end # <- bean_paramsメソッドのend
end