class VetsController < ApplicationController
	before_action :authenticate_user!
	before_action :set_vet, only: [:show, :edit, :update, :destroy]

	def index
		@vets = Vet.all 
	end

	def show
		@appointments = @vet.appointments
	end

	def new
		@vet = Vet.new
	end

	def edit
	end

	def create
		@vet = Vet.new(vet_params)
		if @vet.save
			flash[:notice] = "The vet has been created correctly"
			redirect_to vet_path(@vet)
		else
			render :new, status: :unprocessable_entity
		end
	end

	def update
		if @vet.update(vet_params)
			flash[:notice] = "The vet has been updated correctly"
			redirect_to vet_path(@vet)
		else
			render :edit, status: :unprocessable_entity
		end
	end

	def destroy
		@vet.destroy
		flash[:notice] = "The vet has been deleted correctly"
		redirect_to vets_path
	end

	private
	def set_vet
		@vet = Vet.find(params[:id])
	end

	def vet_params
		params.require(:vet).permit(:first_name, :last_name, :email, :specialization, :phone)
	end
end