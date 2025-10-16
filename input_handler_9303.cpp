#include "PlayerInputHandler.h"
#include "Engine/Engine.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Setup input component and bind actions
void APlayerInputHandler::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Binding axis mappings
	if (InputComponent)
	{
		// Movement
		InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
		
		// Look
		InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
		InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

		// Action bindings
		InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
		InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
	}
}

// Movement input functions
void APlayerInputHandler::MoveForward(float Value)
{
	MoveForwardValue = Value;
	// Add movement logic here
	if (GEngine) 
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Green, FString::Printf(TEXT("Move Forward: %f"), Value));
	}
}

void APlayerInputHandler::MoveRight(float Value)
{
	MoveRightValue = Value;
	// Add movement logic here
	if (GEngine) 
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Green, FString::Printf(TEXT("Move Right: %f"), Value));
	}
}

// Look input functions
void APlayerInputHandler::LookUp(float Value)
{
	// Add look up/down logic here
	if (GEngine) 
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Blue, FString::Printf(TEXT("Look Up: %f"), Value));
	}
}

void APlayerInputHandler::Turn(float Value)
{
	// Add turn logic here
	if (GEngine) 
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Blue, FString::Printf(TEXT("Turn: %f"), Value));
	}
}

// Action input functions
void APlayerInputHandler::Jump()
{
	// Add jump logic here
	if (GEngine) 
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Yellow, TEXT("Jump pressed"));
	}
}

void APlayerInputHandler::Fire()
{
	// Add fire logic here
	if (GEngine) 
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Red, TEXT("Fire pressed"));
	}
}