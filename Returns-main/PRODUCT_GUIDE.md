# PRODUCT_GUIDE.md

This file provides guidance to Claude Code when working with product artifacts in the Returns product management repository.

## Product Context

### Returns Product Overview

DoorDash's **Returns** initiative enables consumers (Cx) to initiate returns for items they received, and dashers (Dx) to facilitate the return process by picking up items and delivering them back to merchants or designated return locations.

**Key Stakeholders:**
- **Consumers (Cx)**: End users who ordered items and need to return them
- **Dashers (Dx)**: Delivery partners who handle the physical return logistics
- **Merchants**: Restaurants and stores that receive returned items
- **Support**: Customer support team handling escalations and edge cases

**Business Goals:**
- Reduce friction in the returns process
- Increase customer satisfaction and retention
- Enable merchants to manage returns efficiently
- Create earning opportunities for dashers
- Minimize fraud and abuse

### Product Scope

**In Scope:**
- Consumer-initiated returns (damaged, incorrect, unwanted items)
- Dasher-facilitated pickups and deliveries
- Barcode verification and photo documentation
- Merchant handover and acceptance/rejection flows
- Return-to-consumer flow for declined returns
- Audit trail and tracking

**Out of Scope (Current Phase):**
- Automated refund processing
- Merchant-initiated returns
- Multi-item partial returns
- International returns

## Documentation Structure

### Product Documents/

Contains core product specifications and requirements:

- **PRDs (Product Requirements Documents)**: High-level product vision, goals, success metrics
- **Feature Specs**: Detailed functional specifications for specific features
- **Milestone Plans**: Phased rollout plans (M0, M1, M2, M3, etc.)
- **User Stories**: Granular user-facing requirements

### Technical Documents/

Contains technical architecture and implementation details:

- **Tech Strategy**: Technical approach, system design, architecture decisions
- **API Specs**: Endpoint definitions, request/response formats
- **Data Models**: Database schemas, state management
- **Integration Docs**: Third-party integrations, service dependencies

### Initiative Reviews/

Contains reviews and retrospectives:

- **Quarter Planning**: OKRs, quarterly goals, roadmap updates
- **Post-Mortems**: Incident reviews, lessons learned
- **Launch Reviews**: Pre-launch checklists, go/no-go decisions

### UXR/

Contains user experience research:

- **Research Plans**: Study objectives, methodologies, participant criteria
- **Interview Notes**: User interview transcripts and observations
- **Usability Test Results**: Task success rates, pain points, insights
- **Personas**: User archetypes, needs, behaviors

## Product Artifact Templates

### PRD Template

```markdown
# [Feature Name] PRD

## Overview
**Author**: [Name]
**Date**: [YYYY-MM-DD]
**Status**: Draft | In Review | Approved | Shipped
**JIRA Epic**: [RTRNS-XXX or DXR-XXX]

## Problem Statement
What problem are we solving? Who experiences this problem? Why is it important?

## Goals & Success Metrics
**Goals:**
- [Goal 1]
- [Goal 2]

**Success Metrics:**
- [Metric 1]: [Target value]
- [Metric 2]: [Target value]

**Anti-Goals:**
- What are we explicitly NOT doing in this version?

## User Stories
**As a [user type], I want to [action], so that [benefit].**

1. As a consumer, I want to...
2. As a dasher, I want to...
3. As a merchant, I want to...

## Acceptance Criteria
**AC1**: [Specific, testable criterion]
**AC2**: [Specific, testable criterion]
**AC3**: [Specific, testable criterion]

## Design
**Figma**: [Link to Figma file]
**Screenshots**: [Reference to Figma/ folder exports]

## Technical Considerations
- API dependencies
- Performance requirements
- Security/privacy concerns
- Edge cases and error handling

## Milestones
**M0**: [Internal prototype/validation]
**M1**: [Limited beta]
**M2**: [Expanded rollout]
**M3**: [General availability]

## Open Questions
- [ ] Question 1
- [ ] Question 2

## Appendix
- Related docs
- Research findings
- Competitive analysis
```

### Feature Spec Template

