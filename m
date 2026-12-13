Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161662;
	b=x2OVM4ews6T+Kh5RmymXlbNOs5mm2h6O4vV65xM5l0v3kIYl4+NXewa/ow7Cg+LhF4q2
	 sW2WVmvjTCTe/gMcAIcBykwTJyFPO0+56YdR8fVgE16CEtQD5c/ONQOMs/AHWlTMagIGb
	 6Ro9yPQPJyU0/zqZgPaR6hOagtok+/FaQU1icH+p2YYRecAnRHo4YnV4c2nhvB8AhdFSK
	 DjXeZPpFRI+A8bR/xhLagEPRxZ1bqvxIexe0qb4Qp8nggHEzBMzW3QtGXFrjlTAFWECuA
	 8EZbi+BqXuhgrR5fq792ZnV1mzgKIG6ShuZw+DoqeJ0rFudoNZX6evjviPzp8g4B14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=;
	b=dr8YnM3rY+NafMfkH/uVZvdiqV62JGSpahGg9CovThrbQAyTz6LX2nb8coFgafEzStAh
	 gyLGDTtxrSCFkvzxTy7I3oaZA2m5rlrb1hmbKPMQ8wo1ctGMQduZFxK+tEVH9s1ed1YrL
	 f1egoptNyPPnpfcVPA6YVb0FKd7lPgDBM2EmyOfDWnj+hIgNdrrahg8P33wK3I/aVGaqd
	 Uqy/cfsU0U7bDF1nLNmXZE0/VkIiVu4kpz+pGrybdHHPCFWacYzictWmYcIBdb1M5nG0C
	 O7Elbr6dywL+9k8SadoDDz4HwACfNcTi64RfIlAXBo+dI5aXAD/GgJZy2s/VWDzmkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR4xZk6r;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC161606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC161606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR4xZk6r
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso355255166b.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161660; x=1797766460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=;
        b=lR4xZk6rh3H5gVAU5+xtfoEEQy98fo0sX/gjDAW46if4USU0RT3yEhs4E4xGfMsIRx
         NJPQbPMey8YwMjiZdJkXa6Bx3BP/jCGPakbHgolZv/iquDl3+tELoztOefYXC+CgFJ8/
         jxD3bIqhOUBGNoq0pdRs7pVkdk7qpN5gOMRE8Dp7i+nMx483Z4mD56A+88jBpZ63qalI
         bP74d2JFkd7SFFk67LJectksimInZDFCZqRZX1YZC+9qjuMuIUlE5Wr99+T52gFi5c3Q
         1HhZzRK+Pv4rTIDwl+O91H2w2j/5pxf08L1gbgH1HkHjtquhbhCLj7o8RCFDnQYH7rmL
         VX8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161660; x=1797766460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GErLkXABkW2d9aicota1gXFAnz2H6VRWG31eP4p0lDc=;
        b=sYt63Vl8stKaYtSNBsWrYI/XFN+YIebURRh/LrPvi6HaFJOT8q0fwMa5eN6n2mxLUK
         NjA+jZ+rS4RpGxJCxNicUbPiZiaBsYkaAJT8AqqWB6gD73UjWGqM7xob0tIWRWZaGS91
         wOsUdedIjk1dEWXrWxn8AIWZVjn/Hq9ezZeKp7RlWcIJJh2Wf+xTzb5SiKCb6fLwFJoE
         q1ZWId2Bb/VfrNCUJOwTbAZIDoKUKC8SiyYSM554toGwnEFtZ0N0w3EMkyPeWan2tk6G
         M88HvNTbqyHutDvhJngxG2EZOcHTK9lNcUpONoBDe6/buUm9V0Uq86JMqagz14gIpK5l
         hxWQ==
X-Forwarded-Encrypted: i=1; AL+hErFCoPvCg+sEHZHM6+W8gbSjYfvmTUZb/lYkhBi3p5soW+beuMH2U84VT7P2IsRYm6Ct9r6Krl/MBX2pt8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj7xf+Fxdv5KZIDQQI29XImFQ2GE9YwIrPFBemtvfhh3jYdlaT
	3BM936d3PoqJVPFMBsPHnKbRg4h48ZNyiOhDWB4DP47T9gEuqND6jKEM
