Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633864;
	b=aywxgbsoAsZehiWqB9PVDaPhBfpX8wW0fUInF+8Wu6bmns8HgJcIOx6xRMT/6V7FIbRE
	 Uwmqjftz/cVd7xQwV88sRWfAEQ6d0Don2N+Xo5tv1g1UN6W3opCQuGXxKFNClTI/B/F/J
	 qOluNbu8We4GM7aqZPvJ/zygK6NUfR6hBPRY4ME4x6PuxaPqZ5erNvfvXrssCuH4Rgr+S
	 O+tJLDTQ0qUKlxZrCw5MikLwiyUaBHDe5bo6NT1NpwuvA/KALSHHlH6NtLchd3ocXdkU5
	 5PBo/kwf3GzCgPMO2hGkrt7cpQmtrThmomIfY8mKPHMAdzLnpPDUEi5DsIXePs7YWVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633864;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KnTi7ofR6ZvoKGL/S41ht8/up4kMm8qij86kHiQa704=;
	b=rb+TJZ7J4HZBe8/dY/ZwFQk+YtOqyMtKfOPmEFDo7uB+sDp1foyv5B1QJTYdteAOhHHz
	 EkmP2bs08UVfWOV43wxOkIn1NTi9xcSSnvHi4oRRuGEDAbvGKdyDsPJR88ZfApkxDwAAo
	 RolwghKp2e5h2hpD/j4CPRC93zKQe4LwNiDaiY9QIY7GoQAay41LgfZ/IiCz7s+J/brGr
	 KpJN4JvzNjZqn4u1PQWgSbqqUhaI6GpZLwtxlNdL9O8jz7tq2N7ZCJpsP0MJwg16GxkUT
	 WMbOpcIMQuq/8NN0j8/uKVTrrPtwguDy3chbBGh2KWcjIqGQOEYYl4eEKqdMFPJHqtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwX6RLCh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B954606A32F;
	Fri, 18 Dec 2026 22:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwX6RLCh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797633864;
	b=pq8nnxaLE1zPI+errYJ8m4OrbvAHtVrtSchfenaO4vguMaHATSilamEHxMTopgieGBwk
	 fz7N9WnTMHHKh9ouIya4W4ahn1LwdUVWZSL78djIlfs7SINduitOQuf90B7le5ka2fcP8
	 DLovZqaByCNpIJTuzGtYpuSqnOw2AG6YfnXXwOAEZHH4VvVf9URgrxATDxWQ9NMQr0yil
	 wR0HcnRKZHRqqwd6codjM8BxTpwfjte/8dwGOdW0JLx9bAl05uVCOlzAVZ8tArQQhryfY
	 sY0m3Mau9u/Vr9SZCLlxP2ZS8sqZ0eoQlSXilgHoAZdeZhwPM7zyjif15K/1F4c7jLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797633864;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KnTi7ofR6ZvoKGL/S41ht8/up4kMm8qij86kHiQa704=;
	b=P/JM4vUBwSlONW8gQlrysLOBcKv2OM8GMBlpaRGOVLS8tBk6G+qpqDlOmCuc5OcBtQCd
	 0kYl2bXndVgskVo0eknfj0KByx9C0lk3DjEC9mvd4pzgrrqMIziBN47YqPhYhDixDnZtI
	 NuDUxaAcvEQJUFn22Uz1CqOJarxK7X8hMKypibhaszmiZzNK+PZQUqfueoNdDSTJInGFK
	 ES14k3ThATLLwAD5sPgzRsQCtV9x6ZByH71ROrI9snp0vVMyHcIY/o+QA8q3KNDmdan+l
	 vP4yHrHGgI9WRHNSwYjeh6LoK5alDbeDSydRrrdFriyU5gx+LXF6a8fkBF3DmD3FHdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 72FA91F000D9;
	Fri, 18 Dec 2026 22:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633864;
	bh=KnTi7ofR6ZvoKGL/S41ht8/up4kMm8qij86kHiQa704=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XwX6RLCht7YBnMN/NVGaYnZ7L4PZ5hmsXLPt+GN8tahgIe3VPJqQ+g28hDdgoQbBg
	 D53N+oBUJfwfDd1XqvnAfsTgobj2N8H2gFkd1xPDHCuMWBJzQWBeh6sKhV4MUz4OPg
	 OSYKZEuqDXjIpW1nvjP05lVwystd2rnc2WsAbidhR0lpN8/LnJkp6x4y/pbfJATQwE
	 n9LjGBuVlsetP09aC8Srpy5EmiMvNva7ToL1tJhpZRhWvgLNRIw9aSXh5iYDTih/gB
	 rgU6KyBfgETbZI8YH9Kv1TckaHDdGBCT+jt7GG4czuNoav9L3Zau4n20d8NcpaOoAX
	 sxrAnQRfv5NDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C77285552A;
	Fri, 18 Dec 2026 22:44:22 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Subject: [PATCH mt76 0/2] wifi: mt76: do not fail a ROC cancel
