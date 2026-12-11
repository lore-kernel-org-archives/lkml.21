Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986108;
	b=O7SInYXYrxtKtfZjKTtRbBNvHXPSGoxW83sYtyfCiBgvccouhaq2BEhU7xyaAqw8+7fp
	 zC6nzinun/uHEO2kBe3/+UAZTlShvHczQ/i9nAVzTQvLV0PN4KuSBeLe61vLcrPQNYRmA
	 +iyfV7KzFdNLyF7yamxsdAxXbeMfP4WYcdsfZICXSSNSNUewRtNCeRxMPnb/RWZBDgCav
	 73MVZTe0vQqGet8fAfcC0MrpNQJYFf+nzBtqKljpqBpZFSIAZ7ill7DSRVJSdp2kL252+
	 rmRbSm5t5W8dgHcJQ0fAl8+G5w0KSn/NwR3GuiXNwDrBxhOr6jbAk4gGwvCZDlIIbzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986108;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fJd6BUJQGomk2bXBHXqoCOW08XhU7e5pzNqYdllKSdw=;
	b=aPtBZpEljnR5O9I9AeBgWyCITzR9Ee4ZvDXeGVnr0JEBVS9kL285PI78jZWMQ5ptdYuO
	 VtuLjp/20Y+txhlLGyBLu9EKcJKoGKp83Np/hvZC0pE5IKnCoYPuKb4kSs+ciF1CilIrt
	 ZQPFTQe2UOy5GmAsrO+aTZEQSZ2HUXEm00zy5tebJlfcBlHcph8HcLAFLAcc/4CXEUiBK
	 EiqwO6j/zMhJ3YPkGpA9MFmPUOFnfpEcazfmUhtfjQT5kCvnkiSRxJNj8woEl7UzPyfDR
	 829+Yl3S8QzX7AqTclzjg2Ix3dm0OwWlN7H6zt5I5gPZrjnPKzRqp+e59zd8bqW5Btg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kjwAaX4T;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0682A606A31D;
	Fri, 11 Dec 2026 10:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0682A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kjwAaX4T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796986106;
	bh=XPRF2e9Di+mgbnODIyqKd6p2z6jR+tBsde6Hv6150AU=;
	h=From:Subject:Date:To:Cc:From;
	b=kjwAaX4T+zNlr+fKRHcekcUyyaUmDjKVVe8e4+Be9xk0XPHbh6imwMOPT77udmWRz
	 eyP3aeIh38Dlhc8EjcM1IpfuXS5peiOZgYTP7ArFYNPvxEBH+ORJEmTsahum+qzvIR
	 weoz/ld3KYAowkZ5rvOYbxrcBeT1VUYyGyzVh5TLFegQdfXbocZr7A/xDZ4RAVOu03
	 0BfmFrBU5TuV/NalgqDOFNizEHqpzEqHMgrLneBgU9Os6xj4EhfC2sZUMxapmTxUj/
	 fv6LYQpQsyPy3OgQXKvWaXRliU3JF4OOD95mZ0eQZNolTsHydFP8K3Mn9E5pkLNkq5
	 OpMUsJnBrHRuA==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8EFEA17E0620;
	Fri, 11 Dec 2026 11:48:25 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Subject: [PATCH v4 0/3] Add support for the Mediatek Genio 520-EVK and
 720-EVK boards
Date: Fri, 11 Dec 2026 11:48:09 +0100
Message-Id: <20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WS22rDMAxAf6XkeQryLU7KGP2PMYYTK61pk3SxE
 9qV/vucdGVsK3R70IMMOjqSfEo89Y58slyckp5G513XxkQ+LJJqY9o1gbMxTzhyxRjPwVgLDVl
 nAm1hTa3rQHEEHYPGLWDGMi60LrS0SYTse6rdYW7w/HLJe3obYp9weUxK4wmqrmlcWC5aOgSIv
 TLGGU71DXlvZovl4nGW4Kgwk0LplAlVMGDQhdfKhM0xPQyrq1oaiU83AZjHEIKJLNUaVax/j4N
 Oka7pfn00QwZNyFlegA1Quta6du1hMH2AcfKpKynQGswJ1arqdjtTdr35P/Hg95vjBUkqi1NbN
 KXUf0MyvCKniw2+BD/s993kKAChQiZQizqC2U/gdKeN86Hrj/O/GNl8qM/ti3tfIAoj2FoXsuR
 GoKHv/Bk/8isyQx2nv4fkEckKq6yRVBe5vIUUX8iCy7vIaQucKlXlmGltfyHP5/MHY/xjVh4DA
 AA=
X-Change-ID: 20251128-add-mediatek-genio-520-720-evk-06162377974d
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>
Cc: kernel@collabora.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986105; l=8944;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=XPRF2e9Di+mgbnODIyqKd6p2z6jR+tBsde6Hv6150AU=;
 b=ujz54YTJX6Ds0ROmgRvLf8JhwYwV25NwOL4evpRqFVm5CVe1NEJATiScrYVL802UKXN7g2aW/
 jJircadtgblBtL1Ra02HbhALZtNPA22khD82JoK/UhyG9xbLzYS/BT2
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

