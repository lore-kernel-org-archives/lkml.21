Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114391;
	b=piorPaugP0h801mSLehNuDsnqFAbRfvaBQDxHAYrOrt/rhNT0p2UPfLhe1kNvuAt0ZiZ
	 ib4d+8w0I51hmNamKcOX0qo/aTOziUxZ35txufZT6Kqiwx91Uigu8L3hLdDeQkHPzA5br
	 iuIeWfND1Dk0qUSR+ldh4I6vS4Zdp10hUEhJTj9uyMd00aNkIPur+ZfaSCin6EsAvAbah
	 ihd1/VQmX4Qn92egTeP3d15xY9Mx3LeSGC60IsKZVcTZs/0EXz67CofpYSTwk4umXfHII
	 NVo9CZOZ8FLYUByWk7TIQ2N4xPZKuh+rzuZ5N2ROSsf+hP9RUrCmSf58WoYN+Upgf3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
	b=SNwbKkoj9izg/gxVkPoSz09sfg48iFWlZ4wzMa7WZiYpekUBHG/ry8OUXR2+7X0dmHCV
	 sM4k/FNhXnxjmi/3/KCSbWzA9gG82z9/DeD2HVS9iYcozRVEHe3h7PwLWqaTnTZ9Ch/IF
	 QZWtvLUhnPDjomYheCOWMaxM8hxfaJW2CVvXmiLe2+PUm/GkZnNhqEkv+OMZB807dVjHb
	 Kawts2po5oyyhKTQAX7IsYz3lFlWg+ovzRW10R3R/HDCgKYGEj/yror2MyApSsE6MmbEA
	 KFVXCwtbs1bTo9xfDCB6nVvB6J1aglWDLxRghGkH28TzR1HXec64bYxHAcvllHM/ncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NTB5YS1d;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312BC606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NTB5YS1d
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so110899965e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114390; x=1796719190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
        b=NTB5YS1dgiinnFmrFLs/Pi0buUoKK1as+UejBUuyF8UgpdlGtsHUjEF07RiiQQLAFI
         7opQ1upEsks6a4gXf0Yio1Z8+nx7TSfc6YE19QoHinbdPiZFXDK8AgwretyNT5FYciVu
         SmhwUMhHXvcnakKEuLorGz0eSTSp15hS9O+KKQjCZEHHynMhu/L40SqsqzC/rCsBcpk7
         /xUPrDMkx8G3Rv38g0mF0GGshufKOuH0ymPca2iRL1FvUQq6Oq9QLgCnj3uf2bSxGXtD
         EYVozyy/t760tiVclkQ+vwhs7VRW8TjW80Y4ScjMhUskwciJtfb1pG1kBwmQvyM8dLde
         CLJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114390; x=1796719190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
        b=2OKZoVebNVPGRnr1aw46EDjv/SZj+2MoJ/DcPslqNDbeUiFlOj37sy5yVYBnckdO5A
         a78NhnHI0FYTKVddXxNNxQYhseLCmscuGzeQnHImZeG2lt8H5yRvGSD/oMl0x3/2+U1H
         5c2lkstZKRg2PcgXB03TCBgZpvtmQja8wGmG86A+anX2JUntRrnbPUGjpepNX5JC8kOb
         NhTI5W3r31+XtdIAqPGmv/PoBGoQeSMHcs73qt3LoA7LiycxCHULyzW+/NzNCYi9lXOt
         UYQlsYOf0fYa+uUMBqEsZ6Dkqvk5a/DTfcwMG3JwGSCWAbYE5YNenSSODHU/8NmuDPk+
         rMMg==
X-Forwarded-Encrypted: i=1; AL+hErH1RbZorqJ/MclZlHqjrHn3iQ/rLndwvvJiiBtvD9dlVu5iAvE+ELtHO4AWFm4eOkqyveY5K3mMSPr1Nf0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cHiJh8MwO7f876IqcdWPDZAWmb41+Rfbrlu6Yvj4JzOWHyuxd
	33a/ryJyq+0A4tM+0c3dBG5ELjsdq6+fRt3mSnbWaLFlCgpy67gRsYU6aJqWZXaK/nI=
