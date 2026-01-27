// PlayerInputHandler_19050.cpp
// Unreal Engine C++ class for handling player input

#include "PlayerInputHandler.h"
#include "GameFramework/PlayerController.h"
#include "Engine/World.h"

// Constructor
APlayerInputHandler::APlayerInputHandler()
{
    // Set this actor to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;

    // Initialize input variables
    MoveForwardValue = 0.0f;
    MoveRightValue = 0.0f;
    bJumpPressed = false;
    bFirePressed = false;
}

// Begin Play
void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();

    // Get the player controller
    PlayerController = Cast<APlayerController>(GetController());

    if (PlayerController)
    {
        // Enable input for this pawn
        PlayerController->bShowMouseCursor = true;
        PlayerController->bEnableClickEvents = true;
        PlayerController->bEnableMouseOverEvents = true;

        // Bind input axis events
        SetupInputAxis();
        
        // Bind input action events
        SetupInputActions();
    }
}

// Tick function
void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);

    // You can process input values here every frame if needed
    // For example: Move the character based on input
}

// Setup axis input bindings
void APlayerInputHandler::SetupInputAxis()
{
    if (PlayerController)
    {
        // Bind movement axes
        PlayerController->InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        PlayerController->InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        
        // Bind look axes (if using mouse)
        PlayerController->InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        PlayerController->InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
    }
}

// Setup action input bindings
void APlayerInputHandler::SetupInputActions()
{
    if (PlayerController)
    {
        // Bind jump action
        PlayerController->InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::OnJumpPressed);
        PlayerController->InputComponent->BindAction("Jump", IE_Released, this, &APlayerInputHandler::OnJumpReleased);
        
        // Bind fire action
        PlayerController->InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::OnFirePressed);
        PlayerController->InputComponent->BindAction("Fire", IE_Released, this, &APlayerInputHandler::OnFireReleased);
        
        // Bind interact action
        PlayerController->InputComponent->BindAction("Interact", IE_Pressed, this, &APlayerInputHandler::OnInteractPressed);
        
        // Bind pause menu action
        PlayerController->InputComponent->BindAction("PauseMenu", IE_Pressed, this, &APlayerInputHandler::OnPausePressed);
    }
}

// Movement axis callbacks
void APlayerInputHandler::MoveForward(float Value)
{
    MoveForwardValue = Value;
    
    UE_LOG(LogTemp, Log, TEXT("Move Forward: %.2f"), MoveForwardValue);
}

void APlayerInputHandler::MoveRight(float Value)
{
    MoveRightValue = Value;
    
    UE_LOG(LogTemp, Log, TEXT("Move Right: %.2f"), MoveRightValue);
}

void APlayerInputHandler::LookUp(float Value)
{
    UE_LOG(LogTemp, Log, TEXT("Look Up: %.2f"), Value);
}

void APlayerInputHandler::Turn(float Value)
{
    UE_LOG(LogTemp, Log, TEXT("Turn: %.2f"), Value);
}

// Action callbacks
void APlayerInputHandler::OnJumpPressed()
{
    bJumpPressed = true;
    UE_LOG(LogTemp, Log, TEXT("Jump Pressed"));
}

void APlayerInputHandler::OnJumpReleased()
{
    bJumpPressed = false;
    UE_LOG(LogTemp, Log, TEXT("Jump Released"));
}

void APlayerInputHandler::OnFirePressed()
{
    bFirePressed = true;
    UE_LOG(LogTemp, Log, TEXT("Fire Pressed"));
}

void APlayerInputHandler::OnFireReleased()
{
    bFirePressed = false;
    UE_LOG(LogTemp, Log, TEXT("Fire Released"));
}

void APlayerInputHandler::OnInteractPressed()
{
    UE_LOG(LogTemp, Log, TEXT("Interact Pressed"));
    
    // Handle interaction logic here
    InteractWithObject();
}

void APlayerInputHandler::OnPausePressed()
{
    UE_LOG(LogTemp, Log, TEXT("Pause Menu Pressed"));
    
    // Toggle pause menu
    TogglePauseMenu();
}

// Example methods that could be called from input
void APlayerInputHandler::InteractWithObject()
{
    // Implement interaction logic
    // This might involve raycasting, checking proximity, etc.
}

void APlayerInputHandler::TogglePauseMenu()
{
    // Toggle pause menu visibility and game time
    if (PlayerController)
    {
        PlayerController->bShowMouseCursor = !PlayerController->bShowMouseCursor;
        PlayerController->bPausePlayersWhenPaused = true;
    }
}

// Getters
float APlayerInputHandler::GetMoveForwardValue() const
{
    return MoveForwardValue;
}

float APlayerInputHandler::GetMoveRightValue() const
{
    return MoveRightValue;
}

bool APlayerInputHandler::IsJumpPressed() const
{
    return bJumpPressed;
}

bool APlayerInputHandler::IsFirePressed() const
{
    return bFirePressed;
}

// Cleanup
void APlayerInputHandler::EndPlay(const EEndPlayReason::Type EndPlayReason)
{
    Super::EndPlay(EndPlayReason);
    
    // Clean up any resources if needed
}