X-Gm-Gg: AZFdTZfZUrpAEGqJZc9gpyNHbSNNtp9Ri4uIHxk742ll0EobUBa/wRA/xPL4/IRhSzJ
	2v9nigLHA9XnPrBENEHjxgHsGW6hlg4Zoap7PqavBuyQL59F0N61AgI3HvIkz0gIla6y2z8dh2p
	T1S92JZDnHqHo2ZvYqzdS7D2EKCmbKyYN5TsZ1SCWthfRv3LgauxNyO7ri0Pi2bgdYNygDUbjhd
	3g8yuSKUAPt7yzWkTf/adnB0Pz9DDa7pgznnhYqHxlauiBVPZpVW8HJzn21XKY6kvy3sTnR55Ks
	yeEjInCkYmXKWRMWC8/nV/Glq3i2OJpR/lcSh3JxriEdQUI1ExSDVV22+4ZC53jJKYe3FXXtwxU
	kZ5dIOW0S/0ATfbg0RvQhUFOFTrifyLNuIpK1h6oU7sbNltJJ9aHKgPt18cqN9/TVTiI11qzndM
	4LOcN/g5CrRqNu+V4xOwYgSJL1Z/PYbfYdBPNYqfTzyM52bsQrPbA473CDVj7zJiTvEYpLuRcV+
	AmuFZQTbsyDqAHsY2nziF3e/DWto+d4Eb1RdS1YrkH83Il9BOUW9YPoY7bKfYnTzc69kn6omoIl
	cDTXpi31TsLZMP0JAPNZuDwyzjFYgUnydt1xpaSArLVlst4=
X-Received: by 2002:a17:907:9494:b0:c55:a19e:e2b8 with SMTP id a640c23a62f3a-c55edd851f6mr235775066b.40.1797161660131;
        Sun, 13 Dec 2026 03:34:20 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788edfsm58122666b.13.2026.12.13.03.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Sun, 13 Dec 2026 12:33:35 +0100
Message-ID: <20261213113411.2139181-1-wafgo01@gmail.com>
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

This RFC adds brcmax, a new SoftMAC driver for the two 802.11ax d11
cores (rev 130) inside the Broadcom BCM47622 family. I use the BCM6755
in the ASUS RT-AX56U. Slice 0 is a 2x2 2.4 GHz core, slice 1 a 2x2
5 GHz core. Both have an ACPHY rev 51 with a 20704 radio and sit on an
embedded bcma bus. There is no firmware CPU, the host runs the MAC
like brcmsmac does. The vendor uses the closed wl.ko.
I wrote the driver from reverse engineering of the vendor wl.ko
(disassembly) and from register dumps of the running vendor driver on
the same board. No vendor source code was used.

What works on both slices:
- AP mode with hardware beacons and station mode (one interface per
  slice)
- HT, VHT and HE-SU (AP only) rates with minstrel_ht, 80 MHz on 5 GHz
- A-MPDU TX, RX block ack, one TX fifo per access category
- hardware CCMP keys, multicast after the DTIM beacon
- channel change inside the band
- hardware TX power control with the mac80211 power limit
- monitor mode with the signal per frame

Not done: HE and power save as a station, MU-MIMO, OFDMA,
beamforming, radar detection, scan of the other band (each slice has
one fixed band).

I tested it on the RT-AX56U against an OpenWrt station (MT7981) with
WPA2. TCP through the router: 5 GHz HE80 2x2 about 375 Mbit/s up and
275 Mbit/s down, 2.4 GHz HT20 about 98 / 85 Mbit/s. AP up/down,
rebind and kmemleak loops are clean.

Firmware: the driver needs brcm/bcm47622-d11.bin. It holds the
microcode and initvals from the vendor wl.ko and the PHY and radio
init data of the vendor driver (as op lists for a small interpreter,
not as C tables). The format is described in ucode.c. I build the
file with my own scripts from the RT-AX56U firmware, but I can not
share it. Arend, would Broadcom be open to put it into linux-firmware?

Questions for this RFC:
- Is a new driver below brcm80211/ fine, and the name brcmax?
- Is it ok to keep the PHY init data in the firmware file?

Structure:
- 1-3: bcm-pmb power domains for the two WLAN slices
- 4-5: brcm,bus-axi binding to DT schema, BCM47622 WLAN subsystem
- 6-13: bcma support for the embedded WLAN bus and d11 rev 130
- 14-15: DT nodes. They apply on top of my series "ARM: bcmbca: Add
  BCM47622 and ASUS RT-AX56U" (v4), see the prerequisite IDs below.
  The other patches also apply to net-next.
- 16-25: the driver, split by file to make the review easier. It
  builds with the last patch.

