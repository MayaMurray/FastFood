# Data Cleaning
library(readxl)
library(dplyr)

cols_to_remove <- c(
  "Serving_Size_text", "Serving_Size_household", "Potassium", "Potassium_100g",
  "Calories_text", "Total_Fat_text", "Saturated_Fat_text", "Trans_Fat_text",
  "Cholesterol_text", "Sodium_text", "Potassium_text", "Carbohydrates_text",
  "Protein_text", "Sugar_text", "Dietary_Fiber_text"
)
data_2008 <- read_excel("2008nutrition.xlsx") %>%
  select(-any_of(cols_to_remove))

data_2010 <- read_excel("2010nutrition.xlsx") %>%
  select(-any_of(cols_to_remove)) 

data_2012 <- read_excel("2012nutrition.xlsx") %>%
  select(-any_of(cols_to_remove)) 

data_2013 <- read_excel("2013nutrition.xlsx") %>%
  select(-any_of(cols_to_remove)) 

data_2014 <- read_excel("2014nutrition.xlsx") %>%
  select(-any_of(cols_to_remove)) 

data_2015 <- read_excel("2015nutrition.xlsx") %>%
  select(-any_of(cols_to_remove)) 

data_2016 <- read_excel("2016nutrition.xlsx") %>%
  select(-any_of(cols_to_remove)) 

data_2017 <- read_excel("2017nutrition.xlsx") %>%
  select(-any_of(cols_to_remove)) 

data_2018 <- read_excel("2018nutrition.xlsx") %>%
  select(-any_of(cols_to_remove)) 

cols_to_remove_2019 <- c(
  "serving_size_text_", "serving_size_household_", "potassium_", "potassium_100g_",
  "calories_text_", "total_fat_text_", "saturated_fat_text_", "trans_fat_text_",
  "cholesterol_text_", "sodium_text_", "potassium_text_", "carbohydrates_text_",
  "protein_text_", "sugar_text_", "dietary_fiber_text_", "notes", "combo_meal_2019", "potassium_text", "potassium_100g"
)

data_2019 <- read_excel("2019nutrition.xlsx") %>%
  select(-any_of(cols_to_remove_2019)) %>%  # remove unwanted columns
  rename(
    Food_Category       = food_category,
    Item_Name           = item_name_,
    Item_Description    = item_description_,
    Serving_Size        = serving_size_,
    Serving_Size_Unit   = serving_size_unit_,
    Calories            = calories_,
    Total_Fat           = total_fat_,
    Sodium              = sodium_,
    Saturated_Fat       = saturated_fat_,
    Trans_Fat           = trans_fat_,
    Cholesterol         = cholesterol_,
    Carbohydrates       = carbohydrates_,
    Protein             = protein_,
    Sugar               = sugar_,
    Dietary_Fiber       = dietary_fiber_,
    Calories_100g       = calories_100g_,
    Total_Fat_100g      = total_fat_100g_,
    Saturated_Fat_100g  = saturated_fat_100g_,
    Trans_Fat_100g      = trans_fat_100g_,
    Cholesterol_100g    = cholesterol_100g_,
    Sodium_100g         = sodium_100g_,
    Carbohydrates_100g  = carbohydrates_100g_,
    Protein_100g        = protein_100g_,
    Sugar_100g          = sugar_100g_,
    Dietary_Fiber_100g  = dietary_fiber_100g_,
    Kids_Meal           = kids_meal_,
    Regional            = regional_,
    Shareable           = shareable_,
    Limited_Time_Offer  = limited_time_offer_
  )

cols_to_remove_2020 <- c(
  "matched", "new_2020", "serving_size_text_2020", "serving_size_household_2020", "potassium_2020", "potassium_100g_2020","calories_text_2020", "total_fat_text_2020", "saturated_fat_text_2020", "trans_fat_text_2020","cholesterol_text_2020", "sodium_text_2020", "potassium_text_2020", "carbohydrates_text_2020","protein_text_2020", "sugar_text_2020", "dietary_fiber_text_2020", "combo_meal_2020", "notes", "name", "f_id", "nutr_scraper", "menu_scraper", "menustat_2019_complete"
)

data_2020 <- read_excel("2020nutrition.xlsx") %>%
  select(-any_of(cols_to_remove_2020)) %>%  # remove unwanted columns
  rename(
    Menu_Item_ID = menu_item_id,
    Restaurant = restaurant,
    Food_Category       = food_category_2020,
    Item_Name           = item_name_2020,
    Item_Description    = item_description_2020,
    Serving_Size        = serving_size_2020,
    Serving_Size_Unit   = serving_size_unit_2020,
    Calories            = calories_2020,
    Total_Fat           = total_fat_2020,
    Sodium              = sodium_2020,
    Saturated_Fat       = saturated_fat_2020,
    Trans_Fat           = trans_fat_2020,
    Cholesterol         = cholesterol_2020,
    Carbohydrates       = carbohydrates_2020,
    Protein             = protein_2020,
    Sugar               = sugar_2020,
    Dietary_Fiber       = dietary_fiber_2020,
    Calories_100g       = calories_100g_2020,
    Total_Fat_100g      = total_fat_100g_2020,
    Saturated_Fat_100g  = saturated_fat_100g_2020,
    Trans_Fat_100g      = trans_fat_100g_2020,
    Cholesterol_100g    = cholesterol_100g_2020,
    Sodium_100g         = sodium_100g_2020,
    Carbohydrates_100g  = carbohydrates_100g_2020,
    Protein_100g        = protein_100g_2020,
    Sugar_100g          = sugar_100g_2020,
    Dietary_Fiber_100g  = dietary_fiber_100g_2020,
    Kids_Meal           = kids_meal_2020,
    Regional            = regional_2020,
    Shareable           = shareable_2020,
    Limited_Time_Offer  = limited_time_offer_2020
  )


cols_to_remove_2021 <- c(
  "matched_2020", "new_item_2021", "serving_size_text", "serving_size_household", "potassium","calories_text", "total_fat_text", "saturated_fat_text", "trans_fat_text","cholesterol_text", "sodium_text", "potassium_text", "carbohydrates_text","protein_text", "sugar_text", "dietary_fiber_text", "combo_meal", "notes", "iurl", "f_id", "nutr_scraper", "menu_scraper"
)

