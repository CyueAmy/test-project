// ==========================================
// AI助手 - 打字指示器组件
// 文件: entry/src/main/ets/components/TypingIndicator.ets
// ==========================================

// 打字动画指示器：AI思考中时显示的跳动圆点
@Component
export struct TypingIndicator {
  @State dot1Scale: number = 1.0;
  @State dot2Scale: number = 1.0;
  @State dot3Scale: number = 1.0;

  aboutToAppear(): void {
    this.startAnimation();
  }

  private startAnimation(): void {
    const animateDot = (dotIndex: number, setter: (v: number) => void) => {
      const delay = dotIndex * 150; // 每个点间隔150ms
      setTimeout(() => {
        setter(1.5);
        setTimeout(() => {
          setter(1.0);
          setTimeout(() => {
            // 循环
            animateDot(dotIndex, setter);
          }, 150);
        }, 300);
      }, delay);
    };

    animateDot(0, (v) => { this.dot1Scale = v; });
    animateDot(1, (v) => { this.dot2Scale = v; });
    animateDot(2, (v) => { this.dot3Scale = v; });
  }

  build() {
    Row({ space: 6 }) {
      // 三个跳动的圆点
      Circle({ width: 8, height: 8 })
        .fill('#FF4444')
        .scale({ x: this.dot1Scale, y: this.dot1Scale })
        .animation({ duration: 300, curve: Curve.EaseInOut })

      Circle({ width: 8, height: 8 })
        .fill('#FF6666')
        .scale({ x: this.dot2Scale, y: this.dot2Scale })
        .animation({ duration: 300, curve: Curve.EaseInOut })

      Circle({ width: 8, height: 8 })
        .fill('#FF8888')
        .scale({ x: this.dot3Scale, y: this.dot3Scale })
        .animation({ duration: 300, curve: Curve.EaseInOut })
    }
    .padding({ left: 14, right: 14, top: 10, bottom: 10 })
    .backgroundColor('#F0F0F0')
    .borderRadius({ topLeft: 4, topRight: 16, bottomLeft: 16, bottomRight: 16 })
  }
}
