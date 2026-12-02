Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207674;
	b=G0ZkfzZNx6pWU9ca7Gcqa1m4In5/k9mvIVpuK3Ic6lapU225fj94EAgz7s+UtRlFAnF1
	 Hy8sLvquaRiokgajAbUuM5mDnP8bGodCpv107nVVTAe+x++h8nmp5iCc76P9TjuppIbq+
	 6+hfAXfiPZmk1wuExUwuqj1f3T01TjcW9W+xQf637vBkCNm8tnV225xq+M9QX7v5lmWQ0
	 z5vH9FviwMQLdagXYKzMhfcfqDXwiNl57O2S4ReR5MuaP1I2Zo6CUy04Ulf8x0a7gsiCo
	 GaSkwMPixSkKM3ggXXeyahmsjVwi6Fl7NqkUZyJw9FXg7hF+G/SvMX7aDzezGFbGXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WgECSR1CjPJybT40xgyVefg3wsCBe/MtSQkThvWmX2Y=;
	b=Q+Dp/Zzpf7naVpN28SjDa3PM4I8QZuKzH74waj6g2JuXQ9ddBujmKB5zX0WCB/kBzBf4
	 rxb62xamkWoyT/sXHrjXZeOzZkKcMRgYxpIwp5vZbi2NJ1A1T2llZFQw2GaPDDN7QTv/a
	 wGELKzBN5+2V22ixZxHErYoPQFdsfL0v4fGfJ9teHfOpQS7nXCzmUUQvTbngmGkblNcmj
	 Y0diN7t7/zWKVkVymfNlHHS/OVU+7wzFsAL8+cg3Jdm4aNw+g2xbKiJ+AiyQ5zLdhlKH3
	 ueZeAtKR+W/qQPXUfIBe8F63Ganm50wEuQo2cNw9pltCnQADiMESEUlvyMHuBXzxc+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HVNAwttH;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D01A606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D01A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HVNAwttH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so111511915e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207672; x=1796812472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WgECSR1CjPJybT40xgyVefg3wsCBe/MtSQkThvWmX2Y=;
        b=HVNAwttHkRimepVSausuey41qBePR3GTbo2ed+RlSdOzG52scibVU35bmDbYCCD5ce
         ktp5TwFENsNKIA3PT9ttCg3aL6KSm5juVj+iLKvrq1lLZDSe3lpLWi8/B53PEl7riSbr
         tW+tznKAFGKH6TkfLUUCbLczSLmXi/m88Jexhwoc2PPoGrICd/GRJgDK7lQI0llS87TL
         NmrRIxG9X9R3i4iJWw++Jv3R3wcymkyPvdy9WhlI6UzXUjueJsZChmWJJNIBqcuI74qH
         cF2x3lHvMtrnelZUaq5EQHyjRElIcxtKMazx2SstnqaM4oJQIjdSKkPohtKr6v9YEucj
         JaNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207672; x=1796812472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgECSR1CjPJybT40xgyVefg3wsCBe/MtSQkThvWmX2Y=;
        b=Ug4vjoieNIcpmCeHmEXW9WtAwGqo/v+SRntHNGTFTPA9CW3+mAGNFX0QmEd5dV37AU
         RBFkj4+6gCihFUbys98OKN/DzszoJq/fmM9cli4rUGfcUx+NzNtCP/wHibPmHcx+ktEX
         wRpvhPki+OonGFq+qs5LGM++HgfRSz2ohB6ImVM1TrBIbfbJ9FqbN3dCRuNv25T1N/sW
         58r6UIUZ4MATYpVc4s3Iacq5d/vVzOWpkYPulDaNjLLdRYYi/xbxwW4dH43WbxsRiI7L
         29beB9gRVB/4JCxEHrIn6jAH8TM60Vk0Q7OpTkEut07fP3BOOTKsnGspMt1uyPsztlLl
         TLHQ==
X-Forwarded-Encrypted: i=1; AL+hErH24u0bb5f3LM4RnuqQ5/agNdTwhFTbX20c2wMTPIJzbyrNC+4dGPL1QJEsqepS7K89edpVBdK3OY5VCSQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uqpBu6IWaKAj+KXyKTaKGysrKbi5BVeN4WxUEulXAzyF8KKc9
	W7zkg1Inqm+NxcVED88xir0vpq29tO+3PChy6o7djg4P7ENAXuGQJDl5SRhkMcvt96Y=
