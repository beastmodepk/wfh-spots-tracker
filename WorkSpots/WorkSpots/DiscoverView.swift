import SwiftUI
import CoreLocation
import MapKit

struct DiscoverView: View {
    @EnvironmentObject private var store: WorkSpotsStore

    @State private var searchText = ""
    @State private var selectedTown: String?
    @State private var selectedType: PlaceType?
    @State private var selectedTag: String?
    @State private var showingAddPlace = false
    /// "Nearest" mode: use the live location instead of picking a town —
    /// the list sorts closest-first and every row shows its distance and
    /// drive time from where the user is right now.
    @State private var nearestEnabled = false
    @StateObject private var liveLocation = LiveLocationProvider()

    private let tagOptions = ["light food", "boutique", "stretch"]

    private var filteredPlaces: [Place] {
        let matching = store.places.filter { place in
            // In Nearest mode the town picker is ignored: closeness,
            // not a chosen town, decides the list.
            if !nearestEnabled, let town = selectedTown, place.town != town { return false }
            if let type = selectedType, place.type != type { return false }
            if let tag = selectedTag, !place.tags.contains(tag) { return false }
            if !searchText.isEmpty {
                let query = searchText.lowercased()
                let haystack = "\(place.name) \(place.town) \(place.address)".lowercased()
                if !haystack.contains(query) { return false }
            }
            return true
        }
        if nearestEnabled, let here = liveLocation.location {
            // Closest first; spots without coordinates go last, by name.
            return matching.sorted { a, b in
                let da = a.distance(from: here)
                let db = b.distance(from: here)
                if let da, let db, da != db { return da < db }
                if da != nil, db == nil { return true }
                if da == nil, db != nil { return false }
                return a.name < b.name
            }
        }
        // "All" order: On Deck first by highest rating, the rest after.
        return store.discoverOrdered(matching)
    }

    private var headerText: String {
        if nearestEnabled {
            if liveLocation.isDenied {
                return "Location is off — turn it on for Work Spots in Settings to see closest first"
            }
            if liveLocation.location == nil {
                return "Finding your location…"
            }
            return "Closest first · distance & drive time from you"
        }
        return "Showing \(filteredPlaces.count) of \(store.places.count) places"
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    filterBar
                }
                .listRowInsets(EdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12))

                Section {
                    ForEach(filteredPlaces) { place in
                        NavigationLink(value: place.id) {
                            PlaceRowView(
                                place: place,
                                userLocation: nearestEnabled ? liveLocation.location : nil
                            )
                        }
                    }
                } header: {
                    Text(headerText)
                }
            }
            .navigationTitle("Discover")
            .navigationDestination(for: UUID.self) { placeID in
                PlaceDetailView(placeID: placeID)
            }
            .searchable(text: $searchText, prompt: "Search spots or towns")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddPlace = true
                    } label: {
                        Label("Add a Spot", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddPlace) {
                AddPlaceView()
            }
            .overlay {
                if filteredPlaces.isEmpty {
                    ContentUnavailableView(
                        "No spots match",
                        systemImage: "magnifyingglass",
                        description: Text("Try clearing a filter, or add the spot yourself with the + button.")
                    )
                }
            }
        }
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                Button {
                    if nearestEnabled {
                        nearestEnabled = false
                    } else {
                        nearestEnabled = true
                        // Permission is asked only now, when the user
                        // taps Nearest — never at launch.
                        liveLocation.requestLocation()
                    }
                } label: {
                    HStack(spacing: 5) {
                        if nearestEnabled && liveLocation.location == nil && !liveLocation.isDenied {
                            ProgressView()
                                .controlSize(.small)
                        } else {
                            Image(systemName: nearestEnabled ? "location.fill" : "location")
                        }
                        Text("Nearest")
                    }
                    .font(.subheadline.weight(.medium))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(
                        nearestEnabled ? Color.accentColor : Color.secondary.opacity(0.12),
                        in: Capsule()
                    )
                    .foregroundStyle(nearestEnabled ? Color.white : Color.primary)
                }
                .buttonStyle(.plain)

                Menu {
                    Picker("Town", selection: $selectedTown) {
                        Text("All Towns").tag(String?.none)
                        ForEach(store.towns, id: \.self) { town in
                            Text(town).tag(town as String?)
                        }
                    }
                } label: {
                    filterLabel(nearestEnabled ? "Nearest to me" : (selectedTown ?? "All Towns"), systemImage: "building.2")
                }
                .disabled(nearestEnabled)
                .opacity(nearestEnabled ? 0.55 : 1)

                Menu {
                    Picker("Type", selection: $selectedType) {
                        Text("All Types").tag(PlaceType?.none)
                        ForEach(PlaceType.allCases) { type in
                            Text(type.displayName).tag(type as PlaceType?)
                        }
                    }
                } label: {
                    filterLabel(selectedType?.displayName ?? "All Types", systemImage: "square.grid.2x2")
                }

                Menu {
                    Picker("Tag", selection: $selectedTag) {
                        Text("All Tags").tag(String?.none)
                        ForEach(tagOptions, id: \.self) { tag in
                            Text(tagLabel(tag)).tag(tag as String?)
                        }
                    }
                } label: {
                    filterLabel(selectedTag.map(tagLabel) ?? "All Tags", systemImage: "tag")
                }

                if selectedTown != nil || selectedType != nil || selectedTag != nil || nearestEnabled {
                    Button("Clear") {
                        selectedTown = nil
                        selectedType = nil
                        selectedTag = nil
                        nearestEnabled = false
                    }
                    .font(.subheadline)
                }
            }
        }
    }

    private func filterLabel(_ text: String, systemImage: String) -> some View {
        Label(text, systemImage: systemImage)
            .font(.subheadline.weight(.medium))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.secondary.opacity(0.12), in: Capsule())
    }

    private func tagLabel(_ tag: String) -> String {
        switch tag {
        case "light food": return "Light Food"
        case "boutique": return "Boutique"
        case "stretch": return "Stretch"
        default: return tag.capitalized
        }
    }
}

