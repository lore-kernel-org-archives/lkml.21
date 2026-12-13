Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156268;
	b=ZG0tuCJDss2eeXtOsedj6u/SVD2ZP8s2rS2aeMmDJDRlvQ6Jxgn7MyGhqY2TzQzFDnEi
	 nVn9ljDDWur0E7nkmylaufJVMzXNM472xWX2TXyxZKfCpyDqCGyBzDhUDxRbxBU9dAWEk
	 y44eO07F+dp0M/xS9WHHa4m2UKWR8TMge2rM1GQwu9MboJfFVy1Bfk0RXwa2TyOWjGZS2
	 nh4ibtNJJeSqNX5Z60DgepgISd5n4osKVKl4POgiG7vwJZs8oDYJd6n9pCiN1FQEQRMEt
	 RF/X26yz1xxwuKFl8ec5q/B4He0/mFpZu1cfC7cCm25YJ1zdJPi2gi2PIPp1Vz2s1tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156268;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YQi0UIemCNvk/52r71n7Ko3k1LthVAwF8hnSVRIMFkE=;
	b=bGTagi5nSxCNrOVOwYWMTh24f6MeMlivfTVJFzkIIiCGACF0kXCpWOQMXaVdWbJqO0B3
	 YCMtTdWy/76z6jZZrMm83mrOmNOElJUYuw4Gc8w62Z1hEzh6m2nriwDYH6IODTUTtnIjG
	 U9MVGoFKgXYwQibNm4NRHRvjZc+XzhAFaOJ6AdLzBzbDrVyoqVvRB3U+asJ0xZ9Rs0peB
	 v/oZwfbwpENABPj7LPNnDERLbv1pj+3nJdSFlumx9vYuO5TS6BhULEUi6k0XsevX4Tkfi
	 lfxl8WI1jAHiZdDlA8XUxqfLx7lzWkv31vIbjR/sTzcOcHf5fR+rwra97hnNav/1lEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFF4606A330
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFF4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so23399005e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156266; x=1797761066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQi0UIemCNvk/52r71n7Ko3k1LthVAwF8hnSVRIMFkE=;
        b=ma+M7rO4u7lKMP4Z7SRkE01dQQVE/R8DvVX1+kWQOqrNLCn0/5peZq5AwlM2a2L1NU
         UMTh4Ix8aWhq/Zz7X/yJdBH526HDN9cVR7i7E2DzkzCgOxbD88Hl7JXYiWDAfnKyNDAQ
         aQFRE/m/mDA7I/t+9Z+WHvyVYY021yGkjRnrGMxiz/j8H36LHVpPMPs0MV+tO2yzT9gi
         Pfji4XuTH3gWkIlNx+ROFwTIeSO5B+6mjVxHC6d7OOpG7s0nOmI/aF+1W53A1WJGXuM6
         smSWBACD9v/MBYnFoNfR2Fv0op+0LmiDwqbP66F2YQR5LE1Z1VopUlEKst4GBLpqNvoI
         tUyw==
X-Forwarded-Encrypted: i=1; AL+hErEXMKU2V1NwKByFgfkDqf6Ld3Gqj008VVg+Cxu+bX8tsN/9ht9q/x63I06ljnh+tbMmp46q+QJrhzf0qe4=@vger.kernel.org
X-Gm-Message-State: APuU4Z83FZlmWb2zDh1ucQAKCpwh4DGy3jUjnAC2LFbXBEy6o/+DrZAI
	nm97TrYRVZxnepYLxLpza0vCuMqoDccwk1gTxNM1PcxpC4yQx3vU7yma
