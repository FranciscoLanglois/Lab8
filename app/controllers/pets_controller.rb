class PetsController < ApplicationController
	before_action :authenticate_user!
	before_action :set_pet, only: [:show, :edit, :update, :destroy]

	def index
		@pets = Pet.includes(:owner).all 
	end

	def show
		@owner = @pet.owner
		@appointments = @pet.appointments
	end

	def new
		@pet = Pet.new
	end

	def edit
	end

	def create
		@pet = Pet.new(pet_params)
		if @pet.save
			flash[:notice] = "The pet has been created correctly"
			redirect_to pet_path(@pet)
		else
			render :new, status: :unprocessable_entity
		end
	end

	def update
		if @pet.update(pet_params)
			flash[:notice] = "The pet has been updated correctly"
			redirect_to pet_path(@pet)
		else
			render :edit, status: :unprocessable_entity
		end
	end

	def destroy
		@pet.destroy
		flash[:notice] = "The pet has been deleted correctly"
		redirect_to pets_path
	end

	private
	def set_pet
		@pet = Pet.find(params[:id])
	end

	def pet_params
		params.require(:pet).permit(:name, :species, :breed, :date_of_birth, :weight, :owner_id, :photo)
	end
end
