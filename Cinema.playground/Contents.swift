//: A UIKit based Playground for presenting user interface

//import PlaygroundSupport
//import SwiftUI
//
//struct Carousel<Content: View, T: Identifiable>: View {
//
//    let spacing: CGFloat
//    let trailingSpace: CGFloat
//    let items: [T]
//    @Binding var currentIndex: Int
//    let itemContent: (T) -> Content
//
//    @GestureState private var gestureOffset: CGFloat = 0
//    @State private var index = 0
//
//    init(spacing: CGFloat = 15,
//         trailingSpace: CGFloat = 100,
//         items: [T],
//         index: Binding<Int>,
//         @ViewBuilder itemContent: @escaping (T) -> Content) {
//        self.items = items
//        self._currentIndex = index
//        self.spacing = spacing
//        self.trailingSpace = trailingSpace
//        self.itemContent = itemContent
//    }
//
//    var body: some View {
//        GeometryReader { proxy in
//
//            let itemWidth = proxy.size.width - (trailingSpace - spacing)
//            let offsetX = (CGFloat(currentIndex) * -itemWidth) + (currentIndex != 0 ? trailingSpace/4 - spacing : 0) + gestureOffset
//
//            HStack(spacing: spacing) {
//                ForEach(items) { item in
//                    itemContent(item)
//                        .frame(width: itemWidth)
//                        .offset(y: calcOffset(item, width: itemWidth))
//                }
//            }
//            .padding(.horizontal, spacing)
//            .offset(x: offsetX)
//            .gesture(
//                DragGesture()
//                    .updating($gestureOffset) { value, output, _ in
//                        output = value.translation.width
//                    }
//                    .onEnded { value in
//                        // convert translation into progress (0 - 1)
//                        // based on the progress increasing or decreasing
//                        let progress = -value.translation.width / itemWidth
//                        currentIndex = max(0, min(currentIndex + Int(progress.rounded()), items.count - 1))
//                    }
//            )
//            .animation(.linear)
//
//        }
//    }
//
//    func calcOffset(_ item: T, width: CGFloat) -> CGFloat {
//        let indexOfItem = items.firstIndex(where: { $0.id == item.id }) ?? 0
//
//        let progress = ((gestureOffset < 0 ? gestureOffset: -gestureOffset) / width) * 40
//        let yOffset = -progress < 40 ? progress : -(progress + 80)
//
//        let previous = indexOfItem - 1 == currentIndex ? (gestureOffset < 0 ? yOffset: -yOffset) : 0
//        let next = indexOfItem + 1 == currentIndex ? (gestureOffset < 0 ? -yOffset: yOffset) : 0
//
//        return currentIndex == indexOfItem
//        ? -40 - yOffset
//        : currentIndex >= 0 && currentIndex < items.count ? (indexOfItem - 1 == currentIndex ? previous : next) : 0
//    }
//}
//
//struct Movie: View {
//    var body: some View {
//
//        ScrollView(.vertical, showsIndicators: false) {
//            LazyVStack(spacing: 15, pinnedViews: [.sectionFooters]) {
//                Section(footer:
//                            NavigationLink(
//                                destination: Text("CHECKOUT FLOW"),
//                                label: {
//                                    Text("Book Now")
//                                        .fontWeight(.bold)
//                                        .foregroundColor(.white)
//                                        .padding(.vertical)
//                                        .frame(width: UIScreen.main.bounds.width / 2)
//                                        .background(Color.blue)
//                                        .cornerRadius(15)
//                                        .shadow(color: Color.white.opacity(0.15), radius: 5, x: 5, y: 5)
//                                        .shadow(color: Color.white.opacity(0.15), radius: 5, x: -5, y: -5)
//                                }
//                            )
//                ) {
//                    HStack {
//                        Button {
//
//                        } label: {
//                            Image(systemName: "chevron.left")
//                                .font(.title2)
//                        }
//
//                        Spacer()
//
//                        Button {
//
//                        } label: {
//                            Image(systemName: "bookmark")
//                                .font(.title2)
//                        }
//                    }
//                    .overlay(
//                        Text("House of GUCCI")
//                            .font(.title2)
//                            .fontWeight(.semibold)
//                    )
//                    .padding()
//
//                    ZStack {
//                        RoundedRectangle(cornerRadius: 15)
//                            .fill(Color.white)
//                            .padding(.horizontal)
//                            .offset(y: 12)
//
//                        Image("1")
//                            .resizable()
//                            .aspectRatio(contentMode: .fill)
//                            .cornerRadius(15)
//                    }
//                    .frame(
//                        width: UIScreen.main.bounds.width / 1.5,
//                        height: UIScreen.main.bounds.height / 2
//                    )
//                    .padding(.top, 20)
//
//                    VStack(alignment: .leading, spacing: 15) {
//                        Text("House of GUCCI")
//                            .font(.title2)
//                            .fontWeight(.bold)
//
//                        Text("Director: Ridley Scott | 4")
//                            .overlay(
//                                Image(systemName: "star.fill")
//                                    .foregroundColor(.yellow)
//                                    .offset(x: 25, y: -1),
//                                alignment: .trailing
//                            )
//
//                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 80))]) {
//                            Text("CRIME")
//                                .font(.caption)
//                                .padding(.vertical, 10)
//                                .frame(maxWidth: .infinity)
//                                .foregroundColor(.white)
//                                .background(Color.blue)
//                                .clipShape(Capsule())
//                            Text("DRAMA")
//                                .font(.caption)
//                                .padding(.vertical, 10)
//                                .frame(maxWidth: .infinity)
//                                .foregroundColor(.white)
//                                .background(Color.blue)
//                                .clipShape(Capsule())
//                        }
//
//                        Text("Storyline")
//                            .font(.title2)
//                            .fontWeight(.bold)
//                            .padding(.vertical)
//
//                        Text("House of Gucci is inspired by the family empire behind the Italian fashion house of Gucci. When Patrizia Reggiani (Lady Gaga), an outsider from humble beginnings, marries into the Gucci family, her unbridled ambition begins to unravel the family legacy and triggers a reckless spiral of betrayal, decadence, revenge, and ultimately...murder.")
//                    }
//                    .padding(.top, 35)
//                    .padding(.horizontal)
//                    .padding(.leading, 10)
//                    .frame(maxWidth: .infinity, alignment: .leading)
//                }
//            }
//        }
//    }
//}
//
//struct Movies: View {
//
//    @State var showMore: Bool = false
//    @State var currentIndex: Int = 3
//    @State var posters: [Poster] = []
//
//    var body: some View {
//        ZStack {
//            TabView(selection: $currentIndex) {
//                ForEach(posters.indices, id: \.self) { index in
//                    Image(posters[index].name)
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                        .frame(maxWidth: .infinity, maxHeight: .infinity)
//                }
//                .offset(y: -100)
//            }
//            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
//            .animation(.easeInOut, value: currentIndex)
//            .overlay(
//                LinearGradient(colors: [
//                    Color.clear,
//                    Color.black.opacity(0.2),
//                    Color.white.opacity(0.2),
//                    Color.white,
//                    Color.white,
//                    Color.white
//                ], startPoint: .top, endPoint: .bottom)
//            )
//            .ignoresSafeArea()
//
//            Carousel(items: posters, index: $currentIndex) { poster in
//                VStack {
//                    GeometryReader { proxy in
//                        let size = proxy.size
//                        Image(poster.name)
//                            .resizable()
//                            .aspectRatio(contentMode: .fill)
//                            .frame(width: size.width)
//                            .cornerRadius(10)
//                    }
//                    .frame(height: UIScreen.main.bounds.height / 2.5)
//                    .padding(15)
//                    .background(Color.white)
//                    .cornerRadius(25)
//
//                    Text("House of Gucci")
//                        .font(.title2)
//                        .fontWeight(.bold)
//
//                    HStack(spacing: 3) {
//                        let rating = Int.random(in: 2...5)
//                        ForEach(1...5, id: \.self) { index in
//                            Image(systemName: "star.fill")
//                                .foregroundColor(index <= rating ? .yellow : .gray)
//
//                        }
//
//                        Text("\(rating)")
//                    }
//                    .font(.caption)
//
//                    Text("House of Gucci is inspired by the family empire behind the Italian fashion house of Gucci. When Patrizia Reggiani (Lady Gaga), an outsider from humble beginnings, marries into the Gucci family, her unbridled ambition begins to unravel the family legacy and triggers a reckless spiral of betrayal, decadence, revenge, and ultimately...murder.")
//                        .lineLimit(3)
//                        .font(.callout)
//                        .multilineTextAlignment(.center)
//                        .padding(.top, 8)
//                        .padding(.horizontal)
//                }
//                .onTapGesture {
//                    showMore = true
//                }
//            }
//            .offset(y: UIScreen.main.bounds.height / 3)
//            .onAppear {
//                for index in 1...4 {
//                    posters.append(Poster(name: "\(index)"))
//                }
//            }
//            .sheet(isPresented: $showMore) {
//                Movie()
//            }
//        }
//    }
//}
//
//struct Poster: Identifiable {
//    let id = UUID().uuidString
//    let name: String
//}
//
//
//PlaygroundPage.current.liveView = UIHostingController(rootView: Movies())



import Foundation
let array = [1,2,3]

var x = array
let y = x

//1
x
y

//2
x.append(1)
y
