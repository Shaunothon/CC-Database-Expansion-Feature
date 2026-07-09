# Credit Card Rewards Database Expansion Feature

Created by: Shaun Sheffey

** Credit Card Rewards Database Expansion Feature **

## Introduction

If an iOS application existed that selected the best credit card for rewards optimization purposes and the internal database
of credit cards was limited to the most popular or recognizable cards, wouldn't the bottleneck of the application's efficacy
be reduced to the amount of credit cards not readily available to its consumer base? Furthermore, would the lack of available
cards reduce user retention in the upcoming fiscal year?

## Feature Proposal

The solution to such a problem is the Credit Card Rewards Database Expansion Feature. It allows for the user whose search query
returns null to retrieve those outlier cards which aren't currently located within the application's credit card database. Once
the card is retrieved, it can then be passed off to Apple Wallet for Tokenized card payments.

## Application Features

- [x] Table View for wallet of user's current credit cards with card addition and deletion functionalities
- [x] Dynamically mounted edge case submission view which populates only when card name returns null from internal database query
- [x] Rewards Credit Card API (RapidAPI) integration for credit card name, rewards metadata, and image URL retrieval
- [x] Concurrently retrieves Rewards metadata and image URL payloads utilizing (async/await)
- [x] Robust input validation to mitigate expending system resources
- [x] Rewards payload retrieves and displays multipliers, base earn rate, annual fee, and "Limited Time Sign-Up Bonus" offers
- [x] Transitions to PassKit flow for Apple Wallet provisioning simulation.

## Video Walkthrough

<p align="left">
  <img src="assets/demo.gif" width="200" title="Rewards Database Expansion Feature">
</p>

## License

Copyright [2026] [Shaun Sheffey]

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
