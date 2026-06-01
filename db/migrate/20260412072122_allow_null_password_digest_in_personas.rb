class AllowNullPasswordDigestInPersonas < ActiveRecord::Migration[8.1]
  def change
    change_column_null :personas, :password_digest, true # compatibilidad con devise
  end
end
