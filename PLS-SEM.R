# Clear R environment: 
rm(list = ls())

install.packages("plspm")
library(plspm)

# Install PLS-SEM package
install.packages("seminr")

# Load library
library(seminr)


# Specify measurement model
mm <- constructs(
  composite("CB", multi_items("CB", c(2, 5))),
  composite("AB", multi_items("AB", c(1, 3))),  # Use c() to specify a range
  composite("OS", multi_items("OS", c(1, 3, 4))),
  composite("SE", multi_items("SE", c(1, 3, 4))),
  composite("BI", multi_items("BI", c(1, 2, 4, 5))))


# Specify structural model
sm <- relationships(
  paths(from = c("CB", "AB", "OS", "SE"), to = "BI"))

# Import your data


# Estimate model
pls_model <- estimate_pls(data = final_data, 
                          measurement_model = mm, 
                          structural_model = sm,
                          inner_weights = path_weighting,
                          missing = mean_replacement,
                          missing_value = "-99")

summary(pls_model)                      # Overview
#summary(pls_model)$paths               # Path coefficients
summary(pls_model)$loadings            # Indicator loadings
summary(pls_model)$r_squared           # R-squared
summary(pls_model)$reliability        # CR, AVE
plot(pls_model)$reliability
summary(pls_model)$validity$htmt        # Discriminant validity
#summary(pls_model)$weights                   
summary(pls_model)$validity$vif_items
summary(pls_model)$validity$fl_criteria
summary(pls_model)$validity$cross_loadings
#summary(pls_model)$fSquare
#summary(pls_model)$vif_antecedents
#summary(pls_model)$descriptives 
#summary(pls_model)$composite_scores




# Bootstrapping
boot_pls_model <- bootstrap_model(pls_model,
                                  nboot = 10000)

sum_boot_pls_model <- summary(boot_pls_model, alpha = 0.10)

sum_boot_pls_model$bootstrapped_paths
plot(pls_model)

# creating dummy variable for age & gender
library(dplyr)
final_data <- final_data %>%
  filter(Sex %in% c(1, 2)) %>%
  mutate(
    sex_male = ifelse(Sex == 1, 1, 0))

#data$Low_Driving_Exp <- ifelse(final_data$Driving_Exp %in% c(1, 2), 1, 0)


# define dummy variables in measurement model
mm1 <- constructs(
  composite("CB", multi_items("CB", c(2, 5))),
  composite("AB", multi_items("AB", c(1, 3))),  # Use c() to specify a range
  composite("OS", multi_items("OS", c(1, 3, 4))),
  composite("SE", multi_items("SE", c(1, 3, 4))),
  composite("BI", multi_items("BI", c(1, 2, 4, 5))),
  composite("Fm_ES", single_item("Fm_ES")),
  composite("sex_male", single_item("sex_male")),
  composite("ES_Use", single_item("ES_Use")),
  #interaction_term(iv = "SE", moderator = "Fm_ES", method = two_stage),
  #interaction_term(iv = "CB", moderator = "ES_Use", method = two_stage),
  interaction_term(iv = "CB", moderator = "sex_male"),
  interaction_term(iv = "AB", moderator = "sex_male"))


# Update your structural model to include all interaction terms
sm1 <- relationships(
  paths(from = c("CB", "AB", "OS", "SE", 
                 "CB*sex_male", "AB*sex_male"), to = "BI"))

# Estimate model
pls_model1 <- estimate_pls(data = final_data, 
                          measurement_model = mm1, 
                          structural_model = sm1,
                          inner_weights = path_weighting)

summary(pls_model1)                      # Overview
summary(pls_model1)$paths               # Path coefficients

boot_pls_model1 <- bootstrap_model(pls_model1,
                                 nboot = 10000)
## Bootstrapping model using seminr...
## SEMinR Model successfully bootstrapped

sum_boot_pls_model1 <- summary(boot_pls_model1)

sum_boot_pls_model1$bootstrapped_paths
plot(pls_model1)

summary(pls_model1)                      # Overview
#summary(pls_model1)$paths               # Path coefficients
summary(pls_model1)$loadings            # Indicator loadings
summary(pls_model1)$r_squared           # R-squared
summary(pls_model1)$reliability        # CR, AVE
plot(pls_model1)$reliability
summary(pls_model1)$validity$htmt        # Discriminant validity
#summary(pls_model1)$weights                   
summary(pls_model1)$validity$vif_items
summary(pls_model1)$validity$fl_criteria
summary(pls_model1)$validity$cross_loadings

packageVersion("seminr")  # Or whatever package you're using for PLS-SEM
