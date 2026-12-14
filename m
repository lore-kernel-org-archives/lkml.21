Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797291520;
	b=pju3NG/IGEMEelX0zFO6UJzTr9aoNnj/DBvaCFCS3jf3cfy/J9Z6SihytjeNP8hSQVWk
	 4OM0biQEMk6YJTfv9MjqaKyq6JKuhNHZvHLqbivs6u8316Dn7DFbGeRQnSLW4f7X39Sz2
	 jI66JGIqNVq5gmfge4IBHA6bjM3GHq2fm9/LTjzo/LE/glb4NhxlQZr4yKqWRxh7Lylqm
	 jSa2E1GNEV6/f1RWiveHq9nbvxvJ2kB8eC4E1wGwDHorlo710bLAd/xLmh1GmfXqYwcSO
	 /D4piLZi1xdm5mya0cG9BdDbgbQh1+hgaeJCRbEs3HjwnFfBIROut0t0AczcaSQcH5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291520;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=x3VuSvx+mk9PW6EvpIYo5ndtIOvGtROdKo/624a8pZE=;
	b=ioq6yr+KIqhQVla6CRJnWWrn02QYYK9Wzaa5Ylt1d1NrHwh8b3HOPYq+Km/kFNgybA6D
	 dbIbaKiRHPwG4gedMkSRg0K1KteIrmQKpIfXy7Z4cGcPIZtVMBoi2Zp6+N29Fd1hZPS7F
	 SMrdOt3O5M4x8xkJDRW6cgIlYKPDiLAbmtoC/PuT/IIa5E1xwAfZx2FAypDUC2Dc/SOn5
	 SXmnf4oQRBr8fDiBzlQ4SI8zt+IlOgqYfFgm1IVQaN7O6AKCIV3H/oerd7Evbhq2EYaHY
	 ZzkL+OXDV+5efdXw+WUmD07efd9PSiPVvT996JT1Fzc3s6qXELgLZSludf6pVP9ZXog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKLUuihR;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FC9606A331;
	Mon, 14 Dec 2026 23:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKLUuihR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291520;
	b=KiqCWBc82cbJa1kfm/Bhm0lYRwFPVQmvLSBO5qhkDp3qYOU4nYJJpUR21GdJ/hb3PNoY
	 ean+2aO3yOWXeSQJbcfQKq0CafVzQObrGpt/iuAOP+3nWJmRw7ganpEtKADiXmH6vh/s+
	 LXDbWgvg6iSgSxryhcJGRn3ckAbiN0wbpEBCGRLemNrD52c0w3CQOttqsekGpgUYrCdqk
	 dt3IYKXnQkUc7QrlpDa9mq7HaBt09Hol9M7JTn/l1g/pGocrWO+2LGcgLusFcNsnxzDON
	 PfpJJid2OAz5G+3H8Uc9PqKljjvognudXwus8Fd22Z2ZO5j7b42flCC6aFx5LqiCogQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291520;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=x3VuSvx+mk9PW6EvpIYo5ndtIOvGtROdKo/624a8pZE=;
	b=nuAeBqUQWEBRpB+PCd6jomAf0bFVmAem4SSOiIeG53DIg2r8Ig/42AsPlSVGPHxGLnK+
	 Ur7VVr3i9hCiKgSnZElm0R0dH/9/G3EkqhYaBgW1xLsAp8yhfe1LqXxxy04D6+9zmMaah
	 AADVIpvSsS+ecU7yl7LQES1H2c29zigmdjwpOvezYfUs5dYmlhQt9UtKlCE5O1ZAOcwzi
	 8jR/XIcbiCxn7QE9bUQ/FmLrLyPugMuRSXRFcKgrFrJroe3REjy9tx5ONRSLEWhaApzxX
	 t+5jeqU52uH929xJONv/mvZ0A5C+6klDlPV45VObXoKP83tDxA/ddqFDZPaZ/CuniWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E28151F00936;
	Mon, 14 Dec 2026 23:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291520;
	bh=x3VuSvx+mk9PW6EvpIYo5ndtIOvGtROdKo/624a8pZE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YKLUuihR8rYsZZEDlvy0obHiX1659lid93CT0BcM5WrWEKmSf66VeQHflzk/kkyiV
	 2vx2YRXLuYU3EqN4a7T5bCVe1Sd/TLOrfqhN3IRt4p1UB+pht6XA/CaSavJBwzBXz2
	 l3qJJx0SjhDFsBZx/jkAYEK1STkQ+AhzBjiBXfg2WbLVHetz8jrzdwueqrcSJ74Ju4
	 rsnz5to4kKVVV9Elx0RprO3+/65nih1tM6PJJuYSxuPUGu9NV7QbcpbQknwn9R6nvg
	 wRaaELk56SOJPG7SxhUsRLaS0Q6iXyKVl31q81irKLNepCogqmxyH3OQK0xjKBqiim
	 nyWOQPFIShVyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33CC053DD4;
	Mon, 14 Dec 2026 23:38:37 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Subject: [PATCH net-next v14 00/15] Support for onsemi's S2500 10BASE-T1S
 MAC-PHY
