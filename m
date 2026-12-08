Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696159;
	b=kVjzWn+zl9lepMQCgLt2JaZho5IgqpEZa87wq32m51xyjq7yIeBWQV/EAfUAvtMHXVoD
	 E3HuY5ffvTZD5o8t7wnw/GFQBgr1buZm+UiglBLYp7VHgX2QHoUmJrse8e7oJ71Hf9Fso
	 Boe137Gh5xRKWurR3LLvx/4gv3ags+F1zSqfP5Wn9mYypo5sHtVSWbEGYljbKOuHXpx+y
	 YeiImM0sOkl7m7Mdq9XsgmOAp8eyBjvahw4LPPOWWCw5BXHfbZYw0Uw0B/AuYwvA9sOZX
	 E/3gswLfWYjTSZuoGNwU2nWgGhHvuhWBXMCVXaL0S01llIhE2As2aqXAZHC4hpGuG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696159;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6hISRFNOf1IuyegdF9/mhv6cmO+TJDt8sVB4wIMS9S8=;
	b=lCFQttjVOuH09L/McrYV5y1NKonkhBY2JF9DSaS2ZvwyenNF09YJhWLZK+LRISfQDtdy
	 +XOhtIsHFv8dY2E3XdX7gA4EQRLuNFYFpkNVwGyrOmuKu7sWkEXyBFYYY3cr1OxG+lTZt
	 KHXDXxQZUwl+ZdTV0TbIYE0kAU+S6WMZzCCroINCBLBhViK7GVH/CPegZx8XdoSY/GART
	 zzfkv8PN1jMUx7XPeEEroAhfa9u9rX1LCiGzfZMXGMH53ii8WPiZQvWVxwjbl8O8AF/5E
	 xrZeYuaduz6Tn0IVCBp529qoww0LcuP0PSKmNqvYgYWRiWCvRobIdq38s8XPPFsfugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=UOVJh9Lx;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B395606A31D;
	Tue,  8 Dec 2026 02:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B395606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=UOVJh9Lx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796696262;
	bh=6hISRFNOf1IuyegdF9/mhv6cmO+TJDt8sVB4wIMS9S8=;
	h=From:To:Cc:Subject:Date:From;
	b=UOVJh9LxTZeSbLtn6HTm3yTcCOLdY5rSe2JcbFP9h8ABoZGprgMHVe2xtoWg9EckC
	 CIVos88kOyccOui2do06rH+T2ocgxtAJTPcnTxSdMBFAWdSvMHFZi8Uq03AtnEzSXh
	 Ig7+tT4eeLcjqXyN18n7yO2qip5tzbprBHYuI7G8Ihyyg56ZYfdrMIZNZkN1C3RoOk
	 KpLVNtlI2E2xVRFdEWwLAJprERCz7C4CMcl0j1v/lJuorzhXD4NvMB0bXDfztykjH+
	 CwG7VHUJw8Ebf39a+M+ytdw8Yc10csfNE19I2IwA9EOnWsOjjL5D0qVuWnkzbuTnnl
	 Aa37GAK6TFA6w==
From: Gary Yang <gary.yang@cixtech.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Fugang Duan <fugang.duan@cixtech.com>
Cc: Luo Liu <Luo.Liu@cixtech.com>,
	cix-kernel-upstream@cixtech.com,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gary Yang <gary.yang@cixtech.com>
Subject: [PATCH v11 0/2] phy: cix: add Sky1 USB/DP combo PHY support
Date: Tue,  8 Dec 2026 10:15:46 +0800
Message-ID: <20261208021548.1408492-1-gary.yang@cixtech.com>
X-Mailer: git-send-email 2.50.1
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

This series adds support for the USB/DP combo PHY of the CIX Sky1 SoC.
Each PHY instance drives one SuperSpeedPlus USB lane and up to four
DisplayPort lanes of a USB Type-C port. The USB and the DP controller get
their own PHY through the PHY_TYPE_USB3 and PHY_TYPE_DP cells. Plug
orientation and the USB/DP mode decision are taken by the Type-C connector
driver; the PHY consumes them through the Type-C switch and mux API.

The USB and the DisplayPort controllers and the Type-C connector are not
yet described in the CIX device trees. The graph links and the consumers
will be added together with them.

Patch 1 adds the binding and patch 2 the driver. The MAINTAINERS update
is part of patch 2, so that patch 2 can be applied without patch 1. The
SoC and board nodes are sent separately as a follow-up, since they go
through the SoC tree.

