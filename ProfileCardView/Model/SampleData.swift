//
//  SampleData.swift
//  ProfileCardView
//
//  Created by Pankaj Rana on 16/07/26.
//
import SwiftUI

//let sampleProfiles: [Profile] = [
//    Profile(
//        name: "Oliver\nBennet",
//        handle: "@oliver_bennet",
//        bio: "Designer focused on creating impactful, user-centered digital experiences and branding.",
//        followers: "521", following: "345", creations: "566",
//        tags: ["@bookreader", "@foodiee", "@traveler", "@hiker", "@designer"],
//        imageName: "bg1",
//        testimonialText: "Thanks for the great recipe recommendation for this greek salad. Had so much fun making it with my family. Greetings from USA!",
//        testimonialAuthor: "Elena Juni", testimonialHandle: "@elena.juni"
//    ),
//    Profile(
//        name: "Maya\nSuarez",
//        handle: "@maya_suarez",
//        bio: "Photographer chasing golden hour across three continents. Film over digital, always.",
//        followers: "1.2k", following: "289", creations: "410",
//        tags: ["@photog", "@filmshooter", "@nomad", "@coffee"],
//        imageName: "bg2",
//        testimonialText: "Your composition tips completely changed how I shoot street photography. Forever grateful!",
//        testimonialAuthor: "Daniel Kim", testimonialHandle: "@dan.k"
//    ),
//    Profile(
//        name: "Theo\nRicci",
//        handle: "@theo_ricci",
//        bio: "Product engineer building playful interfaces. Currently obsessed with motion design.",
//        followers: "884", following: "512", creations: "203",
//        tags: ["@swiftui", "@indiehacker", "@motion", "@cats"],
//        imageName: "bg3",
//        testimonialText: "The onboarding flow you shipped bumped our activation rate by 30%. Incredible work.",
//        testimonialAuthor: "Priya Nair", testimonialHandle: "@priya.n"
//    ),
//    Profile(
//        name: "Amara\nOkafor",
//        handle: "@amara_okafor",
//        bio: "Chef & recipe developer. Turning grandma's notebook into a modern cookbook, one post at a time.",
//        followers: "3.4k", following: "198", creations: "742",
//        tags: ["@chef", "@homecooking", "@spices", "@familyrecipes"],
//        imageName: "bg4",
//        testimonialText: "Made your jollof rice for a dinner party and everyone asked for the recipe. Legendary.",
//        testimonialAuthor: "Sam Osei", testimonialHandle: "@samosei"
//    ),
//    Profile(
//        name: "Lucas\nHartman",
//        handle: "@lucas_hartman",
//        bio: "Trail runner & gear reviewer. If it has a summit, I've probably tried to run up it.",
//        followers: "2.1k", following: "402", creations: "318",
//        tags: ["@trailrunning", "@gearhead", "@mountains", "@coffee"],
//        imageName: "bg5",
//        testimonialText: "Followed your packing list for the Alps and didn't forget a single thing. Lifesaver.",
//        testimonialAuthor: "Nora Fischer", testimonialHandle: "@norafischer"
//    )
//]


