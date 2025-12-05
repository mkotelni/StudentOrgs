class MembershipsController < ApplicationController
 def edit
   @membership = Membership.find(params[:id])
 end
 def update
   @membership = Membership.find(params[:id])
   if @membership.update(membership_params)
     redirect_to @membership.student
   else
     render :edit
   end
 end
 def new
   @membership = Membership.new
 end
 
 def create
   @membership = Membership.new(membership_params)
   if @membership.save
     redirect_to student_path(@membership.student)
   else
     redirect_back fallback_location: root_path, alert: @membership.errors.full_messages.to_sentence
   end

  end

  def destroy
    @membership = Membership.find(params[:id])
    student = @membership.student
    @membership.destroy
    redirect_to student_path(student)
  end
 
  private
  
  def membership_params
    params.require(:membership).permit(:student_id, :club_id, :role)
  end
end
