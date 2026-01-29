// PlayerInputHandler.cpp
// Unreal Engine class for handling player input
// Generated randomly named file

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

/**
 * @brief Handles player input for character movement and actions
 * 
 * This class provides functionality to bind and process player input
 * for an Unreal Engine character controller.
 */
UCLASS()
class GAMEPLAY_API APlayerInputHandler : public APlayerController
{
	GENERATED_BODY()

public:
	// Default constructor
	APlayerInputHandler();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	/**
	 * @brief Binds input actions to their handlers
	 */
	UFUNCTION(BlueprintCallable, Category = "Input")
	void SetupInputBinding();

	/**
	 * @brief Handles movement input
	 * @param Value The input value (-1.0 to 1.0)
	 */
	UFUNCTION()
	void MoveForward(float Value);

	/**
	 * @brief Handles strafe movement input
	 * @param Value The input value (-1.0 to 1.0)
	 */
	UFUNCTION()
	void MoveRight(float Value);

	/**
	 * @brief Handles camera look input
	 * @param Value The input value (-1.0 to 1.0)
	 */
	UFUNCTION()
	void LookUp(float Value);

	/**
	 * @brief Handles camera turn input
	 * @param Value The input value (-1.0 to 1.0)
	 */
	UFUNCTION()
	void Turn(float Value);

	/**
	 * @brief Handles jump action
	 */
	UFUNCTION()
	void Jump();

	/**
	 * @brief Handles attack action
	 */
	UFUNCTION()
	void Attack();

	/**
	 * @brief Handles use item action
	 */
	UFUNCTION()
	void UseItem();

private:
	// Input action mappings
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	class UInputAction* MoveForwardAction;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	class UInputAction* MoveRightAction;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	class UInputAction* LookUpAction;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	class UInputAction* TurnAction;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	class UInputAction* JumpAction;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	class UInputAction* AttackAction;

	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input Actions")
	class UInputAction* UseItemAction;

	// Input context
	UPROPERTY()
	class UInputComponent* PlayerInputComponent;

	// Movement vectors
 FVector MovementVector;
 FVector2D LookAxis;
};
