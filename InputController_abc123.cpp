#include "PlayerInputHandler.h"
#include "Engine/Engine.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerInput.h"
#include "Components/InputComponent.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this pawn to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (InputComponent)
    {
        // Set up gameplay key bindings
        InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        
        InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
        InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);

        InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::Fire);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        MoveForwardValue = Value;
        
        APawn* const Pawn = GetPawn();
        if (Pawn)
        {
            Pawn->AddMovementInput(Pawn->GetActorForwardVector(), Value);
        }
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        MoveRightValue = Value;
        
        APawn* const Pawn = GetPawn();
        if (Pawn)
        {
            Pawn->AddMovementInput(Pawn->GetActorRightVector(), Value);
        }
    }
}

void APlayerInputHandler::Turn(float Value)
{
    if (Value != 0.0f)
    {
        AddControllerYawInput(Value);
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    if (Value != 0.0f)
    {
        AddControllerPitchInput(Value);
    }
}

void APlayerInputHandler::Jump()
{
    APawn* const Pawn = GetPawn();
    if (Pawn)
    {
        Pawn->Jump();
    }
}

void APlayerInputHandler::Fire()
{
    // Add firing logic here
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("FIRE!"));
    }
}