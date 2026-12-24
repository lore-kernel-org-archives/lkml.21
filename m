Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104348;
	b=WOWhiZ0ad0zQjdbtSqb579OtbGk6Z/43XCWBkBv5Uw+Bb1t/aYN2ni23XHZjulQYJY5S
	 /J5LzmXsPjqJVW6oBSazAAw5Y37GIgqq+v9mGkKBJXoKHZ/ZZeB9deN5pi/XbgGU4/WrJ
	 RKBAxdojMFW22pyfbYP26VJM+q5FD4SkSR1wCx9KaInrYP8dRA2SZ4FT+NTl0UIpiOIy/
	 WYzd4MppoVzLFGxxeNAzYmV5Y9KdjtyXpJMSo8gUP+4k5a2ZAsPU69GSmfFFBuQLlhzJt
	 gc7hsII7TNPO8ajUdFnsv90gW8cT0xTx0Ufu5yGSaB1M3gCXOxA2kk0Le4KynlW3buQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9K1rFJktikOMyYFkrIQALxbV81ZNwUTH1ay3i/2hxOI=;
	b=CZ9dSu58u+wbAUTiv/dCR/oN5B6qNFMsPgVRcEOI2QhCZeS352Tu3M7sGQy6EQ8nm6GS
	 1EBIK43LmZFnSlUk8N/3zYIfzyQ1uHpOiaomqy2ccyiL0nqWMRz0Eg1OC2u+jVS5TGaF3
	 QbRuif/1Kmg6Ai9XASnDuwjEbBQ4iXYWih6QEOEJnP1o36Cq8uifNgKO4VUxUIry4sHK0
	 aklUJkFRgltjqiykcCK7L6lhcZ4ry6gJWa4pnfphJbZRU2axz3VN8lTOvmDPBiIBrERKA
	 UxnECA0MjAcg8nYLMTy0JkYPK0bMspVQ6G38SdoYJEnI3dauJjnCT+AsA/92y/tkRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LrgWPyVI;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAEC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EAEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LrgWPyVI
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b53c453402so390952a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104347; x=1798709147; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9K1rFJktikOMyYFkrIQALxbV81ZNwUTH1ay3i/2hxOI=;
        b=LrgWPyVI893T44E3oa0zchLMVipYXmLDSSizbneMQF44QMoG6p/jkTMcS7ZXVxpp0V
         Nz7hQqceDMdxhlCwtcHcg3vgHRvmGuEIHpwPIeBCbUN1/eEdHxPo+2GB4B6MdNpdHBz6
         p+wDR1exu6Tc5X7PRyDtQuCnvIOaEBBlRFMAvUWdOFPuk6TWTdKyv4tMwTOoMqwFnR45
         9wgTZjzGU/RGyxgskCzD540bsgzxGRzlRnCWxXL9EBXXTURool1GfZnoF62ElTiQQ6nr
         DL/OctFq/G9K5EeLCb0dh3r9E7rtHUvHs7Al38hCVtGzc5x+7v5M9RQz1DxwdtT9ncW2
         qBSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104347; x=1798709147;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9K1rFJktikOMyYFkrIQALxbV81ZNwUTH1ay3i/2hxOI=;
        b=00PshNySpK9ZfZ5XIdjEeK7kMfQIY0wW3x0GowK4+62AJOF1eItnYNPBzFSDHO6a2J
         eRJBn3mR6dfRldKdqB7aqO+uz+rwND7cl6PExjueaTx2XSR2RGFCoakYBzc9dJTOR6Qz
         TGoNwSQKnF3X+FYgcg7PY4IZE3gpEIsTiV+YLF54paDoTuocr1isu1PiQuZ+8b/7N2+z
         rCFmHnZrjFAePfyLgHUVmFFMBA+32rY/rPjDU4VUngWnXAltpm+Jpt2THGLwprR05JNs
         caRX8dgSzUBLjiE3N0/zjGxmqqavwy3NiPCIlFS8R1hQKcTboc1O+YYgqrZnce8ctTjc
         YH9w==
