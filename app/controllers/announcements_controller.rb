class AnnouncementsController < ApplicationController
  before_action :require_hr!, except: %i[ index show ]
  before_action :set_announcement, only: %i[ show edit update destroy publish ]

  def index
    @announcements = if current_user.hr?
      Announcement.includes(:author).order(created_at: :desc)
    else
      Announcement.published.includes(:author).pinned_first
    end
  end

  def show
    redirect_to announcements_path, alert: "Duyuru yayında değil." unless current_user.hr? || @announcement.published?
  end

  def new
    @announcement = Announcement.new
  end

  def create
    @announcement = current_user.authored_announcements.build(announcement_params)

    if @announcement.save
      audit!("announcement.created", auditable: @announcement)
      redirect_to @announcement, notice: "Duyuru oluşturuldu."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @announcement.update(announcement_params)
      audit!("announcement.updated", auditable: @announcement)
      redirect_to @announcement, notice: "Duyuru güncellendi."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @announcement.destroy!
    audit!("announcement.deleted", metadata: { title: @announcement.title })
    redirect_to announcements_path, notice: "Duyuru silindi."
  end

  def publish
    @announcement.publish!
    audit!("announcement.published", auditable: @announcement)
    redirect_to @announcement, notice: "Duyuru yayınlandı."
  end

  private

    def set_announcement
      @announcement = Announcement.find(params[:id])
    end

    def announcement_params
      params.require(:announcement).permit(:title, :body, :pinned, :published_at)
    end
end
