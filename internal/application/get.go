package application

import (
	"devegopers-svc-golden/internal/domain/contracts"
	"devegopers-svc-golden/internal/domain/models"
	"devegopers-svc-golden/internal/domain/types"
)

type GetUseCase struct {
	repository contracts.Repository
}

func NewGetUseCase(repository contracts.Repository) *GetUseCase {
	return &GetUseCase{
		repository: repository,
	}
}

func (c *GetUseCase) Execute(id string) (*models.Credential, error) {
	validId, err := types.NewId(id)
	if err != nil {
		return nil, err
	}
	resource, err := c.repository.Get(&validId)
	if err != nil {
		return nil, err
	}

	return resource, nil
}