Patch 2 builds on Luo Liu's "Add Sky1 DisplayPort PHY support" series:

https://lore.kernel.org/linux-phy/20261102030425.1957585-1-Luo.Liu@cixtech.com

That series creates drivers/phy/cix/ together with the PHY_CIX_DP Kconfig
symbol and the CIX SKY1 DISPLAYPORT PHY DRIVER MAINTAINERS entry. This
series adds the PHY_CIX_USBDP symbol and the new binding, and renames the
entry to CIX SKY1 PHY DRIVERS. It should be applied on top of Luo's series
to avoid conflicts in drivers/phy/cix/{Kconfig,Makefile} and MAINTAINERS.

The binding describes only the APB clock. The 24 MHz reference clock of
the PHY and the per-instance x4 reference clock are gated by gates that
are enabled by default and that software does not control, so the driver
never consumes them; the corresponding clock IDs exist to match the
firmware clock tree and are kept for future use. Describing them would
model clock inputs that the OS is not supposed to manage and would make
every DTS carry them.

Changes in v11:
- Apply the deferred reprogramming when the DisplayPort PHY releases the
  lanes after a failed deferred power-on, so that a 4-lane attempt which
  timed out after switching the register table cannot leave the block
  powered with the USB mode bit set over a table that no longer carries
  the USB3 signals.
- Do not fail udphy_dp_phy_power_off() after the DisplayPort mode and the
  bus width have been released. phy_power_off() keeps the power reference
  on failure and the DP consumer ignores the error, which would keep the
  DP PHY from being powered on for every later session; the
  reprogramming instead stays pending and is retried from the next mux
  event or power-on.
- Reset the mode in the power-down action and suppress sysfs bind and
  unbind: consumers keep the Type-C switch, the mux and the PHY
  references, and the Type-C class dereferences the parent driver when a
  consumer releases its reference, so an unbind would free the driver
  state under them.
- Read a mode table register back before the core reset is released, so
  that the posted table writes have reached the PHY before the block
  leaves reset. The reset is released through the S5 system controller,
  which does not order against the writes to the PHY registers.

Changes in v10:
- Wait for the PMA common block after releasing the core reset in
  sky1_udphy_init() and sky1_udphy_reinit(), so that the USB3 controller
  cannot start using the PHY before the block is ready, and unwind the
  init path when the block does not come up. udphy_dp_phy_set_rate() no
  longer needs its own wait, since it only runs after one of these two
  functions.
- Keep the initialized flag of the USB3 controller when a retry of the
  pending reprogramming from set_mode() fails: cdns3 ignores that error
  and keeps using the PHY, so dropping the flag would let a later
  4-lane DisplayPort session power the PHY down under the controller.

Patch 1 is unchanged from v9 apart from the added Reviewed-by tag.

Changes in v9:
- Drive the spread-spectrum modulation of PLL1 from dp->ssc instead of
  leaving it enabled unconditionally, so that a sink which does not
  support downspread is not trained against a modulated clock.
- Wait for the PMA common block through PHY_PMA_CMN_CTRL1 and for PLL1
  to report disabled and ready through PHY_PMA_CMN_CTRL2 instead of
  relying on fixed 10-20 us delays, which are shorter than the VCO
  calibration and lock timers of the mode tables need.
- Publish the PHY provider only after the Type-C switch and mux have
  been registered, so that a consumer which probes as soon as the
  provider is published cannot keep a PHY reference into a failed probe.
- Do not assert the PHY resets in probe, since the initialization and
  reprogramming paths assert them before programming the block anyway,
  and the probe-time assert tears down any link the bootloader set up.
- Assert the resets and disable the APB clock on driver removal while
  the PHY is still powered, instead of leaving the block enabled and
  out of reset after an unbind. Run the power-down from a devres action
  registered before the Type-C switch, mux and PHY provider, so that it
  runs after they have been unregistered and a Type-C notification
  racing with the unbind can no longer power the block back up.
- Separate the port descriptions of the binding with blank lines, as
  requested in the v8 review.

Changes in v8:
- Name the system controller property after the S5 system controller it
  points to (cix,s5-syscon) instead of cix,usbphy-syscon, which read as
  if the PHY node referenced a syscon of its own.
- Drop the redundant type of the orientation-switch and mode-switch
  properties, which the common USB switch binding already defines.
