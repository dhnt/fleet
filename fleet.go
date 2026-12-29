// Package fleet holds the shipped catalog of agent tools, models, agents and
// subscription plans as data. It has no dependency and never imports yoke,
// which reads it (yoke pkg/fleet).
package fleet

import "embed"

// FS has one folder per noun: tools, models, agents and plans.
//
//go:embed tools/*.yaml models/*.yaml agents/*.yaml plans/*.yaml
var FS embed.FS
