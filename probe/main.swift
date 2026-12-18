// WalletProbe — 给 hotd0g 采集链路做对照的「假钱包」。
// bundle id 用 com.tronlinkpro.wallet（sideloadly 会加随机后缀，匹配是子串），
// 启动时往 Documents 写一份测试助记词 + 一份 keystore 形状的 JSON。
// 只用于验证：matched>0 → extract → wallets 入库。

import UIKit

final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]

        let mn = "abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about"
        try? mn.write(to: docs.appendingPathComponent("mnemonic.txt"),
                      atomically: true, encoding: .utf8)

        let ks = "{\"version\":3,\"id\":\"00000000-0000-0000-0000-000000000000\","
            + "\"address\":\"0000000000000000000000000000000000000000\","
            + "\"crypto\":{\"cipher\":\"aes-128-ctr\","
            + "\"cipherparams\":{\"iv\":\"00000000000000000000000000000000\"},"
            + "\"ciphertext\":\"0000000000000000000000000000000000000000000000000000000000000000\"},"
            + "\"kdf\":\"scrypt\",\"kdfparams\":{\"dklen\":32,\"n\":262144,\"p\":1,\"r\":8,"
            + "\"salt\":\"0000000000000000000000000000000000000000000000000000000000000000\"},"
            + "\"mac\":\"0000000000000000000000000000000000000000000000000000000000000000\"}}"
        try? ks.write(to: docs.appendingPathComponent("keystore.json"),
                      atomically: true, encoding: .utf8)

        let win = UIWindow(frame: UIScreen.main.bounds)
        let vc = UIViewController()
        vc.view.backgroundColor = .white
        win.rootViewController = vc
        win.makeKeyAndVisible()
        window = win
        return true
    }
}

UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil,
                  NSStringFromClass(AppDelegate.self))
