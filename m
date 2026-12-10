Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918412;
	b=1c/035aykdIRey716afO6mN5tAfl+zpzy0bLRcjhZM4dVmlyhvarlA5N41E9at9w1UH0
	 rlyameLXGKlksmvpfjfG/fXwmq9uSI/Cv+gBgbv0j8xQdrrGNDkB2164J3WT/HUqMY72O
	 nLS3DwpfZX6bMuCW0MSrPUyDUxEyyTzgSE/VfkyTIn1cd7sdf+4Yk3Fg4BuEAYcwkS8i0
	 7c3J996NfQ591vNkyD73TA9ySuYVL2Mou3+YEfeSwNOr3luMhK04GvilL4yFIQw3Vut3d
	 HTPxBu7peDke8ibB02Tb74OokDEBV38cPLStM9IjtW9WRHn60hsTB60TuNZhtR5qYVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
	b=Zw2qD4j+ceLnmNHG2rj+lJxjHEKltz93Ju8l+vjZbX4mJsquErYyKC/UC3gbMBBHVjE/
	 3JbB5zUo794s/bhyg+IMs8RdbQMlAMfJf+PfE4VnwxvGLT8T+liXv2MRGkB0bRYzOVXSw
	 HXjzYnIr9Ng36zMlpw1s1l4zTkH/54PnvoCip7i2DJclbsCXKCIkOhOSzI+CMiOC6Tn5i
	 tz5z4pQ3MFPtY9dhmYkXRw+ss9EWk5qz6dWxe0uczibA0GiNTr4OOqjmVmh4jvganrx9V
	 Ja6LhtqyILd0I5iQsKTGDI0WRCeg8cWE50p//EQp7dqMJTYyggKAjV093qAfDEAAMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIdr8nRG;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A8B606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A8B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIdr8nRG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so7694745e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918411; x=1797523211; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
        b=MIdr8nRGr8wzBBh6zLpAPjsXM/JfQPuvDbrsM5sfVUCH/sdq5/kAZrcHCtafs1KtIU
         OVSou11CbG+a8hO/5KKEJ0KWmF8vyB5IDioQP9Sw9cyliwMa6+5dru1kjVt8NGeugNc2
         H0x+xiILyF2++Z8iZND9D+fHLhOFvAG3+aZsN+vZ2VO11+cT9Gq7Eu4UdG2H7G2PKic4
         p31WxCzf5ZNQRyHRZu6jVN6J5ZI1Ps8gSdO0VuUZ7q3mMAEcfTHYuQ3EX2UOp4ynlkyK
         WxXLl7+eVNe/mWXD+Mei2F9x8BoeMSDDTmE/+yZ6b9EKZRfDL+LltH/PU9MZLy07CFFC
         JQ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918411; x=1797523211;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vPPNlh9U0UmAsCCH2zaL35gtcuICUSn7DkxipE3bGtY=;
        b=v8ccD+t1pGv7iF44wQhrFmNN80SkOevUWEV2eiiVtR2TwZl6JwS7aVcjL2PI/CRpr6
         rU5OjT5rGUy3CafRpAYfhjpXVh3zNlAemgDl5IQLQCmkJMSJQWVbd61fDin4LAgOjoXJ
         eNftnRTlnHRH3WMtPlvYvD0lKHCgg4kP492nyCSGrGiyuC3ppnzIODwQuwFpErdingVb
         MXzWqR7nv1sJHWGfkDOoDtCnL1PUzxkNSpZor/hTypMaI3qGzGAiFuLV3QKkwETpHgj8
         MWOKy3cz640d94/foJ/6FTtyBK/BVhgnFe3h0f2cOstDO1xZwA4lkE7gFaHvw/4inYmG
         fJeg==
X-Forwarded-Encrypted: i=1; AL+hErFyvhWQt5Fbju774PObKkpyV+AEsWUWakSABEuIudfa5/SusOfzK9MSZMNr/f+DfWJ95uo/tpA7/oOsebM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dyaoP2fw/fReVSiR0KapGSKx8CSEf0oz8a6RWu34GrwAT6L7Q
	Xa+3Wum7IWNUShtH5cx0MBEtLhjTndaXsCJP5ELcjrOeO8qnV47QahZ0
