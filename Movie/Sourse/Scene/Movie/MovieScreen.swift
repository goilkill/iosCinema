import SwiftUI
internal import Combine

struct MovieDetailView: View {
    let movieId: String
    @StateObject private var viewModel = MovieDetailViewModel()
    @State private var isFavorite = false
    @State private var showCollectionSheet = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if viewModel.isLoading {
                ProgressView()
                    .tint(.orange)
            } else if let movie = viewModel.movie {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        ZStack(alignment: .bottomLeading) {
                        AsyncImage(url: URL(string: movie.poster)) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .overlay {
                                    ProgressView()
                                }
                        }
                            .frame(height: 500)
                        .clipped()

                            VStack(alignment: .leading, spacing: 0) {
                                Text(movie.name)
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 16)
                                    .padding(.bottom, 16)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.clear, Color.black.opacity(0.8)]),
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                        }

                        if !movie.description.isEmpty {
                            Text(movie.description)
                                .font(.system(size: 16))
                                .foregroundColor(.white)
                                .lineSpacing(4)
                                .padding(.horizontal, 16)
                                .padding(.top, 20)
                                .padding(.bottom, 16)
                        }

                        Button(action: {
                            showCollectionSheet = true
                        }, label: {
                            Text("Добавить в коллекцию")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(Color.orange)
                                .cornerRadius(8)
                        })
                        .padding(.horizontal, 16)
                        .padding(.bottom, 24)
                        .sheet(isPresented: $showCollectionSheet) {
                            CollectionSelectionView(movieId: movie.id)
                        }

                        VStack(alignment: .leading, spacing: 16) {
                            Text("О фильме")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 16)
                            VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 12) {
                                Text("\(movie.year)")
                                    Text("•")
                                    Text(movie.country)
                                    if movie.time > 0 {
                                        Text("•")
                                        Text("\(movie.time) мин.")
                                    }
                                }
                                .font(.system(size: 16))
                                .foregroundColor(.white)
                                if !movie.tagline.isEmpty {
                                    Text(movie.tagline)
                                    .font(.system(size: 16))
                                    .foregroundColor(.gray)
                                        .italic()
                                }

                                if !movie.director.isEmpty {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Режиссёр")
                                            .font(.system(size: 14))
                                    .foregroundColor(.gray)
                                        Text(movie.director)
                                            .font(.system(size: 16))
                                            .foregroundColor(.white)
                                    }
                                }

                                if movie.budget > 0 {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Бюджет")
                                            .font(.system(size: 14))
                                            .foregroundColor(.gray)
                                        Text("$\(formatNumber(movie.budget))")
                                    .font(.system(size: 16))
                                            .foregroundColor(.white)
                                    }
                                }

                                if movie.fees > 0 {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Сборы в мире")
                                            .font(.system(size: 14))
                                    .foregroundColor(.gray)
                                        Text("$\(formatNumber(movie.fees))")
                                            .font(.system(size: 16))
                                            .foregroundColor(.white)
                                    }
                                }

                                if movie.ageLimit > 0 {
                                    Text("\(movie.ageLimit)+")
                                        .font(.system(size: 16))
                                        .foregroundColor(.orange)
                                }
                            }
                            .padding(.horizontal, 16)
                        }
                        .padding(.bottom, 24)

                            if !movie.genres.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Жанры")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 16)

                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], alignment: .leading, spacing: 8) {
                                        ForEach(movie.genres, id: \.id) { genre in
                                            Text(genre.name)
                                                .font(.system(size: 14))
                                                .foregroundColor(.white)
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 6)
                                                .background(Color.orange)
                                                .cornerRadius(12)
                                        }
                                    }
                                .padding(.horizontal, 16)
                            }
                            .padding(.bottom, 24)
                        }

                        VStack(alignment: .leading, spacing: 16) {
                            HStack {
                                Text("Отзывы")
                                        .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(.white)
                                Spacer()

                                Button(action: {
                                }, label: {
                                    Image(systemName: "plus")
                                        .font(.system(size: 20))
                                        .foregroundColor(.white)
                                })
                            }
                            .padding(.horizontal, 16)
                            if !movie.reviews.isEmpty {
                                    ForEach(movie.reviews, id: \.id) { review in
                                    ReviewRowView(review: review)
                                        .padding(.horizontal, 16)
                                }
                            }
                        }
                        .padding(.bottom, 24)
                    }
                }
            } else if let error = viewModel.error {
                VStack {
                    Text("Ошибка загрузки")
                        .foregroundColor(.white)
                    Text(error.localizedDescription)
                        .foregroundColor(.gray)
                        .font(.caption)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    // Возврат на предыдущий экран через UIKit
                    if let topViewController = getTopViewController(),
                       let navController = topViewController.navigationController {
                        navController.popViewController(animated: true)
                    }
                }, label: {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))
                })
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    isFavorite.toggle()
                }, label: {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(isFavorite ? .orange : .white)
                })
            }
        }
        .onAppear {
            viewModel.loadMovie(id: movieId)
        }
    }

    private func formatDate(_ dateString: String) -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        if let date = formatter.date(from: dateString) {
            let displayFormatter = DateFormatter()
            displayFormatter.dateFormat = "dd.MM.yyyy"
            displayFormatter.locale = Locale(identifier: "ru_RU")
            return displayFormatter.string(from: date)
        }
        return dateString
    }
    private func formatNumber(_ number: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        return formatter.string(from: NSNumber(value: number)) ?? "\(number)"
    }
    private func getTopViewController() -> UIViewController? {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first(where: { $0.isKeyWindow }) else {
            return nil
        }
        var topViewController = window.rootViewController
        while let presented = topViewController?.presentedViewController {
            topViewController = presented
        }
        if let navController = topViewController as? UINavigationController {
            return navController.topViewController
        }
        if let tabBarController = topViewController as? UITabBarController,
           let selected = tabBarController.selectedViewController {
            topViewController = selected
            if let navController = selected as? UINavigationController {
                return navController.topViewController
            }
        }
        return topViewController
    }
}

