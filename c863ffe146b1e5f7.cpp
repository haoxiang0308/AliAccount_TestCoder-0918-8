// Fill this file with the implementation of the PlayerInputHandler class

#include "PlayerInputHandler.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this pawn to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
    // Initialization code here
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
    
    // Per-frame logic here
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (InputComponent)
    {
        // Bind movement events
        InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);

        // Bind look events
        InputComponent->BindAxis("Turn", this, &APawn::AddControllerYawInput);
        InputComponent->BindAxis("LookUp", this, &APawn::AddControllerPitchInput);

        // Bind action events
        InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    MoveForwardValue = Value;
    
    // Add movement in the forward direction
    if (GetPawn() && Value != 0.0f)
    {
        const FRotator Rotation = GetControlRotation();
        const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::X);
        GetPawn()->AddMovementInput(Direction, Value);
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    MoveRightValue = Value;
    
    // Add movement in the right direction
    if (GetPawn() && Value != 0.0f)
    {
        const FRotator Rotation = GetControlRotation();
        const FVector Direction = FRotationMatrix(Rotation).GetUnitAxis(EAxis::Y);
        GetPawn()->AddMovementInput(Direction, Value);
    }
}

void APlayerInputHandler::Turn(float Value)
{
    // Handled by the input binding in SetupInputComponent
}

void APlayerInputHandler::LookUp(float Value)
{
    // Handled by the input binding in SetupInputComponent
}

void APlayerInputHandler::Jump()
{
    if (GetPawn())
    {
        // Trigger jump functionality
        GetPawn()->Jump();
    }
}

void APlayerInputHandler::Fire()
{
    // Implement firing logic here
}