data_2021 <- read_excel("2021nutrition.xlsx") %>%
  select(-any_of(cols_to_remove_2021)) %>%  
  rename(
    Menu_Item_ID = menu_item_id,
    Restaurant = restaurant,
    Food_Category       = food_category,
    Item_Name           = item_name,
    Item_Description    = item_description,
    Serving_Size        = serving_size,
    Serving_Size_Unit   = serving_size_unit,
    Calories            = calories,
    Total_Fat           = total_fat,
    Sodium              = sodium,
    Saturated_Fat       = saturated_fat,
    Trans_Fat           = trans_fat,
    Cholesterol         = cholesterol,
    Carbohydrates       = carbohydrates,
    Protein             = protein,
    Sugar               = sugar,
    Dietary_Fiber       = dietary_fiber,
    Kids_Meal           = kids_meal,
    Regional            = regional,
    Shareable           = shareable,
    Limited_Time_Offer  = limited_time_offer
  ) %>% mutate(Year = 2021)


cols_to_remove_2022 <- c(
  "matched_2021", "new_item_2022", "serving_size_text", "serving_size_household", "potassium","calories_text", "total_fat_text", "saturated_fat_text", "trans_fat_text","cholesterol_text", "sodium_text", "potassium_text", "carbohydrates_text","protein_text", "sugar_text", "dietary_fiber_text", "notes"
)

data_2022 <- read_excel("2022nutrition.xlsx") %>%
  select(-any_of(cols_to_remove_2022)) %>%  
  rename(
    Menu_Item_ID = menu_item_id,
    Restaurant = restaurant,
    Food_Category       = food_category,
    Item_Name           = item_name,
    Item_Description    = item_description,
    Serving_Size        = serving_size,
    Serving_Size_Unit   = serving_size_unit,
    Calories            = calories,
    Total_Fat           = total_fat,
    Sodium              = sodium,
    Saturated_Fat       = saturated_fat,
    Trans_Fat           = trans_fat,
    Cholesterol         = cholesterol,
    Carbohydrates       = carbohydrates,
    Protein             = protein,
    Sugar               = sugar,
    Dietary_Fiber       = dietary_fiber,
  ) %>% mutate(Year = 2022)

# Define the function
convert_types <- function(df) {
  df %>%
    mutate(
      Menu_Item_ID = as.integer(Menu_Item_ID),
      Serving_Size = as.double(Serving_Size),
      Year = as.integer(Year),
      Calories = as.double(Calories),
      Sodium = as.double(Sodium),
      Total_Fat = as.double(Total_Fat),
      Saturated_Fat = as.double(Saturated_Fat),
      Trans_Fat = as.double(Trans_Fat),
      Cholesterol = as.double(Cholesterol),
      Carbohydrates = as.double(Carbohydrates),
      Protein = as.double(Protein),
      Sugar = as.double(Sugar),
      Dietary_Fiber = as.double(Dietary_Fiber),
      Calories_100g = as.double(Calories_100g),
      Total_Fat_100g = as.double(Total_Fat_100g),
      Saturated_Fat_100g = as.double(Saturated_Fat_100g),
      Trans_Fat_100g = as.double(Trans_Fat_100g),
      Cholesterol_100g = as.double(Cholesterol_100g),
      Sodium_100g = as.double(Sodium_100g),
      Carbohydrates_100g = as.double(Carbohydrates_100g),
      Protein_100g = as.double(Protein_100g),
      Sugar_100g = as.double(Sugar_100g),
      Dietary_Fiber_100g = as.double(Dietary_Fiber_100g),
      Kids_Meal = as.integer(Kids_Meal),
      Regional = as.integer(Regional),
      Shareable = as.integer(Shareable),
      Limited_Time_Offer = as.integer(Limited_Time_Offer)
    )
}

# Apply it to all your datasets
data_2008 <- convert_types(data_2008)
data_2010 <- convert_types(data_2010)
data_2012 <- convert_types(data_2012)
data_2013 <- convert_types(data_2013)
data_2014 <- convert_types(data_2014)
data_2015 <- convert_types(data_2015)
data_2016 <- convert_types(data_2016)
data_2017 <- convert_types(data_2017)
data_2018 <- convert_types(data_2018)
data_2019 <- convert_types(data_2019)
data_2020 <- convert_types(data_2020)


convert_types_2 <- function(df) {
  df %>%
    mutate(
      Menu_Item_ID = as.integer(Menu_Item_ID),
      Serving_Size = as.double(Serving_Size),
      Year = as.integer(Year),
      Calories = as.double(Calories),
      Sodium = as.double(Sodium),
      Total_Fat = as.double(Total_Fat),
      Saturated_Fat = as.double(Saturated_Fat),
      Trans_Fat = as.double(Trans_Fat),
      Cholesterol = as.double(Cholesterol),
      Carbohydrates = as.double(Carbohydrates),
      Protein = as.double(Protein),
      Sugar = as.double(Sugar),
      Dietary_Fiber = as.double(Dietary_Fiber),
      Kids_Meal = as.integer(Kids_Meal),
      Regional = as.integer(Regional),
      Shareable = as.integer(Shareable),
      Limited_Time_Offer = as.integer(Limited_Time_Offer)
    )
}

data_2021 <- convert_types_2(data_2021)


convert_types_3 <- function(df) {
  df %>%
    mutate(
      Menu_Item_ID = as.integer(Menu_Item_ID),
      Serving_Size = as.double(Serving_Size),
      Year = as.integer(Year),
      Calories = as.double(Calories),
      Sodium = as.double(Sodium),
      Total_Fat = as.double(Total_Fat),
      Saturated_Fat = as.double(Saturated_Fat),
      Trans_Fat = as.double(Trans_Fat),
      Cholesterol = as.double(Cholesterol),
      Carbohydrates = as.double(Carbohydrates),
      Protein = as.double(Protein),
      Sugar = as.double(Sugar),
      Dietary_Fiber = as.double(Dietary_Fiber),
    )
}

data_2022 <- convert_types_3(data_2022)

nutrition_all <- bind_rows(
  data_2008, data_2010, data_2012, data_2013, data_2014,
  data_2015, data_2016, data_2017, data_2018, data_2019,
  data_2020, data_2021, data_2022
)

library(dplyr)
library(ggplot2)

