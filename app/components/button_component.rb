class ButtonComponent < ViewComponent::Base
  def initialize(text:, url: "", method: :get, turbo: false, style: :primary, disabled: false)
    @text = text
    @url = url
    @method = method
    @turbo = turbo
    @style = style
    @disabled = disabled
  end

  def classes
    base = "cursor-pointer transition px-4 py-2 ease-in-out duration-150 font-medium w-fit rounded-md"

    if @disabled
      return "#{base} px-3 py-2 rounded bg-gray-300 text-gray-500 cursor-not-allowed opacity-60"
    end

    case @style
    when :primary
      "#{base} bg-blue-600 text-white hover:bg-blue-700"
    when :secondary
      "#{base} bg-gray-200 text-gray-900 hover:bg-gray-300"
    when :link
      "#{base} text-blue-600 underline hover:text-blue-800 bg-transparent p-0"
    end
  end

  def link?
    @method == :get
  end
end