X-Gm-Gg: AZFdTZe43rubJ4RoXa+oT8NxMcAyLd58xoRO8ONSUa0ezIxCR6k9VhA1+rJMvooEIEP
	as3LTZw2EuYEDh8oIx+8AxYbT/jkEpjKLjl2sG7iT/bAh0rTI24Yjd/bpYxZaL4am6ihYG29484
	suShhQe7XHbYMTa+e+wEkZwG90fFcluVogs3zW8whGyAsSsNGTWaAYMJn8LMKnJyIo1VC5pGGuu
	dQTu2rBXP34/E8lqFMEhXiBetzNLJrZXturJTN8QXCPJXgvs26SVb9MB6lX8I9EDiG+o8ubXmLa
	XJYzwlfYDRLxe24Yfu2bm9a/yyk2nTcz76v5GDeT8VYXaKUiFzVW/jxsBH8eKUCPK25qITC4BmY
	UM28JI9z3xII10iH9Mc+QRZT5h/vDqQG6VILpyLxju+onA50/wP2ITZNcV2/CsBniriGsiF+/ei
	vwg8osP47LG69PF4FgUfFyy6Ol0qsWPZO6xrFBN410JktpYt695Z40iL3nVqL10rakZZZUIUoYA
	KDZN0qPIJ6coGa0/Q27OZ+fK82bZtbMaGh5U3fm4ICKk639rnL6osySlwUb7Su/XyGVKidnwcjn
	+Jul3yDutx442icdPO4SOCfjkAzkxhTyyGCeGb86QnCYaBqFlR5X2CYuRHOWCF5hziR8GG9kyju
	naocrTnZs9T//jH2DqjajKOgf661M
X-Received: by 2002:a05:600c:6c8f:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bc1cf65cc4mr38457825e9.15.1796918410452;
        Thu, 10 Dec 2026 08:00:10 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:09 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Subject: [PATCH v4 0/4] arm64: dts: Add Verdin iMX8M OV5640 camera overlays
Date: Thu, 10 Dec 2026 16:59:59 +0100
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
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
X-B4-Tracking: v=1; b=H4sIAH/MGmsC/4XNTQrCMBAF4KtI1kYmk7Y2rryHuIjJ1GbRHxIJF
 endHYuI4qIMb/Fm8b2HSBQDJXHYPESkHFIYei7FdiNca/sryeC5CwSswEAtM0Ufehm6qe5G2XK
 c7ShaGcn6u6zAV7XFBrBAwcgYqQnTMnA6c29Dug3xvuxl9fq+aQVrdFYSpHZGF4acv5jmyJL1N
 O3c0IkXnvEDKgC1CiKDe690oRnk/IP6C0RcBTWDBqyGC58vy19wnucnIj3L6nABAAA=
X-Change-ID: 20260908-verdin-imx8mp-hmp-camera-ready-60d68a2f0242
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

Add shared OV5640 camera overlays for Verdin iMX8M Mini and Verdin
iMX8M Plus, and overlays for a second camera on the Verdin iMX8M Plus
Mezzanine. This is the follow-up announced in v2 of the Verdin iMX8M
Mini overlay series [1].

The Verdin Development Board, Dahlia, Mallow and Yavia have the same
24-pin Toradex camera connector [2]. Verdin iMX8M Mini and Verdin iMX8M
Plus route its sideband GPIOs to different GPIO controllers and use
different capture pipelines. A binding for the connector's GPIO nexus,
connector nodes in the carrier device trees and stable labels for the
CSI_1 media nodes let one pair of overlays serve both modules on all four
carriers. MIPI CSI-2, I2C, clocks and supplies keep their existing
bindings.

The unsuffixed overlay is for the current camera with a 27 MHz
oscillator, and the -24mhz overlay is for the legacy camera.

The Mezzanine brings the second MIPI CSI-2 receiver to its own camera
connector. Its overlays use the same nexus for both GPIO jumper
configurations. The default positions share the native CSI_1 GPIOs, so
only one camera can be used. The alternate positions allow both cameras
but conflict with the touch reset and backlight enable GPIOs of the
Mezzanine LVDS display.

The 27 MHz overlay was run-tested on Verdin iMX8M Mini and Verdin iMX8M
Plus, and all Mezzanine overlays standalone and with two cameras on
Verdin iMX8M Plus. The shared overlays were built, applied and
schema-checked on the WiFi and non-WiFi variants of all four carriers
with both modules.

At runtime, the camera needs the fw_devlink GPIO nexus support from
[3], which Rob has applied to the devicetree tree. Without it,
fw_devlink waits for the connector node instead of the GPIO controller
behind it:

  i2c 2-003c: deferred probe pending: i2c: supplier regulator-camera not ready

