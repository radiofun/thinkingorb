import SwiftUI
import Combine

public struct ThinkingOrb: View {
	public init(){}
    @State private var phase : CGFloat = 0
    @State private var progress : CGFloat = 0.5

    let timer = Timer.publish(every: 0.01, on: .main, in: .common).autoconnect()

    public var body: some View {
        GeometryReader { proxy in
            let side = min(proxy.size.width, proxy.size.height)
        ZStack{
            Color.indigo.mix(with: .black, by: 0.8)
                .ignoresSafeArea()
            ZStack{
                RoundedRectangle(cornerRadius: side)
                    .foregroundStyle(.blue)
                    .frame(width:side/2.5, height: side/2.3)
                    .blur(radius: side/14)
                    .rotationEffect(Angle(radians: progress * 40))

                RoundedRectangle(cornerRadius: side/2)
                    .foregroundStyle(.white)
                    .frame(width:side/4,height: side/4.5)
                    .offset(y:-side/20)
                    .blur(radius: side/16)
                    .blendMode(.softLight)
                    .rotationEffect(Angle(radians: progress * 20))
                    .offset(y:-side/36)
                    .rotationEffect(Angle(radians: -progress * 40))

                RoundedRectangle(cornerRadius: side/15)
                    .foregroundStyle(.white)
                    .frame(width:side/6,height: side/8)
                    .offset(y:-side/12)
                    .blur(radius: side/14)
                    .blendMode(.softLight)
                    .rotationEffect(Angle(radians: progress * 5))
                RoundedRectangle(cornerRadius: side/24)
                    .foregroundStyle(.white)
                    .frame(width:side/10,height: side/8)
                    .offset(y:-side/14)
                    .blur(radius: side/10 + (side/10.0*sin(progress)))
                    .blendMode(.overlay)
                    .rotationEffect(Angle(radians: progress * 5))

                RoundedRectangle(cornerRadius: side/24)
                    .foregroundStyle(.white)
                    .frame(width:side/15,height: side/12)
                    .offset(y:-side/14)
                    .blur(radius: side/30)
                    .blendMode(.softLight)
                    .rotationEffect(Angle(radians: progress * 5))

                RoundedRectangle(cornerRadius: side/40)
                    .foregroundStyle(.cyan)
                    .frame(width:side/50,height: side/26)
                    .offset(y:-side/14)
                    .blur(radius: side/20)
                    .blendMode(.darken)
                    .rotationEffect(Angle(radians: progress * 5))
                    .offset(x:-side/99, y:-side/99)

            }

            Text("What is your mind?")
                .foregroundStyle(.white.opacity(0.8+CGFloat(0.2*sin(progress*10.0))))
                .offset(y:side/2.5)
                .font(.custom("Avenir", size: side/25, relativeTo: .largeTitle))
                .bold()
                .shadow(color: .white, radius: side/30)

        }
    }
        .onReceive(timer) { _ in

            phase += 0.0005
            progress = sin(phase)
        }
    }
}

#Preview {
    ThinkingOrb()
}