all_restaurants <- c(
  "Culver's","Romano's Macaroni Grill","Subway","Starbucks",
  "Taco Bell","Tim Hortons","Arby's","Whataburger",
  "White Castle","Applebee's","Baskin Robbins","Bob Evans",
  "Bojangles","Boston Market","Burger King","Captain D's",
  "Chick-Fil-A","Carl's Jr.","Chili's","Chipotle",
  "Church's Chicken","Ci Ci's Pizza","Dairy Queen","Del Taco",
  "Denny's","Dominos","Dunkin' Donuts","Einstein Bros",
  "El Pollo Loco","Golden Corral","Hardee's","In-N-Out Burger",
  "Jack in the Box","Jamba Juice","Jason's Deli","KFC",
  "Krystal","Little Caesars","Long John Silver's","McDonald's",
  "O'Charley's","Olive Garden","PF Chang's","Panda Express",
  "Panera Bread","Papa John's","Papa Murphy's","Pizza Hut",
  "Popeyes","Quiznos","Red Lobster","Ruby Tuesday",
  "Sonic","Steak 'N Shake","Wendy's","Zaxby's",
  "California Pizza Kitchen","Checker's Drive-In/Rallys","Five Guys","Friendly's",
  "IHOP","Jimmy John's","LongHorn Steakhouse","Outback Steakhouse",
  "TGI Friday's","Qdoba","7 Eleven","Carrabba's Italian Grill",
  "Casey's General Store","Chuck E. Cheese","Krispy Kreme","On the Border",
  "Perkins","Red Robin","Sheetz","Wawa",
  "Sbarro","Auntie Anne's","Firehouse Subs","McAlister's Deli",
  "Moe's Southwest Grill","Bonefish Grill","Wingstop","Yard House",
  "Jersey Mike's Subs","Joe's Crab Shack","Noodles & Company","BJ's Restaurant & Brewhouse",
  "Famous Dave's","Round Table Pizza","Hooters","The Capital Grille",
  "Frisch's Big Boy","Marco's Pizza","Dickey's Barbeque Pit","Potbelly Sandwich Shop",
  "Buffalo Wild Wings","Cheddar's Casual Café/Cheddar's Scratch Kitchen","Cracker Barrel","Dave & Buster's",
  "Freddy's Frozen Custard & Steakburgers","Logans Roadhouse","Portillo's","Raising Cane's Chicken Fingers",
  "Shake Shack","The Cheesecake Factory","Tropical Smoothie Café","Waffle House",
  "7-Eleven","Big Boy/Frisch's Big Boy","Checker's Drive-In / Rally's","Cheddar's Casual Cafe / Cheddar's Scratch Kitchen",
  "Chick-Fil-A Lemonade, Medium","Dickey's Barbeque","Domino's","Hooter's",
  "In-N-Out","Little Caesar's","Logan's Roadhouse","Longhorn Steakhouse",
  "On The Border","Papa Muphy's","Potbelly's Sandwich Works","Carls Jr",
  "Checker's Drive-In/ Rally's","Cheddar's Casual Café / Cheddar's Scratch Kitchen",
  "Chick Fil A","Ci Ci's","Romano's Macaroni & Grill"
)

cuisine_mapping <- data.frame(Restaurant = all_restaurants, stringsAsFactors = FALSE) %>%
  mutate(
    Cuisine = case_when(
      Restaurant %in% c("McDonald's","Burger King","Wendy's","In-N-Out Burger","In-N-Out","Five Guys","Shake Shack","Hardee's","Jack in the Box","Sonic","White Castle","Whataburger","Carl's Jr.","Krystal","Freddy's Frozen Custard & Steakburgers","Bojangles","Checker's Drive-In / Rally's","Checker's Drive-In/ Rally's","Big Boy/Frisch's Big Boy","Frisch's Big Boy", "Culver's", "Portillo's","Steak 'N Shake", "Checker's Drive-In/Rallys", "Carls Jr") ~ "Burgers / Fast Food",
      Restaurant %in% c("Pizza Hut","Papa John's","Little Caesars","Marco's Pizza","Ci Ci's","Round Table Pizza","Sbarro","California Pizza Kitchen","Romano's Macaroni Grill","Romano's Macaroni & Grill","Carrabba's Italian Grill", "Ci Ci's Pizza","Papa Murphy's", "Domino's","Dominos", "Little Caesar's","Papa Muphy's") ~ "Pizza",
      Restaurant %in% c("Chick-Fil-A","Subway","Panera Bread","Jimmy John's","Potbelly Sandwich Shop","Popeyes","Church's Chicken","Arby's","Jason's Deli","Firehouse Subs","McAlister's Deli","Chick Fil A","Dickey's Barbeque","Dickey's Barbeque Pit","El Pollo Loco","Potbelly's Sandwich Works", "KFC",  "Quiznos", "Zaxby's", "Wingstop", "Jersey Mike's Subs", "Raising Cane's Chicken Fingers","Chick-Fil-A Lemonade, Medium") ~ "Chicken / Sandwich / Subs",
      Restaurant %in% c("Taco Bell","Qdoba","Moe's Southwest Grill","Del Taco","On the Border", "Chipotle", "On The Border") ~ "Mexican / Tex-Mex",
      Restaurant %in% c("Starbucks","Dunkin' Donuts","Tim Hortons","7-Eleven","7 Eleven","Jamba Juice","Krispy Kreme","Auntie Anne's","Einstein Bros") ~ "Coffee / Snacks / Bakery",
      Restaurant %in% c("Applebee's","Chili's","Olive Garden","TGI Friday's","Ruby Tuesday","Cheesecake Factory","O'Charley's","Friendly's","Dave & Buster's","Perkins","Red Robin","Cheddar's Casual Café/Cheddar's Scratch Kitchen","Cheddar's Casual Cafe / Cheddar's Scratch Kitchen","Bob Evans","Boston Market","Cracker Barrel", "Denny's", "IHOP", "Yard House", "BJ's Restaurant & Brewhouse", "The Cheesecake Factory", "Waffle House", "Logan's Roadhouse", "Cheddar's Casual Café / Cheddar's Scratch Kitchen") ~ "Casual Dining / Sit-Down",
      Restaurant %in% c("Red Lobster","Bonefish Grill","LongHorn Steakhouse","Outback Steakhouse","Buffalo Wild Wings","The Capital Grille", "Captain D's","Golden Corral","Hooters","Hooter's","Famous Dave's","Logans Roadhouse","Longhorn Steakhouse","Long John Silver's", "Joe's Crab Shack" ) ~ "Seafood / Steak / BBQ",
      Restaurant %in% c("Baskin Robbins","Dairy Queen") ~ "Ice Cream / Desserts",
      Restaurant %in% c("Wawa","Sheetz","Casey's General Store") ~ "Convenience / Quick Serve",
      TRUE ~ "Other / Miscellaneous"
    )
  )

