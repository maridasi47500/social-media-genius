class CustomerWishesController < ApplicationController
  before_action :set_customer_wish, only: %i[ show edit update destroy ]

  # GET /customer_wishes or /customer_wishes.json
  def index
    @customer_wishes = CustomerWish.all
  end

  # GET /customer_wishes/1 or /customer_wishes/1.json
  def show
  end

  # GET /customer_wishes/new
  def new
    @customer_wish = CustomerWish.new
    render layout: false
  end

  # GET /customer_wishes/1/edit
  def edit
  end

  # POST /customer_wishes or /customer_wishes.json
  def create
    @customer_wish = CustomerWish.new(customer_wish_params)

    respond_to do |format|
      if @customer_wish.save
        format.html { redirect_to @customer_wish, notice: "Customer wish was successfully created." }
        format.json { render :show, status: :created, location: @customer_wish }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @customer_wish.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /customer_wishes/1 or /customer_wishes/1.json
  def update
    respond_to do |format|
      if @customer_wish.update(customer_wish_params)
        format.html { redirect_to @customer_wish, notice: "Customer wish was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @customer_wish }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @customer_wish.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /customer_wishes/1 or /customer_wishes/1.json
  def destroy
    @customer_wish.destroy!

    respond_to do |format|
      format.html { redirect_to customer_wishes_path, notice: "Customer wish was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_customer_wish
      @customer_wish = CustomerWish.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def customer_wish_params
      params.expect(customer_wish: [ :firstname, :fm, :pic ])
    end
end