- Limit the voltage programming to the lanes that the programmed
  register table assigns to DisplayPort while the deferred
  reprogramming is still pending. The lane count of a new mode was
  committed before the table switch, so a voltage update arriving in
  between could write DisplayPort levels onto the lines that still
  carried the USB3 signals. Track the lane count of the table itself,
  as the mode tracking does not always match the table, and verify and
  program the same lane count in that window.

Changes in v7:
- Report the PHY bus width as soon as the mux selects the new mode,
  instead of waiting for the deferred reprogramming that runs from
  phy_configure(). The DP controller reads the bus width before
  configuring the link, so a 2-lane to 4-lane switch trained only two
  lanes, and a 4-lane to 2-lane switch was rejected before the deferred
  reprogramming could run.
- Keep the lane count used for the voltage programming unchanged when
  the mux switches between the DisplayPort modes. The register table
  still belongs to the previous mode until the deferred reprogramming
  runs, and its outer PMA lanes may still carry the USB3 signals, so a
  voltage update arriving in between would write DisplayPort levels to
  the USB3 lanes.
- Commit the lane count of the requested mode only after the DisplayPort
  power-on succeeded. A failed power-on leaves the register table in the
  previous mode, and the lane count of the requested mode would let the
  voltage programming reach the lanes that still belong to USB3.
- Program the high-speed clock divider of every lane assigned to
  DisplayPort on a rate change, not only the lanes of the previous
  configuration, so that a lane count raised in a separate
  phy_configure() call also gets the new divider.
- Keep the orientation programmed into the PHY separate from the
  requested one and only update it when the PHY is actually
  reprogrammed, so that voltage swing updates arriving while the
  reprogramming is pending no longer address the lanes of the new
  orientation before the hardware has switched.
- Track whether the caller configured the lane count for the current
  mode, and fall back to the lanes that the new mode assigns to
  DisplayPort when the deferred reprogramming follows a mode change.
  A rate-only update after a 2-lane to 4-lane switch otherwise kept the
  previous two-lane count and left the outer lanes without voltage
  levels, while a rate-only update in the same mode still keeps the
  configured count, clamped to the lanes that the mode assigns to
  DisplayPort.

Changes in v6:
- Keep the DP lane count, the PHY bus width and the USB mode bit in
  sync with the requested mode when the deferred reprogramming is
  applied from the DP configuration path, instead of leaving the values
  from the previous power-on in place. A rate update that does not
  repeat set_lanes could otherwise program the USB3 lanes after a
  4-lane to 2-lane switch, or skip the lanes that became available
  after a 2-lane to 4-lane switch. Validate the voltage levels against
  the same lane count, so that the verification and the programming
  steps agree.
- Ignore DP configuration requests that arrive after the connector has
  left the DisplayPort alt mode, so that a stale link-training call
  cannot reprogram lanes that no longer belong to DisplayPort.
- Complete a DisplayPort power-on that arrives while the mux still
  reports a USB-only mode when the mux later selects the DisplayPort
  mode. The PHY core has already taken the power reference, so without
  remembering the request the DP PHY would stay unpowered for the
  session and all link configuration would be dropped.
- Only remember that power-on once it succeeded or when it has been
  deferred until the mux selects the DisplayPort mode. A failed
  power-on does not give the PHY core a reference to account, so
  remembering it anyway would let the mux path power the block up
  without a consumer and never power it down again.
- Drop a pending reprogramming request when the PHY is fully powered
  down. The next power-on programs the complete register table for the
  requested mode and orientation, so the request is applied there and
  must not leak into the next session.

Changes in v5:
- Attempt the USB restore on every mux event whose requested mode
  contains USB, instead of only on the plain USB state, so that a
  configuration change or a disconnect after a 4-lane DP session no
  longer leaves the initialized USB3 controller attached to a powered
  down PHY.
- Do not run the power-on sequence when the DP PHY releases the lanes:
  the PHY is still powered at that point, so restoring the USB mode
  there would enable the APB clock a second time and leak a
  prepare/enable reference. Account the USB mode again instead and only
  apply a deferred reprogramming.
- Drop the USB mode bit and power the PHY down when the mux switches to a
  DP-only configuration while USB3 is the only user, instead of keeping
  the PHY powered with a USB bit that the DP-only register table has
  already disconnected. The DP PHY powers the block up again when it is
  powered on.
- Apply a deferred mode or plug orientation reprogramming when the DP
  link parameters are configured, before the link training starts,
  instead of leaving it pending while the DP PHY is powered. A mode
  change that arrives after the DP PHY has been powered on with the
  previous table cannot be applied from the mux notification, and the
  link would otherwise be trained against the previous lane mapping.

