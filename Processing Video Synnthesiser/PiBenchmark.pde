// Minimal Raspberry Pi benchmark for Processing P2D.
// Use keys 1-4 to switch tests and compare FPS.

int benchMode = 1;
PGraphics pg;
PShader benchShader;
boolean armLinux = false;
boolean showInfo = true;

final int BENCH_W = 256;
final int BENCH_H = 144;

void settings() {
  size(BENCH_W, BENCH_H, P2D);
  pixelDensity(1);
}

void setup() {
  noSmooth();
  frameRate(60);
  armLinux = isArmLinux();
  surface.setTitle("Pi Benchmark");
  pg = createGraphics(BENCH_W, BENCH_H, P2D);
  benchShader = loadShader("bench.frag", "passthrough.vert");

  println("Pi benchmark started");
  println("Renderer: " + g.getClass().getSimpleName());
  println("Platform ARM/Linux: " + armLinux);
  println("Keys: 1=background 2=2D shapes 3=offscreen blit 4=shader");
}

void draw() {
  background(0);

  if (benchMode == 1) {
    runBackgroundTest();
  } else if (benchMode == 2) {
    runShapesTest();
  } else if (benchMode == 3) {
    runOffscreenTest();
  } else {
    runShaderTest();
  }

  if (showInfo) {
    fill(255);
    textSize(10);
    text("Mode " + benchMode + " | FPS " + nf(frameRate, 1, 1), 8, 14);
  }
}

void runBackgroundTest() {
  fill(255);
  rect(12, 12, 40, 40);
}

void runShapesTest() {
  noStroke();
  for (int i = 0; i < 150; i++) {
    float x = noise(i * 0.13, frameCount * 0.01) * width;
    float y = noise(i * 0.19, frameCount * 0.01 + 100.0) * height;
    fill((i * 17) % 255, 180, 255);
    ellipse(x, y, 8, 8);
  }
}

void runOffscreenTest() {
  pg.beginDraw();
  pg.background(0);
  pg.noStroke();
  for (int i = 0; i < 120; i++) {
    float x = noise(i * 0.09, frameCount * 0.01) * pg.width;
    float y = noise(i * 0.12, frameCount * 0.01 + 50.0) * pg.height;
    pg.fill((i * 29) % 255, 200, 255);
    pg.rect(x, y, 6, 6);
  }
  pg.endDraw();
  image(pg, 0, 0);
}

void runShaderTest() {
  benchShader.set("u_time", millis() / 1000.0f);
  benchShader.set("u_resolution", (float)width, (float)height);
  shader(benchShader);
  rect(0, 0, width, height);
  resetShader();
}

void keyPressed() {
  if (key == '1') benchMode = 1;
  if (key == '2') benchMode = 2;
  if (key == '3') benchMode = 3;
  if (key == '4') benchMode = 4;
  if (key == 'i' || key == 'I') showInfo = !showInfo;
}

boolean isArmLinux() {
  String osName = System.getProperty("os.name", "").toLowerCase();
  String osArch = System.getProperty("os.arch", "").toLowerCase();
  return osName.contains("linux") && (osArch.contains("arm") || osArch.contains("aarch"));
}
