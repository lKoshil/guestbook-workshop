from pydantic_settings import BaseSettings, SettingsConfigDict

class Settings(BaseSettings):
    # Указываем, что настройки берутся из файла .env
    model_config = SettingsConfigDict(env_file=".env", env_file_encoding="utf-8")
    
    database_url: str
    greeting: str = "Добро пожаловать в гостевую книгу!"
    host: str = "0.0.0.0"
    port: int = 8000

settings = Settings()