This patch series adds the support for the Mediatek Genio 520-EVK (based
on MT8371 SoC) and Mediatek Genio 720-EVK (based on MT8391 SoC).

MT8371 and MT8391 SoC are less powerful variants of MT8189 SoC
with the following differences:
  - Arm Cortex-A78 CPU core maximum frequency (2.2 Ghz for MT8371, 2.6
    Ghz for MT8391, 3 Ghz for MT8189).
  - Arm Mali G57 MC2 GPU core maximum frequency (880 Mhz for MT8371,
    1.1 Ghz for MT8189 and MT8391)
  - ISP engine number (1 for MT8371, 2 for MT8189 and MT8391)
MT8371 and MT8391 SoC hardware register maps are identical to MT8189.

The Genio 520/720-EVK boards have following features:
  - MT8371 (or MT8391) SoC
  - MT6365 PMIC
  - MT6319 Buck IC
  - MT6375 Charger IC
  - 8GB LPDDR5 RAM
  - 64GB eMMC 5.1
  - 128GB UFS
  - 20V DC Jack
  - USB Type-C Power Adapter
  - Micro SD card slot
  - Push Button x 4 (Power, Reset, Download and Home Key)
  - LED x 3 (System Power, Reset, DC-IN Power)
  - USB Type-C Connector (USB 3.2) x 2
  - USB Type-C Connector (USB 2.0) x 1
  - 3.5mm Earphone Jack x 1 (with Microphone Input)
  - 3.5mm Line Out Audio Jack x 1
  - Analog Microphone x 1
  - Digital Microphone x 2
  - Gigabit Ethernet with RJ45 connector
  - DP x 1 (Mode over USB Type-C)
  - LVDS port x 1
  - eDP port x 1
  - UART x2 with serial-to-usb converters and USB Type-C connectors
  - UART Port x 2 on Pin Header
  - M.2 Slot x 2
  - I2C Capacitive Touch Pad
  - 4-Lane DSI x 1
  - 4-Data Lane CSI x 2
  - I2S Pin header
  - 40-Pin 2.54mm Pin Header x 1
  - CAN Bus x 1 (RS232 Connector)

The series adds two include files for mt8189 (mt8189.dtsi) and common
board definitions (mt8391-genio-common.dtsi) and a devicetree file for
each board.
In regard to the current MT8189 SoC upstream support and this series
provides the following basic hardware enablement for:
  - CPU
  - system and base clocks (including fhctl support) 
  - spmi and regulators
  - power domain controller and all domains (excluding multimedia and
    graphics related ones)
  - UART 0/1/2/3 with DMA support
  - eMMC and SD card
  - watchdog
  - timer
  - efuse and socinfo
  - auxadc
  - PCIe controller and Wifi PCIe M.2 module
  - Ethernet controller
  - SPI controllers
  - CAN
  - USB controllers.  

The series is based on linux-next next-20261210 tag, and the
following patch series are currently required:
- mt8189: Add pinmux macro header file [1]
- dt-bindings: timer: mediatek,timer: Add compatible for MT8189 [2]
- dt-bindings: serial: mediatek,uart: Add compatible for MT8189 SoC [3]
- dt-bindings: phy: mediatek,xsphy: Add support for MT8189 SoC [4]
- dt-bindings: usb: mediatek,mtk-xhci: Switch to ports for USB connections [5]
- Add USB support for Mediatek MT8189 SoC [6]

[1] https://lore.kernel.org/all/20251205064357.13591-1-ot_cathy.xu@mediatek.com/
[2] https://lore.kernel.org/all/20250825033136.7705-1-zhanzhan.ge@mediatek.com/
[3] https://lore.kernel.org/all/20261201-mt8189-dt-bindings-uart-v1-1-fc430da08e05@collabora.com/
[4] https://lore.kernel.org/all/20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com/
[5] https://lore.kernel.org/all/20260916075745.3549953-11-wenst@chromium.org/
[6] https://lore.kernel.org/linux-mediatek/20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com/

Note that MTK XHCI bindings fix [5] was not added as prerequisite.

---
Changes in v4:
- Rebased onto next-20261210 tag
- Removed from prerequisites system/base clock controller and MT8189
  Ethernet GMAC series, now present on linux-next tree
- Added MT8189 UART, XS-PHY dt-bindings, MT8189 USB support series as
  new prerequisites.
  Note that MTK XHCI bindings fix [5] was not added as prerequisite.
  but is needed by series.
- Removed "dt-bindings: serial: mediatek,uart: Add compatible for MT8189 SoC"
  patch from the series, sent in a separate series
- Patch 2:
  - mt8189.dtsi:
    - added all 6 SPI controllers support 
    - added all XHCI, SSUSB, USB PHY support
    - Added EL2 virtual timer interrupt and missing clock-frequency
      property to system timer node
    - Added watchdog label to allow node override
    - Fixed various style issues
  - mt8391-genio-common.dtsi: 
    - Added OPTEE firmware node and reserved memory in mt8391-genio-common.dtsi
    - Enabled CAN interface support on SPI 0.
    - Enabled support for USB Type-C (port 0, 1 and 3) and internal ports (2
      and 4). Note that USB Type-C port 0 is not enabled, as its fully
      enablement requires MT6375 PMIC support, that is not yet available
      in upstream.
    - Fixed minor regulator related issues
    - Fixed various style issues
