Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519082;
	b=MlUZxw89nP5DakdPr17ZVG2bzoizQS6YWzgQ5h55A9KaQkMVu20JHOVkPI3oHnOiHqsR
	 UDxiE5SGGZiJZmvpexNxVPYJtXt7RUDcHV5YfZ+BZGNX4XgViyh8lOcHmNI57qjmjcmYh
	 9i8S2EXqEVbiwUusmWdTk9mmcKS5i57vcRzY0yjfYdfcKc0ZzVjeB+YaMYIP4tTV6FFXZ
	 ArOzMB4EXvRBEGS0cD6g98IqlxzobtKfTUvsrGXhLQ7EYqHpT7IvtyBUGWjihoUO136jM
	 LaG1zNlW1zh5DO/p4bzUsxPR2Y2cJur3QrLiGDSk1pjK68qEP//uBuLD32+ykuSQv2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519082;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IZMzX9Xd6DFXN4xOZRHR4Pmt1i44texyRPgrSUrT55k=;
	b=zmGNQjcnVVzLIBM7q70sGjDr3BM3Rj+UP1Xu6kH5X1lS3H8B7v3FgY4WXeJeFLRtz0iG
	 3mmOWHWf75/VqvTsnNVaujPB0rbMzaGzkoy/P+04wnghzW2yu3YeJ/ot2vCx2rofQObqP
	 C9wzVv5UC/48svIJlbyESHLNstDOYhiBzHb20zZixkjZJKA5xGx2nfGK1hzvxuqT7PKzF
	 DO8DY4dWJDqAleiqCn8rc1EmUbGIX20rU/IOnWWQ0UUoKmkaCpB4YRSrWAzMgCAC74pj+
	 NYlLIOlPRLljzjvYSk5EYHzwRPs0ikSSN1r7XYBucxMgy9h4bP/5w0llEEcK2r4okyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=iWtIANYL;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CAD58606A31D;
	Thu, 17 Dec 2026 14:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=iWtIANYL
Received: by mail.simonwunderlich.de (Postfix) id 48709FA039;
	Thu, 17 Dec 2026 15:51:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1797519073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IZMzX9Xd6DFXN4xOZRHR4Pmt1i44texyRPgrSUrT55k=;
	b=iWtIANYL43r1cwHCpIrBEg8hK9gc1XEe+AOKHzzq6TqLRCtlelM+dvgxECHAra2qIRxoaN
	Ng1vVzv+HFIFIBm2E2Q1rinuUPqapvoeS03La53F0j4TtWc7x5iFRYXM2iBEInUs0PKq/7
	U45nIXWbvnBYV3LlzgxbOwSAKNOrB7RmYm8iTAldiNArdp/qDTklvqVE5UHK+ZfZ25hFLl
	2Ns8/EK+taakV4NTYXnV+06skntrqhT2uKzgFrDkJfNDgQpOO6MHq6XREIsTtYV6kqNCIQ
	V4Z37VpaZujWw/9qun2SEyMNVsny6Sh9o7/qNVVV+h21YeYuI9yhf6Oojd0vEw==
From: Benjamin Koerner <bk@simonwunderlich.de>
Subject: [PATCH mt76-next v3 0/2] wifi: mt76: mt7996: spectrum scan / IQ
 capture support
Date: Thu, 17 Dec 2026 15:50:20 +0100
Message-Id: <20261217-spectrum-scan-v3-0-b34bea961cd2@simonwunderlich.de>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAKz2I2sC/22OzY7CMAyEXwXljFHtlvBz4j0QhyY126xoWsVtA
 aG+O0m4rNAeZ8bzjV9KODgWdVy9VODZiet9FOV6pWxb+x8G10StqCCNWBDIwHYMUwdiaw/VgYj
 3pjSHq1axMwS+ukfmnVU37jR4fozq8olkMr+xnXjp2NTCYELtbZusdJ7s1snYh2d+acZMyutUV
 F/rMwJCY7BEKtla3p7Edb2/T77hcHO23TSct2f6g0H8xhAUsIsZ231Vac3/YpZleQMHv/2vLgE
 AAA==
X-Change-ID: 20261102-spectrum-scan-4922e8b3b9f6
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 ath10k@lists.infradead.org, ath11k@lists.infradead.org, 
 sw@simonwunderlich.de, se@simonwunderlich.de, 
 Benjamin Koerner <bk@simonwunderlich.de>, 
 Harshal Gohel <hg@simonwunderlich.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797519058; l=4704;
 i=bk@simonwunderlich.de; s=20261103; h=from:subject:message-id;
 bh=TjHOF6Ryg27ck1ZBry93eez+CPDoxrW/9JwAFl7T3gc=;
 b=apQJQxyi+UGL0bY/Qq9W/XWSrJGmuX40p6Sqxmb2GRnzsvUWi0LAdEGCB6RHIwk/1HgKeFZHL
 xcG0V4IA3P3C9pMgnyrrvnot9shLPPYJv6DSDym91/RXqmvlG8k++bv
