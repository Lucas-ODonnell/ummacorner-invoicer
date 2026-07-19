class OrdersController < ApplicationController
  before_action :set_order, only: [:show, :edit, :update, :destroy, :invoice, :update_status]

  def index
    @orders = Order.includes(:customer).order(placed_at: :desc)
  end

  def show; end

  def new
    @order = Order.new(placed_at: Time.current)
    @customers = Customer.order(:name)
    @menu_items = MenuItem.order(:name)
  end

  def create
    if params[:order][:placed_at_date].present?
      date = params[:order].delete(:placed_at_date)
      time = params[:order].delete(:placed_at_time) || '00:00'
      params[:order][:placed_at] = Time.zone.parse("#{date} #{time}")
    end
    @order = Order.new(order_params)
    if @order.save
      redirect_to @order, notice: "Order created successfully."
    else
      @customers = Customer.order(:name)
      @menu_items = MenuItem.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @customers = Customer.order(:name)
    @menu_items = MenuItem.order(:name)
  end

  def update
    if @order.update(order_params)
      redirect_to @order, notice: "Order updated successfully."
    else
      @customers = Customer.order(:name)
      @menu_items = MenuItem.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @order.destroy
    redirect_to orders_path, notice: "Order deleted."
  end

  def invoice
    render layout: "invoice"
  end

  def update_status
    @order.update(status: params[:status])
    redirect_to @order, notice: "Status updated."
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end

  def order_params
    params.require(:order).permit(
      :customer_id, :placed_at, :status, :notes,
      order_items_attributes: [:id, :menu_item_id, :quantity, :price_at_time, :modifications, :_destroy]
    )
  end
end