nutrition_cuisine <- nutrition_all %>%
  left_join(cuisine_mapping, by = c("Restaurant" = "Restaurant"))

# Graph 1 - Calories Change Overtime
library(dplyr)
library(ggplot2)

menu_filtered <- nutrition_all %>%
  mutate(
    Combined_Category = case_when(
      Food_Category %in% c("Appetizers & Sides", "Appetizers & sides", "Soup", "Fried Potatoes") ~ "Appetizers & Sides",
      Food_Category %in% c("Desserts", "Baked Goods") ~ "Desserts & Baked Goods",
      Food_Category %in% c("Sandwiches", "Burgers") ~ "Sandwiches & Burgers",
      Food_Category %in% c("Pizza", "Entrees", "Salads") ~ "Pizza / Entrees / Salads",
      TRUE ~ NA_character_
    )
  ) %>%
  filter(!is.na(Combined_Category))

menu_summary <- menu_filtered %>%
  group_by(Year, Combined_Category) %>%
  summarise(
    mean_calories = mean(Calories, na.rm = TRUE),
    sd_calories = sd(Calories, na.rm = TRUE),
    n = n(),
    se = sd_calories / sqrt(n),
    lower = mean_calories - 1.96 * se,
    upper = mean_calories + 1.96 * se,
    .groups = "drop"
  )


ggplot(menu_summary, aes(x = Year, y = mean_calories)) +
  geom_line(color = "black") +
  geom_point(color = "black") +
  geom_ribbon(aes(ymin = lower, ymax = upper), fill = "gray", alpha = 0.3) +
  facet_wrap(~ Combined_Category, scales = "fixed") +
  labs(
    title = "Calorie Increase in Fast Food Cateogries from 2008 - 2022",
    x = "Year",
    y = "Mean Calories"
  ) +
  coord_cartesian(ylim = c(300, 700)) +
  theme_minimal(base_size = 14)

# Graph 2 - Calories Change Overtime (pt.2)
library(dplyr)
library(plotly)

top10_restaurants <- c(
  "McDonald's", "Starbucks", "Chick-Fil-A", "Taco Bell",
  "Wendy's", "Dunkin' Donuts", "Burger King", "Subway", 
  "Popeyes", "Chipotle"
)

restaurant_colors <- c(
  "McDonald's" = "#FFC72C",     
  "Starbucks" = "#023020",      
  "Chick-Fil-A" = "#E51636",    
  "Taco Bell" = "#682A8F",      
  "Wendy's" = "#24ACE9",        
  "Dunkin' Donuts" = "#FE6D01", 
  "Burger King" = "#0033A0",    
  "Subway" = "#008C15",         
  "Popeyes" = "#00B2A9",        
  "Chipotle" = "#451400"        
)

