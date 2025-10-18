// PlayerInputHandler.cpp
#include "PlayerInputHandler_4283.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "Components/InputComponent.h"

// Sets default values
APlayerInputHandler_4283::APlayerInputHandler_4283()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler_4283::BeginPlay()
{
	Super::BeginPlay();
	
	if (APlayerController* PC = Cast<APlayerController>(GetController()))
	{
		if (UInputComponent* InputComp = PC->InputComponent)
		{
			// Bind input actions
			InputComp->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler_4283::Jump);
			InputComp->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler_4283::Fire);
			
			// Bind axis mappings
			InputComp->BindAxis("MoveForward", this, &APlayerInputHandler_4283::MoveForward);
			InputComp->BindAxis("MoveRight", this, &APlayerInputHandler_4283::MoveRight);
		}
	}
}

// Called every frame
void APlayerInputHandler_4283::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputHandler_4283::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);
}

void APlayerInputHandler_4283::Jump()
{
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Red, TEXT("Jump input detected!"));
		// Add jump functionality here
	}
}

void APlayerInputHandler_4283::Fire()
{
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Red, TEXT("Fire input detected!"));
		// Add fire functionality here
	}
}

void APlayerInputHandler_4283::MoveForward(float Value)
{
	if (GEngine)
	{
		FString MoveMessage = FString::Printf(TEXT("Moving Forward: %f"), Value);
		GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Green, *MoveMessage);
		// Add movement logic here
	}
}

void APlayerInputHandler_4283::MoveRight(float Value)
{
	if (GEngine)
	{
		FString MoveMessage = FString::Printf(TEXT("Moving Right: %f"), Value);
		GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Green, *MoveMessage);
		// Add movement logic here
	}
}