X-Forwarded-Encrypted: i=1; AL+hErHxMFBlmBQI57iAg41vhmrIMGmR7RRRD4pOplOqOm3rp0jAF9zUISIYdBaTc70SLndFkoDOufqL+SOXLNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTwglo0YUw9fM8fQc12kP1W2DE+0710LdHLnv9JsIAzZoNoksL
	WUaGKyxAPPiAfJc5n9eLm+RXdTU1b5CJXRKUou1yXFW4cyeXjCvFUHxU
X-Gm-Gg: AZFdTZebrMWcIaJfr+AeQsdeBtFtXRKs9xUdZyPsa4cHR+G1hlBqFhsNfBf8H8m/W4H
	X/1bS8IEkKcz+KdAdpdMjzR1US+i6MD3+EBf5eyp5HYm3Rzwrzp++CWZJOMcTe6DIbHz/KBig+0
	rVdOtzmeRezkiPIOL+2zoK2R3jsD5hoTZikVxqrVyip57mQH8SC9cvxIo/ANbYKGvBqg5owG9ad
	PKi3IulHeLikme7cyENJoQ0z94sYKIq+cnHBwyWUeF+Au3EPTM4MMWdUd/s/rSGOvRkd+w/STma
	C1lYrqFpw4DFLSNMj887qVz7nLe3TwnDPyqn/k0GN1wYCOAxksK3XZNm3DzyfxyZMBTq8R9g+qQ
	jQufTLUYtvbGNLLn9Mq74mHelLWeRGBDpqZJ5Mf3fbtFdKzsgwZ8KywcVsFPXWXPJ8K25m8+6AK
	0+IvOGpdiP3tgU1VA6itjCaKBVL84wZQPiVFUeMWcOTOErgVypeUVskX3i+0POfvCU6MehxPO45
	K4zrGFKuTFkosk+vbqBpY4j1goC6y2s1MGF9i2h9L8NqFyEydn/etc+amh+s/M40bSwQXKT4aYq
	2rFyRhg7B3SmlZXO3gX63I3rVBwI1Eipi4kXx6m68HBocMBS4pkSL1yF15d0nOsN9QwuCtWXZT5
	9gS0brYp5RB5L0d0wQajHklkywbdMoGKhl8wuFBzj7w==
X-Received: by 2002:a17:90b:4a01:b0:3b9:7f98:ba06 with SMTP id 98e67ed59e1d1-3bbbb47ccccmr12783469a91.3.1798104346626;
        Thu, 24 Dec 2026 01:25:46 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:46 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Subject: [PATCH v10 00/10] phy: rockchip-samsung-dcphy: Add the MIPI D-PHY
 receiver
Date: Thu, 24 Dec 2026 17:25:05 +0800
Message-Id: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPHkLGsC/23Qy2oDMQwF0F8pXneKJXv86Kr/UbrQSHZiaB7Ml
 CEh5N/rZNHMOAVvJDiXa13UlMaSJvX+clFjmstUDvs6gH59Ubyl/SZ1RepCoUanPUInfNyeu/H
 UzdBFyr3PJkmWqKo4jimX0z3u86vO2zL9HMbzPX2G2/b/nPp0ZzMHw5qZOH5sdlS+3/iwU7ecG
 ZfWrS1WyzkyG0sWkFprHjaAXltTLaFgzxhJMrfWLmzb2VabwUfvjEVjpLX9nwUNTee+2uTMYGO
 iIeGTdQ8LbWdXrbgAA6EejHv6r1/asLa+2iAJSIgNedvasLDo1zZUG0VyyjEiwlPn+LCo7drG2
 61IgHPyuTduaa/X6y/E4YB7hwIAAA==
