# Load data from Roblox Studio
library(httr)
library(jsonlite)

# Configure Roblox Studio connection
roblox_host <- "http://localhost:28015"  # Default Roblox Studio local port
roblox_api_key <- Sys.getenv("ROBLOX_API_KEY")  # Set as environment variable

# Function to fetch data from Roblox Studio
load_roblox_data <- function(endpoint) {
    tryCatch({
        url <- paste0(roblox_host, endpoint)
        response <- GET(
            url,
            add_headers("Authorization" = paste("Bearer", roblox_api_key))
        )
        
        if (status_code(response) == 200) {
            data <- fromJSON(content(response, "text"))
            return(data)
        } else {
            warning(paste("Failed to load data:", status_code(response)))
            return(NULL)
        }
    }, error = function(e) {
        message(paste("Error connecting to Roblox Studio:", e$message))
        return(NULL)
    })
}

# Example: Load game data
game_data <- load_roblox_data("/api/game/data")
print(game_data)