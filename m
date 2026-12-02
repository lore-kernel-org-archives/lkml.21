Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211003;
	b=5kfeuiIEELzL7h4IX8yEWUvw9FS5R5fmgxtbsRk/P2RYnNSkJ7P8t7nzSTKwakPrhKdW
	 lSnh6jgnmtL28ELcE6EriBuOAOqEy8qy4xUY4BL5Q/x9kA4tp8CWdOKEzsp8i2nbCvppb
	 oQkTZHQoDt4VlMPcbglnnqQt+2S+SQQBwLk7qxhgXMZ8jxwInIJWnRtlrnrPrTHvKME9H
	 Q41tOOJt6D718+wIXUnkhZrz6QJnC3EO7m4wH1povmNpbb3yzB+pVUDHxMuyinBVsz/bV
	 nwXreGXiiwg7ydZ3yh+CTd0Caz0hhjCaNxKt5wQkZdoVt/kR7ixnoeC8aVDMx+tpY3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211003;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=K84QlAtsEga96H19cFcBbZ5ljel9+AOl6KLEJ75mA5M=;
	b=EERlBh36AZJRHiduNh1Vs1tjlYJxzZS17RALqsmtUYodnZDFOlWt5AgYRYeGpTV6H8S9
	 R6KpVPgWxSXh+MN/sJPpjfmRrtDougles0CBSbqJk2sHSjG14EJRn8JdQMiOTfyF68hik
	 4sK+0vxkLB6jYhL5xR8catsLJwtebQXUgH3fBc8jwAhkFJdBmgTBecwuXDFU6SeykRnCl
	 EHWnH2hrNDyPg2IQpGXWzEnuOqYGe0YkU9oXNiNFD9UNBJ1SEmhbAO2RmCZdbTzeAMxKc
	 9GPLcyo17O24OnORXki0Y+tEM2USo9pUyrFePhWAYNFScObVPjdhZMqw+60ibd0lgGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.139
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023139.outbound.protection.outlook.com [52.101.127.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033BA606A323;
	Wed,  2 Dec 2026 11:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 033BA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UUjRPLz4AwRN1cSmXYIcn3GV4/veaDG3yTtGsGixCK0nVApApa1mwtdgB0O70kdVOIpj5Wm3ISle6b4Pcq0MpEP3RpiVzLXgi5t6kt7nGW1uwY2NO6xoN0KiCSahrt0wL5Bl7IbsAmNz8aAyg2CsTafOZI672msffCSOF07ap6cJzMSsr0VRrkPShBOcjkacWoCiHSOVhJJcWf5mrg1w224D+kvxaaOceSvw6KxF7ApNeQHB2IiE/0OmcUUtaw5t2sW2PvKTOm8vcPkVAUOtU58XuDdfQqqEUvZ/q55TxpiJGjuVuOhIgQAKfoGedNk2R1Z0v+Ay49wCyltv0JFf5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K84QlAtsEga96H19cFcBbZ5ljel9+AOl6KLEJ75mA5M=;
 b=Ifv/+9d5mEt9JmqD0oPXu95qzDTWTG4aMXlKbs07w9UDzmioIKY4Mk+zv2PYqtOeG2tSAbJaDF0kIsLHRh8QgS/BkagOFq78EB876M46dJy2v5dyD7noysg9RMEMmdC2vcXYoUrxgCygLtRXf4JjoMA0gOte5rWBj7MkN3eRSrnS382kFqT1uleJChz6FahYADT+uKFqgSkRmCYaMsss7BHlTj1G4xUdDjkwZI4gvE+HBu24Kh5kFZ/zdFyxmZ+tlQHeisbZTAVLiuX1LiIDm2DIXHT6rdLjehk0RY8gD/Wqc4v9kFn1XasI+1OKLgLRKIiUdc7PFdg0M1YiuByHMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from TYZPR03CA0006.apcprd03.prod.outlook.com (2603:1096:405:1d1::14)
 by SG2PR06MB5239.apcprd06.prod.outlook.com (2603:1096:4:1d9::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:29:59 +0000
Received: from TY2PEPF0000AB85.apcprd03.prod.outlook.com
 (2603:1096:405:1d1:cafe::5f) by TYZPR03CA0006.outlook.office365.com
 (2603:1096:405:1d1::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 11:29:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 TY2PEPF0000AB85.mail.protection.outlook.com (10.167.253.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 11:29:57 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 10E0B427EFDC;
	Wed,  2 Dec 2026 19:29:56 +0800 (CST)
From: Gary Yang <gary.yang@cixtech.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Fugang Duan <fugang.duan@cixtech.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Luo Liu <Luo.Liu@cixtech.com>,
	cix-kernel-upstream@cixtech.com,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/2] phy: cix: add Sky1 USB/DP combo PHY support
Date: Wed,  2 Dec 2026 19:29:53 +0800
Message-ID: <20261202112955.4189591-1-gary.yang@cixtech.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB85:EE_|SG2PR06MB5239:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: d5357137-0e4e-4148-e03d-08df506798c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|56012099006|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261022113327099003|261026121527099003|261028144727099003|10067099003|261009223027099003|18002099003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	bmPWF9/fXyFRDC021bSIpknrjwVZMVUxYreomN2ibWbQcz/G98dpKzeBdH6iZhd/Jf2eAmZmuPbcDBRRNP7QfJC9qNJ+h2iTFpWgURtK7MfFi/JpMYDPk2Xn4hmHJFYpOVJcd64RLm4qt31t1cEnk+bqicumxC3+/5fDuefwryZUzvKdpmn4JSAZ2w/dbTcEZTTzcgKMtrMssVHEGtEHS7x75gpdJkRpLJbW8/BP12mmAB29mxFHran/BmepMVtjNyfDrW6uei8/kFHRr1PVXjTuqGsRlykparCTpwtlt88dBYE61OSBUODNVCa2zWSwICtrEyEaON8Row7TLzXAangTQoYnazJ+gSr/qc5e0pH6p+cKyhwDE91hYQZj9w6Cbso//qhS3ULm8KVI3xH35XYiIdOkx4GNki5R/sg4kZq8M7Fa2k0k8kscQhFZxNvGjrX6UmvK4jSRFBqe3Vz7mrIh1KJ9JuoKXcunpQUbsTIH/K2VUwE6NKkWNEqLwGTzwS+1W9utVJu7RT8+PDvG92c0UjGmVHy+JrOUxTRRGVLxFDl2nqrAX6FeWDEXzZfy9xEsY6VkD7Oj05QduRwCQaeR/4tialBaM1mGJ4pe+IZ9tmwVw+x0wRI98nqs3TpaiYaZ0CPK28DwS5gVg0Qj6RPQTSFrd0Kkv/XReKWYXpc=
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022113327099003)(261026121527099003)(261028144727099003)(10067099003)(261009223027099003)(18002099003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DOiXtovUjnLrK187w69qoSlLLep0MR7fInBjlnsSvBEC716u9OFd6yfmJ4IvSv4auNneVMjM6Yq1RGuD+eNX2T3SFPIVHObJdtPD2WgJB2TGcSzOBxLWDF4vp7vnaoaw1bq8SqZrwsZ6Rd/u9LkcnUEzePO2gx8F8zHP97bPsjFbe1jeetOwtYu2gbGV4u39uLlVtrSoX9UaxRUqrKjMF/vXSyelNPlAaH8xE6oM6VViB17Mn2wonXpojgZHuIcC3LKaarw9e2G4Ial9tZ/0vnPtwsLA9NJHUzHTVsMNH/HcvHXZFTTnXHJad+fgLFBGdskwUVepa6kEPT8ZUrbVVk38Z9lfwC/K13VlLbsdgXD7uXyfOqoO3bJ71rfO2iNKUA9WN+dl0Is2J55qKoemXTd4QzxypXo6C6px7UnagJ9iWhGncmFcOuP/34NUIBXp
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:29:57.5941
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5357137-0e4e-4148-e03d-08df506798c8
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	TY2PEPF0000AB85.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR06MB5239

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

Patch 1 is unchanged from v6.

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

Patch 1 is unchanged from v4.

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

Patch 1 is unchanged from v2.

Gary Yang (2):
  dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
  phy: cix: add Sky1 USB/DP combo PHY driver

 .../bindings/phy/cix,sky1-usbdp-phy.yaml      |  150 ++
 MAINTAINERS                                   |    4 +-
 drivers/phy/cix/Kconfig                       |   16 +
 drivers/phy/cix/Makefile                      |    1 +
 drivers/phy/cix/phy-cix-usbdp.c               | 1722 +++++++++++++++++
 drivers/phy/cix/phy-cix-usbdp.h               |  257 +++
 6 files changed, 2149 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
 create mode 100644 drivers/phy/cix/phy-cix-usbdp.c
 create mode 100644 drivers/phy/cix/phy-cix-usbdp.h

-- 
2.50.1