```markdown
# [Feature Name] Spec

## Summary
One-paragraph overview of the feature.

## Functional Requirements

### FR1: [Requirement Name]
**Description**: [Detailed description]
**User Flow**:
1. Step 1
2. Step 2
3. Step 3

**UI Components**:
- Component 1: [Description]
- Component 2: [Description]

**Validation Rules**:
- Rule 1
- Rule 2

### FR2: [Next Requirement]
...

## Edge Cases
| Scenario | Expected Behavior |
|----------|------------------|
| User has no internet | Show offline message, queue action |
| Barcode scan fails | Offer manual SKU entry + photo fallback |
| Merchant is closed | Show merchant hours, reschedule option |

## Error States
| Error | User-Facing Message | Recovery Action |
|-------|-------------------|-----------------|
| Network timeout | "Connection lost. Please try again." | Retry button |
| Invalid barcode | "We couldn't read that barcode. Please try manual entry." | Manual SKU input |

## Success States
| Action | Confirmation | Next Step |
|--------|-------------|-----------|
| Return submitted | "Return request submitted! We'll notify you when a dasher is assigned." | Track return status |

## Dependencies
- Backend API: `/api/v1/returns/submit`
- Design system: Prism Button, Card, Input components
- Third-party: Barcode scanning library

## Testing Plan
- [ ] Unit tests for validation logic
- [ ] Integration tests for API calls
- [ ] E2E tests for critical flows
- [ ] Accessibility audit (VoiceOver, Dynamic Type)
- [ ] Localization testing

## Rollout Plan
- Week 1: Internal dogfooding
- Week 2: 5% rollout to beta users
- Week 3: 25% rollout
- Week 4: 100% rollout
```

### User Story Template

```markdown
# User Story: [Short Title]

**JIRA**: [RTRNS-XXX or DXR-XXX]
**Epic**: [Parent Epic]
**Points**: [Story points]
**Priority**: P0 | P1 | P2

## Story
As a [user type],
I want to [action],
So that [benefit].

## Acceptance Criteria
- [ ] AC1: [Testable criterion]
- [ ] AC2: [Testable criterion]
- [ ] AC3: [Testable criterion]

## Design
[Link to Figma frame or exported SVG in Figma/]

## Technical Notes
- Implementation approach
- API endpoints needed
- Data model changes

## QA Notes
- Test scenarios
- Edge cases to verify
- Devices/OS versions to test

## Definition of Done
- [ ] Code reviewed and merged
- [ ] Unit tests written and passing
- [ ] Manual QA completed
- [ ] Accessibility verified
- [ ] Design approved
- [ ] Documentation updated
```

## Writing Guidelines

### Product Documents Best Practices

1. **Start with the Why**: Always begin with the problem statement and user need
2. **Be Specific**: Use concrete examples, numbers, and scenarios
3. **Think in Milestones**: Break large features into phased releases (M0, M1, M2, M3)
4. **Include Visuals**: Reference Figma designs or include exported SVGs from `Figma/`
5. **Define Success**: Clear metrics that can be measured post-launch
6. **Address Edge Cases**: Don't just describe the happy path
7. **Consider All Users**: Cx (consumer), Dx (dasher), Merchant, Support perspectives
8. **Link JIRA**: Every doc should reference relevant JIRA epics/tickets

### Voice and Tone

- **Clear and Direct**: Avoid jargon, be concise
- **User-Focused**: Frame requirements from user perspective
- **Action-Oriented**: Use active voice ("User taps submit" not "Submit button is tapped")
- **Objective**: State facts and requirements, not opinions

### Common Abbreviations

- **Cx**: Consumer (end user who orders)
- **Dx**: Dasher (delivery partner)
- **PRD**: Product Requirements Document
- **AC**: Acceptance Criteria
- **FR**: Functional Requirement
- **NFR**: Non-Functional Requirement
- **M0/M1/M2/M3**: Milestone phases
- **OKR**: Objectives and Key Results
- **UXR**: User Experience Research

## JIRA Workflows

### Creating Product Tickets

Use the quick JIRA creation script for product work:

```bash
# Consumer app ticket (RTRNS project)
./create-jira-quick.sh "Update return submission flow" "Add photo upload requirement before submission" "Story" "High" "RTRNS"

# Dasher app ticket (DXR project)
./create-jira-quick.sh "Implement barcode scanning" "Add camera-based barcode verification" "Story" "High" "DXR"

# Bug ticket
./create-jira-quick.sh "Fix photo upload crash" "App crashes when selecting photos on iOS 17" "Bug" "Highest" "RTRNS"

# Epic for large initiatives
./create-jira-quick.sh "Photo Verification System" "End-to-end photo capture and verification" "Epic" "High" "RTRNS"
```

