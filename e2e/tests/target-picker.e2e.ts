import { test } from '@e2e-dev/mobile';
import { expect } from 'e2e';

// Example アプリの該当箇所ピッカー（Feedpulse.pickTarget）を検証する。
// Feedpulse のサーバーには接続しない。

test('起動直後は未選択で、操作できるボタンが表示される', async ({ app, screen }) => {
  await app.open();

  await expect(screen.getByText('（未選択）')).toBeVisible();
  await expect(screen.getByRole('button', '該当箇所を選ぶ')).toBeVisible();
  await expect(screen.getByRole('button', '2秒後に選択を中止')).toBeVisible();
});

test('ボタンを選ぶと、その要素の id が結果に出る', async ({ app, screen }) => {
  await app.open();

  await screen.getByRole('button', '該当箇所を選ぶ').tap();
  await screen.getByRole('button', '購入する').tap();

  await expect(screen.getByText(/checkout_button/)).toBeVisible();
});

test('入力欄を選ぶと、その要素の id が結果に出る', async ({ app, screen }) => {
  await app.open();

  await screen.getByRole('button', '該当箇所を選ぶ').tap();
  await screen.getByRole('textbox', 'Email').tap();

  await expect(screen.getByText(/email_field/)).toBeVisible();
});

test('選択中に中止すると、結果が cancelled になる', async ({ app, screen }) => {
  await app.open();

  // ピッカーの全面オーバーレイがタップを受けるため、先に中止を予約してから起動する。
  await screen.getByRole('button', '2秒後に選択を中止').tap();
  await screen.getByRole('button', '該当箇所を選ぶ').tap();
  await expect(screen.getByText('結果: 選択中')).toBeVisible();

  await expect(screen.getByText('結果: cancelled')).toBeVisible();
});
