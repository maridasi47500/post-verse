require "application_system_test_case"

class VersesTest < ApplicationSystemTestCase
  setup do
    @verse = verses(:one)
  end

  test "visiting the index" do
    visit verses_url
    assert_selector "h1", text: "Verses"
  end

  test "should create verse" do
    visit verses_url
    click_on "New verse"

    fill_in "Description", with: @verse.description
    fill_in "Title", with: @verse.title
    click_on "Create Verse"

    assert_text "Verse was successfully created"
    click_on "Back"
  end

  test "should update Verse" do
    visit verse_url(@verse)
    click_on "Edit this verse", match: :first

    fill_in "Description", with: @verse.description
    fill_in "Title", with: @verse.title
    click_on "Update Verse"

    assert_text "Verse was successfully updated"
    click_on "Back"
  end

  test "should destroy Verse" do
    visit verse_url(@verse)
    click_on "Destroy this verse", match: :first

    assert_text "Verse was successfully destroyed"
  end
end
