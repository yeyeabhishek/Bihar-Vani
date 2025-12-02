module ApplicationHelper
  def gravatar_for(user, options = { size: 200 })
    email = user.email.downcase
    hash = Digest::MD5.hexdigest(email)
    size = options[:size]
    gravatar_url = "https://www.gravatar.com/avatar/#{hash}?s=#{size}&d=identicon"
    image_tag(gravatar_url, alt: user.username, class: "rounded-circle")
  end
end