/// One row in the Discover list (also reused where a compact place row helps).
struct PlaceRowView: View {
    @EnvironmentObject private var store: WorkSpotsStore
    let place: Place
    /// The user's live location, passed only in Discover's Nearest mode.
    /// When set and the spot has coordinates, the row shows how far it is
    /// and how long the drive takes from here.
    var userLocation: CLLocation? = nil

    @State private var driveTime: TimeInterval?
    @State private var roadDistance: CLLocationDistance?

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
        VStack(alignment: .leading, spacing: 5) {
            HStack(alignment: .firstTextBaseline) {
                Image(systemName: place.type.systemImage)
                    .foregroundStyle(Color.accentColor)
                Text(place.name)
                    .font(.headline)
                    .lineLimit(2)
                Spacer()
                if let price = place.priceLevel {
                    Text(price)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
            }

            Text("\(place.type.displayName) · \(place.town)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack(spacing: 12) {
                if let listed = place.listedRating {
                    HStack(spacing: 3) {
                        StarRatingDisplay(rating: listed)
                        Text(String(format: "%.1f", listed))
                            .font(.caption.weight(.semibold))
                        Text("listed")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                } else {
                    Text("Unrated")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                if let community = store.communityRating(for: place.id) {
                    HStack(spacing: 3) {
                        StarRatingDisplay(rating: community.average)
                        Text(String(format: "%.1f", community.average))
                            .font(.caption.weight(.semibold))
                        Text("community (\(community.count))")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            if !place.tagLabels.isEmpty {
                HStack(spacing: 4) {
                    ForEach(place.tagLabels, id: \.self) { label in
                        TagChip(text: label)
                    }
                }
            }

            if let userLocation, let straightLine = place.distance(from: userLocation) {
                HStack(spacing: 10) {
                    Label(Self.formatDistance(roadDistance ?? straightLine), systemImage: "location.fill")
                    if let driveTime {
                        Label("\(Self.formatDriveTime(driveTime)) drive", systemImage: "car.fill")
                    }
                }
                .font(.caption.weight(.semibold))
                .foregroundStyle(Color.accentColor)
            }
        }

        OnDeckRingButton(isOn: place.listStatus == .onDeck) {
            store.toggleOnDeck(for: place.id)
        }
        }
        .padding(.vertical, 4)
        .task(id: userLocation != nil) {
            // In Nearest mode, ask Maps for the real road distance and
            // drive time for this one spot. If that fails, the row keeps
            // the straight-line distance computed above.
            guard let userLocation, let coordinate = place.coordinate else { return }
            let request = MKDirections.Request()
            request.source = MKMapItem(placemark: MKPlacemark(coordinate: userLocation.coordinate))
            request.destination = MKMapItem(placemark: MKPlacemark(coordinate: coordinate))
            request.transportType = .automobile
            request.requestsAlternateRoutes = false
            if let eta = try? await MKDirections(request: request).calculateETA() {
                driveTime = eta.expectedTravelTime
                roadDistance = eta.distance
            }
        }
    }

    static func formatDistance(_ meters: CLLocationDistance) -> String {
        let miles = meters / 1609.34
        if miles >= 0.1 {
            return String(format: "%.1f mi away", miles)
        }
        return "\(Int(meters * 3.28084)) ft away"
    }

    static func formatDriveTime(_ seconds: TimeInterval) -> String {
        let minutes = Int((seconds / 60).rounded())
        if minutes < 60 {
            return "\(max(1, minutes)) min"
        }
        let hours = minutes / 60
        let rest = minutes % 60
        return rest == 0 ? "\(hours) hr" : "\(hours) hr \(rest) min"
    }
}

/// One-shot live location for Discover's Nearest mode. Permission is
/// requested only when the user taps Nearest; a single fix is taken
/// (no continuous tracking, no background use).
final class LiveLocationProvider: NSObject, ObservableObject, CLLocationManagerDelegate {
    @Published var location: CLLocation?
    @Published var isDenied = false

    private let manager = CLLocationManager()

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        isDenied = manager.authorizationStatus == .denied
            || manager.authorizationStatus == .restricted
    }

    func requestLocation() {
        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            isDenied = false
            manager.requestLocation()
        default:
            isDenied = true
        }
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            isDenied = false
            manager.requestLocation()
        case .denied, .restricted:
            isDenied = true
        default:
            break
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.last
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        // No fix (e.g. location services off): Nearest stays on with the
        // "Finding your location…" header; the town picker still works
        // once Nearest is switched off.
        if manager.authorizationStatus == .denied || manager.authorizationStatus == .restricted {
            isDenied = true
        }
    }
}

/// The On Deck tab: spots saved to try next, highest rated first.
/// This order is also the suggestion priority — the top spot in a town is
/// the one (and only one) that can be suggested there that day.
struct OnDeckView: View {
    @EnvironmentObject private var store: WorkSpotsStore

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(store.onDeckPlaces) { place in
                        NavigationLink(value: place.id) {
                            PlaceRowView(place: place)
                        }
                    }
                } header: {
                    Text("\(store.onDeckPlaces.count) spot\(store.onDeckPlaces.count == 1 ? "" : "s") · highest rated first")
                }
            }
            .navigationTitle("On Deck")
            .navigationDestination(for: UUID.self) { placeID in
                PlaceDetailView(placeID: placeID)
            }
            .overlay {
                if store.onDeckPlaces.isEmpty {
                    ContentUnavailableView(
                        "Nothing On Deck",
                        systemImage: "circle.circle",
                        description: Text("Tap the small ring on any spot in Discover to save it here to try next.")
                    )
                }
            }
        }
    }
}

/// The Repeats tab: spots the user tried from On Deck and chose to go
/// back to, highest rated first.
struct RepeatsView: View {
    @EnvironmentObject private var store: WorkSpotsStore

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(store.repeatsPlaces) { place in
                        NavigationLink(value: place.id) {
                            PlaceRowView(place: place)
                        }
                    }
                } header: {
                    Text("\(store.repeatsPlaces.count) spot\(store.repeatsPlaces.count == 1 ? "" : "s") you'd go back to")
                }
            }
            .navigationTitle("Repeats")
            .navigationDestination(for: UUID.self) { placeID in
                PlaceDetailView(placeID: placeID)
            }
            .overlay {
                if store.repeatsPlaces.isEmpty {
                    ContentUnavailableView(
                        "No repeats yet",
                        systemImage: "repeat",
                        description: Text("After you check in at an On Deck spot, choose Repeat and it will live here.")
                    )
                }
            }
        }
    }
}
