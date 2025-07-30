# post-verse
similar posts
	
À moi
l’application

Créer une app où les utilisateurs peuvent publier des posts, et où les posts similaires sont automatiquement regroupés dans des « verses » — sortes de collections thématiques ou narratives.
🧩 Modèle de données
ruby

# app/models/post.rb
class Post < ApplicationRecord
  belongs_to :verse, optional: true
end

# app/models/verse.rb
class Verse < ApplicationRecord
  has_many :posts
end

Migration posts :
ruby

class CreatePosts < ActiveRecord::Migration[7.1]
  def change
    create_table :posts do |t|
      t.text :content
      t.references :verse, foreign_key: true
      t.timestamps
    end
  end
end

Migration verses :
ruby

class CreateVerses < ActiveRecord::Migration[7.1]
  def change
    create_table :verses do |t|
      t.string :title
      t.text :description
      t.timestamps
    end
  end
end

🤖 Détection automatique des similarités

Tu peux implémenter une méthode dans ton modèle Post ou dans un service qui, à la création d’un post, recherche les posts existants avec du contenu similaire :
ruby

# app/models/post.rb
after_create :assign_to_verse

def assign_to_verse
  similar_post = Post.where.not(id: self.id)
                     .where("content ILIKE ?", "%#{self.content.split.first}%")
                     .first

  self.update(verse: similar_post&.verse || Verse.create(title: "Verse #{Verse.count + 1}"))
end

C'est une logique basique mais tu peux l'améliorer avec des outils comme:

    🔍 PgSearch : pour la recherche plein texte

    🧠 Embeddings + FAISS ou pgvector : si tu veux un vrai système de clustering sémantique

🎨 Interface simple avec Rails Scaffold
bash

rails generate scaffold Verse title:string description:text
rails generate scaffold Post content:text verse:references
rails db:migrate

Et tu peux rapidement tester ton app en lançant :
bash

rails server

Si tu veux, je peux t’aider à ajouter une API JSON, un système d’authentification, ou à styliser tout ça avec Tailwind ou Hotwire. Tu veux que ça ressemble à quoi côté expérience utilisateur ?

Exemple d'affichage :

🌐 Vous explorez le Verse #42 : “Temporal Drift”
🔗 Similarité : 87%
🔍 Post lié : “Le temps est-il circulaire ?” — Posté il y a 2 jours
🎭 Thème suggéré : Métaphysique

🤖 Bonus : intégration de résultats externes

Tu peux enrichir l’univers avec :
🔗 Bing, Google ou autre moteur

    Résultats sur des mots-clés extraits du post

    Articles, vidéos ou lectures associées

    Peut être affiché dans une section “Explore ce sujet”

Rails ne peut pas directement appeler ces moteurs sans API, mais tu pourrais :

    Créer un service externe qui interroge une API (comme Bing Search ou une API NLP)

    Enregistrer les résultats et les afficher dans ta vue posts/show

💡 Affichage dans ta vue posts/show.html.erb
erb

<h2>Post</h2>
<p><%= @post.content %></p>

<% if @post.verse %>
  <div class="verse-info">
    <h3>Vous explorez le Verse <%= @post.verse.id %>: "<%= @post.verse.title %>"</h3>
    <p><%= @post.verse.description %></p>
    <p>🔍 Similarité estimée : <%= @post.similarity_score %>%</p>
  </div>
<% end %>

<div class="external-info">
  <h3>🌐 Explorer ce thème</h3>
  <ul>
    <% @external_links.each do |link| %>
      <li><a href="<%= link.url %>"><%= link.title %></a></li>
    <% end %>
  </ul>
</div>

Tu veux que je t’aide à calculer ce fameux pourcentage de similarité ? Ou à simuler l’appel vers un moteur de recherche pour enrichir ton affichage ? On peut rendre ça très intuitif pour l’utilisateur ! 


