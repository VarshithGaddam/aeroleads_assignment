class CallsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create, :ai_command]
  
  def index
    @calls = Call.order(created_at: :desc).limit(100)
    @stats = {
      total: Call.count,
      completed: Call.where(status: 'completed').count,
      failed: Call.where(status: 'failed').count,
      busy: Call.where(status: 'busy').count,
      no_answer: Call.where(status: 'no-answer').count
    }
  end
  
  def create
    phone_numbers = params[:phone_numbers].to_s.split(/[\n,]/).map(&:strip).reject(&:blank?)
    
    if phone_numbers.empty?
      render json: { error: 'No phone numbers provided' }, status: :unprocessable_entity
      return
    end
    
    results = []
    phone_numbers.each do |number|
      call = Call.create(phone_number: number, status: 'queued')
      
      # Make the call using Twilio
      begin
        twilio_call = make_twilio_call(number)
        call.update(
          twilio_sid: twilio_call.sid,
          status: twilio_call.status
        )
        results << { number: number, status: 'queued', sid: twilio_call.sid }
      rescue => e
        call.update(status: 'failed', error_message: e.message)
        results << { number: number, status: 'failed', error: e.message }
      end
      
      sleep 1 # Delay between calls
    end
    
    render json: { message: "#{results.count} calls initiated", results: results }
  end
  
  def ai_command
    command = params[:command].to_s.downcase
    
    # Simple AI command parsing
    if command.match(/call\s+(\d+)/)
      number = command.match(/call\s+(\d+)/)[1]
      
      call = Call.create(phone_number: number, status: 'queued')
      
      begin
        twilio_call = make_twilio_call(number)
        call.update(
          twilio_sid: twilio_call.sid,
          status: twilio_call.status
        )
        
        render json: { 
          message: "Calling #{number}...", 
          call_id: call.id,
          status: twilio_call.status 
        }
      rescue => e
        call.update(status: 'failed', error_message: e.message)
        render json: { error: e.message }, status: :unprocessable_entity
      end
    else
      render json: { 
        error: 'Command not recognized. Try: "call 18001234567"' 
      }, status: :unprocessable_entity
    end
  end
  
  def logs
    @calls = Call.order(created_at: :desc).limit(100)
    render json: @calls
  end
  
  private
  
  def make_twilio_call(phone_number)
    client = Twilio::REST::Client.new(
      ENV['TWILIO_ACCOUNT_SID'],
      ENV['TWILIO_AUTH_TOKEN']
    )
    
    client.calls.create(
      from: ENV['TWILIO_PHONE_NUMBER'],
      to: phone_number,
      url: 'http://demo.twilio.com/docs/voice.xml' # Default Twilio voice message
      # For AI voice, you can use TwiML with <Say> verb or connect to AI voice service
    )
  end
end