X-Gm-Gg: AZFdTZfdDX8IbwNziQiXlPnE0dPdsOmeYmZZCb7cB5ufoVC4hhPR9fiW/JL2U2EEf5L
	MGWvQ2B+SWVEfXpsJ8aTeRN38CnZ1hrj7C8PqkpuXVPvyvUNEGnZ10Q0BLkxjP/v5M1nBu0De/E
	HoKTk9/j4uFALB1jTHQkh4TBSC+trro3u5nX9yP/KpnQpyLCOmoAeV5/RqNoiyd3972pp+67y/P
	Tb4ldrBUYkZXwXF92H5xCHfaSerw7oyBMTaiazpz7+62jvt1lBaci+pAZdtAOqFMs+DvsHy3kDZ
	wkIWI7REu6Hm1ENvisA3/R9XWkAq08l6b/Kw1bs+TskViC+1mkwY0fCLJy6N0bsXURmoWHtN6/I
	OeVXITzaUJVzOiCtLbjIUpQ2HwgDtojjketh8CN7nQMS4NcsJeXfC7CHwJ0m4ShrJ5YMUOyC9+N
	2ZKsKlUk+bnLgF5S8KT4ie+31+Mf5u7Dq24IkHVQVPxTWAu9HrzZsp1oXWXVmXPwSuuUIX1F6w1
	E9jVaowG60Ga5cNyc1MSflr7Y6ehs7uKtZF5Oe6XDYrHzoKxEQAVa3f6T4BZEdnKzt7DjdpT4bU
	uIh3h5AeMzomYfFvEhBuk/GMhzGkzQBkNWYFh4RpqSdJoYPV4X1xa/OxxgATI8W7HWfXadfEZj+
	ClNLE4gMi1JynXvX2/4kN9JJMyREiIcZjUykCtXFekNA/le+0oOcJDEalmzwxTCk4QBd7VROv91
	PNrP6TmtVpvRcZ7RVXO7iUpYMoirnk0FZ/lcpdvzqKBtF/Igo3Llg2BNq6n2DkS4lOzQ==
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bb8881a890mr822627565e9.22.1796207672321;
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm198556925e9.7.2026.12.02.02.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed,  2 Dec 2026 11:34:19 +0100
Message-ID: <20261202103431.3727508-1-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The XRadio XR819 is a 2.4 GHz 802.11b/g/n SDIO chip found on Allwinner
boards such as the Orange Pi Zero. XRadio likely bought the IP from
ST-Ericsson: the XR819's host interface is based on the WSM interface
of the CW1x60, and it reports the CW1x60 hardware revision. This series
therefore adds it to cw1200 rather than adding a new driver.

Patches 1-5 fix existing cw1200 bugs. They do not depend on the XR819
changes and carry Fixes: tags:

  1  a double debugfs removal on unbind
  2  SDD elements read without length checks or unaligned access
  3  SDIO transfers from stack buffers
  4  GPIO interrupt setup not unwound on error
  5  mac80211 unregistered after the interrupt is freed, so every
     unbind of an associated device ends with "stuck in firmware,
     killing BH"

Patches 6-7 add the vendor prefix and a binding for the SDIO function,
with an optional GPIO interrupt, clocks, supplies, and MAC address.
Patches 8-11 add the XR819: a first-stage loader written to SRAM before
the usual firmware download, two preparatory SDIO probe cleanups
(per-device platform data storage and checking sdio_enable_func()/IRQ
subscribe errors), and the XR819 SDIO support (ID 0020:2281 and card
reset on probe so that the device can be bound again after an unbind).
Patch 12 takes over the orphaned driver as Odd Fixes, as I presume
someone needs to do it?

Changes since v2:
- dt-bindings: xradio,xr819: add optional clocks (xtal, lpclk) and
  external supply properties (Conor Dooley).
- Rename open firmware files to xr819/boot_xr819_open.bin,
  xr819/fw_xr819_open.bin, and xr819/sdd_xr819_open.bin to avoid
  colliding with vendor firmware files installed on existing
  distributions (Pablo Mazzini).
- Carry Reviewed-by tags from Ulf Hansson on patches 9-11.

Changes since v1:
- Remove "Prepared with ..." lines from individual commit messages
  (keep AI tool disclosure here in the cover letter).
