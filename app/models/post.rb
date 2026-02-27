class Post < ApplicationRecord
belongs_to :verse, optional: true
has_many :posts
after_create :assign_to_verse

def assign_to_verse
similar_post = Post.where.not(id: self.id).where("content ILIKE ?", "%#{self.content.split.first}%").first

self.update(verse: similar_post&.verse || Verse.create(title: "Verse #{Verse.count + 1}"))
end
end