unhealthy_index <- nutrition_all %>%
  filter(
    Restaurant %in% top10_restaurants,
    !is.na(Year), !is.na(Calories), 
    !is.na(Total_Fat), !is.na(Sugar)
  ) %>%
  mutate(Unhealthiness_Score = Calories + Total_Fat + Sugar) %>%
  group_by(Year, Restaurant) %>%
  summarise(
    avg_calories = mean(Calories, na.rm = TRUE),
    avg_fat = mean(Total_Fat, na.rm = TRUE),
    avg_sugar = mean(Sugar, na.rm = TRUE),
    avg_unhealthiness = mean(Unhealthiness_Score, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(
    Health_Rating = scales::rescale(-avg_unhealthiness, to = c(1, 10))
  )

plot_ly(
  unhealthy_index,
  x = ~Year,
  y = ~avg_unhealthiness,
  color = ~Restaurant,
  colors = restaurant_colors,
  type = "scatter",
  mode = "lines+markers",
  text = ~paste(
    "<b>Restaurant:</b>", Restaurant,
    "<br><b>Year:</b>", Year,
    "<br><b>Average Calories:</b>", round(avg_calories, 1),
    "<br><b>Average Total Fat:</b>", round(avg_fat, 1), "g",
    "<br><b>Average Sugar:</b>", round(avg_sugar, 1), "g",
    "<br><b>Health Rating:</b>", round(Health_Rating, 1), "/10"
  ),
  hoverinfo = "text"
) %>%
  layout(
    title = list(
      text = paste0(
        "Unhealthiness Score by Restaurant Over Time<br>",
        "<sub>Top 10 Restaurants (Excluding Beverages)</sub>"
      )
    ),
    xaxis = list(title = "Year"),
    yaxis = list(title = "Average Unhealthiness Score (Calories + Fat + Sugar)"),
    legend = list(title = list(text = "Restaurant"))
  )

# Graph 3 - Changes in Drink Nutrition
library(dplyr)
library(ggplot2)

all_years <- data.frame(Year = 2008:2022)
beverage_plot_final <- all_years %>%
  left_join(beverage_plot, by = "Year") %>%
  mutate(Year_Factor = factor(Year, levels = 2008:2022))

base_color <- "gray30"
accent_color <- "black"

y_max_value <- max(beverage_plot_final$mean_serving_oz, na.rm = TRUE)
y_upper_limit <- y_max_value * 1.15

ggplot(beverage_plot_final, aes(x = Year_Factor, y = mean_serving_oz)) +
  geom_segment(
    data = filter(beverage_plot_final, !is.na(mean_serving_oz)),
    aes(xend = Year_Factor, yend = 0),
    color = base_color,
    linewidth = 1
  ) +
  geom_point(
    data = filter(beverage_plot_final, !is.na(mean_serving_oz)),
    color = accent_color,
    size = 4,
    fill = "white",
    shape = 21,
    stroke = 1.5
  ) +
  geom_text(
    data = filter(beverage_plot_final, !is.na(mean_serving_oz)),
    aes(label = round(mean_serving_oz, 1)),
    vjust = -1.2,
    size = 4,
    color = base_color
  ) +
  labs(
    title = "Average Beverage Serving Size Over Time (2008–2022)",
    x = "Year",
    y = "Average Serving Size (fl oz)"
  ) +
  scale_y_continuous(limits = c(0, y_upper_limit), expand = expansion(mult = c(0, 0))) +
  scale_x_discrete(drop = FALSE) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(size = 18),
    axis.title.x = element_blank(),
    axis.title.y = element_text(margin = margin(r = 10), color = base_color),
    axis.text.x = element_text(color = base_color),
    axis.text.y = element_text(color = base_color),
    panel.grid.major.x = element_blank(),
    panel.grid.minor.x = element_blank(),
    legend.position = "none"
  )

# Graph 4 - Changes in Drink Nutrition (pt.2)
library(dplyr)
library(ggplot2)
library(gganimate)

drinks <- nutrition_all %>%
  filter(
    Food_Category == "Beverages",
    !is.na(Calories),
    !is.na(Sugar),
    !is.na(Total_Fat)
  )

p <- ggplot(drinks, aes(x = Calories, y = Sugar)) +
  geom_point(alpha = 0.7) +
  scale_size_continuous(range = c(2, 10)) +
  labs(
    title = "Unhealthiness of Fast Food Drinks Over Time\nYear: {frame_time}",
    x = "Calories",
    y = "Sugar (g)",
    size = "Total Fat (g)",
    color = "Restaurant"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.margin = margin(t = 30, r = 10, b = 10, l = 10),  # add top padding
    plot.title = element_text(hjust = 0.5, face = "bold", size = 16)
  ) +
  transition_time(Year) +
  ease_aes('linear')

anim <- animate(
  p,
  nframes = length(unique(drinks$Year)),
  fps = 1,                                  
  width = 800,
  height = 650,
  renderer = gifski_renderer("fast_food_drinks.gif")
)

# Graph 5 - Serving Size Changes
library(dplyr)
library(ggplot2)

serving_data <- nutrition_all %>%
  filter(!is.na(Year), !is.na(Serving_Size), !is.na(Serving_Size_Unit)) %>%
  mutate(
    Serving_Size_Unit = trimws(tolower(Serving_Size_Unit)),  # clean up spaces, lowercase
    Serving_Size_g = case_when(
      Serving_Size_Unit %in% c("g", "g*", "g.") ~ Serving_Size,
      Serving_Size_Unit %in% c("oz", "oz cup", "lb", "lb.", "lbs", "lb*", "oz.", "gallon") ~ Serving_Size * 28.35,
      Serving_Size_Unit %in% c("fl oz", "fl oz*", "fl oz.", "floz", "fl  oz", "fl loz") ~ Serving_Size * 29.57,
      Serving_Size_Unit %in% c("ml", "mL", "l", "liter", "liters") ~ Serving_Size,
      Serving_Size_Unit %in% c("tbs", "tbsp", "tbsp.", "tbs.", "tbs*", "tbsps") ~ Serving_Size * 14.79,
      Serving_Size_Unit %in% c("tsp", "tsp.") ~ Serving_Size * 4.93,
      Serving_Size_Unit %in% c("cup", "cups") ~ Serving_Size * 240,
      TRUE ~ NA_real_   # leave non-convertible units as NA
    )
  ) %>%
  filter(!is.na(Serving_Size_g))

portion_by_year <- serving_data %>%
  group_by(Year) %>%
  summarise(avg_serving_size_g = mean(Serving_Size_g, na.rm = TRUE))

ggplot(portion_by_year, aes(x = Year, y = avg_serving_size_g)) +
  geom_area(fill = "skyblue", alpha = 0.6) +
  geom_line(color = "steelblue", size = 1) +
  labs(
    title = "Average Portion Sizes Over Time",
    x = "Year",
    y = "Average Serving Size (grams)"
  ) +
  theme_minimal(base_size = 14)

# Graph 6 - Changes in Nutrition in Different Types of Fast Food
library(shiny)
library(dplyr)
library(ggplot2) 
library(DT) 
library(zoo) 

nutrition_all <- read.csv("nutrition_all.csv")
cuisine_mapping <- read.csv("cuisine_mapping.csv")

cuisine_colors <- c(
  "Burgers / Fast Food" = "#E2231A",
  "Casual Dining / Sit-Down" = "#1F77B4",
  "Chicken / Sandwich / Subs" = "#FFD700",
  "Seafood / Steak / BBQ" = "#6A0DAD"
)

ui <- fluidPage(
  titlePanel("Nutrition by Cuisine: Interactive Trend Explorer"),
  sidebarLayout(
    sidebarPanel(
      
      # Plot Type Selection (4 Final Trend Graphs)
      radioButtons(
        "plot_type",
        "Select Plot Type:",
        choices = c(
          "Bar Graph (Average Over Time)" = "bar",
          "Stacked Bar Graph (Total Contribution)" = "stacked_bar",
          "Smoothed Trend Line (Overall Change)" = "smooth", 
          "Area Graph (Magnitude Over Time)" = "area"
        ),
        selected = "bar"
      ),
      
      hr(),
      
      checkboxGroupInput(
        "cuisines",
        "Select cuisines to include:",
        choices = names(cuisine_colors),
        selected = names(cuisine_colors)
      ),
      
      selectInput(
        "nutrient",
        "Nutrient to visualize:",
        choices = c(
          "Calories" = "Calories",
          "Total Fat" = "Total_Fat",
          "Carbohydrates" = "Carbohydrates",
          "Sugar" = "Sugar",
          "Sodium" = "Sodium",
          "Cholesterol" = "Cholesterol"
        ),
        selected = "Calories"
      ),
      
      sliderInput("year_range", "Year range:",
                  min = 2000, max = 2030,
                  value = c(2000, 2030), sep = ""),
      
      checkboxInput("exclude_beverages", "Exclude beverages", TRUE),
      
      checkboxInput("ma_smooth", "Apply 3-Year Moving Average Filter", FALSE),
      
      uiOutput("ma_description_sidebar"),
      
      hr(),
      downloadButton("download_plot", "Download plot (PNG)"),
      downloadButton("download_data", "Download aggregated data (CSV)")
    ),
    
    mainPanel(
      tabsetPanel(
        tabPanel(
          "Plot", 
          plotOutput("cuisine_plot", height = "700px")
        ),
        tabPanel("Table", dataTableOutput("agg_table"))
      )
    )
  )
)

server <- function(input, output, session) {
  
  format_nutrient_name <- reactive({
    name <- input$nutrient
    if (name == "Total_Fat") {
      return("Total Fat")
    } else {
      return(gsub("_", " ", name))
    }
  })
  
  format_plot_title <- reactive({
    prefix <- switch(input$plot_type,
                     "bar" = "Bar Graph of",
                     "stacked_bar" = "Stacked Bar Graph of",
                     "smooth" = "Smoothed Line of",
                     "area" = "Area Graph of",
                     "Plot of" 
    )
    return(prefix)
  })
  
  joined <- reactive({
    nutrition_all %>% left_join(cuisine_mapping, by = "Restaurant")
  })
  
  filtered <- reactive({
    df <- joined()
    req(input$nutrient %in% names(df)) 
    
    df <- df %>%
      filter(Cuisine %in% input$cuisines) %>%
      mutate(Year = as.integer(Year)) %>%
      filter(!is.na(Year), !is.na(.data[[input$nutrient]]))
    
    if (input$exclude_beverages) {
      df <- df %>% filter(Food_Category != "Beverages")
    }
    
    df %>% filter(Year >= input$year_range[1], Year <= input$year_range[2])
  })
  
  agg <- reactive({
    df_agg <- filtered() %>%
      group_by(Year, Cuisine) %>%
      summarise(Average = mean(.data[[input$nutrient]], na.rm = TRUE),
                Count = n(), .groups = "drop")
    
    if (input$ma_smooth) {
      df_agg <- df_agg %>%
        group_by(Cuisine) %>%
        mutate(Average = zoo::rollmean(Average, k = 3, align = "center", fill = NA)) %>%
        ungroup() %>%
        filter(!is.na(Average))
    }
    
    return(df_agg)
  })
  
  output$cuisine_plot <- renderPlot({
    dat_agg <- agg()
    req(nrow(dat_agg) > 0)
    
    nutrient_title <- format_nutrient_name()
    plot_prefix <- format_plot_title()
    
    plot_theme <- theme_minimal(base_size = 14) +
      theme(plot.title = element_text(hjust = 0.5), legend.position = "right")
    
    p <- switch(input$plot_type,
                
                "bar" = {
                  ggplot(dat_agg, aes(x = Year, y = Average, fill = Cuisine)) +
                    geom_col(show.legend = FALSE) +
                    facet_wrap(~ Cuisine, ncol = 2, scales = "free_y") +
                    scale_fill_manual(values = cuisine_colors) +
                    labs(y = paste("Average", nutrient_title))
                },
                
                "stacked_bar" = {
                  ggplot(dat_agg, aes(x = Year, y = Average, fill = Cuisine)) +
                    geom_col(position = "stack") +
                    scale_fill_manual(values = cuisine_colors, name = "Cuisine") +
                    labs(y = paste("Total Average", nutrient_title, "(All Cuisines)"))
                },
                
                "smooth" = {
                  ggplot(dat_agg, aes(x = Year, y = Average, color = Cuisine)) +
                    geom_smooth(method = "loess", se = FALSE, formula = y ~ x, linewidth = 1.5) +
                    scale_color_manual(values = cuisine_colors) +
                    labs(y = paste("Smoothed Average", nutrient_title), color = "Cuisine")
                },
                
                "area" = {
                  ggplot(dat_agg, aes(x = Year, y = Average, fill = Cuisine)) +
                    geom_area(position = "identity", alpha = 0.6) +
                    scale_fill_manual(values = cuisine_colors, name = "Cuisine") +
                    labs(y = paste("Average", nutrient_title))
                },
                
                stop("Invalid plot type selected.") 
    )
    
    ma_suffix <- if (input$ma_smooth) " (3-Year Moving Average Applied)" else ""
    
    if (input$plot_type != "bar") {
      p <- p + plot_theme
    }
    
    p + labs(
      title = paste(plot_prefix, "Average", nutrient_title, "Over Time"),
      subtitle = paste0(ifelse(input$exclude_beverages, "Excluding beverages", ""), ma_suffix),
      x = "Year"
    )
  })
  
  output$ma_description_sidebar <- renderUI({
    if (input$ma_smooth) {
      helpText(
        tags$b("ℹ️ Filter Details:"),
        "The Moving Average smooths year-to-year noise to reveal the underlying long-term trend. The first and last years are removed."
      )
    } else {
      NULL
    }
  })
  
  output$agg_table <- renderDataTable({ agg() })
  
  output$download_plot <- downloadHandler(
    filename = function() {
      ma_tag <- if (input$ma_smooth) "_ma_smooth" else ""
      paste0(input$plot_type, "_", tolower(input$nutrient), ma_tag, ".png")
    },
    content = function(file) {
      dat_agg <- agg()
      
      nutrient_title <- format_nutrient_name()
      plot_prefix <- format_plot_title()
      
      download_theme <- theme_minimal(base_size = 14) + 
        theme(legend.position = "right")
      
      p_download <- switch(input$plot_type,
                           
                           "bar" = {
                             ggplot(dat_agg, aes(x = Year, y = Average, fill = Cuisine)) +
                               geom_col(show.legend = FALSE) +
                               facet_wrap(~ Cuisine, ncol = 2) +
                               scale_fill_manual(values = cuisine_colors) +
                               labs(y = paste("Average", nutrient_title))
                           },
                           
                           "stacked_bar" = {
                             ggplot(dat_agg, aes(x = Year, y = Average, fill = Cuisine)) +
                               geom_col(position = "stack") +
                               scale_fill_manual(values = cuisine_colors, name = "Cuisine") +
                               labs(y = paste("Total Average", nutrient_title, "(All Cuisines)"))
                           },
                           
                           "smooth" = {
                             ggplot(dat_agg, aes(x = Year, y = Average, color = Cuisine)) +
                               geom_smooth(method = "loess", se = FALSE, formula = y ~ x, linewidth = 1.5) +
                               scale_color_manual(values = cuisine_colors) +
                               labs(y = paste("Smoothed Average", nutrient_title))
                           },
                           
                           "area" = {
                             ggplot(dat_agg, aes(x = Year, y = Average, fill = Cuisine)) +
                               geom_area(position = "identity", alpha = 0.6) +
                               scale_fill_manual(values = cuisine_colors, name = "Cuisine") +
                               labs(y = paste("Average", nutrient_title))
                           }
      )
      
      ma_suffix <- if (input$ma_smooth) " (3-Year Moving Average Applied)" else ""
      
      p_download <- p_download + download_theme +
        labs(
          title = paste(plot_prefix, "Average", nutrient_title, "Over Time"),
          subtitle = paste0(ifelse(input$exclude_beverages, "Excluding beverages", ""), ma_suffix),
          x = "Year"
        )
      
      ggsave(file, p_download, width = 12, height = 8)
    }
  )
  
  output$download_data <- downloadHandler(
    filename = function() {
      ma_tag <- if (input$ma_smooth) "_ma_smooth" else ""
      paste0("agg_data_", tolower(input$nutrient), ma_tag, ".csv")
    },
    content = function(file) {
      write.csv(agg(), file, row.names = FALSE)
    }
  )
}

shinyApp(ui, server)

# Graph 7 - Children's Meals
# Tableau Graph with no additional code!

# Graph 8 - Children's Meals (pt.2)
library(dplyr)
library(ggplot2)
library(patchwork)

category_colors <- c(
  "Appetizers & Sides" = "#008000",
  "Desserts" = "#C43B7B",
  "Beverages" = "#D10000",
  "Entrees" = "#F6BE00"
)

nutrition_kids <- nutrition_all %>%
  filter(Kids_Meal == 1) %>%
  mutate(Food_Category_Reclass = case_when(
    Food_Category %in% c("Burgers", "Salads", "Sandwiches", "Pizza", "Entrees") ~ "Entrees",
    Food_Category %in% c("Beverages") ~ "Beverages",
    Food_Category %in% c("Baked Goods", "Desserts") ~ "Desserts",
    Food_Category %in% c("Appetizers & Sides", "Appetizers & sides", "Fried Potatoes", "Soup") ~ "Appetizers & Sides"
  )) %>%
  filter(!is.na(Food_Category_Reclass))

# Function to create pie chart for a nutrient using average
create_pie_chart_avg <- function(data, nutrient, short_title, legend_title) {
  summary_data <- data %>%
    group_by(Food_Category_Reclass) %>%
    summarise(Average = mean(.data[[nutrient]], na.rm = TRUE)) %>%
    ungroup() %>%
    mutate(Percent = Average / sum(Average) * 100)
  
  ggplot(summary_data, aes(x = "", y = Percent, fill = Food_Category_Reclass)) +
    geom_col(width = 1, color = "white") +
    coord_polar(theta = "y") +
    labs(title = paste(short_title),
         fill = legend_title) +
    theme_void(base_size = 12) +
    # Make individual plot titles smaller (size=10) and centered
    theme(plot.title = element_text(size = 10, hjust = 0.5)) +
    scale_fill_manual(values = category_colors)
}

# Create pie charts for Kids Meals
pie_calories <- create_pie_chart_avg(nutrition_kids, "Calories", "Calories", "Food Category")
pie_total_fat <- create_pie_chart_avg(nutrition_kids, "Saturated_Fat", "Saturated Fat", "Food Category")
pie_sodium <- create_pie_chart_avg(nutrition_kids, "Sugar", "Sugar", "Food Category")
pie_cholesterol <- create_pie_chart_avg(nutrition_kids, "Carbohydrates", "Carbs", "Food Category")

# Display all four pies side by side and add the overall caption
pie_calories + pie_total_fat + pie_sodium + pie_cholesterol +
  plot_annotation(
    title = 'Average Nutrient Distribution for Kids Meals by Food Category',
    # Make the overall plot title bigger (size=20) and bold
    theme = theme(plot.title = element_text(size = 20, face = "bold"))
  )

# Graph 9 - Into the Future
library(shiny)
library(dplyr)
library(ggplot2)
library(MASS) 
library(mblm) 

nutrition_cuisine <- read.csv("nutrition_cuisine.csv", stringsAsFactors = FALSE)

cuisine_colors <- c(
  "Burgers / Fast Food" = "#E2231A",
  "Casual Dining / Sit-Down" = "#1F77B4",
  "Chicken / Sandwich / Subs" = "#FFD700",
  "Seafood / Steak / BBQ" = "#6A0DAD"
)

ui <- fluidPage(
  titlePanel("Cuisine Trend Predictor (Three Robust Models)"),
  
  sidebarLayout(
    sidebarPanel(
      ### 1. Model Selection Input
      selectInput(
        "model_type",
        "Prediction Model:",
        choices = c("Standard Linear Regression" = "lm",
                    "Robust Linear Regression" = "rlm",
                    "Theil-Sen Regression" = "tsen"),
        selected = "lm"
      ),
      
      hr(),
      
      checkboxGroupInput(
        "cuisines",
        "Select cuisines:",
        choices = names(cuisine_colors),
        selected = names(cuisine_colors)
      ),
      
      selectInput(
        "nutrient",
        "Select nutrient:",
        choices = c("Calories","Sugar","Total Fat"="Total_Fat",
                    "Carbohydrates","Sodium"),
        selected = "Calories"
      ),
      
      sliderInput(
        "year_range","Year range:",
        min = 2008, max = 2022,
        value = c(2008,2022), sep=""
      ),
      
      numericInput(
        "predict_years","Years to predict:",
        value = 3, min = 1, max = 10
      ),
      
      checkboxInput(
        "show_ci", "Show confidence bands", value = TRUE
      ),
      
      hr(),
      
      ### 4. Data Download Button
      downloadButton("download_data", "Download Predictions (CSV)")
    ),
    
    mainPanel(
      ### 2. Tabbed Main Panel for Plot and Diagnostics
      tabsetPanel(
        id = "main_tabs",
        tabPanel("Trend Plot",
                 plotOutput("trend_plot", height="550px"),
                 
                 hr(),
                 
                 h4("Model Comparison 📊"),
                 htmlOutput("model_explanations_underplot")
        ),
        tabPanel("Model Summary",
                 p(strong("Detailed Model Output for Selected Cuisines:")),
                 verbatimTextOutput("model_summary")
        )
      )
    )
  )
)

server <- function(input, output, session) {
  
  filtered <- reactive({
    
    df_filtered <- nutrition_cuisine %>%
      filter(Cuisine %in% input$cuisines) %>%
      filter(Year >= input$year_range[1],
             Year <= input$year_range[2]) %>%
      filter(!is.na(.data[[input$nutrient]]))
    
    print(paste("Rows after all filters:", nrow(df_filtered)))
    
    req(nrow(df_filtered) > 0) 
    
    return(df_filtered)
  })
  
  aggregated <- reactive({
    filtered() %>%
      group_by(Cuisine, Year) %>%
      summarise(Average = mean(.data[[input$nutrient]], na.rm = TRUE),
                .groups="drop")
  })
  
  model_fits <- reactive({
    req(length(input$cuisines) > 0)
    agg <- aggregated()
    fits <- list()
    
    for(c in unique(agg$Cuisine)) {
      df <- agg %>% filter(Cuisine == c)
      
      if(nrow(df) < 2) next 
      
      fit <- switch(input$model_type,
                    "lm" = lm(Average ~ Year, data = df),
                    "rlm" = MASS::rlm(Average ~ Year, data = df),
                    "tsen" = mblm(Average ~ Year, data = df)
      )
      fits[[c]] <- fit
    }
    return(fits)
  })
  
  predictions <- reactive({
    agg <- aggregated()
    fits <- model_fits()
    req(length(fits) > 0)
    out <- data.frame()
    
    for(c in names(fits)) {
      fit <- fits[[c]]
      df <- agg %>% filter(Cuisine == c)
      
      future_years <- max(df$Year) + seq_len(input$predict_years)
      newdata_df <- data.frame(Year = future_years)
      
      if(input$model_type == "lm") {
        pred_obj <- predict(fit, newdata = newdata_df, interval = if(input$show_ci) "confidence" else "none")
        
        if(input$show_ci) {
          Average <- pred_obj[,"fit"]
          Lower <- pred_obj[,"lwr"]
          Upper <- pred_obj[,"upr"]
        } else {
          Average <- pred_obj
          Lower <- Upper <- NA
        }
        
      } else { 
        Average <- predict(fit, newdata = newdata_df)
        
        if(input$show_ci) {
          pred_hist <- predict(fit, newdata = df)
          rmse <- sqrt(mean((df$Average - pred_hist)^2))
          z_crit <- 1.96 
          band_size <- z_crit * rmse 
          
          Lower <- Average - band_size
          Upper <- Average + band_size
          
        } else {
          Lower <- Upper <- NA
        }
      }
      
      pred_df <- data.frame(Cuisine=c, Year=future_years, Average=Average, Lower=Lower, Upper=Upper, Type="Predicted")
      actual_df <- df %>% mutate(Type="Actual", Lower=NA, Upper=NA)
      
      out <- rbind(out, actual_df, pred_df)
    }
    
    out
  })
  
  output$trend_plot <- renderPlot({
    df <- predictions()
    req(nrow(df) > 0) 
    
    connect_lines <- df %>%
      group_by(Cuisine) %>%
      summarize(
        x = max(Year[Type=="Actual"]),
        y = Average[Year == max(Year[Type=="Actual"])],
        xend = min(Year[Type=="Predicted"]),
        yend = Average[Year == min(Year[Type=="Predicted"])],
        .groups = "drop"
      )
    
    caption_text <- if(input$model_type %in% c("rlm", "tsen") && input$show_ci) {
      "Note: Confidence bands for RLM/TSEN are approximated using the historical Root Mean Mean Square Error (RMSE)."
    } else {
      ""
    }
    
    p <- ggplot(df, aes(x=Year, y=Average, color=Cuisine, linetype=Type)) +
      geom_line(size=1.3) +
      geom_point(data=df %>% filter(Type=="Actual"), size=2) +
      scale_color_manual(values=cuisine_colors) +
      scale_linetype_manual(values=c("Actual"="solid","Predicted"="longdash")) +
      labs(
        title=paste(input$nutrient, "Trends with", toupper(input$model_type), "Predictions"),
        y=paste("Average", input$nutrient),
        x="Year",
        caption = caption_text
      ) +
      theme_minimal(base_size=15) +
      theme(legend.position = "right") 
    
    if(input$show_ci){
      p <- p + geom_ribbon(
        data=df %>% filter(Type=="Predicted"),
        aes(ymin=Lower, ymax=Upper, fill=Cuisine),
        color=NA, alpha=0.2
      ) +
        scale_fill_manual(values=cuisine_colors)
    }
    
    p <- p + geom_segment(
      data = connect_lines,
      aes(x=x, y=y, xend=xend, yend=yend, color=Cuisine),
      linetype="dotted", size=1
    )
    
    print(p)
  })
  
  output$model_explanations_underplot <- renderUI({
    HTML(paste(
      "<ul style='margin-left: -20px;'>",
      "<li><b>Standard Linear Regression (LM):</b> Sensitive to all data points; minimizes the sum of squared errors.</li>",
      "<li><b>Robust Linear Regression (RLM):</b> Handles moderate outliers by minimizing their influence using iterative weights.</li>",
      "<li><b>Theil-Sen Regression (TSEN):</b> Most robust; slope is the **median** of all possible slopes, making it highly resistant to extreme outliers.</li>",
      "</ul>"
    ))
  })
  
  
  output$model_summary <- renderPrint({
    fits <- model_fits()
    req(length(fits) > 0)
    
    for (cuisine_name in names(fits)) {
      fit <- fits[[cuisine_name]]
      
      cat("\n======================================================\n")
      cat(paste("---", toupper(input$model_type), "Summary for", cuisine_name, "--- \n"))
      cat("======================================================\n")
      
      print(summary(fit))
    }
    
    if (length(names(fits)) == 0) {
      cat("Not enough data points (minimum 2) to run a model for the selected range/cuisines.")
    }
  })
  
  output$download_data <- downloadHandler(
    filename = function() {
      paste0(input$nutrient, "_trends_and_predictions_", Sys.Date(), ".csv")
    },
    content = function(file) {
      write.csv(predictions(), file, row.names = FALSE)
    }
  )
}

shinyApp(ui, server)