Changes in v4:
- Map the safe and USB states signalled by the DP altmode driver to the
  USB+DP mode instead of the USB-only mode, so that a DP PHY power-on
  request that races with the altmode notification no longer leaves the
  PHY unpowered and silently drops the link training writes. Handle the
  deprecated pin assignments A and B the same way as C and D instead of
  mapping them to USB only.
- Apply a deferred mode table or plug orientation reprogramming as soon as
  the DP PHY stops using the lanes, instead of waiting for a USB3 power-on
  that is not guaranteed while the PHY stays initialized.
- Drop the USB mode bit when a 4-lane DP configuration takes over all the
  lanes, so that releasing the DP PHY powers the combo PHY down instead
  of leaving it and its apb clock enabled. Remember whether the USB3
  controller still holds the PHY initialized and power the PHY back up
  to USB once the last DP user releases the lanes, including when the DP
  altmode driver switches the sink back to USB before the DP PHY is
  powered off, so that the controller does not end up driving an
  unpowered PHY.

Changes in v3:
- Drop the inline keyword from the register access helpers, drop the
  udphy_write() wrapper and use writel() directly.
- Return the actual clk_prepare_enable() error instead of initialising
  the return value to -EBUSY, and reflow the retry comment to use the
  full 80 columns.
- Initialise the PHY mutex with devm_mutex_init().

Changes in v2:
- Replace the hand-written regmap backend over the PHY registers with
  direct writel()/readl() access.
- Take the DP link rate in Mb/s, as defined by struct
  phy_configure_opts_dp, and select the register table from the link
  configuration entry instead of repeating it per case.
- Protect the PHY state with guard(mutex) and drop the goto-based unlock
  paths.
- Use dev_err_probe() consistently in probe().
- Fix local variable ordering in probe() and sky1_udphy_init(), and
  drop the unused register read.
- Lowercase hex constants, fix overlong lines, add the missing copyright
  header and a missing newline before return.
- Move the driver out of ARM/CIX SOC SUPPORT into the CIX SKY1 PHY DRIVERS
  entry, and drop the commit message claim about the bootloader handing
  over an initialized port.
- Validate the DP link rate before the PLL is touched, so that an
  unsupported rate no longer leaves PLL1 disabled.
- Honour set_rate, set_lanes and set_voltages independently, and keep the
  negotiated lane count in the driver, so that a caller that only updates
  the voltage swing and pre-emphasis levels, as dw-dp does, works with an
  uninitialised lanes field. Validate all of the options before any of
  them is applied.
- Program the TX voltage swing and pre-emphasis levels per lane instead
  of applying the settings of lane 0 to all lanes.
- Add .init to the USB3 PHY ops and only touch the PHY registers while
  the PHY is powered.
- Track the active and the requested mode separately and reprogram the
  PHY on the next power-on only when the alt mode or the plug orientation
  has changed, instead of enabling the APB clock a second time.
- Reset the PHY when it is reprogrammed, and only reprogram it when the
  register table actually changes, so that an active USB link is left
  alone when the mode changes between USB and USB+DisplayPort.
- Handle the deprecated DisplayPort pin assignment F as a USB+DP state,
  like the other Type-C mux drivers do.
- Report the DisplayPort lane count only after the PHY has been powered
  on.
- Ignore Type-C mux states of alt modes other than DisplayPort, which
  used to be mistaken for a DisplayPort state because the state numbers
  overlap.
- Describe the two PHYs with #phy-cells = <1> instead of child nodes,
  reference the common USB switch binding, describe the Type-C graph
  connection, and drop the cix,default-conf property.
- Keep the binding example limited to the PHY node and its graph ports,
  and drop the stubbed USB and DisplayPort consumers.

Gary Yang (2):
  dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
  phy: cix: add Sky1 USB/DP combo PHY driver

 .../bindings/phy/cix,sky1-usbdp-phy.yaml      |  150 ++
 MAINTAINERS                                   |    4 +-
 drivers/phy/cix/Kconfig                       |   16 +
 drivers/phy/cix/Makefile                      |    1 +
 drivers/phy/cix/phy-cix-usbdp.c               | 1888 +++++++++++++++++
 drivers/phy/cix/phy-cix-usbdp.h               |  266 +++
 6 files changed, 2324 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
 create mode 100644 drivers/phy/cix/phy-cix-usbdp.c
 create mode 100644 drivers/phy/cix/phy-cix-usbdp.h

-- 
2.50.1