- dt-bindings: vendor-prefixes: use "Guangzhou Xradio Technology Co.,
  Ltd." (Conor Dooley).
- dt-bindings: xradio,xr819: reference wireless-controller.yaml# with
  unevaluatedProperties: false.
- Split per-device platform data storage and sdio_enable_func() / IRQ
  subscription error checks out of the XR819 SDIO patch into two
  preceding patches (Ulf Hansson).

v2: https://lore.kernel.org/r/20261201083948.2283803-1-arthur@aheymans.xyz
v1: https://lore.kernel.org/r/20261119175002.458988-1-arthur@aheymans.xyz

Firmware
--------
The vendor firmware is not redistributable, and it speaks a dialect of
WSM that cw1200 does not: it reads bits 6-7 of the message ID as an
interface number where cw1200 puts a link ID, and its TX confirmations
carry per-rate retry counts in place of the media and queue delays.
The firmware these patches are tested with therefore comes from a
reverse-engineering project and speaks the WSM that cw1200 expects.
The firmware is written in rust and runs on a ARM966E-S core. It
is licensed MIT OR Apache-2.0 and builds the three files the driver
requests, xr819/boot_xr819_open.bin, xr819/fw_xr819_open.bin and
xr819/sdd_xr819_open.bin (this one is pure calibration data).
Code repo:

  https://github.com/ArthurHeymans/xradio-open-firmware

Documentation on the hardware obtained through reverse engineering and
black box testing.

  https://arthurheymans.github.io/xradio-open-firmware/

I plan to submit them to linux-firmware once the driver side is
settled.

Testing
-------
Tested on an Orange Pi Zero against an Intel peer with WPA2: station,
access point, a 10-minute traffic soak, and repeated unbind and bind
with both the SDIO and a GPIO interrupt. SPI is build-tested only, and
without CW1200 hardware, patches 1-5 and 9-10 are tested on the XR819
only. Details:
https://arthurheymans.github.io/xradio-open-firmware/orange-pi-zero-smoke.html

Tools
-----
The patches were written with AI coding assistants from my instructions:
OpenAI Codex for patches 1-4 and 6-11, Anthropic Claude for patches 5
and 12, and Gemini for the v2/v3 split and binding/naming adjustments.
The assistants also ran the board tests above on my hardware. I have
reviewed every patch and take responsibility for them.

Arthur Heymans (12):
  wifi: cw1200: avoid removing the debugfs directory twice
  wifi: cw1200: check SDD element lengths before reading them
  wifi: cw1200: bounce SDIO transfers that use stack buffers
  wifi: cw1200: unwind GPIO interrupt setup on error
  wifi: cw1200: unregister from mac80211 before freeing the interrupt
  dt-bindings: vendor-prefixes: add XRadio
  dt-bindings: net: wireless: add XRadio XR819
  wifi: cw1200: load the XR819 bootloader into SRAM
  wifi: cw1200: copy platform data into per-device storage
  wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
  wifi: cw1200: add XR819 SDIO support
  MAINTAINERS: add myself for the cw1200 driver

 .../bindings/net/wireless/xradio,xr819.yaml   |  92 ++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   4 +-
 drivers/net/wireless/st/cw1200/Kconfig        |   6 +-
 drivers/net/wireless/st/cw1200/cw1200.h       |   9 +
 drivers/net/wireless/st/cw1200/cw1200_sdio.c  | 200 ++++++++++++++----
 drivers/net/wireless/st/cw1200/cw1200_spi.c   |   2 +
 drivers/net/wireless/st/cw1200/debug.c        |  19 +-
 drivers/net/wireless/st/cw1200/debug.h        |   1 -
 drivers/net/wireless/st/cw1200/fwio.c         |  67 +++++-
 drivers/net/wireless/st/cw1200/fwio.h         |   3 +
 drivers/net/wireless/st/cw1200/hwio.h         |   1 +
 drivers/net/wireless/st/cw1200/main.c         |  50 ++++-
 drivers/net/wireless/st/cw1200/sta.c          |  26 ++-
 include/linux/mmc/sdio_ids.h                  |   1 +
 15 files changed, 404 insertions(+), 79 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml


base-commit: e1dd8486807c1acf9551250b7f81e116a21e6ad6
-- 
2.56.1

