Feature: Events Base - Authoring an event
      As a Content editor
      I want to create an event with all of its fields
      So that the event page presents the schedule, place and details to visitors.

  # Creates an event through the real add form - filling the Title, the smart
  # date When, the Location, the Description and the Type (the fields this recipe
  # adds) - then asserts the event's full page renders the title, the formatted
  # date and the location. Self-contained: it deletes the event it created.
  #
  # The core Body field is intentionally not authored here: its CKEditor 5 editor
  # loads the Varbase Plugin Pack / Premium Features plugins from
  # cdn.ckeditor.com, which a network-isolated CI runner cannot reach, so the
  # rich-text editor cannot initialise. Body is a core field, not one this recipe
  # provides, so leaving it out keeps the scenario scoped to Events Base fields.
  @check @local @development @staging @production
  Scenario: A Content editor creates an event and its page shows the details
    Given I am a logged in user with the "Content editor" user
     When I go to "/node/add/event"
      And wait
      And I fill in "Title" with "Varbase Example Authoring Event 73501"
      And I set the event "When" date to "2036-03-18" and time "10:00:00"
      And I fill in "Location" with "Authoring Hall, 5 Editor Road"
      And I fill in "Description" with "Short summary for the authoring test event 73501."
      And I fill in "Type" with "Workshop"
      And I save the event
     Then I should see "Varbase Example Authoring Event 73501"
      And I should see "Mar 18, 2036"
      And I should see "Authoring Hall, 5 Editor Road"
     When I delete the event I am viewing
     Then I should see "has been deleted"

  # Events follow the editorial workflow, like the other content types.
  @check @local @development @staging @production
  Scenario: A new event can stay a draft
    Given I am a logged in user with the "Content editor" user
     When I go to "/node/add/event"
      And wait
      And I fill in "Title" with "Varbase Example Draft Event 73506"
      And I set the event "When" date to "2036-07-10" and time "09:00:00"
      And I fill in "Location" with "Draft Hall, 6 Editor Road"
      And I select "Draft" from "Save as"
      And I save the event
     Then I should see "Varbase Example Draft Event 73506"
     When I go to "/events?search=73506"
      And wait
     Then I should not see "Varbase Example Draft Event 73506"
     When I go back
      And wait
      And I delete the event I am viewing
     Then I should see "has been deleted"
