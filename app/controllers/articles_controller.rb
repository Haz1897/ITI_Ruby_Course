class ArticlesController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_my_article, only: [:edit, :update, :destroy]

  def index
    @articles = Article.where(public: true)
  end

  def my_articles
    @articles = current_user.articles
  end

  def show
    @article = Article.find(params[:id])
  end

  def new
    @article = current_user.articles.new
  end

  def create
    @article = current_user.articles.new(article_params)
    if @article.save
      redirect_to @article
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @article.update(article_params)
      redirect_to @article
    else
      render :edit
    end
  end

  def destroy
    @article.destroy
    redirect_to articles_path
  end

  def report
  @article = Article.find(params[:id])
  @article.reports_count = (@article.reports_count || 0) + 1
  @article.save
  redirect_to articles_path
end

  private

  def set_my_article
    @article = current_user.articles.find_by(id: params[:id])
    redirect_to articles_path, alert: "Not authorized" unless @article
  end

  def article_params
    params.require(:article).permit(:title, :content, :public, :image)
  end
end