Date: Mon, 14 Dec 2026 15:37:59 -0800
Message-Id: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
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
X-B4-Tracking: v=1; b=H4sIANh9IGsC/3XRzW7DIAwA4FeZOI/JhvC3095j2gEIrJnUJApp1
 Krqu49k05IJcUHix5+NfScpTF1I5PXpTqawdKkb+rzB5vmJ+JPtPwPt2nxAGDAJEpAmJgDo2Xo
 6nm40XcZxmGbaRG6DYRCd4iTHjlOI3XWD30kfZtqH60w+fm7SxX0FP6/s+vbUpXmYblsNS7NF/
 GYTlWxLQ4G2IWfzyL1s9dvQp3DuXvxw3pIs4sBgU2NEZrTRqnGKRcVEwcgDw0yNkZlB7YMy+Zo
 rLBi1Mwp0jVGZaZT2Wilr0ZqC0TtjWJXRmVEBEK31nkPJmD8GAaqfMmuLfYgBW3AR2oJB2B0EW
 XMQMsTRCSuN08KpEsIDhLwK4foxizoPFI1gvoTYAWLVqSNbKxJKaCFaY2LZIeQ7lJcqxDNkmQE
 dbcuk4f+gx+PxDfAhWf9fAwAA
To: Selva Rajagopal <selvamani.rajagopal@onsemi.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Richard Cochran <richardcochran@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>, 
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>
Cc: Selva Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jerry Ray <jerry.ray@microchip.com>, 
 Ciprian Regus <ciprian.regus@analog.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=10999;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=yMynYzIz5U2kh4UAVaF7Zr1s+dIO6tG6YeHnCdAU8h8=;
 b=M1mC8T11zvKCeKedxNJBi98vmC4aNAC+codLRSesDwIA0sC/l2Dczf8R7kQQMatS+GrdHRtf4
 k6foYv0W7rDDQ9Dxs9oT6SGZfHMgVy8WXuH+2EQWqd+4lOIZIuBHQqE
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com

This patch series brings support for onsemi's S2500, an
IEEE 802.3cg compliant 10BASE-T1S Ethernet transceiver with an
integrated Media Access Controller (MAC-PHY).

The driver works with the OA TC6 framework that is already
present, and supports hardware timestamping. The framework gets
hardware timestamp support, a quirk to map MDIO_MMD_VEND1 to a
vendor MMS, an API to set the TX credit threshold, an RX
cut-through quirk and handling of the frame drop (FD) bit. It
also moves to its own directory. A device tree binding is added
and the framework documentation is updated.

Through ethtool, the driver provides a register dump, MAC, PHY
and RMON statistics, timestamp statistics and self-test,
including PHY loopback.

As S2500 has an internal PHY, onsemi's PHY driver is extended to
support it. A new PHY core helper, genphy_loopback_no_speed(), is
added for its loopback and is also used by the dp83867 driver.

Changes to the current behavior:
- NCN26000: enhanced noise immunity (ENI) is now enabled and
  disabled together with PLCA.
- OA TC6 framework users: frames flagged with FD are dropped,
  received frames shorter than an Ethernet header are dropped,
  and drivers selecting OA_TC6 now depend on PTP_1588_CLOCK_OPTIONAL

To: Andrew Lunn <andrew@lunn.ch>
To: Heiner Kallweit <hkallweit1@gmail.com>
To: Russell King <linux@armlinux.org.uk>
To: David S. Miller <davem@davemloft.net>
To: Eric Dumazet <edumazet@google.com>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>
To: Selva Rajagopal <selvamani.rajagopal@onsemi.com>
To: Richard Cochran <richardcochran@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Simon Horman <horms@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Eric Dumazet <edumazet@kernel.org>
To: Piergiorgio Beruto <piergiorgio.beruto@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: Jerry Ray <jerry.ray@microchip.com>
Cc: Ciprian Regus <ciprian.regus@analog.com>
Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Changes in v14:
- Added a best effort logic to restore previous unicast MAC
  filter settings, in case update to unicast MAC filter settings
  fails.  This helps if the failure is due to occassional,
  transient SPI errors
