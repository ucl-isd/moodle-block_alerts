@block @block_alerts
Feature: Show alerts
  In order to alert users
  As a user
  I need to be able to see that the alerts block shows the intended alert.

  Background:
    Given the following "blocks" exist:
      | blockname   | contextlevel | reference  | pagetypepattern | defaultregion |
      | alerts      | System       | 1          | site-index      | side-pre      |
    And the following config values are set as admin:
      | config                  | value                           | plugin        |
      | enablemyhome            | 1                               |               |
      | forcelogin              | 0                               |               |
      | title                   | Alert Title One                 | block_alerts  |
      | description             | Alert Description One           | block_alerts  |
      | link                    | https://nasa.gov                | block_alerts  |
      | linktext                | Alert Link One                  | block_alerts  |

  Scenario: See the alert and its link on the site homepage without logging in
    When I am on site homepage
    Then I should see "Alert Title One"
    And I should see "Alert Description One"
    And the "href" attribute of "Alert Link One" "link" should contain "https://nasa.gov"