X-Developer-Key: i=bk@simonwunderlich.de; a=ed25519;
 pk=Dd/DPZ82OeVumY2cEyhZKmp8gPSUlDQq4ZNsviCZcss=

The firmware for mt7996 wifi chips can capture baseband IQ samples using
the SPECTRUM UNI command (0x30). The mt7996 driver doesn't make use of
it yet.

Similar information is exported by ath wlan driver family through their
spectral scan feature. Unlike mt7996, the ath firmware doesn't provide
IQ samples but already the result of an FFT.

The first patch makes the TLV-based format for spectrum capture data
reusable by moving it to a separate header file.

This patch has been compile-tested: Comparing all object files inside
drivers/net/wireless/ath with ./scripts/objdiff before and after this
patch shows no changes.

The second patch then implements the spectrum scan / IQ capture feature
for mt7996 (reusing the TLV-based format originating from ath). This
feature is exposed via debugfs.

This patch has been tested on a board using the MT7988A SoC and MT7996
Wi-Fi chip with a recent OpenWrt kernel (backporting took place as
necessary). However, the patch should just work fine in the normal
kernel tree.

The captured data are raw I/Q values. To get actual spectrum data, an
FFT can be performed in userspace. For that purpose, FFT_eval is updated
alongside this series' development at
https://github.com/simonwunderlich/FFT_eval/pull/25.

As this is my first patch submission to the Linux kernel, I am very
glad for any feedback in order to improve this patch.

Thank you very much for all feedback so far!

---
Changes in v3:
- Remove `RFC` prefix.
- Fix `#include`s and include guards in first patch.
- Explain affected ath drivers have been compile-tested.
- Fix erroneous bounds checking when copying samples.
- Send MCU commands as MT76_MCU_CMD_READ as they don't alter firmware
  state.
- Synchronize relay reset by locking the inode.
- Fix other warnings from Sashiko.
- Link to v2: https://patch.msgid.link/20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de

Changes in v2:
- Share TLV definitions with ath spectral scan.
- Set gain dB value (according to list of possible dB values) instead of
  using names `auto`/`high`/`mid`/`low`. Also make `auto` gain
  inaccessible as there is no way to know the real gain dB value which
  makes the captured data impossible to accurately evaluate.
- Allocate buffer for capture header and data. Emit whole capture
  including header and data using singular relay_write().
- Fix varous warnings by Sashiko. Notably, don't stop on MT76_RESET
  which fixes capture randomly stopping while running an iw scan.
- Link to v1: https://patch.msgid.link/20261204-spectrum-scan-v1-1-db13123ecce5@simonwunderlich.de

To: Jeff Johnson <jjohnson@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Toke Høiland-Jørgensen <toke@toke.dk>
To: Johannes Berg <johannes@sipsolutions.net>
To: Felix Fietkau <nbd@nbd.name>
To: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
To: Shayne Chen <shayne.chen@mediatek.com>
To: Sean Wang <sean.wang@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-wireless@vger.kernel.org
Cc: ath10k@lists.infradead.org
Cc: ath11k@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org

---
Benjamin Koerner (2):
      wifi: make ath spectrum capture format reusable
      wifi: mt76: mt7996: implement spectrum scan / IQ capture support

 MAINTAINERS                                        |   2 +
 drivers/net/wireless/ath/ath10k/spectral.c         |   4 +-
 drivers/net/wireless/ath/ath11k/spectral.c         |   4 +-
 drivers/net/wireless/ath/ath9k/common-spectral.c   |  14 +-
 drivers/net/wireless/ath/ath9k/debug.h             |   2 +-
 drivers/net/wireless/ath/spectral_common.h         |  31 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mcu.h   |   2 +
 drivers/net/wireless/mediatek/mt76/mt7996/Makefile |   2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/init.c   |   4 +
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c    | 358 +++++++++++
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.h    |  96 +++
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h | 119 ++++
 .../net/wireless/mediatek/mt76/mt7996/spectrum.c   | 684 +++++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7996/spectrum.h   |  76 +++
 include/net/spectrum.h                             |  31 +
 15 files changed, 1391 insertions(+), 38 deletions(-)
---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261102-spectrum-scan-4922e8b3b9f6

Best regards,
--  
Benjamin Koerner <bk@simonwunderlich.de>

