Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161113;
	b=c7ZQC8b6knu91NiYzypntpy0Ebef91Vzphm+sfhx45GR5+NynhrwQWpehFfmafMgbxxi
	 34NTh6Ug0NAbuvDzHOl/9yeN/+eMe1U6gyEWoVL6GamUFOyPIFRvRs8nT2z4I7CaFqo2/
	 tIuu8TzXIL9PrKTJrgQqE7nm/DhdGdz2vwj6fAq3NyPUi8nnP9FrTcpEwPIdmHswMvdv/
	 85XcoXexWnhQSh5/VpDCtT8calv9czN56xZn9Uj50gBo8PdwBkOBPIs0PxS8os2x6QdqQ
	 29258XKOhP2mela4tWB5vImF/gVgnHfp1MB7P7HcKECRAsTZxEgVpkV0I8zczVxaW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161113;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BxRgZWhwHsxiDo6fL2qQK6YO25bSXa0cq+1/gpXK8NA=;
	b=2v3APVx0oo+qK+Q1A0LKYy/LqXX8I7BYFMM05uMe3DJSeEYwxWPiwE5LG1nUdURiLmlL
	 4LKnzuDWOUrxzn94a6pDD3I2IVDF7J6ccCpEuDj2PRDjxhNiuqm/8tzqGuvftAZ4fiGk5
	 bFvMjyoOzuO/5F1SbznZv6cx8KoyD2MYWVk9Z9whY/3TuqZU9vYioWgBGfDluD7QpSg0p
	 WzJNdPX5fp6ZPy0eNwyb2f0UfnSKotAlT0tsN+CxGptOT2Bd39JjYXyNQ5P4WGyS0Zp4e
	 YOLksZlSSszfPSNCeNlfmXLwMksljwUwDTlsWozFrnV8dAF38CK6sNqgp7V15xrd7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1959A606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1959A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1563711f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161111; x=1797765911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxRgZWhwHsxiDo6fL2qQK6YO25bSXa0cq+1/gpXK8NA=;
        b=XGicI+rGAnw5zknVaLrBzrYBNYBOdEHHPYqcpC5lBEkNMRY5AibTGMgFKcg76B+MNm
         tCcI1Ov5A2MK8BWAL/srzq1yJvXFrtNIQ1eZJyUSMZaeGrc5CF6JwWlnvZyPYNfu+NGK
         j1zo/5bJ9gawu7VHUQyNcGooDAEbj6XKE3KUU/l+GX1wPtiz1zdI3V2QFFPmQtoo+xM0
         iAZlkEb+FnMKnTH1jyWPT1HeaqyMYhBkz+mEI7yd2D/wJtI1ogI9ybyCuU+PEpAHITIk
         vz7crp6CUF9dYTrzA2+btELUyo6zalqx1HwV7yAI2agDLvwKaGdSx/zoJWe4LEHG1244
         sbBA==
X-Forwarded-Encrypted: i=1; AL+hErGRtBMBKqMUv9y6+8neVzGsbKt+WIMXwwhTgulcid7V0HUc3juo6WzV4roMhnyR5JaiGdVrexV+8nHPCsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf3+M16tdc9uGGoudCm3YLZ7zhhEH9ZSRWTpiZc0ACqvzz3zeJ
	8329+Iy6snTbrX2GzkTIGQviyHz+HMs5HyAIDIRq0rubbO/Z9x+nJC+M
X-Gm-Gg: AZFdTZdvCE1vpSohjugntjuJq0wNoevVcMSGu3yqVFPLMpMwaM9mKlVT/fWWvLLZSvx
	5PkX3xRUl6My6qpBfWtbWaRPrjq+yADJZrs7Yh00EQFHNG7NGnuhKSIYsPF5zAspukRf+vuGsDF
	Ksugv55baOAm39rC7Pqo5Rwviy+c+Z8qkAW2phFf6iMqcVsDcsqytXm4Lohj6LeE1u/1A8uDWoE
	KSNRTHStJgBS+2THCS8EVIq1WVK6QNpBlNgJ/BwyCCaATGzWy2BzVyuTZtft9vplPf+biXeXNa9
	owsApMmZn6O5DZExhzZHAQA6tjSariHHCUpeoXhivcGjRmyrDlpOzX4iQm5K4+qe8vsaZmmKa5D
	6O6Bh27NvUkzO7nrifKSD6VVClsT7Zt2kUNz4EUWi52I0Mu7gUFlOrL2uKKC3Xg4d5F4HCCbk2b
	q2xxhSqCc2iESVlNhMHt7WwFZgdeIiz240vApJjmb8B3m92cSsnvFopg6DTTwKq7FaSKTulnvma
	A6kyS0co8dO3irePPU16GOHWrYFG69SdSjmIvECBmbyvbOCiiVM2bWzPUsA8PPlkDrrSh5u9CGP
	4iZj5mEYMQG9oSUdS6gHBDxVMdFo1hT5ORTe69kareS4RUjaoZLGsTt4SBVa5uzAKm6CKK4ct5u
	ytCgYPx2XanBmxvQtvcxRXhgK
X-Received: by 2002:a05:6000:2912:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4e4b73e0eacmr8002000f8f.24.1797161111340;
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:10 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Sun, 13 Dec 2026 11:24:59 +0000
Message-ID: <20261213112510.961141-1-tanure@linux.com>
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

