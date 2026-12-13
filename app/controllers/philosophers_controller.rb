class PhilosophersController < ApplicationController
  # Only administrators can manage philosopher records
  before_action :require_admin!, only: [:new, :create, :edit, :update, :destroy]
  # Find the philosopher before showing, editing, or deleting
  before_action :set_philosopher, only: [:show, :edit, :update, :destroy]

  # List all philosophers alphabetically for browsing
  def index
    @philosophers = Philosopher.order(:first_name, :last_name)
  end

  # Display a single philosopher's details
  def show; end

  # Form for creating a new philosopher (admin only)
  def new
    @philosopher = Philosopher.new
  end

  # Create a new philosopher record
  def create
    @philosopher = Philosopher.new(philosopher_params)
    if @philosopher.save
      redirect_to @philosopher, notice: "Philosopher created."
    else
      # Show form again with validation errors
      render :new, status: :unprocessable_entity
    end
  end

  # Form for editing an existing philosopher
  def edit; end

  # Update philosopher details
  def update
    if @philosopher.update(philosopher_params)
      redirect_to @philosopher, notice: "Philosopher updated."
    else
      # Show form again with validation errors
      render :edit, status: :unprocessable_entity
    end
  end

  # Remove a philosopher from the system
  def destroy
    @philosopher.destroy
    redirect_to philosophers_path, notice: "Philosopher deleted."
  end

  private

  # Find the specific philosopher we're working with
  def set_philosopher
    @philosopher = Philosopher.find(params[:id])
  end

  # Security: only allow permitted parameters for philosopher data
  def philosopher_params
    params.require(:philosopher).permit(:first_name, :last_name, :birth_year, :death_year, :biography)
  end
end