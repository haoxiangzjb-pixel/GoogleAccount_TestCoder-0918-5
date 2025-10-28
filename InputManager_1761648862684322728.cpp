#include "PlayerInputHandler.h"
#include "Components/InputComponent.h"
#include "Engine/World.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Initialize movement variables
	MoveForwardValue = 0.0f;
	MoveRightValue = 0.0f;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Set up input bindings
	SetupInputBindings();
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	// Handle movement based on input values
	// This would typically move a character or pawn that this input handler is associated with
}

void APlayerInputHandler::SetupInputBindings()
{
	// Check if we have an input component
	if (UInputComponent* InputComp = Cast<UInputComponent>(GetComponentByClass(UInputComponent::StaticClass())))
	{
		// Bind axis mappings
		InputComp->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		InputComp->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
		
		// Bind action mappings
		InputComp->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
	}
}

void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		MoveForwardValue = Value;
		// Add movement logic here based on the input value
		// For example, move the owning pawn/character forward/backward
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		MoveRightValue = Value;
		// Add movement logic here based on the input value
		// For example, move the owning pawn/character left/right
	}
}

void APlayerInputHandler::Jump()
{
	// Handle jump logic
	// This might trigger a jump on the character/pawn this input handler is associated with
}

UInputComponent* APlayerInputHandler::GetInputComponent() const
{
	return Cast<UInputComponent>(GetComponentByClass(UInputComponent::StaticClass()));
}