X-Gm-Gg: AZFdTZfw/SWzTbqT84wulNMe4vWHWkSZCDVmVpolC2kuTxnM5FfB1L+lmPiU/CWD77E
	0MWIeu2HxASE9eHmQ80ldBvKmwF0WL7yqFzj2z4gxh/8cg18CNkNNRCftg5sfmql5W6H26byZLV
	55PCcx6ZZfM+r8tu5zAriyKArrGIAbZXwM+gCYxgjRQVYu15p4UnPkElBki6H8LzUN87A+wnBuB
	FHXauGXoJzLXbSklUKjyGa0wSbFXdy4r3+HN5XfgwtBygoiua+QJFLx518HDXuQ9an2V0gNlcbB
	QCv6ztbGt17h7iMxxjt8WN3IvEToSnhI9Rsn7Zdevzd6JiHLgVia5h9w94PjL6YfSd4m9oFa4Ou
	FbS1Lx5G7yR80QTs+mS9boywROgK/jTgnzNW8DrUgPoqlSPeIINgp57PXMVvsiakSFQNhccOs3z
	aA/wZX5dxMOTmzgTwD0jf+MY+/M15thtOzExFMBmvNTF5za/aUq1vWOzWGRzVLEd+oemKHDLP1D
	n8WVWvuDTRiJhRLGYYWagoDgEoQ6h1ePRptOgLKKkOEGzPZUsfKng6ynzdZE9yPlRB+VVypBKzF
	OnIAOdHFnAU5GD3yqfUP31hq8cS3E4dy4O5v/KpjG9RglLTR/XY7wtNQ8PfKD4v3Pz5b63OL0C+
	APwIiWFO+jmsIFDYxfX6D6uEDnHRav9msVFD5mDIjLMctWUsndwCnzw6t7AlosEpH1LuGLYYxTq
	+jmukLMFQK8FCKou06f3wUVO6+GdgMfFyUNT8cJb8wBaEr7OUn2xPJjSpnhY013C/4lA==
X-Received: by 2002:a05:600c:a08e:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bb887e0682mr741332045e9.4.1796114389446;
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm638402105e9.2.2026.12.01.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue,  1 Dec 2026 09:39:36 +0100
Message-ID: <20261201083948.2283803-1-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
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
with an optional GPIO interrupt and MAC address. Patches 8-11 add the
XR819: a first-stage loader written to SRAM before the usual firmware
download, two preparatory SDIO probe cleanups (per-device platform data
storage and checking sdio_enable_func()/IRQ subscribe errors), and the
XR819 SDIO support (ID 0020:2281 and card reset on probe so that the
device can be bound again after an unbind). Patch 12 takes over the
orphaned driver as Odd Fixes, as I presume someone needs to do it?

Changes since v1:
- Remove "Prepared with ..." lines from individual commit messages
  (keep AI tool disclosure here in the cover letter).
- dt-bindings: vendor-prefixes: use "Guangzhou Xradio Technology Co.,
  Ltd." (Conor Dooley).
- dt-bindings: xradio,xr819: reference wireless-controller.yaml# with
  unevaluatedProperties: false, and note in the description that power
  supplies, active-low reset, and any optional host-provided 32.768 kHz
  clock are described on the parent MMC controller via vmmc-supply /
  vqmmc-supply and mmc-pwrseq-simple.
- Split per-device platform data storage and sdio_enable_func() / IRQ
  subscription error checks out of the XR819 SDIO patch into two
  preceding patches (Ulf Hansson).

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
requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
xr819/sdd_xr819.bin (this one is pure calibration data).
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
and 12, and Gemini for the v2 split and binding adjustments. The
assistants also ran the board tests above on my hardware. I have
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

 .../bindings/net/wireless/xradio,xr819.yaml   |  55 +++++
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
 15 files changed, 367 insertions(+), 79 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml


base-commit: e1dd8486807c1acf9551250b7f81e116a21e6ad6
-- 
2.56.0

