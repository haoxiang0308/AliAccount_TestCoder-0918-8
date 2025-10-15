#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

UCLASS()
class YOURGAME_API APlayerInputHandler : public APlayerController
{
	GENERATED_BODY()

public:
	APlayerInputHandler();

	virtual void SetupInputComponent() override;

	// Example input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void Jump();

private:
	// Input mapping context and action mappings can be defined here
};