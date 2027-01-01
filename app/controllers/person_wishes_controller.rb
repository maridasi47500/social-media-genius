class PersonWishesController < ApplicationController
  before_action :set_person_wish, only: %i[ show edit update destroy ]

  # GET /person_wishes or /person_wishes.json
  def index
    @person_wishes = PersonWish.all
  end

  # GET /person_wishes/1 or /person_wishes/1.json
  def show
  end

  # GET /person_wishes/new
  def new
    @person_wish = PersonWish.new
  end

  # GET /person_wishes/1/edit
  def edit
  end

  # POST /person_wishes or /person_wishes.json
  def create
    @person_wish = PersonWish.new(person_wish_params)

    respond_to do |format|
      if @person_wish.save
        format.html { redirect_to @person_wish, notice: "Person wish was successfully created." }
        format.json { render :show, status: :created, location: @person_wish }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @person_wish.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /person_wishes/1 or /person_wishes/1.json
  def update
    respond_to do |format|
      if @person_wish.update(person_wish_params)
        format.html { redirect_to @person_wish, notice: "Person wish was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @person_wish }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @person_wish.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /person_wishes/1 or /person_wishes/1.json
  def destroy
    @person_wish.destroy!

    respond_to do |format|
      format.html { redirect_to person_wishes_path, notice: "Person wish was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_person_wish
      @person_wish = PersonWish.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def person_wish_params
      params.expect(person_wish: [ :customer_wish_id, :person_id, :wish_type, :time_spent, :city_id, :begin_date, :end_date, :description ])
    end
end