Wadim Mueller (25):
  pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
  dt-bindings: power: brcm,bcm-pmb: Add BCM47622
  pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
  dt-bindings: bus: Convert brcm,bus-axi to DT schema
  dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  bcma: host_soc: Add support for an embedded WLAN bus
  bcma: Translate core addresses through the bus ranges
  bcma: scan: Fix core revisions of 128 and above
  bcma: scan: Skip cores with slave port at address 0
  bcma: Add BCM63178 chip ID
  bcma: Reset the second master wrapper
  bcma: core: Pulse FGC after reset on d11 rev 128 to 132
  bcma: host_soc: Add BCM47622 WLAN bus
  ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
  ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
  wifi: brcmax: add headers for the BCM47622 802.11ax driver
  wifi: brcmax: add core, firmware and microcode loading
  wifi: brcmax: add PHY and 20704 radio init
  wifi: brcmax: add RX calibrations and noise measurement
  wifi: brcmax: add TX power control
  wifi: brcmax: add DMA, buffer memory and RX status ring
  wifi: brcmax: add MAC control, beacons and keys
  wifi: brcmax: add TX path and rate entries
  wifi: brcmax: add mac80211 support and debugfs
  wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry

 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 -
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 161 +++
 .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
 MAINTAINERS                                   |   7 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  38 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |   8 +
 drivers/bcma/Kconfig                          |   4 +-
 drivers/bcma/core.c                           |  91 +-
 drivers/bcma/driver_chipcommon.c              |   7 +-
 drivers/bcma/driver_chipcommon_pmu.c          |   3 +
 drivers/bcma/host_soc.c                       |  50 +
 drivers/bcma/main.c                           |  30 +-
 drivers/bcma/scan.c                           |  79 +-
 drivers/net/wireless/broadcom/Makefile        |   1 +
 .../net/wireless/broadcom/brcm80211/Kconfig   |  14 +
 .../net/wireless/broadcom/brcm80211/Makefile  |   1 +
 .../broadcom/brcm80211/brcmax/Makefile        |   6 +
 .../broadcom/brcm80211/brcmax/beacon.c        | 214 ++++
 .../wireless/broadcom/brcm80211/brcmax/bmc.c  | 177 ++++
 .../broadcom/brcm80211/brcmax/brcmax.h        | 441 ++++++++
 .../wireless/broadcom/brcm80211/brcmax/cal.c  | 705 +++++++++++++
 .../wireless/broadcom/brcm80211/brcmax/core.c | 233 +++++
 .../broadcom/brcm80211/brcmax/debugfs.c       | 269 +++++
 .../wireless/broadcom/brcm80211/brcmax/dma.c  | 219 ++++
 .../broadcom/brcm80211/brcmax/iqcal.c         | 396 +++++++
 .../wireless/broadcom/brcm80211/brcmax/key.c  | 122 +++
 .../wireless/broadcom/brcm80211/brcmax/mac.c  | 390 +++++++
 .../broadcom/brcm80211/brcmax/mac80211.c      | 737 +++++++++++++
 .../broadcom/brcm80211/brcmax/noise.c         | 316 ++++++
 .../wireless/broadcom/brcm80211/brcmax/phy.c  | 176 ++++
 .../broadcom/brcm80211/brcmax/phy_ac.c        | 321 ++++++
 .../broadcom/brcm80211/brcmax/radio20704.c    | 636 +++++++++++
 .../wireless/broadcom/brcm80211/brcmax/rate.c | 552 ++++++++++
 .../wireless/broadcom/brcm80211/brcmax/regs.h | 222 ++++
 .../broadcom/brcm80211/brcmax/rxhdr.h         |  54 +
 .../wireless/broadcom/brcm80211/brcmax/seq.c  | 313 ++++++
 .../wireless/broadcom/brcm80211/brcmax/shm.c  |  24 +
 .../wireless/broadcom/brcm80211/brcmax/sts.c  | 199 ++++
 .../wireless/broadcom/brcm80211/brcmax/tpc.c  | 457 ++++++++
 .../wireless/broadcom/brcm80211/brcmax/tx.c   | 987 ++++++++++++++++++
 .../broadcom/brcm80211/brcmax/ucode.c         | 204 ++++
 drivers/pmdomain/bcm/bcm-pmb.c                | 270 ++++-
 include/dt-bindings/soc/bcm-pmb.h             |   2 +
 include/linux/bcma/bcma.h                     |  15 +
 44 files changed, 9097 insertions(+), 118 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/core.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/seq.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/shm.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
prerequisite-patch-id: fa57f49dce9a06e296351ad8cd6a8276cb335e6f
prerequisite-patch-id: 778e52b5260b8115cff2ab3ac419b666c9557a61
prerequisite-patch-id: 8fe12b26c9f4e791154653fe2a8549b65e7944ad
-- 
2.56.1