X-Change-ID: 20260721-dcphy-rx-v1-9af57f3edfd9
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Sashiko <sashiko-bot@kernel.org>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=10762;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=J2qT+Jc96++ANDFhjJAhDRwklYLts9FtAs7OEF59B0U=;
 b=0ZAlB7AngdUy9rk8WDya9XNMYACOGMs+Wu4r4XJjHPzw3Ltdo0RC6MQNHdosk/DhQC9avYijX
 COnmIMJzewpCqKfwI+oRKPvMsfhMbBZMWpsKGEGAh7VIMGyaViItJZe
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=

The Samsung MIPI D-/C-PHY block on RK3588 and RK3576 has a transmitter
for DSI and a receiver for CSI-2. Both can be used at the same time.

Mainline only supports the transmitter and models the block as a single
struct phy. The PHY core refcounts power_on() per struct phy, so the
receiver cannot be powered independently of it, and the single
devicetree cell selects the mode, so the provider cannot tell which of
the two a consumer refers to.

This series registers a struct phy for the PHY transmitter and one for
the PHY receiver, and implements the D-PHY receiver. As suggested in
the v5 review, the single cell of the binding now selects the PHY
transmitter or the PHY receiver. The cell values are the new generic
PHY_DIRECTION_TX and PHY_DIRECTION_RX constants. The PHY transmitter
and the PHY receiver cannot run in different modes. A phy-type property
of the PHY node therefore sets the mode of the whole block, D-PHY by
default.

  1/10  adds PHY_DIRECTION_TX and PHY_DIRECTION_RX to the generic header
  2/10  changes the single cell of the rockchip,rk3588-mipi-dcphy binding
        to select PHY_DIRECTION_TX or PHY_DIRECTION_RX, adds phy-type for
        the mode of the whole block, and keeps PHY_TYPE_DPHY and
        PHY_TYPE_CPHY as deprecated values
  3/10  unwinds the PHY transmitter power-on when the PLL fails to lock
  4/10  always writes the rate-dependent registers of the PHY transmitter
  5/10  moves the block-level setup (APB reset, BIAS) to runtime resume
  6/10  explicitly requests exclusive reset controls (no functional change)
  7/10  names the transmitter helpers and ops (no functional change)
  8/10  takes the PHY mode from phy-type and the PHY from the cell, and
        keeps the deprecated cell values on the PHY transmitter
  9/10  registers the receiver's struct phy, takes PHY_DIRECTION_RX in
        of_xlate() and implements the D-PHY receiver bring-up
  10/10 adds the MIPI CSI-2 receiver nodes on RK3588 and connects them
        to VICAP

10/10 has to wait for 1/10 to 9/10. It uses PHY_DIRECTION_RX from 1/10,
and the csi nodes need a PHY driver with receiver support.

Compatibility
=============

In 2/10 and 8/10, the old cell values PHY_TYPE_DPHY and PHY_TYPE_CPHY
remain valid as deprecated values. They select the PHY transmitter, so
existing DTs keep working on a newer kernel.

New DTs following 1/10 and 2/10 are an ABI break on an older kernel. The
older kernel ignores phy-type and takes any cell value as the mode of
the block. A DSI node with PHY_DIRECTION_TX therefore gets no display,
and a CSI-2 node with PHY_DIRECTION_RX gets no camera.

In 10/10, the dsi nodes keep PHY_TYPE_DPHY, which older and newer kernels
both accept. With the csi nodes disabled, the display therefore keeps
working on either kernel.

The csi nodes in 10/10 have no older value to keep and have to use
PHY_DIRECTION_RX. Enabling csi0 or csi1 therefore needs a PHY driver
with receiver support. Since v7.0, a CSI-2 host driver probes the csi
nodes. An older PHY driver then gives the CSI-2 host the PHY transmitter
that drives the display. The camera gets no frames, and the display can
stop working as well.

Testing
=======