- Updated copyright dates in patch 2 and 3 
- Link to v3: https://lore.kernel.org/r/20260924-add-mediatek-genio-520-720-evk-v3-0-2ec5c80677d4@collabora.com

Changes in v3:
- Rebased on next-20260923 tag
- Updated series prerequisites with most recent versions and add MT8189
  Ethernet GMAC driver series as new one.
- Added Reviewed-by trailers in patchs 1 and 2
- Patch 3:
  - Reordered device nodes by base address in mt8189.dtsi (C. Tsai)
  - Fixed spmi address range in mt8189.dtsi (Sashiko)
  - Add Ethernet nodes in mt8391-genio-common.dtsi and in mt8189.dtsi
- Link to v2: https://lore.kernel.org/r/20260701-add-mediatek-genio-520-720-evk-v2-0-19d5da4ef984@collabora.com

Changes in v2:
- Added Acked-by trailers in patchs 1 and 2
- Reworded patchs 2, 3 and 4 subjects to remove redundant parts
- Patch 3:
  - Moved aliases from mt8189.dtsi to mt8391-genio-common.dtsi
  - Renamed fixed-clock names in mt8189.dtsi
  - Removed the multimedia and graphics related clock controller nodes
    and aligned remaining clock-controller compatibles to match the
    latest mt8189 clock series revision ([1])
  - Added missing aud_adc_ext fixed clock (used as parent in
    clk-mt8189-vlpckgen.c)
  - Removed _clk suffix from all clock controller aliases
  - Added UART DMA controller node and use
  - Added PCIE host controller node and use
  - Added MT8189 powerdomain controller node and SoC power domain
    definitions (excluding the multimedia and graphics related ones)
  - Added ARM DSU PMU support with fail status to handle its optional
    support in firmware/bootloaders.
  - Added extra clocks in MMC0 and MMC1 nodes, that are now required
    with latest mt8189 clock series revisions ([1] and [4])
  - Replaced mt6359.dtsi include by mt6365.dtsi and added the supply
    definitions and compatible related to this PMIC
  - Added the MT6319 PMIC supply definitions
  - Added the MT6319 PMIC definitions and aliases with two different
    USID and enabled the expected one in Genio 720-EVK devicetree to
    fix this PMIC not being properly detected on Genio 520-EVK in v1.
  - Added the needed definitions, pinctrl and regulator to enable wifi
    module support
- Enabled the MT6319 PMIC with correct USID in Genio 520-EVK devicetree
  in patch 4.
- Link to v1: https://lore.kernel.org/r/20251203-add-mediatek-genio-520-720-evk-v1-0-df794b2a30ae@collabora.com

---
Louis-Alexis Eyraud (3):
      dt-bindings: arm: mediatek: add Mediatek Genio 520/720-EVK boards
      arm64: dts: mediatek: add Genio 720-EVK board
      arm64: dts: mediatek: add Genio 520-EVK board

 .../devicetree/bindings/arm/mediatek.yaml          |   10 +
 arch/arm64/boot/dts/mediatek/Makefile              |    2 +
 arch/arm64/boot/dts/mediatek/mt8189.dtsi           | 1338 ++++++++++++++++++++
 .../boot/dts/mediatek/mt8371-genio-520-evk.dts     |   32 +
 .../boot/dts/mediatek/mt8391-genio-720-evk.dts     |   27 +
 .../boot/dts/mediatek/mt8391-genio-common.dtsi     | 1123 ++++++++++++++++
 6 files changed, 2532 insertions(+)
---
base-commit: 9ee9806cc2bca9def4bc3d5c2871330c2ef82f74
change-id: 20251128-add-mediatek-genio-520-720-evk-06162377974d
prerequisite-message-id: <20251205064357.13591-1-ot_cathy.xu@mediatek.com>
prerequisite-patch-id: 7f2d960cde2f0e0a307721150e83b7b05b9a60d7
prerequisite-message-id: <20250825033136.7705-1-zhanzhan.ge@mediatek.com>
prerequisite-patch-id: 7aeee7d452186b3bc1c11722b7ddb7dfbae7d396
prerequisite-message-id: <20261201-mt8189-dt-bindings-uart-v1-1-fc430da08e05@collabora.com>
prerequisite-patch-id: 29c372cf76fc379b8fbc48a1418ab7be81fc9a72
prerequisite-message-id: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
prerequisite-patch-id: 056bc0dad2858fc30824fcaf2bc55c71ecf4a22b
prerequisite-message-id: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
prerequisite-patch-id: aa6927c613f8d79a12d16b541882a8cadeaecb65
prerequisite-patch-id: 0e1357ddfed311cefa45cc0f2aad1da344aa389f
prerequisite-patch-id: 4333fae81e1192f999a2ab0df2ecf151202385c9
prerequisite-patch-id: ee7ff7dddcc0e998860ee38cf2da94464efbd5b9

Best regards,
-- 
Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