- Similar best effort logic is added to OA TC6 frame work when
  update to CONFIG0 register fails.
- Link to v13: https://lore.kernel.org/r/20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com

Changes in v13:
- Serialize statistics refresh.
- Drop the queued TX frame on interface down.
- Remove the unchanged timestamp configuration shortcut.
- Link to v12: https://lore.kernel.org/r/20261124-s2500-mac-phy-support-v12-0-3575855d99f9@onsemi.com

Changes in v12:
- Map MDIO_MMD_VEND1 to vendor MMS through a quirk parameter in oa_tc6_init
- Do not drop a TX frame when no timestamp capture register is free, send
  it without a timestamp and count an error
- Fix races in timestamp configuration and in interface down handling
- Link to v11: https://lore.kernel.org/r/20261113-s2500-mac-phy-support-v11-0-7a186141952c@onsemi.com

Changes in v11:
- Create new patches to move vendor changes to its own patch
- Improve commit message to be more informative of the changes
- Add clarity to kernel documentation in oa-tc6-framework.rst
- Fix issues potential Oops issue in S2500 driver.
- Add logic to take care of frame drop bit from MAC-PHY 
- Link to v10: https://lore.kernel.org/r/20261106-s2500-mac-phy-support-v10-0-31b5a69b85b7@onsemi.com

Changes in v10:
 - Removed config_intr callback in S2500 PHY driver
 - Removed writing status0/config0 from s2500 driver
 - Implemented API to set tx credit threshold and 
   to enable RX cut-through mode
 - Drop the frame when frame drop bit in footer is set
 - Module name restored back to oa_tc6.ko from oa_tc6_mod.ko
- Link to v9: https://lore.kernel.org/r/20261009-s2500-mac-phy-support-v9-0-dcefe1d0bf0d@onsemi.com

Changes in v9:
- Renamed the new phy API from having "fixed_speed" to "no_speed"
- Fixed compilation issue due to having changes in the wrong patch
- Added the MAINTAINERS changes to where files were introduced.
- Fixed coding style issues reported.
- Moved the order of patches so that selftest changes goes after
  s2500 support.
- Made Pier's email ID consistent across to be consistent across 
  the codebase.

- Link to v8: https://lore.kernel.org/r/20260928-s2500-mac-phy-support-v8-0-7e011aacc309@onsemi.com

Changes in v8:
- Modified to use newer MMD based read/write APIs
- clean up by removing unused definitions/initializations
- Better handling of timestamp capture events by using
  bit fields so that we don't lose any event
- timestamp skb queue is protected with spinlock
- added reset-gpio in YAML file as support is recently added
- removed ioctl from OA TC6 framework as it is not needed.

- Link to v7: https://lore.kernel.org/all/20260708-s2500-mac-phy-support-v7-0-478c877aa1a9@onsemi.com

Changes in v7:
- Fixed compiler warning due to prototype mismatch
- Moved the order of patches to ensure dt-bindings comes first
  before it is being used
- Added missing review tag
- Added missing MODULE_DEVICE_TABLE
- OA_TC6 framework enables 64 bit timestamping mode by default.

- Compiler related warnings fixed.
- Link to v6: https://lore.kernel.org/r/20260629-s2500-mac-phy-support-v6-0-18ce79500371@onsemi.com

Changes in v6:
- Changes to ensure onsemi code stay within 80 columns.
- Fixed the error of "not described in comments section"
  in comments section.

- Fixed compiler warnings.
- Link to v5: https://patch.msgid.link/20260614-s2500-mac-phy-support-v5-0-89874b72f725@onsemi.com

Changes in v5:
 - kernel doc related changes in oa_tc.c, onsemi driver files and
  oa tc6 rst file
- Link to v4: https://lore.kernel.org/r/20260605-s2500-mac-phy-support-v4-0-de0fbc13c6d8@onsemi.com

Changes in v4:
 - Added return value comment for genphy_read/write_phy_mmd functions
 - Added genphy_loopback_fixed_speed helper function to be used in
   set_loopback callbacks
 - Updated networking documentation for OA TC6 framework to elaborate
   on what is expected in the ptp_clock_info structure for registration.
 - added spi-max-frequency in YAML file based on alert from sashiko-bot
 - Removed model/version from the onsemi driver's private structure as
   they were useful as "information-only" data.
 - Replaced the non-standard selftest with Linux's standard selftest
   and made it as a separate patch
 - Changed bit manipulation, shift operations to use macros so that
   it is clean and readable.
 - added new read_register and write_register apis with _mms postfix
   so that MMS (memory map selector) can be given as a parameter.
 - Fixed the wrong condition check with NETIF_F_RXFCS to subtract
   FCS size from the length of the frame.
 - Link to v3: https://lore.kernel.org/r/CY8PR02MB92499C9080614FA3CEB8CD0483162@CY8PR02MB9249.namprd02.prod.outlook.com

