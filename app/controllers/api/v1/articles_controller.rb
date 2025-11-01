module Api
  module V1
    class ArticlesController < ApplicationController
      before_action :set_article, only: [:show, :update, :destroy]

      def index
        articles = Article.all.order(created_at: :desc)
        render json: articles, status: :ok
      end

      def show
        render json: @article, status: :ok
      end

      def create
        article = Article.new(article_params)
        if article.save
          render json: article, status: :created
        else
          render json: { errors: article.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        if @article.update(article_params)
          render json: @article, status: :ok
        else
          render json: { errors: @article.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        @article.destroy
        head :no_content
      end

      private

      def set_article
        @article = Article.find_by(id: params[:id])
        render json: { error: 'Not Found' }, status: :not_found unless @article
      end

      def article_params
        params.require(:article).permit(:title, :body)
      end
    end
  end
end