### Ticket Types

- **Epic**: Large initiative spanning multiple sprints (e.g., "Barcode Verification System")
- **Story**: User-facing feature or enhancement (e.g., "Add photo upload to returns flow")
- **Task**: Technical or non-user-facing work (e.g., "Set up analytics events")
- **Bug**: Defect or issue (e.g., "Camera permission not requested")

### Priority Levels

- **Highest (P0)**: Critical blocker, must fix immediately
- **High (P1)**: Important for current milestone, prioritize highly
- **Medium (P2)**: Should have, target current or next sprint
- **Low (P3)**: Nice to have, backlog
- **Lowest (P4)**: Future consideration

## Figma Integration

### Design Export Workflow

1. **Figma File**: [Returns-2026](https://www.figma.com/design/Kcxwi8qru4lrnMr0R8FCeh/Returns-2026?node-id=1384-146281)
2. **Export Process**:
   - Select frames in Figma
   - Export as SVG
   - Save to `Figma/` folder
   - Reference in PRDs/specs

3. **Automated Export** (requires FIGMA_ACCESS_TOKEN):
   ```bash
   cd Figma
   ./export-svg.sh
   ```

### Design Handoff Checklist

When creating product specs that require design:
- [ ] Figma frames created for all key screens
- [ ] Prism design system components used
- [ ] Mobile (iOS) and responsive layouts defined
- [ ] Error states and empty states designed
- [ ] Loading states and transitions specified
- [ ] Accessibility annotations included
- [ ] SVGs exported to `Figma/` folder
- [ ] Figma links added to PRD/spec

## Product Metrics & Analytics

### Key Metrics to Track

**Consumer Experience:**
- Return request submission rate
- Time to complete return submission
- Photo upload success rate
- Return cancellation rate
- Customer satisfaction (CSAT) score

**Dasher Experience:**
- Return job acceptance rate
- Time to pickup
- Barcode scan success rate
- Handover completion rate
- Dasher earnings per return

**Operational Metrics:**
- Returns volume (daily/weekly/monthly)
- Merchant acceptance rate
- Return-to-consumer rate
- Support ticket volume
- Fraud/abuse rate

### Dashboard Location

Analytics dashboards and data visualizations are stored in `Dashboard/` folder.

## Milestone Planning

### Milestone Framework

Returns features are shipped in phases:

- **M0 (Internal Prototype)**: Internal team testing, validate core assumptions
- **M1 (Limited Beta)**: Small group of external users, gather feedback
- **M2 (Expanded Rollout)**: Larger user base, monitor metrics closely
- **M3 (General Availability)**: Full rollout to all users, optimize and scale

### Milestone Definition Template

```markdown
# [Feature Name] - Milestone [X]

## Goals
What are we trying to achieve in this milestone?

## Scope
**In Scope:**
- Feature 1
- Feature 2

**Out of Scope:**
- Feature 3 (deferred to M[X+1])

## Success Criteria
How will we know this milestone succeeded?
- Metric 1: [Target]
- Metric 2: [Target]

## User Segments
Who will have access in this milestone?
- Internal employees (100%)
- Beta users in [region] (5%)

## Timeline
- Development: [Dates]
- QA: [Dates]
- Launch: [Date]

## Risks & Mitigations
| Risk | Mitigation |
|------|-----------|
| API latency issues | Load testing, caching strategy |
| Low user adoption | In-app education, email campaign |

## Rollback Plan
What do we do if things go wrong?
- Feature flag to disable returns flow
- Revert to previous version
- Support team escalation process
```

## Cross-Functional Collaboration

### Stakeholder Review Process

1. **Draft Phase**: Create initial document, outline key points
2. **Internal Review**: Share with PM team for feedback
3. **Design Review**: Collaborate with design team, align on UX
4. **Engineering Review**: Technical feasibility, effort estimation
5. **Stakeholder Approval**: Present to leadership, get sign-off
6. **Implementation Kickoff**: Share with full team, create JIRA tickets

### Communication Channels

When referencing in product docs:
- **Figma**: Design source of truth
- **JIRA**: Work tracking and prioritization
- **Product Documents/**: Written specifications
- **Technical Documents/**: Implementation details

## Product Development Workflow

### Typical Flow for New Feature

1. **Discovery**
   - User research (store in `UXR/`)
   - Competitive analysis
   - Stakeholder interviews

2. **Definition**
   - Write PRD (store in `Product Documents/`)
   - Create user stories
   - Design mockups in Figma
   - Export designs to `Figma/`

3. **Planning**
   - Break into milestones
   - Create JIRA epic and stories
   - Engineering estimation
   - Timeline alignment

4. **Development**
   - Track progress in JIRA
   - Regular design reviews
   - User testing iterations

5. **Launch**
   - Phased rollout (M0 → M1 → M2 → M3)
   - Monitor metrics
   - Gather feedback

6. **Iteration**
   - Analyze data (`Dashboard/`)
   - Post-mortem (`Initiative Reviews/`)
   - Plan next iteration

## Common Product Scenarios

### Scenario: New Feature Request

1. Document the request in a lightweight spec
2. Validate with user research (if needed)
3. Create PRD following template above
4. Get stakeholder alignment
5. Create JIRA epic: `./create-jira-quick.sh "Feature Name" "Description" "Epic" "Priority" "RTRNS"`
6. Break into user stories and tasks
7. Add to milestone plan

### Scenario: Bug or Issue

1. Document the issue clearly (steps to reproduce, impact)
2. Assess severity and priority
3. Create JIRA bug: `./create-jira-quick.sh "Bug Title" "Description" "Bug" "Highest" "RTRNS"`
4. If widespread, document in incident review (`Initiative Reviews/`)
5. Track resolution and communicate to stakeholders

### Scenario: User Research Insight

1. Document findings in `UXR/`
2. Extract actionable insights
3. Map insights to potential features/improvements
4. Prioritize against roadmap
5. Create PRDs for high-priority items
6. Reference UXR docs in PRDs for context

### Scenario: Milestone Planning

1. Review current milestone status
2. Identify what's in scope for next milestone
3. Create milestone document using template above
4. Estimate effort with engineering
5. Create JIRA tickets for all work
6. Communicate timeline to stakeholders

## Best Practices Summary

### Do's
- ✅ Always start with user needs and problems
- ✅ Include concrete examples and scenarios
- ✅ Reference Figma designs and export to `Figma/`
- ✅ Define clear, measurable success metrics
- ✅ Think in milestones for phased delivery
- ✅ Create JIRA tickets for all work
- ✅ Consider all user types (Cx, Dx, Merchant)
- ✅ Document edge cases and error states
- ✅ Link related documents and references

### Don'ts
- ❌ Don't write requirements without understanding the problem
- ❌ Don't skip edge cases or error handling
- ❌ Don't create specs without designs
- ❌ Don't forget to define success metrics
- ❌ Don't plan without engineering input
- ❌ Don't launch without a rollback plan
- ❌ Don't forget accessibility and localization
- ❌ Don't work in isolation—collaborate early and often

## Questions to Ask When Creating Product Artifacts

### For PRDs:
- What problem are we solving, and for whom?
- How will we measure success?
- What are we explicitly NOT doing?
- What are the dependencies and risks?
- How does this fit into our roadmap?

### For Feature Specs:
- What are all the user flows and states?
- What happens when things go wrong?
- What are the validation rules?
- How does this work on different devices/platforms?
- What are the accessibility requirements?

### For User Stories:
- Is this independently valuable to users?
- Is this testable and completable in one sprint?
- Are acceptance criteria clear and specific?
- Have we considered edge cases?
- Is the scope appropriate (not too large)?

### For Milestone Plans:
- What are we learning in this phase?
- Who is the target user segment?
- What are the rollback criteria?
- How will we measure success?
- What could go wrong, and how do we mitigate?

## Additional Resources

- **Technical Guidance**: See [CLAUDE.md](CLAUDE.md) for development commands and architecture
- **Prism Design System**: prism.doordash.com (requires VPN)
- **Figma File**: [Returns-2026](https://www.figma.com/design/Kcxwi8qru4lrnMr0R8FCeh/Returns-2026?node-id=1384-146281)

---

**Remember**: Great product work starts with deep user understanding, clear requirements, and cross-functional collaboration. Use this guide to create consistent, high-quality product artifacts that drive the Returns initiative forward.