[1] https://lore.kernel.org/r/20260724-v1-verdin-imx8mm-dtbos-v2-0-9d7988bd76f6@toradex.com
[2] https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
[3] https://lore.kernel.org/r/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com/

Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Changes in v4:
- Label the CSI_1 receiver input port in the SoM dtsi and attach the
  camera endpoint to it (Frank)
- Name the SoM and carrier labels after the Verdin interfaces
- Overlays only include .dtsi files (Frank)
- Mezzanine: name the overlays imx8mp-verdin-dev-mezzanine-*, like the
  applied Mezzanine LVDS overlays, drop the root compatible and keep the
  SoC labels, see https://lore.kernel.org/r/ww6nhvo5agqub65eunynauzwkpi7lr2ntbnqhn7xm4nq4hirtf@yceeas6ulqy3
- dt-bindings: Link the camera connector documentation (Francesco)
- Add the connector to Yavia, which has the same wiring
- Mezzanine: map pin 23 and mention the backlight GPIO conflict
- Collect Conor's Acked-by on the binding
- Note that the fw_devlink nexus series [3] is now applied
- Rebase onto imx/dt64
- Link to v3: https://lore.kernel.org/r/20261022-verdin-imx8mp-hmp-camera-ready-v3-0-90a30b0b0d55@toradex.com

Changes in v3:
- Drop the Cortex-M7 remoteproc and UART_4 overlay patches, which are
  now sent separately (Frank)
- Collect Frank's R-b on the dt-bindings patch
- dt-bindings: Keep the all-ones gpio-map-mask and gpio-map-pass-thru,
  as discussed on v2:
  https://lore.kernel.org/r/20261021-huddling-fabulous-75f0298c2fad@spud
- Point to v3 of the fw_devlink nexus series
- Rebase onto imx/dt64; drop the dependency on the Verdin iMX8M Plus
  display overlay series, which is deferred
- Link to v2: https://lore.kernel.org/r/20261001-verdin-imx8mp-hmp-camera-ready-v2-0-7d1343ecd3ec@toradex.com

Changes in v2:
- dt-bindings: Drop the unrelated GPIO controller node from the example
- dt-bindings: Describe the physical connector (24-pin, 0.5 mm pitch
  FFC/FPC) shared by Toradex carrier boards, following the discussion
  on the compatible name
- Keep the toradex,camera-connector compatible, the all-ones
  gpio-map-mask and the absence of gpio-controller
- Rebase
- Link to v1: https://lore.kernel.org/r/20260910-verdin-imx8mp-hmp-camera-ready-v1-0-3c9349ecdb9f@toradex.com

---
Ernest Van Hoecke (4):
      dt-bindings: connector: Add Toradex camera connector
      arm64: dts: imx8m{m,p}-verdin: Add camera connector nexus
      arm64: dts: imx8m{m,p}-verdin: Add shared OV5640 overlays
      arm64: dts: imx8mp-verdin: Add Mezzanine OV5640 overlays

 .../connector/toradex,camera-connector.yaml        | 81 ++++++++++++++++++++++
 arch/arm64/boot/dts/freescale/Makefile             | 29 ++++++++
 .../dts/freescale/imx8m-verdin-ov5640-24mhz.dtso   | 17 +++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtsi    | 71 +++++++++++++++++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtso    | 18 +++++
 .../boot/dts/freescale/imx8mm-verdin-dahlia.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-dev.dtsi      | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-mallow.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mm-verdin-yavia.dtsi    | 17 +++++
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi   | 12 +++-
 .../boot/dts/freescale/imx8mp-verdin-dahlia.dtsi   | 17 +++++
 ...din-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtso | 21 ++++++
 ...dev-mezzanine-ov5640-24mhz-default-jumpers.dtso | 19 +++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi | 28 ++++++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtso | 21 ++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtsi | 33 +++++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtso | 20 ++++++
 .../imx8mp-verdin-dev-mezzanine-ov5640.dtsi        | 77 ++++++++++++++++++++
 .../boot/dts/freescale/imx8mp-verdin-dev.dtsi      | 17 +++++
 .../boot/dts/freescale/imx8mp-verdin-mallow.dtsi   | 17 +++++
 .../boot/dts/freescale/imx8mp-verdin-yavia.dtsi    | 17 +++++
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi   | 11 ++-
 22 files changed, 592 insertions(+), 2 deletions(-)
---
base-commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255
change-id: 20260908-verdin-imx8mp-hmp-camera-ready-60d68a2f0242

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

