10.times do |i|
  User.create!(
    email: "user#{i}@example.com",
    password: "password",
    password_confirmation: "password"
  )
end

5.times do |i|
  Shop.create!(name: "テスト店舗#{i}")
end

user_ids = User.ids
shop_ids = Shop.ids

20.times do
  Review.create!(
    user_id: user_ids.sample,
    shop_id: shop_ids.sample,
    evaluation: [true, false].sample,
    comment: "テストコメントです"
  )
end