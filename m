Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993369;
	b=YOPA3zq1FoleKz/ti4nXc9cFvxI4WDOQgJhZYEEeidbRWuAXxfRgyX8InjzQrm4PSu2j
	 Sd/mHe6Bo/B9p5VyagoZkKuS/+c4C2h+7q+CaxSnfQF9B8EC1ay1d96LUMdpBAe58rtIP
	 fQV+GuL+U9dkWbDufDAKmIsQZXrhLl693xGMh9Hi/zPlzSO9oFodkLCT7Kl7rPvSRQqm8
	 ixSZnoG8OUhg2L37CeBtR8wrT3yBK9kheRbZ3Xc3yTp+EmODF7qzGa8PK1VtntDjDiHOG
	 jA9bdO++X0k0Hdy+cqOo6QKfKWnTDiaGL7FYFcDt/Xk9oP48tgVEXlH8ZMruTQXdljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993369;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xY36GGi7iTh9uAFFDv0IsBv3lYJC3wPR0VRpIpDtyKk=;
	b=AEDwkuvCwAvtnGtooG5hLpEe4J/LJq4SZbr2i7afPRJEJVIuSciwYEFsZB9MEw5K1INo
	 +MmVyCwIOgomXG3r4mxYkjzjMHpxrrweAXLF70RHoKIz6Wv9bhRvCWMSVjqEtuqa9Bd35
	 xT3KkWnfYDvCV9VylV8ClCmq8XMdN6+Rpge6siVUyvMPf4KlPYh+KYlsnMuyeMY6Gdq8O
	 afoxqdxDzrdA/tV14QifD0CwbFwIz4HuOx+KdXrtLRix6roofR11aWvXepyXBYUP6MckR
	 0nMeMITeYLGIkbV49Z78ICkIdRZj79WB2HgSQWaKyg+7S5YaAyDvDnnmfaglFgGjPeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ijAhIhAP;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BE326606A31D;
	Fri, 11 Dec 2026 12:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE326606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ijAhIhAP
Received: by mail.simonwunderlich.de (Postfix) id 8C142FA039;
	Fri, 11 Dec 2026 13:49:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796993360;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xY36GGi7iTh9uAFFDv0IsBv3lYJC3wPR0VRpIpDtyKk=;
	b=ijAhIhAP78wutQlPEWT35kqx0hsU7CWCZUPmwiGSl9E7mFCQWBXtHL/HYWeQ6klSjyQf7G
	L/510koxXiya/A5nCgYMXSU8Sb+jc8L/djar0Tpf8lYdTiKtb/3y4DctNfDSwzIE1eZMzZ
	cP8c5WpcDjBJ36F/EECy9Ni5TOJyaaQF2a9CEHEG9Dom2frHjmI1RNwHGxJH/R8P56vinD
	Ll/fUls4Jjr8kTEidEgsygc5RQnw9a1oBksvIpWFx8igHoswYCtT9hrab+or3GZ6bntuMu
	7pVDtD6VV+KGgpqOSdYBizet2+S88wOlqPzv4l4+m0se3soVp/xs/K9QvaFX1A==
From: Benjamin Koerner <bk@simonwunderlich.de>
Subject: [PATCH RFC mt76-next v2 0/2] wifi: mt76: mt7996: spectrum scan /
 IQ capture support
Date: Fri, 11 Dec 2026 13:49:03 +0100
Message-Id: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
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
X-B4-Tracking: v=1; b=H4sIAD/xG2sC/12Oyw6CMBBFf4XM2hpaEB8rExM/wK1h0ZZBaqSQD
 iCG8O+2defy3pl7chYgdAYJTskCDidDprM+iE0CupH2gcxUPoNIRcF5Khj1qAc3toy0tCw/CoE
 HlaljXYDf9A5rM0feHW7XS9IO+4JZnAcof2ca1dMTAjMMlCRkykmrm1CF91A3hobOfaLWxCMtG
 og0/zOYOOOsUjzjIkOtcXcm03b2PdoK3cvoZlshlOu6fgEv9NIw6wAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796993345; l=4036;
 i=bk@simonwunderlich.de; s=20261103; h=from:subject:message-id;
 bh=7VN8FSuR5Z0yzciL9oHW5v6xMJx8Ii7gSyNTBgys5u8=;
 b=wBMoN9O7OE2xhKbB8XNveHcVzt1NR5MzvGbBoCj/Hc55I1wgkPsCOqQ54NOnIgFbhtZDhwQn4
 spr/KAY6HhSAANkwTqKXzdMUyAu5FGo5VFVluf9tqboqKRHvSnKUxNu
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

Thank you very much!

---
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
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c    | 351 +++++++++++
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.h    |  95 +++
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h | 119 ++++
 .../net/wireless/mediatek/mt76/mt7996/spectrum.c   | 666 +++++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7996/spectrum.h   |  76 +++
 include/net/spectrum.h                             |  25 +
 15 files changed, 1359 insertions(+), 38 deletions(-)
---
base-commit: 07b9638ec2cb817327f1ef13e1cb1e5e56de743d
change-id: 20261102-spectrum-scan-4922e8b3b9f6

Best regards,
--  
Benjamin Koerner <bk@simonwunderlich.de>

