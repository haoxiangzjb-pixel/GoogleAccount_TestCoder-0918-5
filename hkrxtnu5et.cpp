// C++ implementation for an Unreal Engine player input handler
// Implements the functions declared in the corresponding header file

#include "hkrxtnu5et.h"
#include "Engine.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "Components/InputComponent.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"

// Constructor implementation
APlayerInputHandler::APlayerInputHandler()
{
    // Set this character to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;

    // Create the input mapping context
    static ConstructorHelpers::FObjectFinder<UInputMappingContext> MappingContextObj(TEXT("/Game/Input/IMC_Player"));
    if (MappingContextObj.Succeeded())
    {
        DefaultMappingContext = MappingContextObj.Object;
    }

    // Create input actions
    static ConstructorHelpers::FObjectFinder<UInputAction> IA_MoveForward(TEXT("/Game/Input/Actions/IA_MoveForward"));
    if (IA_MoveForward.Succeeded())
    {
        MoveForwardAction = IA_MoveForward.Object;
    }

    static ConstructorHelpers::FObjectFinder<UInputAction> IA_MoveRight(TEXT("/Game/Input/Actions/IA_MoveRight"));
    if (IA_MoveRight.Succeeded())
    {
        MoveRightAction = IA_MoveRight.Object;
    }

    static ConstructorHelpers::FObjectFinder<UInputAction> IA_LookUp(TEXT("/Game/Input/Actions/IA_LookUp"));
    if (IA_LookUp.Succeeded())
    {
        LookUpAction = IA_LookUp.Object;
    }

    static ConstructorHelpers::FObjectFinder<UInputAction> IA_Turn(TEXT("/Game/Input/Actions/IA_Turn"));
    if (IA_Turn.Succeeded())
    {
        TurnAction = IA_Turn.Object;
    }

    static ConstructorHelpers::FObjectFinder<UInputAction> IA_Jump(TEXT("/Game/Input/Actions/IA_Jump"));
    if (IA_Jump.Succeeded())
    {
        JumpAction = IA_Jump.Object;
    }
}

void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
    Super::SetupPlayerInputComponent(PlayerInputComponent);

    // Get the Enhanced Input Component
    UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(PlayerInputComponent);
    if (EnhancedInputComponent)
    {
        // Bind actions for movement
        EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveForward);
        EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::MoveRight);
        
        // Bind actions for looking
        EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::LookUp);
        EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::Turn);
        
        // Bind actions for jumping
        EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler::StartJump);
        EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Completed, this, &APlayerInputHandler::StopJump);
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        // Add movement in the forward direction
        AddMovementInput(GetActorForwardVector(), Value);
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        // Add movement in the right direction
        AddMovementInput(GetActorRightVector(), Value);
    }
}

void APlayerInputHandler::LookUp(float Value)
{
    if (Value != 0.0f)
    {
        // Add camera look up/down
        AddControllerPitchInput(Value);
    }
}

void APlayerInputHandler::Turn(float Value)
{
    if (Value != 0.0f)
    {
        // Add camera turn left/right
        AddControllerYawInput(Value);
    }
}

void APlayerInputHandler::StartJump()
{
    ACharacter* Character = Cast<ACharacter>(GetPawn());
    if (Character)
    {
        Character->Jump();
    }
}

void APlayerInputHandler::StopJump()
{
    ACharacter* Character = Cast<ACharacter>(GetPawn());
    if (Character)
    {
        Character->StopJumping();
    }
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();

    // Get the local player subsystem
    if (APlayerController* PlayerController = Cast<APlayerController>(GetController()))
    {
        if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
        {
            // Add the mapping context so we get controls
            Subsystem->AddMappingContext(DefaultMappingContext, 0);
        }
    }
}