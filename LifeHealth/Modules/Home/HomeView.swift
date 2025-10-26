//
//  HomeView.swift
//  LifeHealth
//
//  Created by Achmad Rijalu on 25/10/25.
//

import SwiftUI

struct HomeView: View {
    @State private var searchText = ""
    @State private var selectedServiceType: ServiceTypeToggle.ServiceType = .unit
    @State private var showSidebar = false
    @EnvironmentObject var coordinator: Coordinator
    
    let products = [
        ProductModel(imageName: "product-image", name: "Suntik Steril", price: "Rp. 10.000", stock: "Ready Stok", rating: 5),
        ProductModel(imageName: "product-image", name: "Suntik Steril", price: "Rp. 10.000", stock: "Ready Stok", rating: 5),
        ProductModel(imageName: "product-image", name: "Suntik Steril", price: "Rp. 10.000", stock: "Ready Stok", rating: 5)
    ]
    
    let services = [
        ServiceModel(
            title: "PCR Swab Test (Drive Thru)\nHasil 1 Hari Kerja",
            price: "Rp. 1.400.000",
            location: "Lenmarc Surabaya",
            address: "Dukuh Pakis, Surabaya",
            imageName: "city-image-1"
        ),
        ServiceModel(
            title: "PCR Swab Test (Drive Thru)\nHasil 1 Hari Kerja",
            price: "Rp. 1.400.000",
            location: "Lenmarc Surabaya",
            address: "Dukuh Pakis, Surabaya",
            imageName: "city-image-2"
        )
    ]
    
    var body: some View {
        ZStack {
            NavigationView {
                VStack {
                    GeneralToolBar(leadingButtonAction: {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            showSidebar.toggle()
                        }
                    })
                    ScrollView {
                        VStack(spacing: 20) {
                            InfoCard(
                                title: "Solusi, Kesehatan Anda",
                                subtitle: "Update informasi seputar kesehatan \nsemua bisa disini !",
                                buttonTitle: "Selengkapnya",
                                imageName: "info-image",
                                backgroundColor: Color(hex: "E0F2FE")
                            )
                            .padding(.horizontal, 20)
                            .padding(.top, 28)
                            .padding(.bottom, 46)
                            
                            ServiceCard(
                                title: "Layanan Khusus",
                                subtitle: "Tes Covid 19 \nCegah Corona Sedini Mungkin",
                                actionTitle: "Daftar Tes",
                                imageName: "service-loop-med",
                                imagePosition: .trailing
                            )
                            .padding(.horizontal, 20)
                            .padding(.bottom, 46)
                            
                            ServiceCard(
                                title: "Track Pemeriksaan",
                                subtitle: "Kamu dapat mengecek progress pemeriksaanmu disini",
                                actionTitle: "Track",
                                imageName: "service-loop-image",
                                imagePosition: .leading
                            )
                            .padding(.horizontal, 20)
                            .padding(.bottom, 40)
                            
                            SearchBar(text: $searchText, placeholder: "Search")
                                .padding(.horizontal, 24)
                                .padding(.top, 8)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    CategoryTab(title: "All Product", isSelected: true)
                                    CategoryTab(title: "Layanan Kesehatan", isSelected: false)
                                    CategoryTab(title: "Alat Kesehatan", isSelected: false)
                                }
                                .padding(.horizontal, 24)
                            }
                            
                            HorizontalProductScroll(products: products) { product in
                                print("Product tapped: \(product.name)")
                            }
                            .padding(.top, 8)
                            .padding(.bottom, 40)
                            
                            Text("Pilih Tipe Layanan Kesehatan Anda")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color(hex: "002060"))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, 24)
                                .padding(.bottom, 16)
                            
                            ServiceTypeToggle(selectedType: $selectedServiceType)
                                .padding(.horizontal, 24)
                                .padding(.bottom, 20)
                            
                            VStack(spacing: 16) {
                                ForEach(services) { service in
                                    ServiceItemCard(
                                        title: service.title,
                                        price: service.price,
                                        location: service.location,
                                        address: service.address,
                                        imageName: service.imageName,
                                        onTap: {
                                            print("Service tapped: \(service.title)")
                                        }
                                    )
                                }
                            }
                            .padding(.horizontal, 24)
                            .padding(.bottom, 16)
                        }
                        .padding(.bottom, 24)
                    }
                    .background(Color(hex: "F8FAFC"))
                }
            }
            .disabled(showSidebar)
            
            SidebarMenu(
                isShowing: $showSidebar,
                userName: "Angga Praja",
                membershipType: "Membership BBLK",
                profileImage: "profile-image",
                onProfileTap: {
                    coordinator.push(page: .profile)
                },
                onSettingsTap: {
                    print("Settings tapped")
                },
                onLogout: {
                    print("Logout tapped")
                }
            )
        }
    }
}

struct HorizontalProductScroll: View {
    let products: [ProductModel]
    var onProductTap: ((ProductModel) -> Void)?
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(products) { product in
                    ProductCard(
                        imageName: product.imageName,
                        name: product.name,
                        price: product.price,
                        stock: product.stock,
                        rating: product.rating,
                        onTap: {
                            onProductTap?(product)
                        }
                    )
                }
            }
            .padding(.horizontal, 24)
        }
    }
}

#Preview {
    HomeView()
}
