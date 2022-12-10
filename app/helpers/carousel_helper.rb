module CarouselHelper
  include ActionView::Helpers::TagHelper

  def carousel(images)
    # Create a wrapper element for the carousel
    carousel_wrapper = content_tag(:div, class: "carousel-wrapper") do
      # Create an inner element for the carousel items
      carousel_inner = content_tag(:div, class: "carousel-inner") do
        # Create a div for each image in the images array
        images.map do |image|
          content_tag(:div, class: "item") do
            # Create an image element for each image
            image_tag(image)
          end
        end.join("\n").html_safe
      end

      # Create left and right controls for the carousel
      left_control = content_tag(:a, class: "left carousel-control", href: "#carousel", role: "button", "data-slide" => "prev") do
        content_tag(:span, "", class: "glyphicon glyphicon-chevron-left", "aria-hidden" => "true") +
        content_tag(:span, "Previous", class: "sr-only")
      end
      right_control = content_tag(:a, class: "right carousel-control", href: "#carousel", role: "button", "data-slide" => "next") do
        content_tag(:span, "", class: "glyphicon glyphicon-chevron-right", "aria-hidden" => "true") +
        content_tag(:span, "Next", class: "sr-only")
      end

      # Return the carousel inner element and controls
      carousel_inner + left_control + right_control
    end

    # Return the carousel wrapper element
    carousel_wrapper
  end
end
