//
//  AppDelegate.swift
//  sdk_ios_swift_sample
//
//  Created by Lyra Network on 19/09/2019.
//  Copyright © 2019 Lyra Network. All rights reserved.
//

import LyraPaymentSDK
import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

  func application(
    _ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    //FIXME: Change by your public key
    let publicKey = "<REPLACE_ME>"

    //FIXME: Change by the right REST API Server Name (available in merchant BO: Settings->Shop->REST API Keys)
    let apiServerName = "<REPLACE_ME>"  // without / at the end, example https://myapiservername.com

    do {
      
      //Initialize Payment SDK
      try Lyra.initialize(publicKey, apiServerName)
    } catch {
      //TODO: Handle Payment SDK initilization error
    }
    return true
  }

  // MARK: UISceneSession Lifecycle

  func application(
    _ application: UIApplication,
    configurationForConnecting connectingSceneSession: UISceneSession,
    options: UIScene.ConnectionOptions
  ) -> UISceneConfiguration {
    return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
  }

  func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
  }

}