X-Gm-Gg: AZFdTZdq3mQJo8Jesz/xL8lsJSB4onwnfljT9TUGZmVPvo4D3a9x/uyX1/3UpywVBJ9
	5yVLqnQdHu+K6sFPKpKJnD/Cqd9c27C4l2v7UxDXNfqAu5vSKwVQM9hDNbtZMganYiUz43WmpWU
	xrznhbARfgwLQGKoePUGQbDfXuPHio/8ITs3/PIVMXFVZEz92wpdrYnfuof/z7G+DNxf+eUgJkh
	FFhvAEfalCgz+rz8TkmNN5zmx6mMuwHjJQ2mEJl56mAPor9EpwZbqiCiUmG8bQUTPiM7rwy3JaA
	xAy5oKozd+R+nWLAhsSodwmjduRb1qD0wYNTP8eJHaV8x8/DNhqKSELdwwiEj+esKQsCoXdRdM2
	W2XJ859VbH53DjtdZSRlUA9gDKAVBjrbOzGqZxkDFlR6qShIW4uo4WXJVg2/huoZkoNvSaBgKnl
	gN/tC2rPzsuw1MF/ZvNVsgeif2g15T9+6S1CdC5aFj/eSJcBuqtp2O8/E6c0QvJ8Ha3AWfwio5U
	WPrrfviFhplvSW0X8Rh1RjMfzN8UwqyyVykmnOFd7KU+ZIBDPkuroSiQjIuVzAaPm9076JX170J
	IrqlMBRp7muAZ/xMsvtVTw5/HKg7gETQKCaP6imvHWvDW71h+wQPzc6H4X5kSQg1k4saEivyHbs
	T5N//CWnEbX2zuanpyWYrEYNy82sKysKXQHAzy63RVpE3nXQ=
X-Received: by 2002:a05:600c:8b77:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bc368a07c7mr55954005e9.27.1797156265711;
        Sun, 13 Dec 2026 02:04:25 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:24 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Sun, 13 Dec 2026 10:03:59 +0000
Message-ID: <20261213100421.907799-1-tanure@linux.com>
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

This series adds display and GPU support for the Amlogic T7 (A311D2):
a primary plane, a cursor plane and HDMI output up to 165 MHz, and the
Mali-G52 GPU, tested on a Khadas VIM4. It is an RFC because two design
questions should be settled before the display binding becomes ABI.

Question 1: a new driver, or an extension of meson-drm?
The T7 VPU keeps the OSD register layout of the G12A, but the rest is
new: an HDMI transmitter that is not the Synopsys one, a new HDMI PLL
and PHY, encoder routing owned by the secure firmware, and a colour
matrix per OSD layer. Extending meson-drm would add a T7 branch to
almost every block, so this series adds a separate driver
(meson_t7_drv.c, meson_t7_hdmi.c). Would you rather see the T7 inside
meson-drm?

Question 2: one node, or a VPU node plus an HDMI TX bridge?
The VPU and the HDMI transmitter are described by one node and driven
by one driver that creates the connector. The transmitter has its own
register blocks (TOP and COR), so it could instead be a separate node,
a drm_bridge with DRM_BRIDGE_OP_HDMI, linked to the VPU by an OF graph
port and ending in an hdmi-connector node. Which do you prefer? The
answer changes the binding, so I would like it before a v1.

The 2025 S4 display series [1] stopped on direct access to registers
of other blocks. This series has none: clocks go through the clock
framework, the PHY is a PHY driver, the HDMI transmitter memories are
powered by their power domain, and the system controller is a syscon.

Patches by tree:
  1      firmware: meson_sm (encoder routing call)
  2-4    syscon binding, pmdomain (HDMI TX memory power)
  5-6    phy: T7 HDMI TX PHY
  7-12   clk: HDMI PLL fix, video and HDMI TX clocks
  13-15  drm: binding, driver, cursor plane
  16-19  arm64 DTS and defconfig for the display
  20-22  Mali GPU: binding and DTS
The GPU patches do not depend on the display patches. HDMI audio is
not part of this series; it needs the T7 audio series and will follow.

Tested on a Khadas VIM4 with this series on next-20261211, eMMC root,
Plasma desktop on Panfrost, 1920x1080 monitor. Two T7 problems outside
this series show up in testing; their fixes are not part of this series:
  - Without "clk: meson: t7: keep the always-on PWM clocks running"
    [2], about one boot in three hangs or corrupts memory, because the
    PWM outputs that set the supply voltages lose their clock.
  - Without "pmdomain: amlogic: t7: keep the eMMC and SDIO domains on",
    the system stops on the first eMMC access after a system resume.
    This fix will be sent separately.
