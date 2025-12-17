import Foundation

struct EnhancedMissionTemplate {
    let hobby: String
    let coreTemplates: [String]
    let gentleTemplates: [String]
    let challengeTemplates: [String]
    let baseDuration: Int
}

struct EnhancedMissionTemplates {
    static let all: [String: EnhancedMissionTemplate] = [
        "Drawing": EnhancedMissionTemplate(
            hobby: "Drawing",
            coreTemplates: [
                "Sketch one object you can see right now",
                "Draw a simple shape and shade it",
                "Draw one line that feels good to you",
                "Sketch your hand or foot",
                "Draw a pattern you notice around you"
            ],
            gentleTemplates: [
                "Doodle whatever comes to mind for 2 minutes",
                "Draw 5 circles of different sizes",
                "Trace your hand on paper",
                "Draw with your non-dominant hand",
                "Scribble freely without thinking"
            ],
            challengeTemplates: [
                "Draw an object without looking at the paper",
                "Sketch something from memory in detail",
                "Draw using only curved lines, no straight ones",
                "Create a small composition with 3 objects",
                "Draw negative space instead of the object"
            ],
            baseDuration: 3
        ),

        "Writing": EnhancedMissionTemplate(
            hobby: "Writing",
            coreTemplates: [
                "Write one sentence you like",
                "Describe what you see in 3 sentences",
                "Write about one thing that made you smile",
                "Complete this: 'Today I noticed...'",
                "Describe a color you see"
            ],
            gentleTemplates: [
                "Write just 3 words about how you feel",
                "List 5 things you can see right now",
                "Write one word that describes today",
                "Complete: 'I am...'",
                "Write your name in a fun way"
            ],
            challengeTemplates: [
                "Write a tiny story in exactly 50 words",
                "Describe an emotion without naming it",
                "Write a dialogue between two objects",
                "Create a metaphor for your day",
                "Write using only questions"
            ],
            baseDuration: 3
        ),

        "Reading": EnhancedMissionTemplate(
            hobby: "Reading",
            coreTemplates: [
                "Read two paragraphs of anything",
                "Read one page slowly",
                "Find one sentence you love and reread it",
                "Read the first page of a new book",
                "Skim an article and find one interesting fact"
            ],
            gentleTemplates: [
                "Read one paragraph of something light",
                "Look at pictures in a book or magazine",
                "Read headlines and pick one to explore",
                "Reread a favorite quote",
                "Read a poem out loud"
            ],
            challengeTemplates: [
                "Read 3 pages and summarize them in your head",
                "Read something challenging for 5 minutes",
                "Read out loud with expression",
                "Compare two different articles on same topic",
                "Read and analyze the author's style"
            ],
            baseDuration: 3
        ),

        "Photography": EnhancedMissionTemplate(
            hobby: "Photography",
            coreTemplates: [
                "Take a photo of a color you notice",
                "Photograph something tiny",
                "Capture light and shadow",
                "Take a picture from an unusual angle",
                "Find beauty in something ordinary"
            ],
            gentleTemplates: [
                "Take one photo of anything you like",
                "Photograph your favorite object",
                "Capture a smile (yours or someone's)",
                "Take a selfie with nature",
                "Photo of something that makes you happy"
            ],
            challengeTemplates: [
                "Take 5 photos of one object from different angles",
                "Photograph only reflections",
                "Create a mini photo story (3 photos)",
                "Capture motion or movement",
                "Use only natural light, no editing"
            ],
            baseDuration: 3
        ),

        "Music": EnhancedMissionTemplate(
            hobby: "Music",
            coreTemplates: [
                "Hum or sing for 1 minute",
                "Listen to one favorite song mindfully",
                "Play three notes on any instrument",
                "Create a simple rhythm by tapping",
                "Explore a new song"
            ],
            gentleTemplates: [
                "Listen to 30 seconds of calming music",
                "Hum any melody that comes to mind",
                "Tap along to a song you like",
                "Play one note and listen to it fade",
                "Sing in the shower or hum while walking"
            ],
            challengeTemplates: [
                "Learn one phrase of a new song",
                "Create a short melody (4-8 notes)",
                "Play/sing along with a recording",
                "Experiment with a new sound or rhythm",
                "Memorize and repeat a musical phrase"
            ],
            baseDuration: 3
        ),

        "Yoga": EnhancedMissionTemplate(
            hobby: "Yoga",
            coreTemplates: [
                "Do one sun salutation",
                "Hold child's pose for 2 minutes",
                "Stretch your arms above your head 5 times",
                "Try one standing pose",
                "Do cat-cow stretches for 2 minutes"
            ],
            gentleTemplates: [
                "Sit cross-legged and breathe deeply",
                "Lie down and stretch your whole body",
                "Gentle neck rolls (5 each direction)",
                "Seated forward fold for 1 minute",
                "Simple shoulder stretches while seated"
            ],
            challengeTemplates: [
                "Hold tree pose for 1 minute each side",
                "Complete 3 sun salutations",
                "Try a balance pose you haven't done",
                "Flow through 5 different poses",
                "Hold plank pose as long as you can"
            ],
            baseDuration: 3
        ),

        "Meditation": EnhancedMissionTemplate(
            hobby: "Meditation",
            coreTemplates: [
                "Sit quietly for 2 minutes",
                "Focus on your breath for 10 breaths",
                "Notice three sounds around you",
                "Close your eyes and be still",
                "Count your breaths to 10"
            ],
            gentleTemplates: [
                "Take 3 deep, slow breaths",
                "Close your eyes for 30 seconds",
                "Notice one sound, one feeling",
                "Sit comfortably and breathe naturally",
                "Feel your feet on the ground"
            ],
            challengeTemplates: [
                "Meditate for 5 minutes without moving",
                "Count to 100 breaths",
                "Body scan meditation (head to toe)",
                "Loving-kindness meditation for 3 minutes",
                "Focus on one sensation without wavering"
            ],
            baseDuration: 2
        ),

        "Journaling": EnhancedMissionTemplate(
            hobby: "Journaling",
            coreTemplates: [
                "Write 3 things you're grateful for",
                "Journal about your day in 5 sentences",
                "Write about how you feel right now",
                "List 3 things you noticed today",
                "Complete: 'Today was...'"
            ],
            gentleTemplates: [
                "Write one thing that went well",
                "Journal one sentence about your mood",
                "List 3 good things (any time period)",
                "Write 'I feel...' and finish it",
                "Doodle and add one word"
            ],
            challengeTemplates: [
                "Write a full page about your day",
                "Journal about a challenge you faced",
                "Write a letter to your future self",
                "Reflect deeply on one emotion",
                "Write about a lesson you learned"
            ],
            baseDuration: 3
        ),

        "Walking": EnhancedMissionTemplate(
            hobby: "Walking",
            coreTemplates: [
                "Take a 2-minute walk outside",
                "Walk around your room slowly",
                "Walk to your window and look out",
                "Take 50 mindful steps",
                "Walk to get fresh air"
            ],
            gentleTemplates: [
                "Walk 20 steps, any pace",
                "Stand up and walk to another room",
                "Walk to the nearest window",
                "Take 10 slow, mindful steps",
                "Walk in place for 1 minute"
            ],
            challengeTemplates: [
                "Walk for 5 minutes without stopping",
                "Walk up and down stairs twice",
                "Walk while focusing only on your breath",
                "Speed walk for 3 minutes",
                "Walk and notice 5 new things"
            ],
            baseDuration: 2
        ),

        "Breathing": EnhancedMissionTemplate(
            hobby: "Breathing",
            coreTemplates: [
                "Take 5 deep breaths slowly",
                "Practice box breathing (4-4-4-4)",
                "Breathe in for 4, out for 6, five times",
                "Notice your natural breath for 2 minutes",
                "Deep belly breaths for 1 minute"
            ],
            gentleTemplates: [
                "Take 3 deep breaths",
                "Breathe naturally and just notice",
                "One big inhale, slow exhale",
                "Sigh deeply 3 times",
                "Breathe and count to 5"
            ],
            challengeTemplates: [
                "Breath hold exercise (4-7-8 technique)",
                "Alternate nostril breathing",
                "100 conscious breaths",
                "Breath retention practice",
                "Wim Hof breathing (one round)"
            ],
            baseDuration: 2
        )
    ]

    static func getTemplate(for hobby: String) -> EnhancedMissionTemplate? {
        return all[hobby]
    }
}
