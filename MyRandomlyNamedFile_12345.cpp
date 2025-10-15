#include "PlayerInputHandler.h"

APlayerInputHandler::APlayerInputHandler()
{
	// Constructor implementation
}

void APlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind input actions
	InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
	InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
}

void APlayerInputHandler::MoveForward(float Value)
{
	// Handle forward movement
}

void APlayerInputHandler::MoveRight(float Value)
{
	// Handle right movement
}

void APlayerInputHandler::Jump()
{
	// Handle jump action
}