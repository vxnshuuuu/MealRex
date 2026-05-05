SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE Category_Crud
	@Action VARCHAR(10),
	@CategoryId INT = NULL,
	@Name VARCHAR(100) = NULL,
	@IsActive BIT = 0,
	@ImageUrl VARCHAR(MAX) = NULL
AS
BEGIN
	SET NOCOUNT ON;

	-- Select All
	IF @Action = 'SELECT'
	BEGIN
		SELECT * FROM dbo.Categories ORDER BY CreatedDate DESC
	END

	-- Insert
	IF @Action = 'INSERT'
	BEGIN 
		INSERT INTO dbo.Categories(Name, ImageUrl, isActive, CreatedDate)
		VALUES(@Name, @ImageUrl, @isActive, GETDATE())
	END

	-- Update
	IF @Action = 'UPDATE'
	BEGIN
		DECLARE @UPDATE_IMAGE VARCHAR(20)
		SELECT @UPDATE_IMAGE = CASE WHEN @ImageUrl IS NULL THEN 'NO' ELSE 'YES' END

		IF @UPDATE_IMAGE = 'NO'
		BEGIN
			UPDATE dbo.Categories
			SET Name = @Name, isActive = @IsActive
			WHERE CategoryId = @CategoryId
		END
		ELSE
		BEGIN 
			UPDATE dbo.Categories
			SET Name = @Name, ImageUrl = @ImageUrl, isActive = @IsActive
			WHERE CategoryId = @CategoryId
		END
	END

	-- Delete
	IF @Action = 'DELETE'
	BEGIN 
		DELETE FROM dbo.Categories WHERE CategoryId = @CategoryId
	END

	-- Get by ID
	IF @Action = 'GETBYID'
	BEGIN
		SELECT * FROM dbo.Categories WHERE CategoryId = @CategoryId
	END
END
GO
