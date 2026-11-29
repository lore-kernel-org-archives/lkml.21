Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944493;
	b=i/3UEcRnTxvZTTg2S9e4dPBUpb4jR5e9EjIk3IMFu3QPBKIgh++e6W+yx2APSF1880Xd
	 J7hZSZNTXP3K/oPd2oVX6bj0oS5NWumPXtBQqR35Ol9LyvjIgNDW2e9OvIywPqKG0jPGy
	 xaRgCnfFKiZgObKAyPWLxVHEwf/1ZlWrd/h8CieV/GedJTltqYZAEJ4Vj2z8kkONHeJ8A
	 iPzOKB285NyLxyYhDbntT0on4hIYrNkJXXuptQVj4jYFI1E//izHQJgGGs1KyCWTbSADD
	 Xw7hYGgqU+Q8ljq4VV+ZxRdNLka5UBWZdpnNiaUOSLHzcQ/dSKOgBup8F9kZgkMPvSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944493;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o7A7X3OTs4jQXGSbB0zMa8yXuETXPlaJVK/U0i0clS8=;
	b=j+CX52p7Zz7aCJ53Er3/VT9LyFolSC4pqhar8mKuGIGVGp6Z3/u6h433K6FFX/kAE4W0
	 id2A2NlhJ4kCuk3Be00T1gfreP3f2JsFJ2guYs0s6gc3UbwUgDvfR81d9l1Ydqc5As+A8
	 zQdG49lef4tZtOusubkzEWqgV8pMg6L2TnSBd61bGnq/CJ0JlVDTeRcZicXOg5ApxAvIk
	 txpuKpShvCwRCrCFwChVmWyV1HpwUSnxO6CokLEachVExe2mUeN61+PDOb5vRGI34xh3g
	 BWHBHjRTbyUFxI3x5eRj3RbaWH3nY5OIhBIaFoCuwAUKf3ZcBYNpELDKNtmY9oOI5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A534606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A534606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so6358562f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:28:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944492; x=1796549292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7A7X3OTs4jQXGSbB0zMa8yXuETXPlaJVK/U0i0clS8=;
        b=FMm0EX5xtCDrLsnSxJCEUwKV20RU5jEmrnKcUrlnrgjAkwxDKmWoUkwz429ozYOa1t
         LrekcVu9vhJGJ4q2/BQepEgqjZchStEmUbgsLOahRri+raTLm1T2d32Sv2uLxMo9Ei+I
         JBhWNtSeUCrGS5ttlM2mouPia0a2ci3SFXYx4+x8+vHOp+KtBgwT9as862wsUustzLur
         2LB/cvBqvsli3ANIeDbPpc/W8zwXTH57HLAFzj+AqxQTn4l0j3HxBrZbWYPiTLNd+8NH
         re0HOCywY2pdP2v5+SlhwWCruUo6qJNrcJUXEdJ9KPWuq22QelZVGHl/eFqzFVv3we5N
         fJow==
X-Forwarded-Encrypted: i=1; AL+hErFAKHqgWV6uUK0R212yRF5G8UcgX7DA09q4CgjvpnCNstti+9O/aJ74tPCrE5L1zvIT+5PR9QYrlKHwl8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oaWnCyjgmcASVwnv8xtDCnPzzeOdFZ/+vsLely6+UYAgb+x0Z
	LirhgPoP6gCHV9r/GiTz/4e+8pNtDYAFFgmeeBJlmicmK7DnjC7bL8XZ
X-Gm-Gg: AZFdTZdRJ0H7rq9RnCENMcR/UszBDeoZ7mfvQVMNWBPYEewevllT6RxHHB8uw0RB83m
	GZzQ6GeQYuQT/WSRLIYy//leMFC/l4m9foTjq9i7ZIbDAPg0N4HPuThqfS4IcIRyLwFC0gkNkqD
	LA0mphElyWzEzoVuq9VNWnmWlPZHBvUgoOhCP7GK24vzPWpPG2NVP6DR3liwKUDKrOyDOPccg06
	ndJ/ur3xMjEt+cj7K+n1cAPSbrjlDK3kZNR1XJo1BEW21yDCOygtQo+PfI7ldCemgdS3TcNAim1
	pKbD9veR7P/+xve81ipPZHyV6f6FWNWsUt38ZzOCo2Spambrz2yzeHIlNH3thYQONbLPSa5js5t
	BQvPwH7vH4/I63aS8/U3++7psYydYM8Qj4+5o6J7y/uPR+wXdQKnaspqFy7PkbLQEcKYGogda/l
	mslgLC7yX93v8c7r4rWBy/x/XamA6jpFqb3Kmh1ES+2cG7iOiSjlV3AZ0q3X8aNW2KEmpQsoiWV
	iX62mRL/CaFZta7Yi8WvvDNM/lj7A97nDr1i45DkkSSD/5vu7k/A8KyTsLFYrdC3PCDlpjTXIt4
	w5ya5HH1LwOJCWWOvUhdcHubaTbWe+n8xvB0VmlLh+PWm06XDpzx+jOQ8ZlsRcHJRkPcUK+ep8+
	V+nn5+D57RbkRO2rcKVweo3X2
X-Received: by 2002:a05:6000:2990:20b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4abb400bb25mr44168695f8f.36.1795944491591;
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/9] Add USB support for the Amlogic T7
Date: Sun, 29 Nov 2026 09:28:01 +0000
Message-ID: <20261129092810.146043-1-tanure@linux.com>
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
 - amlogic: 5, 6, 9 (device tree)

The series is based on next-20261127. Patches 1 and 2 build on the S4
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
 - Patch 8 sets bits 18:17 of combo PHY register 0x18 to 2, as the
   vendor driver does. Neither the vendor code nor the datasheet names
   this field.

Tested on the Khadas VIM4, on next-20261127 after warm reboots, and
with the same patches on v7.4-rc4 also after a cold boot:
 - USB 3.0 socket: SuperSpeed, 101-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

next-20261127 does not boot on the T7 as is: since 8954a462e433
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, because the T7 firmware answers
CLOCK_ATTRIBUTES with 20 bytes instead of 24, and the SD and eMMC
hosts then fail to probe. The tests above ran with that check reduced
to a warning. This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

Lucas Tanure (9):
  dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb2: add T7 support
  dt-bindings: usb: add the Amlogic T7 USB controller
  usb: host: xhci-plat: add Amlogic T7 support
  arm64: dts: amlogic: t7: add the USB controllers
  arm64: dts: amlogic: khadas-vim4: enable the USB ports
  dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
  arm64: dts: amlogic: t7: add the USB3 PHY

 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   |  53 ++++++---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       |  46 +++++++-
 .../bindings/usb/amlogic,t7-usb.yaml          |  78 +++++++++++++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  14 +++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  63 ++++++++++
 drivers/phy/amlogic/phy-meson-g12a-usb2.c     |  95 +++++++++++++--
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 drivers/usb/host/xhci-plat.c                  |   7 ++
 8 files changed, 432 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.56.1