The Amlogic T7 (A311D2) has the G12A USB 2 PHY, the G12A USB3 + PCIe
combo PHY, and two Corigine dual-role USB controllers. In the host role
each controller is a plain xHCI. This series adds the host role for both
controllers, both USB 2 PHYs and the USB 3 lane of the combo PHY, and
enables the three USB ports of the Khadas VIM4.

Patches by tree:
 - phy: 1, 2 (USB 2 PHY), 7, 8 (USB3 + PCIe combo PHY)
 - usb: 3, 4 (controller binding, xhci-plat)
 - clk: 9 (PCIe PLL rate table)
 - amlogic: 5, 6, 10 (device tree)

Without patch 9, the assigned-clock-rates of patch 10 fails when the
bootloader left the PCIe PLL running at another rate. The USB 3 port
works either way, because enabling the PLL already gives 100MHz.

The series is based on next-20261211. Patches 1 and 2 build on the S4
support in the phy tree ("phy: amlogic: meson-g12a-usb2: add S4
support"); the T7 PHY is close to the S4 one. Patch 6 only has context
from the VIM4 thermal changes in the amlogic tree.

Notes for review:
 - Each USB 2 port has a small block of control registers (power-on
   reset, host mode, PHY ready) at 0xfe03a000 + 0x20 * port. The vendor
   driver handles them in its PHY driver, and so does this series: they
   are the second register range of each USB 2 PHY node. The USB 3
   registers of the same block (0xfe03a080) are the second range of the
   combo PHY node. No range is shared between nodes.
 - The controllers can also be USB devices. Mainline has no driver for
   the Corigine device controller, so only the host role is supported.
   The binding already includes usb-drd.yaml and the board sets
   dr_mode = "host", so device mode can be added later without changing
   existing device trees.
 - The controllers report 64-bit addressing but use only the lower 32
   bits (patch 4, XHCI_NO_64BIT_SUPPORT, as on R-Car).
 - A warm reboot left the USB 2 PHY stuck; a reset pulse does not clear
   it, holding the reset does (patch 2). The combo PHY gets the same
   treatment (patch 8).
 - Patch 4 sets XHCI_RESET_ON_RESUME because the USB power domain can
   be switched off in system suspend. Suspend is not tested on the
   VIM4.
 - Patch 8 sets bits 18:17 of combo PHY register 0x18 to 2, as the
   vendor driver does. Neither the vendor code nor the datasheet names
   this field.

Tested v3 on the Khadas VIM4 on next-20261211 (plus the pending VIM4
ethernet device tree patches):
 - USB 3.0 socket: SuperSpeed, 195-208 MB/s read (O_DIRECT) from a USB 3
   flash drive, plugged in while running
 - USB 2.0 socket (on-board hub): keyboard and mouse receiver
 - USB-C port, host role through a powered hub: card reader (45 MB/s
   read), flash drive, network adapter detected; devices plugged in
   while running
 - reads on both controllers at the same time
 - unbinding and binding both host controllers, and a warm reboot
 - no interrupts while idle without devices, no errors in the log

Tested on the Khadas VIM4 (v2): on next-20261130 without clk_ignore_unused,
also after unbinding and binding the host controller; on next-20261127
after warm reboots; and on v7.4-rc4 after a cold boot:
 - USB 3.0 socket: SuperSpeed, 99-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

Changes since v2:
 - patch 2: sleep instead of busy-waiting while the PHY is held in
   reset (Sashiko)
 - patch 4: add XHCI_RESET_ON_RESUME (Sashiko)
 - patch 5: the controller interrupts are level high, as on the other
   Amlogic SoCs and in the vendor S4 tree; same in the binding example
   of patch 3 (Sashiko)
 - new patch 9: rate table for the T7 PCIe PLL, so the 100MHz
   assigned-clock-rates of patch 10 no longer fails (Sashiko)
 - Reviewed-by from Neil on patches 2, 4, 5, 6, 8 and 10. Neil's tags on
   2, 4 and 5 and Rob's tag on 3 are kept with the small changes above
 - rebased on next-20261211
 - not changed: xhci-plat does not check dr_mode (Sashiko). Only the
   host role is supported, see the notes above

Changes since v1:
 - patch 3: clocks before interrupts, and power-domains right after
   interrupts, in properties, required and the example (Rob, Sashiko)
 - patch 5: the controller node properties follow the same order
 - Reviewed-by from Rob on patches 1, 3 and 7
 - rebased on next-20261208

v2: https://lore.kernel.org/all/20261212103055.170862-1-tanure@linux.com/
v1: https://lore.kernel.org/all/20261129092810.146043-1-tanure@linux.com/

Lucas Tanure (10):
  dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb2: add T7 support
  dt-bindings: usb: add the Amlogic T7 USB controller
  usb: host: xhci-plat: add Amlogic T7 support
  arm64: dts: amlogic: t7: add the USB controllers
  arm64: dts: amlogic: khadas-vim4: enable the USB ports
  dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
  clk: meson: t7: add a rate table to the PCIe PLL
  arm64: dts: amlogic: t7: add the USB3 PHY

 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   |  53 ++++++---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       |  46 +++++++-
 .../bindings/usb/amlogic,t7-usb.yaml          |  78 +++++++++++++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  14 +++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  63 ++++++++++
 drivers/clk/meson/t7-pll.c                    |   7 ++
 drivers/phy/amlogic/phy-meson-g12a-usb2.c     |  95 +++++++++++++--
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 drivers/usb/host/xhci-plat.c                  |   7 ++
 9 files changed, 439 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

