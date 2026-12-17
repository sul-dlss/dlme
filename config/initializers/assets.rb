# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = '1.0'

# Add additional assets to the asset load path.
# Rails.application.config.assets.paths << Emoji.images_path
Rails.application.config.assets.paths << Rails.root.join('app', 'assets', 'fonts')

# Add openseadragon images to the asset load path.
Rails.application.config.assets.paths << Rails.root.join('node_modules/openseadragon/build/openseadragon/images')

# These are bundled by PostCSS into app/assets/builds, so don't serve the source files.
Rails.application.config.assets.excluded_paths << Rails.root.join('app/assets/stylesheets')