let sampleProfiles: [Profile] = [
    Profile(
        name: "Oliver\nBennet",
        handle: "@oliver_bennet",
        bio: "Designer focused on creating impactful, user-centered digital experiences and branding.",
        followers: "521",
        following: "345",
        creations: "566",
        tags: ["@bookreader", "@foodiee", "@traveler", "@hiker", "@designer"],
        imageName: "bg1",
        testimonialText: "Thanks for the great recipe recommendation for this Greek salad. Had so much fun making it with my family. Greetings from USA!",
        testimonialAuthor: "Elena Juni",
        testimonialHandle: "@elena.juni"
    ),

    Profile(
        name: "Maya\nSuarez",
        handle: "@maya_suarez",
        bio: "Photographer chasing golden hour across three continents. Film over digital, always.",
        followers: "1.2k",
        following: "289",
        creations: "410",
        tags: ["@photog", "@filmshooter", "@nomad", "@coffee"],
        imageName: "bg2",
        testimonialText: "Your composition tips completely changed how I shoot street photography. Forever grateful!",
        testimonialAuthor: "Daniel Kim",
        testimonialHandle: "@dan.k"
    ),

    Profile(
        name: "Theo\nRicci",
        handle: "@theo_ricci",
        bio: "Product engineer building playful interfaces. Currently obsessed with motion design.",
        followers: "884",
        following: "512",
        creations: "203",
        tags: ["@swiftui", "@indiehacker", "@motion", "@cats"],
        imageName: "bg3",
        testimonialText: "The onboarding flow you shipped bumped our activation rate by 30%. Incredible work.",
        testimonialAuthor: "Priya Nair",
        testimonialHandle: "@priya.n"
    ),

    Profile(
        name: "Isla\nMorgan",
        handle: "@isla_morgan",
        bio: "Creative director and visual storyteller finding beauty in everyday moments, bold colors, and thoughtful design.",
        followers: "2.8k",
        following: "314",
        creations: "638",
        tags: ["@creative", "@visualstoryteller", "@designlover", "@artdaily"],
        imageName: "bg4",
        testimonialText: "Your creative direction completely transformed our campaign. The final result was beyond anything we imagined.",
        testimonialAuthor: "Sophie Laurent",
        testimonialHandle: "@sophie.laurent"
    ),

    Profile(
        name: "Lucas\nHartman",
        handle: "@lucas_hartman",
        bio: "Trail runner and gear reviewer. If it has a summit, I've probably tried to run up it.",
        followers: "2.1k",
        following: "402",
        creations: "318",
        tags: ["@trailrunning", "@gearhead", "@mountains", "@coffee"],
        imageName: "bg5",
        testimonialText: "Followed your packing list for the Alps and didn't forget a single thing. Lifesaver.",
        testimonialAuthor: "Nora Fischer",
        testimonialHandle: "@norafischer"
    ),

    Profile(
        name: "Sofia\nMarin",
        handle: "@sofia_marin",
        bio: "Architect, visual storyteller, and lover of quiet spaces, bold ideas, and beautiful details.",
        followers: "1.8k",
        following: "376",
        creations: "629",
        tags: ["@architecture", "@design", "@minimalism", "@art"],
        imageName: "bg6",
        testimonialText: "Your perspective on space and light completely changed the way I approach my own work.",
        testimonialAuthor: "Marco Bellini",
        testimonialHandle: "@marco.b"
    ),

    Profile(
        name: "Ethan\nCole",
        handle: "@ethan_cole",
        bio: "Music producer crafting atmospheric sounds and chasing the perfect balance between analog and digital.",
        followers: "947",
        following: "221",
        creations: "385",
        tags: ["@music", "@producer", "@vinyl", "@synths"],
        imageName: "bg7",
        testimonialText: "That production breakdown was exactly what I needed. My tracks sound completely different now.",
        testimonialAuthor: "Lena Brooks",
        testimonialHandle: "@lena.brooks"
    ),

    Profile(
        name: "Nadia\nPetrov",
        handle: "@nadia_petrov",
        bio: "Travel writer documenting hidden places, local stories, and the people who make every journey memorable.",
        followers: "4.6k",
        following: "612",
        creations: "891",
        tags: ["@travel", "@storytelling", "@culture", "@explore"],
        imageName: "bg8",
        testimonialText: "Your guide led us to the most incredible hidden village. One of the best travel experiences of my life.",
        testimonialAuthor: "Jon Bell",
        testimonialHandle: "@jon.bell"
    ),

    Profile(
        name: "Kai\nMorgan",
        handle: "@kai_morgan",
        bio: "Creative developer blending code, art, and interaction to build experiences that feel a little magical.",
        followers: "1.5k",
        following: "438",
        creations: "527",
        tags: ["@creativecode", "@webdesign", "@technology", "@future"],
        imageName: "bg9",
        testimonialText: "Your creative coding tutorials inspired me to finally build the project I've been dreaming about.",
        testimonialAuthor: "Aisha Rahman",
        testimonialHandle: "@aisha.r"
    )
]
