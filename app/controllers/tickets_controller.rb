class TicketsController < ApplicationController
  before_action :set_project
  # skip_before_action :authorize_manager!, only: [:show]
  before_action :authorize_manager!, only: [:create, :edit, :update, :destroy]

  def new; end

  def create
    @ticket = @project.tickets.new(ticket_params)
    @ticket.assignee = User.find(params[:ticket][:assignee_id]) if params[:ticket][:assignee_id].present?

    if @ticket.save
      redirect_to @project, notice: 'Ticket was successfully created.'
    else
      render :show
    end
  end
  
  def assign
    @ticket = Ticket.find(params[:id])
    engineer = @project.engineers.find(params[:user_id])
    @ticket.assign_to(engineer)
    redirect_to @project, notice: 'Ticket was successfully assigned.'
  end

  def edit
    @ticket = Ticket.find(params[:id])
    respond_to do |format|
      format.js
    end
  end
  
  def update
    @ticket = Ticket.find(params[:id])
    if @ticket.update(ticket_params)
      redirect_to @project, notice: 'Ticket was successfully updated.'
    else
      render :edit
    end
  end

  def destroy
    @ticket = Ticket.find(params[:id])
    @ticket.destroy
    redirect_to @project, notice: 'Ticket was successfully destroyed.'
  end
  
  private

  def set_project
    @project = Project.find(params[:project_id])
    authorize_project_access!
  end

  def ticket_params
    params.require(:ticket).permit(:title, :description, :status, :user_id)
  end

  def authorize_project_access!
    unless current_user.manager? || current_user.assigned_to_project?(@project)
      redirect_to projects_path, alert: "You don't have access to this project."
    end
  end
end
