//
//  RelateCRM_DeveloperNotes.swift
//  Relate CRM
//
//  Developer Notes — Persistent Memory for AI Assistants
//  Created: 2025 DEC 02 (Claude Code)
//

// ============================================================================
// MARK: - PROJECT IDENTITY
// ============================================================================
//
//  Name:           Relate CRM
//  Bundle ID:      com.NightGard.Relate-CRM
//  Platform:       iOS, macOS, visionOS
//  Version:        1.0
//  Deployment:     26.1
//  Language:       Swift 5.0, SwiftUI
//  Storage:        SwiftData + CloudKit
//  URL Scheme:     relatecrm://
//  Location:       /Users/michaelfluharty/Developer/NightGard/Relate CRM/

// ============================================================================
// MARK: - DESCRIPTION
// ============================================================================
//
//  Customer Relationship Management app. Layers personal context (how you met,
//  notes, tags, interaction history) on top of your device's native Contacts.
//  Share Extension lets you log interactions from anywhere on the device.
//  Cross-platform: iOS, macOS, visionOS with #if os() conditionals.

// ============================================================================
// MARK: - ARCHITECTURE
// ============================================================================
//
//  Relate_CRMApp.swift (131 lines)       — App entry with SwiftData container, deep link handler
//  ContentView.swift (257 lines)          — NavigationSplitView contact list, search, favorites toggle
//  ContactDetailView.swift (393 lines)    — Full detail: photo, name, org, tags, quick actions, context, interactions
//  ContextEditorView.swift (250 lines)    — Edit how-we-met, notes, tags, priority (1-5), favorite
//  ContactsService.swift (164 lines)      — CNContactStore singleton, search, fetch by ID
//  Item.swift (107 lines)                 — SwiftData models: ContactContext, Interaction, InteractionType
//
//  Share Extension (Relate CRM Share/):
//    ShareViewController.swift            — Captures shared content, contact search, saves interaction
//                                           via App Group (group.com.NightGard.Relate-CRM)

// ============================================================================
// MARK: - FRAMEWORKS
// ============================================================================
//
//  SwiftUI    — UI framework
//  SwiftData  — Persistent storage (ContactContext, Interaction models)
//  CloudKit   — Automatic iCloud sync
//  Contacts   — CNContactStore, CNContact for device contacts access
//  Combine    — ObservableObject for ContactsService
//  AppKit     — macOS-specific (NSWorkspace, NSImage)
//  UIKit      — iOS-specific (UIApplication, UIImage)

// ============================================================================
// MARK: - KEY FEATURES
// ============================================================================
//
//  Contact List:
//    - Fetches from device CNContactStore
//    - Search by name
//    - Favorites toggle filter
//    - Contact rows with photo, name, org, tags preview
//    - Permission request/denied views
//
//  Contact Detail:
//    - Photo, name, organization, tags display
//    - Quick action buttons: Call, Email, Log, Remind
//    - Relationship context: "how we met", notes
//    - Contact info: phone, email, birthday
//    - Interaction log (chronological)
//
//  Context Editor:
//    - "How We Met" multiline text
//    - Notes multiline text
//    - Tags: comma-separated input with live preview pills
//    - Priority picker (1-5 segmented)
//    - Favorite toggle
//
//  Interaction Logging:
//    - 8 types: met, call, email, text, video, social, note, other
//    - Each has SF Symbol icon
//    - Date + note per interaction
//    - AddInteractionView as sheet
//
//  Share Extension:
//    - Captures shared text/URL
//    - Contact search and selection
//    - Interaction type picker (6 types)
//    - Content preview
//    - Deep links back: relatecrm://contact/{contactID}
//
//  Deep Linking:
//    - relatecrm://contact/{id} opens contact detail
//    - DeepLinkHandler routes navigation

// ============================================================================
// MARK: - EASTER EGG
// ============================================================================
//
//  "Engineered with Claude by Anthropic" — present in developer notes

// ============================================================================
// MARK: - ABOUT THIS APP
// ============================================================================
//
//  Relate CRM
//  Version 1.0
//
//  Relationships, organized.
//
//  Engineered with Claude by Anthropic
//
//  Copyright (c) 2025 Michael Fluharty
//  Licensed under Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)
//  https://creativecommons.org/licenses/by-sa/4.0/
//
//  Website: https://fluharty.me
//  Contact: michael@fluharty.me

// ============================================================================
// MARK: - SHAKEDOWN CHECKLIST
// ============================================================================
//
//  [ ] App launches without crash
//  [ ] Contacts permission prompt appears
//  [ ] Contact list populates from device contacts
//  [ ] Search filters contacts by name
//  [ ] Favorites toggle filters correctly
//  [ ] Contact detail shows photo, name, organization
//  [ ] Tags display as pills
//  [ ] Call quick action opens phone/FaceTime
//  [ ] Email quick action opens mail
//  [ ] Remind quick action creates reminder
//  [ ] Context editor opens and saves "how we met"
//  [ ] Context editor saves notes
//  [ ] Tags comma-separated input creates tag pills
//  [ ] Priority picker saves 1-5 value
//  [ ] Favorite toggle persists
//  [ ] Add Interaction sheet opens
//  [ ] Interaction type picker shows all 8 types
//  [ ] Interaction saves with date and note
//  [ ] Interaction log displays chronologically
//  [ ] Share Extension appears in system share sheet
//  [ ] Share Extension searches contacts
//  [ ] Share Extension saves interaction
//  [ ] Deep link relatecrm://contact/{id} opens correct contact
//  [ ] CloudKit sync works across devices
//  [ ] App runs on iPhone
//  [ ] App runs on iPad
//  [ ] App runs on Mac

// ============================================================================
// MARK: - KNOWN ISSUES
// ============================================================================
//
//  - Priority stored but not currently used for sorting (potential enhancement)
//  - CloudKit container identifiers array empty (using automatic provisioning)
//  - Contact quick action buttons may need platform-specific handling

// ============================================================================
// MARK: - DEVELOPER NOTES LOG
// ============================================================================
//
//  2026 MAR 20 — Developer notes fully documented with shakedown checklist.
//                (Claude Code)
//  2025 DEC 02 — Project created with SwiftData + CloudKit, share extension,
//                deep linking, 8 interaction types. (Claude Code)
//
