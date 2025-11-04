class ArticlesController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:generate_bulk, :ai_generate]
  
  def index
    @articles = Article.order(created_at: :desc)
  end
  
  def show
    @article = Article.find(params[:id])
  end
  
  def new
    @article = Article.new
  end
  
  def create
    @article = Article.new(article_params)
    
    if @article.save
      redirect_to @article, notice: 'Article created successfully'
    else
      render :new
    end
  end
  
  def ai_generate
    prompt = params[:prompt].to_s
    
    if prompt.blank?
      render json: { error: 'Prompt is required' }, status: :unprocessable_entity
      return
    end
    
    # Parse titles from prompt
    titles = extract_titles_from_prompt(prompt)
    
    if titles.empty?
      render json: { error: 'No titles found in prompt' }, status: :unprocessable_entity
      return
    end
    
    generated = []
    titles.each do |title_info|
      content = generate_article_content(title_info[:title], title_info[:details])
      
      article = Article.create(
        title: title_info[:title],
        content: content,
        author: 'AI Generator'
      )
      
      generated << { id: article.id, title: article.title }
    end
    
    render json: { 
      message: "Generated #{generated.count} articles", 
      articles: generated 
    }
  end
  
  def generate_bulk
    titles_text = params[:titles].to_s
    lines = titles_text.split("\n").map(&:strip).reject(&:blank?)
    
    if lines.empty?
      render json: { error: 'No titles provided' }, status: :unprocessable_entity
      return
    end
    
    generated = []
    lines.each do |line|
      # Parse line format: "Title | Details" or just "Title"
      parts = line.split('|').map(&:strip)
      title = parts[0]
      details = parts[1] || ''
      
      content = generate_article_content(title, details)
      
      article = Article.create(
        title: title,
        content: content,
        author: 'AI Generator'
      )
      
      generated << { id: article.id, title: article.title }
    end
    
    render json: { 
      message: "Generated #{generated.count} articles", 
      articles: generated 
    }
  end
  
  private
  
  def article_params
    params.require(:article).permit(:title, :content, :author)
  end
  
  def extract_titles_from_prompt(prompt)
    # Simple parsing - look for numbered lists or bullet points
    titles = []
    
    lines = prompt.split("\n").map(&:strip).reject(&:blank?)
    
    lines.each do |line|
      # Match patterns like "1. Title" or "- Title" or "Title | Details"
      if line.match(/^\d+\.\s*(.+)/) || line.match(/^[-*]\s*(.+)/)
        match = line.match(/^\d+\.\s*(.+)/) || line.match(/^[-*]\s*(.+)/)
        full_text = match[1]
        
        parts = full_text.split('|').map(&:strip)
        titles << { title: parts[0], details: parts[1] || '' }
      elsif line.include?('|')
        parts = line.split('|').map(&:strip)
        titles << { title: parts[0], details: parts[1] || '' }
      elsif line.length > 10 # Assume it's a title if long enough
        titles << { title: line, details: '' }
      end
    end
    
    titles
  end
  
  def generate_article_content(title, details = '')
    # Try multiple AI services
    
    # Option 1: OpenAI/ChatGPT
    if ENV['OPENAI_API_KEY'].present?
      return generate_with_openai(title, details)
    end
    
    # Option 2: Gemini
    if ENV['GEMINI_API_KEY'].present?
      return generate_with_gemini(title, details)
    end
    
    # Fallback: Template-based content
    generate_template_content(title, details)
  end
  
  def generate_with_openai(title, details)
    require 'openai'
    
    client = OpenAI::Client.new(access_token: ENV['OPENAI_API_KEY'])
    
    prompt = "Write a comprehensive technical blog article about: #{title}"
    prompt += "\nAdditional context: #{details}" if details.present?
    prompt += "\n\nThe article should be well-structured with introduction, main content, code examples if relevant, and conclusion. Make it informative and engaging for developers."
    
    response = client.chat(
      parameters: {
        model: 'gpt-3.5-turbo',
        messages: [{ role: 'user', content: prompt }],
        max_tokens: 2000
      }
    )
    
    response.dig('choices', 0, 'message', 'content')
  rescue => e
    Rails.logger.error "OpenAI error: #{e.message}"
    generate_template_content(title, details)
  end
  
  def generate_with_gemini(title, details)
    require 'httparty'
    
    url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=#{ENV['GEMINI_API_KEY']}"
    
    prompt = "Write a comprehensive technical blog article about: #{title}"
    prompt += "\nAdditional context: #{details}" if details.present?
    prompt += "\n\nThe article should be well-structured with introduction, main content, code examples if relevant, and conclusion. Make it informative and engaging for developers."
    
    response = HTTParty.post(url,
      headers: { 'Content-Type' => 'application/json' },
      body: {
        contents: [{
          parts: [{ text: prompt }]
        }]
      }.to_json
    )
    
    response.dig('candidates', 0, 'content', 'parts', 0, 'text')
  rescue => e
    Rails.logger.error "Gemini error: #{e.message}"
    generate_template_content(title, details)
  end
  
  def generate_template_content(title, details)
    <<~CONTENT
      # #{title}

      ## Introduction

      #{details.present? ? details : "This article explores #{title} in depth, covering key concepts and practical applications."}

      ## Overview

      #{title} is an important topic in modern software development. Understanding this concept is crucial for developers who want to build robust and scalable applications.

      ## Key Concepts

      1. **Fundamentals**: The basic principles that underpin #{title}
      2. **Best Practices**: Industry-standard approaches and patterns
      3. **Common Pitfalls**: Mistakes to avoid when working with #{title}
      4. **Real-world Applications**: How #{title} is used in production systems

      ## Implementation

      When implementing #{title}, consider the following:

      - Start with a clear understanding of requirements
      - Follow established patterns and conventions
      - Write clean, maintainable code
      - Test thoroughly
      - Document your work

      ## Code Example

      ```ruby
      # Example implementation
      class Example
        def initialize
          @data = []
        end
        
        def process
          # Implementation details
          @data.each do |item|
            puts item
          end
        end
      end
      ```

      ## Best Practices

      - Keep it simple and maintainable
      - Follow SOLID principles
      - Write comprehensive tests
      - Document edge cases
      - Consider performance implications

      ## Conclusion

      #{title} is a valuable concept that every developer should understand. By following the principles outlined in this article, you can effectively apply #{title} in your projects.

      ## Further Reading

      - Official documentation
      - Community resources
      - Related articles and tutorials

      ---

      *Generated by AI Blog Generator*
    CONTENT
  end
end
