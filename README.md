## 📁 Project Structure
```text
lib
├── app.dart
├── core
│   ├── api
│   │   ├── api_client.dart
│   │   └── api_endpoints.dart
│   ├── models
│   │   └── api_error.dart
│   ├── routes
│   │   ├── app_pages.dart
│   │   └── app_routes.dart
│   └── theme
│       ├── app_colors.dart
│       ├── app_text_styles.dart
│       └── app_theme.dart
├── features
│   ├── categories
│   │   ├── controllers
│   │   │   └── category_controller.dart
│   │   ├── models
│   │   │   └── category_model.dart
│   │   └── widgets
│   │       ├── category_filter.dart
│   │       └── category_selection_sheet.dart
│   ├── home
│   │   ├── controllers
│   │   │   └── home_controller.dart
│   │   ├── models
│   │   │   ├── slide_item_model.dart
│   │   │   ├── slider_model.dart
│   │   │   └── slider_response_model.dart
│   │   ├── screens
│   │   │   └── home_screen.dart
│   │   └── widgets
│   │       ├── banner_slider.dart
│   │       ├── category_chip.dart
│   │       └── product_card.dart
│   ├── products
│   │   ├── controllers
│   │   │   ├── product_list_controller.dart
│   │   │   └── products_controller.dart
│   │   ├── models
│   │   │   ├── option_model.dart
│   │   │   ├── product_filter_model.dart
│   │   │   ├── product_list_args.dart
│   │   │   ├── product_list_state.dart
│   │   │   ├── product_model.dart
│   │   │   ├── product_pagination.dart
│   │   │   ├── product_query.dart
│   │   │   └── variant_model.dart
│   │   ├── screens
│   │   │   └── product_list_screen.dart
│   │   ├── services
│   │   │   └── product_service.dart
│   │   └── widgets
│   │       ├── filters
│   │       ├── product_card.dart
│   │       ├── product_empty_state.dart
│   │       ├── product_filter_bar.dart
│   │       ├── product_grid.dart
│   │       ├── product_grid_item.dart
│   │       ├── product_list_header.dart
│   │       ├── product_loading_skeleton.dart
│   │       ├── product_search_bar.dart
│   │       └── product_sort_sheet.dart
│   └── shop
│       └── screens
│           └── shop_screen.dart
├── main.dart
└── shared
    ├── models
    │   ├── menu_item_model.dart
    │   └── menu_response_model.dart
    ├── services
    │   └── menu_service.dart
    └── widgets
        ├── appbar
        │   └── appbar.dart
        ├── buttons
        │   └── h_action_button.dart
        └── menu
            ├── modal_menu_manager.dart
            └── nested_menu.dart

32 directories, 51 files
```