struct ReviewRowView: View {
    let review: ReviewDetailModel
    @State private var isMyReview = false
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if !review.isAnonymous {
                AsyncImage(url: URL(string: review.author.avatar ?? "")) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                }
                .frame(width: 40, height: 40)
                .clipShape(Circle())
            } else {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 40, height: 40)
            }

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(review.isAnonymous ? "Анонимный пользователь" : review.author.nickName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    Spacer()

                    ZStack {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 28, height: 28)
                        Text("\(review.rating)")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                    }
                }

                if !review.reviewText.isEmpty {
                    Text(review.reviewText)
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .lineSpacing(4)
                }

                HStack {
                    Text(formatDate(review.createDateTime))
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                    Spacer()

                    if isMyReview {
                        Button(action: {
                        }, label: {
                            Image(systemName: "pencil")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        })
                        Button(action: {}, label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        })
                    }
                }
            }
        }
        .padding(12)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(12)
    }
    private func formatDate(_ dateString: String) -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let date = formatter.date(from: dateString) {
            let displayFormatter = DateFormatter()
            displayFormatter.dateFormat = "dd.MM.yyyy"
            displayFormatter.locale = Locale(identifier: "ru_RU")
            return displayFormatter.string(from: date)
        }
        return dateString
    }
}

struct CollectionSelectionView: View {
    let movieId: String
    @Environment(\.dismiss) var dismiss
    @State private var collections: [MovieCollection] = []
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                VStack(spacing: 16) {
                    Text("Добавить в коллекцию")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.top, 20)

                    ForEach(collections.filter { $0.id != "favorites" }, id: \.id) { collection in
                        Button(action: {
                            dismiss()
                        }, label: {
                            HStack {
                                Text(collection.name)
                                    .font(.system(size: 16))
                                    .foregroundColor(.white)
                                Spacer()
                            }
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                        })
                    }
                    Spacer()

                    Button(action: {
                        dismiss()
                    }, label: {
                        Text("Отмена")
                            .font(.system(size: 16))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                    })
                }
                .padding(.horizontal, 16)
            }
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                collections = CollectionManager.shared.collections
            }
        }
    }
}

class MovieDetailViewModel: ObservableObject {
    @Published var movie: MovieDetailModel?
    @Published var isLoading = true
    @Published var error: Error?

    private let service = MovieService()

    func loadMovie(id: String) {
        isLoading = true
        error = nil

        service.onDidLoadMovieDetails = { [weak self] movie in
            self?.movie = movie
            self?.isLoading = false
        }

        service.getMovieDetails(movieId: id)
    }
}