Tested on an RK3588 board, with a DSI panel and an IMX219 camera on
DCPHY0, and an LVDS panel behind a DSI-to-LVDS bridge on DCPHY1.

  - The PHY transmitter and the PHY receiver run at the same time: with
    9/10 and 10/10, both panels light from boot, and the camera stream is
    shown live on the DCPHY0 panel.
  - The two can be powered independently: the DCPHY0 panel is turned
    off and back on during a 1200-frame capture, and the capture
    completes.
  - The PHY receiver does not need the PHY transmitter: with dsi0
    disabled, the camera alone brings the block up and streams, which
    relies on 5/10 moving the block-level setup to runtime resume.
  - Existing device trees keep working: with a single PHY_TYPE_DPHY
    cell in dsi0 as before this series, the DCPHY0 panel lights.
  - The DT of 10/10 keeps the display working on an older kernel: with
    the csi nodes disabled and without this series, both panels light.
  - The new cell works for the PHY transmitter: with PHY_DIRECTION_TX
    in dsi0, with and without phy-type = <PHY_TYPE_DPHY>, the DCPHY0
    panel lights.

No WARNING, underflow, "Internal error" or Oops in dmesg in any of
these.

Not covered: the receiver of DCPHY1 (tested by Quentin Schulz on v6),
the 4-lane receiver path (tested by Sebastian Reichel on v9), the 3-lane
receiver path, and RK3576. 3/10 and 4/10 fix states found by reading the
code. Those states were not reproduced on hardware.

This series was prepared with Claude through Claude Code:

  - It checked the driver against the vendor driver and the TRM.
  - It drafted the code. I reviewed and reworked it before committing it
    to my tree.
  - It checked the wording and spelling of the commit messages and this
    cover letter.
  - After I ran the basic pipeline tests, it generated more test cases
    and ran them on my board.

---
Changes in v10:
- 8/10: rename legacy_mismatch to legacy_dt_phys_mismatch. (Mani)
- Collect the Reviewed-by and Tested-by tags. Keep them on 8/10, as the
  change there only renames a field.
- Thanks to Sebastian Reichel for testing v9.
- Link to v9: https://patch.msgid.link/20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com

Changes in v9:
- New 6/10: use devm_reset_control_get_exclusive() for all four reset
  controls instead of devm_reset_control_get(). (Philipp)
- Keep the Reviewed-by tags on 7/10 and 9/10, as the changes there only
  follow the getter change of 6/10.
- Link to v8: https://patch.msgid.link/20261127-dcphy-rx-v1-v8-0-9ddfef99221d@gmail.com

Changes in v8:
- 1/9 and 2/9: drop the Tested-by tag. (Krzysztof)
- Link to v7: https://patch.msgid.link/20261118-dcphy-rx-v1-v7-0-8de1adac3a74@gmail.com

Changes in v7:
- Collect the Reviewed-by and Tested-by tags. Keep them on 6/9 and 8/9,
  as the changes there only rename and move fields as Michael suggested.
- 6/9: also give the PLL helpers the tx_ prefix, and move the master
  reset and the PLL state, which only the transmitter uses, into
  struct samsung_mipi_phy. (Michael)
- 8/9: put the receiver-only and the transmitter-only fields of struct
  samsung_mipi_phy in a union, and move the slave reset there as well.
  (Michael)
- 8/9: use a single space before = in the receiver's phy_ops. (Michael)
- 9/9: restrict the commit message to what the patch does and how it
  affects an older kernel. (Michael)
- Thanks to Quentin Schulz for testing v6 and for pointing out that the
  U-Boot SPLL fix is merged.
- Test with mainline U-Boot v2027.01-rc2 and drop the note about the
  SPLL fix.
- Link to v6: https://patch.msgid.link/20261110-dcphy-rx-v1-v6-0-d681ba20b36a@gmail.com

Changes in v6:
- Rebase onto phy/next (v7.4-rc1).
- Collect the Reviewed-by tags on 1/9 and 6/9.
- 2/9: move the mode from the first cell to a phy-type property.
  (Michael, Heiko, Rob)
- New 3/9: power_on relied on the APB reset, which 5/9 moves to
  runtime resume, to clean up after a PLL lock failure. (Sashiko)
