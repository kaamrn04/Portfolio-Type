class TypesController < ApplicationController
def result
  answers = [params[:q1], params[:q2], params[:q3], params[:q4], params[:q5]]
  @result_type = answers.compact.group_by { |a| a }.max_by { |_, v| v.size }&.first

  @result_type ||= 'rex' 

  case @result_type
  when 'rex'
    @name = "ティラノサウルス"
    @image = "rex.png"        # ← 小文字の .png に修正
    @description = "あなたは圧倒的な存在感を放つリーダータイプ！"
  when 'tricera'
    @name = "トリケラトプス"
    @image = "tricera.png"    # ← スクショに合わせて torikera ではなく tricera.png に修正
    @description = "あなたは穏やかでマイペースな癒やし系。"
  when 'ptera'
    @name = "プテラノドン"
    @image = "ptera.png"      # ← 小文字の .png に修正
    @description = "あなたは自由を愛する冒険家！"
  end
end
end