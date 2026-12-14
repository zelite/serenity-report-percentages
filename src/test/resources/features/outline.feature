Feature: Outline repro

  Scenario Outline: Validation of <name>
    When the value <name> is checked

    Examples:
      | name  |
      | a     |
      | fails |
      | b     |

    @Optional
    Examples:
      | name |
      | c    |
      | d    |

  Scenario: Plain scenario
    When the value plain is checked