Changes in v3:
 - Moved OA TC6 framework to its own directory.
 - Split changes to smaller patches based on feedback.
 - Added PHY loopback support as a separate patch.
 - New, read and write register APIs with extra parameter MMS
 - Link to v2: https://lore.kernel.org/r/CY8PR02MB924920C8825C7AE5D22EFA4483382@CY8PR02MB9249.namprd02.prod.outlook.com

Changes in v2:
 - API to add vendor specific MMS to mdio device map.
 - Link to v1: https://lore.kernel.org/r/CY8PR02MB9249D083B637477C254F9B0583322@CY8PR02MB9249.namprd02.prod.outlook.com

---
Selvamani Rajagopal (15):
      dt-bindings: net: add onsemi's S2500
      Documentation: networking: Add timestamp related APIs to OA TC6 framework
      net: ethernet: oa_tc6: Move oa_tc6.c to its own directory
      net: ethernet: oa_tc6: Move constant definitions to header file
      net: ethernet: microchip: lan865x: Depends on PTP_1588_CLOCK_OPTIONAL
      net: ethernet: adi: adin1140: Depends on PTP_1588_CLOCK_OPTIONAL
      net: ethernet: oa_tc6: Support for hardware timestamp
      net: ethernet: oa_tc6: Drop frames if footer has FD bit set
      net: ethernet: oa_tc6: Support for vendor specific MMS
      net: ethernet: oa_tc6: APIs to customize CONFIG0 settings
      net: phy: ncn26000: Enable enhanced noise immunity
      net: phy: Add helper to modify only the PHY loopback bit
      net: phy: ncn26000: Support for onsemi's S2500 internal phy
      net: phy: dp83867: Use genphy_loopback_no_speed()
      net: ethernet: onsemi: s2500: Add driver support for S2500

 .../devicetree/bindings/net/onnn,s2500.yaml        |  71 +++
 Documentation/networking/oa-tc6-framework.rst      | 114 +++-
 MAINTAINERS                                        |  11 +-
 drivers/net/ethernet/Kconfig                       |  13 +-
 drivers/net/ethernet/Makefile                      |   3 +-
 drivers/net/ethernet/adi/Kconfig                   |   1 +
 drivers/net/ethernet/microchip/lan865x/Kconfig     |   1 +
 drivers/net/ethernet/oa_tc6/Kconfig                |  16 +
 drivers/net/ethernet/oa_tc6/Makefile               |   7 +
 .../ethernet/{oa_tc6.c => oa_tc6/oa_tc6_main.c}    | 573 ++++++++++++++++-----
 drivers/net/ethernet/oa_tc6/oa_tc6_ptp.c           |  67 +++
 drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h       | 186 +++++++
 drivers/net/ethernet/oa_tc6/oa_tc6_tstamp.c        | 320 ++++++++++++
 drivers/net/ethernet/onsemi/Kconfig                |  21 +
 drivers/net/ethernet/onsemi/Makefile               |   6 +
 drivers/net/ethernet/onsemi/s2500/Kconfig          |  20 +
 drivers/net/ethernet/onsemi/s2500/Makefile         |   6 +
 drivers/net/ethernet/onsemi/s2500/s2500_ethtool.c  | 392 ++++++++++++++
 drivers/net/ethernet/onsemi/s2500/s2500_hw_def.h   | 167 ++++++
 drivers/net/ethernet/onsemi/s2500/s2500_main.c     | 551 ++++++++++++++++++++
 drivers/net/ethernet/onsemi/s2500/s2500_ptp.c      | 156 ++++++
 drivers/net/phy/Kconfig                            |   2 +-
 drivers/net/phy/dp83867.c                          |  11 +-
 drivers/net/phy/ncn26000.c                         |  68 ++-
 drivers/net/phy/phy_device.c                       |  24 +
 include/linux/oa_tc6.h                             |  33 ++
 include/linux/phy.h                                |   2 +
 27 files changed, 2690 insertions(+), 152 deletions(-)
---
base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
change-id: 20260601-s2500-mac-phy-support-4f3ae920fb73

Best regards,
-- 
Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>


