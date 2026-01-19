# Flutter UI Design Documentation

## Overview

Material 3 UI design system for the sports analytics app with responsive layouts, reusable components, and accessibility support.

## Design System

### Theme

- **Material 3** - Using latest Material Design 3 specifications
- **Light & Dark Themes** - Full support for both themes
- **Color Scheme** - Custom color scheme with sports-specific colors
- **Typography** - Material 3 typography scale
- **Spacing** - Consistent spacing system

### Colors

#### Status Colors
- **Live**: Red (`#E53935`)
- **Scheduled**: Blue (`#2196F3`)
- **Finished**: Gray (`#757575`)

#### Result Colors
- **Win**: Green (`#4CAF50`)
- **Draw**: Orange (`#FF9800`)
- **Loss**: Red (`#F44336`)

#### Confidence Colors
- **High**: Green (`#4CAF50`) - ≥70%
- **Medium**: Orange (`#FF9800`) - 40-69%
- **Low**: Red (`#F44336`) - <40%

#### Probability Colors
- **Home Win**: Blue (`#2196F3`)
- **Draw**: Orange (`#FF9800`)
- **Away Win**: Purple (`#9C27B0`)

## Responsive Design

### Breakpoints
- **Mobile**: < 600px
- **Tablet**: 600px - 1200px
- **Desktop**: ≥ 1200px

### Layout Strategy
- **Mobile**: Single column, list view
- **Tablet**: 2 columns grid
- **Desktop**: 3 columns grid

## Components

### MatchCard

Enhanced match card with:
- Team names and scores
- Live indicator
- Status chips
- Match details
- Time and venue information

**Widget Tree:**
```
MatchCard
  - Card
    - InkWell
      - Column
        - Row (header with status)
        - Row (teams and score)
        - MatchDetails (if showDetails)
        - Row (time and venue)
```

### ProbabilityChart

Bar chart showing match probabilities:
- Home win probability
- Draw probability
- Away win probability
- Percentage labels
- Color-coded bars

**Widget Tree:**
```
ProbabilityChart
  - Container
    - Column
      - Text (title)
      - Row
        - _ProbabilityBar (home)
        - _ProbabilityBar (draw)
        - _ProbabilityBar (away)
      - _ProbabilityLegend
```

### CircularProbabilityChart

Circular chart showing probability distribution:
- Segmented circle
- Confidence percentage in center
- Color-coded segments

### ConfidenceIndicator

Confidence level indicator:
- Progress bar
- Percentage display
- Confidence level text (High/Medium/Low)
- Color-coded based on confidence

**Widget Tree:**
```
ConfidenceIndicator
  - Column
    - Row (label and percentage)
    - _ConfidenceBar
    - Text (level)
```

### AccessibilityWrapper

Semantic wrapper for accessibility:
- Screen reader labels
- Hints
- Button/header semantics
- Tap handlers

## Screens

### Live Matches Screen

**Widget Tree:**
```
Scaffold
  - AppBar
  - Body
    - RefreshIndicator
      - ListView/GridView (responsive)
        - MatchCard (for each match)
```

**Features:**
- Pull-to-refresh
- Responsive layout (list/grid)
- Empty state
- Accessible cards

### Match Details Screen

**Widget Tree:**
```
Scaffold
  - AppBar
  - Body (SingleChildScrollView)
    - Column
      - MatchCard
      - _ProbabilitySection
        - ProbabilityChart
        - ConfidenceIndicator
        - _ProbabilityBreakdown
      - _StatisticsSection
      - _AdditionalInfoSection
```

**Features:**
- Full match information
- Probability predictions
- Statistics display
- Additional information

### Analytics Screen

**Widget Tree:**
```
Scaffold
  - AppBar
  - Body (SingleChildScrollView)
    - Column
      - ProbabilityChart (bar)
      - Row
        - CircularProbabilityChart
        - ConfidenceIndicator
      - _DetailedAnalyticsSection
```

**Features:**
- Multiple chart types
- Confidence indicators
- Detailed analytics
- Responsive layout

## Accessibility

### Features
- **Semantic Labels** - All interactive elements have labels
- **Screen Reader Support** - Full support for screen readers
- **Hints** - Contextual hints for actions
- **Button Semantics** - Proper button semantics
- **Header Semantics** - Section headers properly marked

### Implementation
- `AccessibilityWrapper` - Wraps widgets with semantics
- `AccessibleCard` - Accessible card wrapper
- `AccessibleText` - Accessible text widget

## Usage Examples

### Using MatchCard

```dart
MatchCard(
  match: match,
  onTap: () => navigateToDetails(match),
  showDetails: true,
)
```

### Using ProbabilityChart

```dart
ProbabilityChart(
  probability: probabilityResult,
  height: 200,
  showLabels: true,
)
```

### Using ConfidenceIndicator

```dart
ConfidenceIndicator(
  confidence: 0.85,
  label: 'Prediction Confidence',
  size: ConfidenceSize.large,
)
```

### Responsive Layout

```dart
final responsive = context.responsive;

if (responsive.isMobile) {
  // Mobile layout
} else if (responsive.isTablet) {
  // Tablet layout
} else {
  // Desktop layout
}
```

## Best Practices

1. **Use Material 3 Components** - Always use Material 3 components
2. **Responsive Design** - Always consider different screen sizes
3. **Accessibility** - Always add semantic labels
4. **Theme Colors** - Use theme colors, not hardcoded colors
5. **Consistent Spacing** - Use consistent padding/margins
6. **Loading States** - Always show loading states
7. **Error States** - Always handle error states
8. **Empty States** - Always show empty states

## File Structure

```
lib/presentation/
├── core/
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── app_colors.dart
│   └── responsive/
│       └── responsive.dart
├── widgets/
│   ├── match_card.dart
│   ├── probability_chart.dart
│   ├── confidence_indicator.dart
│   └── accessibility_wrapper.dart
└── screens/
    ├── live_matches_screen.dart
    ├── match_details_screen.dart
    └── analytics_screen.dart
```

