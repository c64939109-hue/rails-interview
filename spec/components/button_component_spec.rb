# frozen_string_literal: true

require "rails_helper"

RSpec.describe ButtonComponent, type: :component do
  let(:text) { "Click Me" }
  let(:url) { "/sample" }

  describe "rendering" do
    it "renders the provided text" do
      render_inline(described_class.new(text:, url:))
      expect(rendered_content).to include("Click Me")
    end
  end

  describe "#link?" do
    it "returns true when method is :get" do
      component = described_class.new(text:, url:, method: :get)
      expect(component.link?).to eq(true)
    end

    it "returns false when method is not :get" do
      component = described_class.new(text:, url:, method: :post)
      expect(component.link?).to eq(false)
    end
  end

  describe "HTML structure" do
    let(:text) { "Click me" }
    let(:url)  { "/test" }
  
    context "when method is :get" do
      it "renders as a link" do
        result = render_inline(described_class.new(text:, url:, method: :get))
  
        expect(result.css("a[href='#{url}']").text.strip).to eq(text)
      end
    end
  
    context "when method is :post" do
      it "renders as a form with a button" do
        result = render_inline(described_class.new(text:, url:, method: :post))
  
        form = result.css("form[action='#{url}'][method='post']")
        expect(form.count).to eq(1)
  
        expect(form.css("button").text.strip).to eq(text)
      end
    end
  end

  describe "styles" do
    it "applies primary classes" do
      render_inline(described_class.new(text:, url:, style: :primary))
      expect(rendered_content).to include("bg-blue-600")
      expect(rendered_content).to include("text-white")
    end

    it "applies secondary classes" do
      render_inline(described_class.new(text:, url:, style: :secondary))
      expect(rendered_content).to include("bg-gray-200")
      expect(rendered_content).to include("text-gray-900")
    end

    it "applies link style classes" do
      render_inline(described_class.new(text:, url:, style: :link))
      expect(rendered_content).to include("underline")
      expect(rendered_content).to include("text-blue-600")
    end
  end

  describe "disabled state" do
    it "applies disabled styles" do
      render_inline(described_class.new(text:, url:, disabled: true))

      expect(rendered_content).to include("cursor-not-allowed")
      expect(rendered_content).to include("opacity-60")
    end

    it "does not have hover classes when disabled" do
      render_inline(described_class.new(text:, url:, disabled: true))

      expect(rendered_content).not_to include("hover:bg-")
    end
  end

  describe "turbo stream" do
    it "adds turbo_stream attribute when enabled" do
      render_inline(described_class.new(text:, url:, method: :post, turbo: true))
      expect(rendered_content).to include("data-turbo-stream=\"true\"")
    end

    it "does not add turbo_stream when false" do
      render_inline(described_class.new(text:, url:, method: :post, turbo: false))
      expect(rendered_content).not_to include("data-turbo-stream")
    end
  end
end