The results below are with the PWM fix applied.
  - HDMI on a cold start: with the cable plugged in after boot, so that
    the bootloader never set up HDMI, the driver brings up the output.
  - The VPP output CRC of every frame, read from the VPU, while a DRM
    client does page flips with events, legacy cursor moves, cursor
    on/off and cursor buffer swaps: no torn or broken frame.
  - Cursor plane colour: the cursor plane output equals the primary
    plane picture under it bit for bit.
  - Broadcast RGB: FULL, LIMITED and AUTO program the right output
    matrix and AVI quantization range; AUTO gives limited range on the
    CTA 1080p50 mode and full range on the monitor's own 1080p60 mode.
  - A full read of the HDMI TX TOP and COR registers through regmap
    debugfs completes, with no bus stall.
  - GPU: six Plasma restarts, no Panfrost fault, devfreq 250-800 MHz.
  - Suspend with pm_test=platform: the display driver suspends and
    resumes without error; the picture after resume is not checked yet,
    because without the eMMC fix the system stops right after resume.

Out of scope: modes above 165 MHz (no SCDC scrambling yet), YUV and
deep colour, CEC, AFBC, video planes, and a DDC i2c adapter (the EDID
is read through the transmitter DDC engine).

[1] https://lore.kernel.org/all/20250110-drm-s4-v1-0-cbc2d5edaae8@amlogic.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (22):
  firmware: meson_sm: add the HDMI TX encoder routing command
  dt-bindings: mfd: syscon: add the Amlogic T7 system and power
    controllers
  dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power
    controller phandle
  pmdomain: amlogic: t7: power the HDMI transmitter memories with their
    domain
  dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
  phy: amlogic: add the T7 HDMI TX PHY driver
  dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL
    output divider
  clk: meson: pll: allow a delay between enable and reset release
  clk: meson: t7: fix the HDMI PLL
  dt-bindings: clock: amlogic,t7-peripherals-clkc: add the video and
    HDMI TX clocks
  clk: meson: vid-pll-div: add rate setting
  clk: meson: t7: add the video, VPU and HDMI TX clocks
  dt-bindings: display: amlogic: add the T7 VPU and HDMI TX
  drm/meson: add a driver for the T7 VPU and HDMI TX
  drm/meson: t7: add a cursor plane
  arm64: dts: amlogic: t7: describe the video clocks of the peripheral
    clock controller
  arm64: dts: amlogic: t7: add the VPU and HDMI TX
  arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
  arm64: defconfig: enable the Amlogic T7 display driver
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../clock/amlogic,t7-peripherals-clkc.yaml    |    2 +
 .../bindings/display/amlogic,t7-vpu-hdmi.yaml |  179 +++
 .../bindings/gpu/arm,mali-bifrost.yaml        |    4 +
 .../devicetree/bindings/mfd/syscon.yaml       |    2 +
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  |   39 +
 .../power/amlogic,meson-sec-pwrc.yaml         |   18 +
 MAINTAINERS                                   |    1 +
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |   18 +
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  219 ++-
 arch/arm64/configs/defconfig                  |    2 +
 drivers/clk/meson/Kconfig                     |    1 +
 drivers/clk/meson/clk-pll.c                   |    3 +
 drivers/clk/meson/clk-pll.h                   |    1 +
 drivers/clk/meson/t7-peripherals.c            |  415 ++++++
 drivers/clk/meson/t7-pll.c                    |   52 +-
 drivers/clk/meson/vid-pll-div.c               |   66 +
 drivers/clk/meson/vid-pll-div.h               |    2 +
 drivers/firmware/meson/meson_sm.c             |    1 +
 drivers/gpu/drm/meson/Kconfig                 |   23 +
 drivers/gpu/drm/meson/Makefile                |    3 +
 drivers/gpu/drm/meson/meson_t7.h              |  334 +++++
 drivers/gpu/drm/meson/meson_t7_drv.c          | 1269 +++++++++++++++++
 drivers/gpu/drm/meson/meson_t7_hdmi.c         |  454 ++++++
 drivers/phy/amlogic/Kconfig                   |   14 +
 drivers/phy/amlogic/Makefile                  |    1 +
 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c    |  132 ++
 drivers/pmdomain/amlogic/Kconfig              |    1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c  |   72 +-
 .../clock/amlogic,t7-peripherals-clkc.h       |   61 +
 .../dt-bindings/clock/amlogic,t7-pll-clkc.h   |    1 +
 include/linux/firmware/meson/meson_sm.h       |    1 +
 31 files changed, 3374 insertions(+), 17 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
 create mode 100644 drivers/gpu/drm/meson/meson_t7.h
 create mode 100644 drivers/gpu/drm/meson/meson_t7_drv.c
 create mode 100644 drivers/gpu/drm/meson/meson_t7_hdmi.c
 create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