Date: Fri, 18 Dec 2026 17:44:22 -0500
Message-Id: <20261218-b4-disp-8829d1e7-v1-0-caf25d4010f6@proton.me>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBAFf4Xs2U3YRmnrrxgPQB+wJiLpojEh/
 LtVjzPJzEaGrDA6VxtlvNT0MReQQ0X91M4jWFNhcrVrxEng7shJbeEQXEwCzwExoj15DxEq2ZI
 x6Pu3vNB99Q1d/9ae3Q39+r3Rvn8A/daZuHoAAAA=
X-Change-ID: 20261218-b4-disp-8829d1e7-8e99ea577e11
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Leon Yen <leon.yen@mediatek.com>, 
 Quan Zhou <quan.zhou@mediatek.com>, linux-wireless@vger.kernel.org, 
 Deren Wu <deren.wu@mediatek.com>, Viktor Pashaiev <w.paszajew@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797633862; l=2970;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=uEN68/tz9YxEog/+yVJu+wT1TfwSgEWCJDQB6iXZs9k=;
 b=p2DYSfeRbDArzF13172cLP5m+C0G4CxqVBWnbksVC9peXx8nNAo5SgdW0XktO0CUX0EJazXud
 FtHPp3ugqDCDOb8jlqyqTrPftbgy9VT1YocV3jZpuTjUAHvlCjf87EL
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me

The cancel_remain_on_channel ops of mt7921, mt7925 and mt7615 drop the
driver's ROC state, then return the error from the firmware abort
command. On an error, ieee80211_cancel_roc() hits its WARN_ON_ONCE and
keeps the ROC on its list. mt76 does not report the end of that ROC
later. The next scan on the wiphy is then deferred: it is accepted but
never ends. Later scans get -EBUSY. The ROC ends when its interface
goes down, when the system suspends, or when a second cancel comes.

f04bac59c8c6 made mt792x report the end of a ROC that the driver drops
on its own. A ROC that mac80211 cancels gets no report. As
a5d0fd9d9799 puts it, "ieee80211_cancel_roc() ends the ROC itself".
That holds only when the op returns 0.

  1/2  mt7921 and mt7925: send the abort and return 0 whatever it
       returns. Its notes have the mt7921u results, before and after
  2/2  the same change for mt7615, whose ROC ops exist only with the
       MT7663 offload firmware. By inspection, not run

2/2 has no Cc: stable because no part of it was run.

Other cancel ops already return 0. mt76_cancel_remain_on_channel(),
used by mt7996, always does. iwl_mld_cancel_roc() in iwlwifi logs a
failed command and returns 0.

Viktor Pashaiev's patch [1], for a deadlock on disconnect, makes
mt7921_abort_roc() and mt7925_abort_roc() return 0 once MT76_REMOVED
is set. A failed command transfer does not set that flag, so his
patch does not change this case. 1/2's notes have a run with his
mt7921 hunk. His patch and this series change different functions.

Tested on a software model of the MT7921U (raw_gadget on dummy_hcd),
under KASAN and lockdep. The kernel is 7.4-rc7, built from mainline at
93204efc930b with its own cfg80211 and mac80211. I built the mt7921u
modules from the mt76 tree (github.com/nbd168/wireless, branch mt76) at
5b05cc15b1f4, with and without the series. A modified dummy_hcd makes
the abort fail with -EPROTO. Before the series, the cancel returns
-EPROTO and the WARNING fires. The next scan never ends, and the one
after it gets -EBUSY. With the series, the cancel returns 0, and the
scans work.

Not tested: a real adapter, PCIe, SDIO, suspend, mt7925 and mt7615.
W=1 and sparse on the whole mt76 directory, mt7925 and mt7615
included, print no warning with or without the series.

[1] https://lore.kernel.org/all/20260927180415.1498019-1-w.paszajew@gmail.com/

---
Bryam Vargas (2):
      wifi: mt76: mt7921, mt7925: do not fail a ROC cancel
      wifi: mt76: mt7615: do not fail a ROC cancel

 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 6 +++++-
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 7 ++++++-
 3 files changed, 16 insertions(+), 5 deletions(-)
---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261218-b4-disp-8829d1e7-8e99ea577e11

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