- New 4/9: power_on also relied on that reset to clear the
  rate-dependent registers, found while checking power_on for 3/9.
- 5/9: keep BIAS_CON4 with the other BIAS writes. (Michael)
- New 7/9: support the new phy-type and direction binding of 2/9.
- 8/9: merge v5's 5/8 and 6/8. (Michael)
- 8/9: trim the comments and name the magic numbers.
- Drop v5's 7/8: the dsi nodes keep PHY_TYPE_DPHY. (Michael, Krzysztof)
- 9/9: use a single PHY_DIRECTION_RX cell in the csi nodes.
- Describe the ABI break of new DTs in 2/9, 9/9 and the cover letter.
  (Rob, Krzysztof)
- Drop the Assisted-by tags.
- Link to v5: https://patch.msgid.link/20261016-dcphy-rx-v1-v5-0-e63b49eabe2d@gmail.com

Changes in v5:
- Rebase onto phy/next. The runtime PM fix this series applied on top
  of is now commit 261e84f9278f ("phy: rockchip-samsung-dcphy: Enable
  runtime PM at PHY core level"), so it is no longer carried here.
- 1/8: use PHY_DIRECTION_TX and PHY_DIRECTION_RX instead of
  PHY_TYPE_DSI and PHY_TYPE_CSI. (Michael)
- 2/8: use PHY_DIRECTION_* for the second cell and rewrite the
  description.
- Drop v4's 5/7: it has no benefit over the switch, and it moved a
  DC-PHY shared function into a D-PHY helper. (Michael)
- 5/8: rename protocol to direction in of_xlate() to follow 1/8.
- 6/8: use a switch in the receiver's power_on() and power_off(), as
  the transmitter does.
- New patches 7/8 and 8/8: switch the RK3588 DC-PHYs to two cells and
  add the MIPI CSI-2 receiver nodes.
- Link to v4: https://lore.kernel.org/r/20260821-dcphy-rx-v1-v4-0-f1797634233d@gmail.com

Changes in v4:
- Put the second cell back: the first cell selects the mode, the
  second the transmitter or the receiver.
- Drop the private use count and mutex; the runtime PM usage count
  does the same job.
- New patch 3/7: move the block-level setup to runtime resume.
- Split v3's 3/5 into 4/7 and 5/7.
- of_xlate() rejects a mix of D-PHY and C-PHY consumers.
- The runtime PM probe-order fix is now a separate patch [1] that this
  series applies on top of.
- Bryan O'Donoghue's Reviewed-by from v2 is not carried over; that
  patch was rewritten.
- Link to v3: https://lore.kernel.org/r/20260810-dcphy-rx-v1-v3-0-a2d25c29adfc@gmail.com

---
Jason Yang (10):
      dt-bindings: phy: Add PHY_DIRECTION_TX/RX definitions
      dt-bindings: phy: rockchip,rk3588-mipi-dcphy: Select TX or RX, add phy-type
      phy: rockchip-samsung-dcphy: Unwind power-on on PLL lock failure
      phy: rockchip-samsung-dcphy: Always write the rate-dependent registers
      phy: rockchip-samsung-dcphy: Move block-level setup to runtime resume
      phy: rockchip-samsung-dcphy: Explicitly request exclusive reset controls
      phy: rockchip-samsung-dcphy: Name the transmitter helpers and ops
      phy: rockchip-samsung-dcphy: Support the new phy-type and direction binding
      phy: rockchip-samsung-dcphy: Add MIPI D-PHY receiver support
      arm64: dts: rockchip: add the dcphy mipi csi-2 receiver nodes to rk3588

 .../bindings/phy/rockchip,rk3588-mipi-dcphy.yaml   |  18 +-
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi      |  68 +++
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c  | 663 +++++++++++++++++----
 include/dt-bindings/phy/phy.h                      |   3 +
 4 files changed, 636 insertions(+), 116 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260721-dcphy-rx-v1-9af57f3edfd9

Best regards,
--  
Jason Yang <jason98166@gmail.com>

