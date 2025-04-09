class ProjectsController < ApplicationController
  # skip_before_action :authorize_manager!, only: [:index, :show]
  before_action :authorize_manager!, only: [:new, :create, :edit, :update, :destroy]

  def index
    @projects = current_user.manager? ? Project.all : current_user.assigned_projects
    @project = Project.new
  end

  def show
    @project = Project.find(params[:id])
    authorize_project_access!
    @tickets = @project.tickets
    @ticket = Ticket.new
    @comment = Comment.new
    @history = (@project.comments + @project.status_changes).sort_by(&:created_at)
    @available_engineers = User.engineer.where.not(id: @project.engineers.pluck(:id))
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)
    @project.manager = current_user

    if @project.save
      redirect_to projects_path, notice: 'Project was successfully created.'
    else
      @projects = Project.all
      render :index
    end
  end

  def assign_engineer
    @project = Project.find(params[:id])
    user = User.find(params[:user_id])
    @project.assign_engineer(user)
    redirect_to @project, notice: 'Engineer was successfully assigned.'
  end

  def unassign_engineer
    @project = Project.find(params[:id])
    user = User.find(params[:user_id])
    @project.unassign_engineer(user)
    redirect_to @project, notice: 'Engineer was successfully unassigned.'
  end

  def edit
    @project = Project.find(params[:id])
    respond_to do |format|
      format.js
    end
  end

  def update
    @project = Project.find(params[:id])
    if @project.update(project_params)
      redirect_to projects_path, notice: 'Project was successfully updated.'
    else
      render :edit
    end
  end

  def update_status
    @project = Project.find(params[:id])
    if @project.update_status(params[:status], current_user)
      redirect_to @project, notice: 'Status was successfully updated.'
    else
      redirect_to @project, alert: 'Failed to update status.'
    end
  end

  def destroy
    @project = Project.find(params[:id])
    @project.destroy
    redirect_to projects_url, notice: 'Project was successfully destroyed.'
  end

  private

  def project_params
    params.require(:project).permit(:title, :status, engineer_ids: [])
  end

  def authorize_project_access!
    unless current_user.manager? || current_user.assigned_to_project?(@project)
      redirect_to projects_path, alert: "You don't have access to this project."
    end
  end
end
