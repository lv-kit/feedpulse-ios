import { mobile } from '@e2e-dev/mobile';
import type { E2EConfig } from 'e2e';

// ../Example アプリ（bundle id は dev.feedpulse.example）に対して実行する。
// 先に Example をシミュレーター向けにビルドし、インストールしておく。
// 検証するのはピッカーの動作だけで、Feedpulse のサーバーには接続しない。
// E2E_IOS_DEVICE にシミュレーターの名前か UDID を渡すと、そのデバイスで実行する。
export default {
  tests: 'tests/**/*.e2e.ts',
  workers: 1,
  targets: [
    {
      name: 'ios',
      engine: mobile({
        platform: 'ios',
        device: process.env.E2E_IOS_DEVICE,
        session: 'feedpulse-ios',
      }),
      app: { bundleId: 'dev.feedpulse.example' },
    },
  ],
} satisfies E2EConfig;
