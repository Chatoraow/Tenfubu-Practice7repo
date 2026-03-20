#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "Logging/LogMacros.h"
#include "TenkaPlayerCharacter.generated.h"

class USpringArmComponent;
class UCameraComponent;
class UTenkaInputConfig;
struct FInputActionValue;

/**
 * ATenkaPlayerCharacter
 * Base player character for the Tenka project.
 */
UCLASS()
class UE5_7_API ATenkaPlayerCharacter : public ACharacter
{
	GENERATED_BODY()

public:
	ATenkaPlayerCharacter();

protected:
	virtual void BeginPlay() override;
	virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;
	virtual void Tick(float DeltaTime) override;

	/** Top down camera components */
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Camera")
	TObjectPtr<USpringArmComponent> CameraBoom;

	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Camera")
	TObjectPtr<UCameraComponent> FollowCamera;

	/** Input Configuration */
	UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
	TObjectPtr<UTenkaInputConfig> InputConfig;

	/** Input Action Callbacks */
	void Move(const FInputActionValue& Value);
	void Look(const FInputActionValue& Value);
	void Attack();

private:
	/** Rotate character towards mouse cursor */
	void RotateToCursor();
};
