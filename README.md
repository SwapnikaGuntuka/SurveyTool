# Survey Tool

A simple Rails application that allows users to create yes/no surveys, submit responses, and view aggregated results.

## Overview

The Survey Tool allows users to:

- Create any number of surveys
- Answer surveys with a Yes or No response
- Submit multiple responses per survey
- View aggregated Yes/No percentages for each survey
- Track when each response was created

## Requirements

To run this application locally, you will need:

- **Ruby 3.4.0**
- **Rails 8.1.0**
- **SQLite3**

All dependencies are declared in the `Gemfile`.

---

## Local Setup Instructions

### Install ruby 3.4.0 (below instructions are for rbenv)

```bash
brew install rbenv ruby-build
rbenv init

rbenv install 3.4.0
rbenv local 3.4.0
```

### 1. Install dependencies

```bash
bundle install
```

### 2. SetUp DataBase

```bash
bin/rails db:create
bin/rails db:migrate
```

### 3. Run App

```bash
bin/rails s
```

### 4. Run Test Suite

```bash
bundle exec rspec
```

---

# Application Behavior

## Home Page

- Lists all surveys
- Displays the percentage of Yes and No responses for each survey
- Provides a link to create a new survey
- Displays last responded date time for a given survey

## Survey Creation

- Users can create a survey consisting of a single question
- User can go back if they decide not to create one

## Survey Responses

- Surveys can be answered multiple times
- Responses are limited to Yes or No
- Each response is persisted with a timestamp

---

# Design Notes & Tradeoffs

## Key design decisions:

- Server-rendered Rails views to keep the UI minimal
- Aggregated survey results computed via SQL to avoid N+1 query issues
- Thin controllers with clearly scoped responsibilities
- Explicit validations to ensure data correctness

## Tradeoffs made:

- Authentication was omitted, as it was not required for this exercise.
- The UI is intentionally server-rendered to keep the focus on core Rails functionality.
- Error handling and validation are implemented at a basic level to ensure correctness of data.
- The application is optimized for clarity and maintainability rather than scale.

## Possible Improvements (with more time)

- Adding pagination to the survey index
- Extract SurveyResponseCreation into a service or form object for maintainability.
- Displaying response breakdowns on the survey detail page
- Enhancing UI styling (maybe stimulus & tailwind)
- Adding authentication and authorization if multiple users were introduced
- Dockerize the app for ease of development across teams/members.
- Increase Test Coverage for helpers and requests.
