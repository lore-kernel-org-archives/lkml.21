Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.100
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796609740;
	b=KFiaVoOGCUatc25e/Ah23knXwcjPTNf6ZVshIerN4WwRL3aKBqzpiT6WTypzYRnNcEYo
	 se7k5xA1bkNrrthV9JkoMKT+w11E/PV5HJBkuEhKrO5Wjs/Z24onuhs51NsUWlisqMfnn
	 UheKEFNXicRTJrwOXMXPbxFxmtLjez1/LiExLLcnVpGKd6NTrjuGT95U+XGN/5H9ErQaf
	 GBUOEGL7ogX0OZEDneNM1R3WiBFaT0nt12SIlyijgCzIndyhjJk0Z0hvJG3UkRf56t8Lq
	 B8SiRn4iTvkJAuGT7odWhNJE2Ulidc2y+kpHUzYkZP569tiWY4O9vwOJMkY+qPYr9aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609740;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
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
	bh=uS/oH3el27QUqgb/UhrGzNniT6FMR8j4aKm6Qw93bME=;
	b=Tjr8W9yJr3hYRT3IYJ8fDbrcAO/XgTv/bWjYuqJUK9nt9zu63GSbSkpjaN0nZ0Hr5lQr
	 lebZF3tRglPX62zHw+vy38DlrBD1F42NFak8KunnsDEs/+Za6Qk3Zl9VfIjDNrdD1PrEr
	 0apAEp0b2aceexS4enwGA9hbh08U+WvxuiNenWZbajjlLT7AqIAuoLoTTshBiSaQxM38k
	 1svmDkDBoKXQogUV0B5zM/kA/KjxDoVMoNWZvPKDF+/3l2fnv3qnU02pdJEIvgearMK17
	 3bn/iv7y9Q+AHHt8w2oxQsTwLxqyQWeJmTIXSpaNOuL+CbejYvaa1tcN45G7ogjD51Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.100
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022100.outbound.protection.outlook.com [52.101.126.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0993606A322;
	Mon,  7 Dec 2026 02:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0993606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ghRZ9RXomxUnTIcLRC4nnRoNsv1OPc6OzV35nDr9/iYo1LM6Y5XSXpyMJO8s1cNO4p5I8NnL+S0a50U5O9I6QpChbjdBJKGODUZPZnZiLPRuMJ9uVlHwodpJpc1+UqnVJmDhY98/94PNWozrX/Ql5sAcQvkxfNcCkjziWfCf25B8SSLopooYs1l6zfAtqGLMjUsSPDWZCuXH8IosOA715myuFy+hqeWRH3lVklaRqXK4KW6jPaqgbf8VlLsaNGInd9SGokU1eUEUlYmO4GgpEyr2V1FIUj5TwIgSpL7BOlIriI9lS5CJ+rNWtw7JWhj4XV4VyhjTTDD5U1Woc9HngQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uS/oH3el27QUqgb/UhrGzNniT6FMR8j4aKm6Qw93bME=;
 b=vFZ2gfyRGuDk+agEIyY7RgrJeTM7cjpcjcOnGpmZGiQYsCiIwiYeAfrpvj/YZ9LUTM4J2lvwkZ5VqsKMxL9AdctEcwy+pMcEsKvS44KcneOZUOM6x6Acrpc+7CcVfskGKwyNV9E05npK5GsiJMAwKVaPtuGGa2yoK+NGPO5mIQK1Tl/XfZL1iuRJrfMyooY35WacYpMfzYwuLj2FHtV1iDBaQkUeeXmW7s+FMvyWgo8NrapaOioZBdkzHrxshZNol7vkiwoy+vKYPSYUSCKdiFa67+wBtRQg3c+Qfw+q9NzK39JE4YJpQ/4pB9Dk2K1pKsoPXp18Tv6MER5fsDXA8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=cixtech.com;
 dkim=none (message not signed); arc=none (0)
Received: from SI1PR02CA0034.apcprd02.prod.outlook.com (2603:1096:4:1f6::10)
 by KU4PR06MB8457.apcprd06.prod.outlook.com (2603:1096:d10:7a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 02:15:35 +0000
Received: from SG1PEPF000082E6.apcprd02.prod.outlook.com
 (2603:1096:4:1f6:cafe::31) by SI1PR02CA0034.outlook.office365.com
 (2603:1096:4:1f6::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 02:15:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E6.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 02:15:33 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 58AF640920E5;
	Mon,  7 Dec 2026 10:15:33 +0800 (CST)
From: Gary Yang <gary.yang@cixtech.com>
To: vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	fugang.duan@cixtech.com
Cc: Luo.Liu@cixtech.com,
	cix-kernel-upstream@cixtech.com,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gary Yang <gary.yang@cixtech.com>
Subject: [PATCH v10 2/2] phy: cix: add Sky1 USB/DP combo PHY driver
Date: Mon,  7 Dec 2026 10:15:32 +0800
Message-ID: <20261207021533.1117005-3-gary.yang@cixtech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207021533.1117005-1-gary.yang@cixtech.com>
References: <20261207021533.1117005-1-gary.yang@cixtech.com>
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
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E6:EE_|KU4PR06MB8457:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ff9b09bf-3801-4416-5cbb-08df5407f9f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|7416014|5023799004|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261026140227099003|261026121527099003|261022113327099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	0ngWMhhZyY1ZBZbJb0LzQ0Voh2mDlDVKUUdM2MqykthaDGJwSS5hkrlz8mNxQIL2dC8ijU2G1k65N79Drcif/rAQMz16dwRnxqpzfzn34Wx2aGF0+KVYv+gIcCWKJK03ecypLq8bHFbGuDu7gdt/40sZN2+6ERXHiJARlvyMmogQobXooGPPhmU5v+pgsPWnrdEktqHtcESYviwyyMSEdEiODH3I0wNMroSI3zt9qhNlfMKo76AFBReFaKmDdtE8UR23U3vqZeSGXZz/7SCZzMDEhNbmh3g0PbeAk8X0aEAuE5DWneP7O1j5nwFzOk5fkdGYQq4pok96/MDywpmcFnnGbDEQCSXGhVeOjGmaQUvebjGVjZtvBvMcJSaVSB6+ZubOG9JZRD42C+EAEukfLrpjirwLde0cvERJJmWinmslhjMIniYt7QzkwOvi7ZWt7lELJMYayy0l8aeB2RGP2eYNdnIBlUnrM7PRZdH7y4CIterX0JlhFdpM4a8gw5838kCF1tIwqiSVjl2EMRts22q9ApzAV+gqVjK7y3NSCTDaSSNZbs7w9T/yTspd+ViBhh8ezrZMEZwDoXpWyRDJ4GAbCRC9NQm55UcMulJz1jWUWyB/bablwJaCCg6qignJ8oA7j/JBAwD/BnX50iBp2giKj2zCaGfoG3aPTL3rgonf0PEwEPSsrPUs1l+IInUwVxcckFQywbD6PgMP98KGWA==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(7416014)(5023799004)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022113327099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NuLhH6eRgaz01M3uVB+aKe/ab1QzlnIlnM0eGquGyAV8sYMa96zf/8qhk1i9waN1LZPyPBJj9ZUPl5aY1P2M9eOOLqn68XCJbrPrT211UngZbc6pXBamaN/dN2EmjYu9Am4VQKMSsLmZ8E3fYSLXm7EZ8WoEKOQMKiX5C7BlnCS3JdpKVAmBHOb/V7OGpSHaJyOKwnspJq3NmioUxGmkFP9IV9R76/gtfEDY9EiKGs7h8wsvDneiFvj3fiKAlIc36zsS1/0usQgmgwQlWT20pFA0cnfaan8/l4YbGy25lp2+n/kdegETGS6gxyvJhubXql+Maf1tFCVgataCcsLW1RFoAjXlXmfdoPSiGt8+54oZ4zk55wDeg314zw7DHQkK3mwSpOshThYtUO5XkqLhR7DrUWPAj5Y1QIGbxUspYRyXQz3mlUh/6vZBcn2140Ta
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:15:33.9902
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ff9b09bf-3801-4416-5cbb-08df5407f9f2
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG1PEPF000082E6.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU4PR06MB8457

Add a driver for the USB/DP combo PHY found on the CIX Sky1 SoC. A
single PHY instance drives one SuperSpeedPlus USB lane and up to four
DisplayPort lanes of a USB Type-C port, and exposes them as two PHYs
selected by PHY_TYPE_USB3 and PHY_TYPE_DP, so that the USB and DP
controllers can bind to them independently.

The PHY supports Type-C plug orientation switching, which is driven
through the S5 system controller, and muxing of the PHY lanes between
USB and DP, which is programmed in the PHY registers. It registers a
Type-C switch and mux with the Type-C class, so the orientation and
mode decisions are taken by the connector driver instead of the PHY.

The shared PHY is programmed once per mode combination: the driver
tracks the current and requested USB/DP mode as well as the plug
orientation, and reprograms the PHY when the mode combination or the
orientation changes. A change that arrives while the DP lanes are in
use is deferred to the next DP link configuration, or applied when the
DP PHY releases the lanes.

Reviewed-by: Fugang Duan <fugang.duan@cixtech.com>
Signed-off-by: Gary Yang <gary.yang@cixtech.com>
---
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

Changes in v9:
- Program the spread-spectrum modulation of PLL1 from dp->ssc, instead
  of leaving enabled the value that the mode tables write
  unconditionally, so that a sink without downspread support is not
  trained against a modulated transmitter clock.
- Wait for the PMA common block through PHY_PMA_CMN_CTRL1 and for PLL1
  to report disabled and ready through PHY_PMA_CMN_CTRL2 instead of
  sleeping 10-20 us after the PLL1 control writes, like the Cadence
  Torrent driver does. At the 24 MHz reference clock the VCO
  calibration and lock timers of the mode tables need at least 61 us,
  so a rate change could reprogram a running PLL1 or return into link
  training before it was ready, in particular right after a deferred
  reprogramming released the block from reset.
- Register the PHY provider after the Type-C switch and mux. A consumer
  can obtain a PHY as soon as the provider is published, and the OF
  graph links form a cycle, so fw_devlink does not hold those consumers
  back; a failing switch or mux registration after the publication
  would leave them with a reference into freed driver state.
- Do not assert the PHY resets in probe. sky1_udphy_init() and
  sky1_udphy_reinit() assert them before they program the block
  anyway, and holding the PHY in reset from probe time on tears down a
  link that the bootloader may have set up.
- Assert the resets and disable the APB clock on driver removal while
  the PHY is still powered, so that unbinding leaves the block in a
  defined state instead of running with the clock enabled. Run the
  power-down from a devres action registered before the Type-C switch,
  mux and PHY provider, so that it runs after they have been
  unregistered and a Type-C notification racing with the unbind can no
  longer power the block back up.

Changes in v8:
- Look up the system controller through its new cix,s5-syscon property
  and name the regmap after the S5 system controller it belongs to.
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
---
 MAINTAINERS                     |    4 +-
 drivers/phy/cix/Kconfig         |   16 +
 drivers/phy/cix/Makefile        |    1 +
 drivers/phy/cix/phy-cix-usbdp.c | 1850 +++++++++++++++++++++++++++++++
 drivers/phy/cix/phy-cix-usbdp.h |  266 +++++
 5 files changed, 2136 insertions(+), 1 deletion(-)
 create mode 100644 drivers/phy/cix/phy-cix-usbdp.c
 create mode 100644 drivers/phy/cix/phy-cix-usbdp.h

diff --git a/MAINTAINERS b/MAINTAINERS
index d05771fe5bb2..f53c2d9de226 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6522,12 +6522,14 @@ M:	Satish Kharat <satishkh@cisco.com>
 S:	Supported
 F:	drivers/infiniband/hw/usnic/
 
-CIX SKY1 DISPLAYPORT PHY DRIVER
+CIX SKY1 PHY DRIVERS
+M:	Gary Yang <gary.yang@cixtech.com>
 M:	Luo Liu <Luo.Liu@cixtech.com>
 R:	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>
 L:	linux-phy@lists.infradead.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/phy/cix,sky1-dp-phy.yaml
+F:	Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
 F:	drivers/phy/cix/
 
 CLANG CONTEXT ANALYSIS
diff --git a/drivers/phy/cix/Kconfig b/drivers/phy/cix/Kconfig
index fd3becae2b23..84853a99f42f 100644
--- a/drivers/phy/cix/Kconfig
+++ b/drivers/phy/cix/Kconfig
@@ -16,3 +16,19 @@ config PHY_CIX_DP
 
 	  To compile this driver as a module, choose M here. The module will
 	  be called phy-cix-dp.
+
+config PHY_CIX_USBDP
+	tristate "CIX Sky1 USB3/DP combo PHY driver"
+	depends on OF && HAS_IOMEM && COMMON_CLK
+	depends on ARCH_CIX || COMPILE_TEST
+	depends on RESET_CONTROLLER
+	depends on TYPEC
+	select GENERIC_PHY
+	select MFD_SYSCON
+	help
+	  Enable this to support the CIX Sky1 USB3/DP combo PHY, which
+	  provides one SuperSpeedPlus USB lane and up to four DisplayPort
+	  lanes for a USB Type-C port.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called phy-cix-usbdp.
diff --git a/drivers/phy/cix/Makefile b/drivers/phy/cix/Makefile
index cc56c7586ec5..a1bc2b3d7ea2 100644
--- a/drivers/phy/cix/Makefile
+++ b/drivers/phy/cix/Makefile
@@ -1,2 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_PHY_CIX_DP) += phy-cix-dp.o
+obj-$(CONFIG_PHY_CIX_USBDP) += phy-cix-usbdp.o
diff --git a/drivers/phy/cix/phy-cix-usbdp.c b/drivers/phy/cix/phy-cix-usbdp.c
new file mode 100644
index 000000000000..47cf3a432fcc
--- /dev/null
+++ b/drivers/phy/cix/phy-cix-usbdp.c
@@ -0,0 +1,1850 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 CIX Technology Group Co., Ltd.
+ *
+ * CIX Sky1 USB/DP combo PHY driver
+ */
+
+#include <dt-bindings/phy/phy.h>
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/reset.h>
+#include <linux/usb/typec_dp.h>
+#include <linux/usb/typec_mux.h>
+
+#include "phy-cix-usbdp.h"
+
+/* Distance between the registers of two consecutive PMA lanes. */
+#define PHY_LANE_STRIDE			0x200
+
+/* Polling of the PMA status registers. */
+#define UDPHY_POLL_SLEEP_US		10
+#define UDPHY_POLL_TIMEOUT_US		10000
+
+enum {
+	UDPHY_MODE_NONE		= 0,
+	UDPHY_MODE_USB		= BIT(0),
+	UDPHY_MODE_DP		= BIT(1),
+	UDPHY_MODE_DP_USB	= BIT(1) | BIT(0),
+};
+
+struct cix_udphy;
+
+struct cix_udphy_con_dir {
+	u16 offset;
+	u8 bit;
+};
+
+struct cix_udphy_cfg {
+	const struct cix_udphy_con_dir *con_dir;
+	int (*udphy_init)(struct cix_udphy *udphy);
+	int (*udphy_reinit)(struct cix_udphy *udphy);
+	int (*udphy_exit)(struct cix_udphy *udphy);
+};
+
+/*
+ * USB 3.0/3.1 Type C Alt Mode
+ *   port 0: USB_TCAM; port 1, DP, 8.1 Gbps by default
+ */
+static const struct reg_sequence sky1_udphy_usbdp_conf_normal[] = {
+	{CMN_SSM_BIAS_TMR,              0x0018},
+	{CMN_PLLSM0_PLLPRE_TMR,         0x0030},
+	{CMN_PLLSM0_PLLLOCK_TMR,        0x00f0},
+	{CMN_PLLSM1_PLLPRE_TMR,         0x0030},
+	{CMN_PLLSM1_PLLLOCK_TMR,        0x00f0},
+	{CMN_BGCAL_INIT_TMR,            0x0078},
+	{CMN_BGCAL_ITER_TMR,            0x0078},
+	{CMN_IBCAL_INIT_TMR,            0x0018},
+	{CMN_TXPUCAL_INIT_TMR,          0x001d},
+	{CMN_TXPDCAL_INIT_TMR,          0x001d},
+	{CMN_RXCAL_INIT_TMR,            0x02d0},
+	{CMN_SD_CAL_PLLCNT_START,       0x0137},
+
+	{RX_SDCAL0_INIT_TMR_LANE0,      0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE1,      0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE2,      0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE3,      0x0018},
+	{RX_SDCAL0_ITER_TMR_LANE0,      0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE1,      0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE2,      0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE3,      0x0078},
+	{RX_SDCAL1_INIT_TMR_LANE0,      0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE1,      0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE2,      0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE3,      0x0018},
+	{RX_SDCAL1_ITER_TMR_LANE0,      0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE1,      0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE2,      0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE3,      0x0078},
+	{TX_RCVDET_ST_TMR_LANE0,        0x0960},
+	{TX_RCVDET_ST_TMR_LANE1,        0x0960},
+	{TX_RCVDET_ST_TMR_LANE2,        0x0960},
+	{TX_RCVDET_ST_TMR_LANE3,        0x0960},
+
+	{CMN_PDIAG_PLL0_CLK_SEL_M0,     0x8600},
+	{CMN_PDIAG_PLL1_CLK_SEL_M0,     0x0601},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE0,   0x0041},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE1,   0x0041},
+	{XCVR_DIAG_HSCLK_SEL_LANE2,     0x0001},
+	{XCVR_DIAG_HSCLK_SEL_LANE3,     0x0001},
+	{XCVR_DIAG_HSCLK_DIV_LANE2,     0x0000},
+	{XCVR_DIAG_HSCLK_DIV_LANE3,     0x0000},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE2,   0x0019},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE3,   0x0019},
+
+	{CMN_PLL0_DSM_DIAG_M0,          0x0004},
+	{CMN_PLL1_DSM_DIAG_M0,          0x8004},
+	{CMN_PDIAG_PLL1_ITRIM_M0,       0x003f},
+	{CMN_PDIAG_PLL0_CP_PADJ_M0,     0x0b17},
+	{CMN_PDIAG_PLL1_CP_PADJ_M0,     0x0b17},
+	{CMN_PDIAG_PLL0_CP_IADJ_M0,     0x0e01},
+	{CMN_PDIAG_PLL1_CP_IADJ_M0,     0x0e01},
+	{CMN_PDIAG_PLL0_FILT_PADJ_M0,   0x0d05},
+	{CMN_PDIAG_PLL1_FILT_PADJ_M0,   0x0d05},
+
+	{CMN_PLL0_INTDIV_M0,            0x01a0},
+	{CMN_PLL1_INTDIV_M0,            0x01c2},
+	{CMN_PLL0_FRACDIVL_M0,          0xaaab},
+
+	{CMN_PLL1_FRACDIVL_M0,          0x0000}, /* reset value. */
+
+	{CMN_PLL0_FRACDIVH_M0,          0x0002},
+	{CMN_PLL1_FRACDIVH_M0,          0x0002},
+	{CMN_PLL0_HIGH_THR_M0,          0x0116},
+	{CMN_PLL1_HIGH_THR_M0,          0x012c},
+	{CMN_PDIAG_PLL0_CTRL_M0,        0x1002},
+	{CMN_PDIAG_PLL1_CTRL_M0,        0x1002},
+	{CMN_PLL0_SS_CTRL1_M0,          0x0001},
+	{CMN_PLL1_SS_CTRL1_M0,          0x0001},
+	{CMN_PLL0_SS_CTRL2_M0,          0x0416},
+	{CMN_PLL1_SS_CTRL2_M0,          0x044f},
+	{CMN_PLL0_SS_CTRL3_M0,          0x007c},
+	{CMN_PLL1_SS_CTRL3_M0,          0x007f},
+	{CMN_PLL0_SS_CTRL4_M0,          0x0003},
+	{CMN_PLL1_SS_CTRL4_M0,          0x0003},
+	{CMN_PLL0_VCOCAL_INIT_TMR,      0x00f0},
+	{CMN_PLL1_VCOCAL_INIT_TMR,      0x00f0},
+	{CMN_PLL0_VCOCAL_ITER_TMR,      0x0004},
+	{CMN_PLL1_VCOCAL_ITER_TMR,      0x0004},
+	{CMN_PLL0_VCOCAL_REFTIM_START,  0x02f8},
+	{CMN_PLL1_VCOCAL_REFTIM_START,  0x02f8},
+	{CMN_PLL0_VCOCAL_PLLCNT_START,  0x02f6},
+	{CMN_PLL1_VCOCAL_PLLCNT_START,  0x02f6},
+	{CMN_PLL0_VCOCAL_TCTRL,         0x0003},
+	{CMN_PLL1_VCOCAL_TCTRL,         0x0003},
+	{CMN_PLL0_LOCK_REFCNT_START,    0x00bf},
+	{CMN_PLL1_LOCK_REFCNT_START,    0x00bf},
+	{CMN_PLL0_LOCK_PLLCNT_START,    0x00bf},
+	{CMN_PLL1_LOCK_PLLCNT_START,    0x00bf},
+	{CMN_PLL0_LOCK_PLLCNT_THR,      0x0005},
+	{CMN_PLL1_LOCK_PLLCNT_THR,      0x0005},
+
+	/* usb_part */
+	{PHY_PMA_LANE_MAP,              0x5100},
+	{PHY_LANE_OFF_CTRL,             0x0100},
+	{PHY_PIPE_USB3_GEN2_PRE_CFG0,   0x0a0a},
+	{PHY_PIPE_USB3_GEN2_POST_CFG0,  0x1000},
+	{PHY_PIPE_USB3_GEN2_POST_CFG1,  0x0010},
+	{CMN_CDIAG_CDB_PWRI_OVRD,       0x8200},
+	{CMN_CDIAG_XCVRC_PWRI_OVRD,     0x8200},
+	{TX_PSC_A0_LANE0,               0x02ff},
+	{TX_PSC_A1_LANE0,               0x06af},
+	{TX_PSC_A2_LANE0,               0x06ae},
+	{TX_PSC_A3_LANE0,               0x06ae},
+	{RX_PSC_A0_LANE1,               0x0d1d},
+	{RX_PSC_A1_LANE1,               0x0d1d},
+	{RX_PSC_A2_LANE1,               0x0d00},
+	{RX_PSC_A3_LANE1,               0x0500},
+	{TX_TXCC_CTRL_LANE0,            0x2a82},
+	{TX_TXCC_CPOST_MULT_01_LANE0,   0x0014},
+	{TX_TXCC_MGNFS_MULT_000_LANE0,  0x0007},
+	{RX_SIGDET_HL_FILT_TMR_LANE1,   0x0013},
+	{RX_REE_GCSM1_CTRL_LANE1,       0x0000},
+	{RX_REE_ATTEN_THR_LANE1,        0x0c02},
+	{RX_REE_SMGM_CTRL1_LANE1,       0x0330},
+	{RX_REE_SMGM_CTRL2_LANE1,       0x0300},
+	{XCVR_DIAG_PSC_OVRD_LANE1,      0x0003},
+	{RX_DIAG_SIGDET_TUNE_LANE1,     0x1004},
+	{RX_DIAG_NQST_CTRL_LANE1,       0x00f9},
+	{RX_DIAG_DFE_AMP_TUNE_2_LANE1,  0x0c01},
+	{RX_DIAG_DFE_AMP_TUNE_3_LANE1,  0x0002},
+	{RX_DIAG_PI_CAP_LANE1,          0x0000},
+	{RX_DIAG_PI_RATE_LANE1,         0x0031},
+	{RX_DIAG_ACYA_LANE0,            0x0002},
+	{RX_CDRLF_CNFG_LANE1,           0x018c},
+	{RX_CDRLF_CNFG3_LANE1,          0x0003},
+	/* usb adding to upspeed */
+	{XCVR_DIAG_BIDI_CTRL_LANE0,     0x000f}, /* new add */
+	{XCVR_DIAG_BIDI_CTRL_LANE1,     0x00f0}, /* new add */
+
+	/* dp_part */
+	{PHY_PMA_ISO_PLL_CTRL0,         0x000b},
+	{PHY_PMA_ISO_PLL_CTRL1,         0x2224},
+
+	{TX_PSC_A0_LANE2,              0x00fb},
+	{TX_PSC_A0_LANE3,              0x00fb},
+	{TX_PSC_A2_LANE2,              0x04aa},
+	{TX_PSC_A2_LANE3,              0x04aa},
+	{TX_PSC_A3_LANE2,              0x04aa},
+	{TX_PSC_A3_LANE3,              0x04aa},
+	{RX_PSC_A0_LANE2,              0x0000},
+	{RX_PSC_A0_LANE3,              0x0000},
+	{RX_PSC_A2_LANE2,              0x0000},
+	{RX_PSC_A2_LANE3,              0x0000},
+	{RX_PSC_A3_LANE2,              0x0000},
+	{RX_PSC_A3_LANE3,              0x0000},
+	{RX_PSC_CAL_LANE2,             0x0000},
+	{RX_PSC_CAL_LANE3,             0x0000},
+	{XCVR_DIAG_BIDI_CTRL_LANE2,    0x000f},
+	{XCVR_DIAG_BIDI_CTRL_LANE3,    0x000f},
+	{RX_REE_GCSM1_CTRL_LANE2,      0x0000},
+	{RX_REE_GCSM1_CTRL_LANE3,      0x0000},
+	{RX_REE_GCSM2_CTRL_LANE2,      0x0000},
+	{RX_REE_GCSM2_CTRL_LANE3,      0x0000},
+	{RX_REE_PERGCSM_CTRL_LANE2,    0x0000},
+	{RX_REE_PERGCSM_CTRL_LANE3,    0x0000},
+
+	{CMN_DIAG_GPANA_0,             0x0100},
+};
+
+/*
+ * TYPEC_ALT_MODE_DP
+ *   DP only
+ */
+static const struct reg_sequence sky1_udphy_dp_conf[] = {
+	{CMN_SSM_BIAS_TMR,              0x0018},
+	{CMN_PLLSM0_PLLPRE_TMR,         0x0030},
+	{CMN_PLLSM0_PLLLOCK_TMR,        0x00f0},
+	{CMN_PLLSM1_PLLPRE_TMR,         0x0030},
+	{CMN_PLLSM1_PLLLOCK_TMR,        0x00f0},
+	{CMN_BGCAL_INIT_TMR,            0x0078},
+	{CMN_BGCAL_ITER_TMR,            0x0078},
+	{CMN_IBCAL_INIT_TMR,            0x0018},
+	{CMN_TXPUCAL_INIT_TMR,          0x001d},
+	{CMN_TXPDCAL_INIT_TMR,          0x001d},
+	{CMN_RXCAL_INIT_TMR,            0x02d0},
+	{CMN_SD_CAL_PLLCNT_START,       0x0137},
+	{RX_SDCAL0_INIT_TMR_LANE0,      0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE1,      0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE2,      0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE3,      0x0018},
+	{RX_SDCAL0_ITER_TMR_LANE0,      0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE1,      0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE2,      0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE3,      0x0078},
+	{RX_SDCAL1_INIT_TMR_LANE0,      0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE1,      0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE2,      0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE3,      0x0018},
+	{RX_SDCAL1_ITER_TMR_LANE0,      0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE1,      0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE2,      0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE3,      0x0078},
+	{TX_RCVDET_ST_TMR_LANE0,        0x0960},
+	{TX_RCVDET_ST_TMR_LANE1,        0x0960},
+	{TX_RCVDET_ST_TMR_LANE2,        0x0960},
+	{TX_RCVDET_ST_TMR_LANE3,        0x0960},
+	{CMN_PDIAG_PLL0_CLK_SEL_M0,     0x8600},
+	{CMN_PDIAG_PLL1_CLK_SEL_M0,     0x0701},
+	{XCVR_DIAG_HSCLK_SEL_LANE0,     0x0001},
+	{XCVR_DIAG_HSCLK_SEL_LANE1,     0x0001},
+	{XCVR_DIAG_HSCLK_SEL_LANE2,     0x0001},
+	{XCVR_DIAG_HSCLK_SEL_LANE3,     0x0001},
+	{XCVR_DIAG_HSCLK_DIV_LANE0,     0x0001},
+	{XCVR_DIAG_HSCLK_DIV_LANE1,     0x0001},
+	{XCVR_DIAG_HSCLK_DIV_LANE2,     0x0001},
+	{XCVR_DIAG_HSCLK_DIV_LANE3,     0x0001},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE0,   0x0019},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE1,   0x0019},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE2,   0x0019},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE3,   0x0019},
+	{CMN_PLL0_DSM_DIAG_M0,          0x0004},
+	{CMN_PLL1_DSM_DIAG_M0,          0x8004},
+	{CMN_PDIAG_PLL1_ITRIM_M0,       0x003f},
+
+	{CMN_PDIAG_PLL0_CP_PADJ_M0,     0x0b17},
+	{CMN_PDIAG_PLL1_CP_PADJ_M0,     0x0b17},
+	{CMN_PDIAG_PLL0_CP_IADJ_M0,     0x0e01},
+	{CMN_PDIAG_PLL1_CP_IADJ_M0,     0x0e01},
+	{CMN_PDIAG_PLL0_FILT_PADJ_M0,   0x0d05},
+	{CMN_PDIAG_PLL1_FILT_PADJ_M0,   0x0d05},
+	{CMN_PLL0_INTDIV_M0,            0x01a0},
+	{CMN_PLL1_INTDIV_M0,            0x01c2},
+	{CMN_PLL0_FRACDIVL_M0,          0xaaab},
+	{CMN_PLL1_FRACDIVL_M0,          0x0000},
+	{CMN_PLL0_FRACDIVH_M0,          0x0002},
+	{CMN_PLL1_FRACDIVH_M0,          0x0002},
+	{CMN_PLL0_HIGH_THR_M0,          0x0116},
+	{CMN_PLL1_HIGH_THR_M0,          0x012c},
+	{CMN_PDIAG_PLL0_CTRL_M0,        0x1002},
+	{CMN_PDIAG_PLL1_CTRL_M0,        0x1002},
+
+	{CMN_PLL0_SS_CTRL1_M0,          0x0001},
+	{CMN_PLL1_SS_CTRL1_M0,          0x0001},
+	{CMN_PLL0_SS_CTRL2_M0,          0x0416},
+	{CMN_PLL1_SS_CTRL2_M0,          0x044f},
+	{CMN_PLL0_SS_CTRL3_M0,          0x007c},
+	{CMN_PLL1_SS_CTRL3_M0,          0x007f},
+	{CMN_PLL0_SS_CTRL4_M0,          0x0003},
+	{CMN_PLL1_SS_CTRL4_M0,          0x0003},
+
+	{CMN_PLL0_VCOCAL_INIT_TMR,      0x00f0},
+	{CMN_PLL1_VCOCAL_INIT_TMR,      0x00f0},
+	{CMN_PLL0_VCOCAL_ITER_TMR,      0x0004},
+	{CMN_PLL1_VCOCAL_ITER_TMR,      0x0004},
+	{CMN_PLL0_VCOCAL_REFTIM_START,  0x02f8},
+	{CMN_PLL1_VCOCAL_REFTIM_START,  0x02f8},
+	{CMN_PLL0_VCOCAL_PLLCNT_START,  0x02f6},
+	{CMN_PLL1_VCOCAL_PLLCNT_START,  0x02f6},
+	{CMN_PLL0_VCOCAL_TCTRL,         0x0003},
+	{CMN_PLL1_VCOCAL_TCTRL,         0x0003},
+	{CMN_PLL0_LOCK_REFCNT_START,    0x00bf},
+	{CMN_PLL1_LOCK_REFCNT_START,    0x00bf},
+	{CMN_PLL0_LOCK_PLLCNT_START,    0x00bf},
+	{CMN_PLL1_LOCK_PLLCNT_START,    0x00bf},
+	{CMN_PLL0_LOCK_PLLCNT_THR,      0x0005},
+	{CMN_PLL1_LOCK_PLLCNT_THR,      0x0005},
+	{PHY_PMA_LANE_MAP,              0x51d9},
+	{PHY_LANE_OFF_CTRL,             0x0100},
+	{PHY_PIPE_USB3_GEN2_PRE_CFG0,   0x0a0a},
+	{PHY_PIPE_USB3_GEN2_POST_CFG0,  0x1000},
+	{PHY_PIPE_USB3_GEN2_POST_CFG1,  0x0010},
+	{CMN_CDIAG_CDB_PWRI_OVRD,       0x8200},
+	{CMN_CDIAG_XCVRC_PWRI_OVRD,     0x8200},
+
+	{PHY_PMA_ISO_PLL_CTRL0,         0x000b},
+	{PHY_PMA_ISO_PLL_CTRL1,         0x2224},
+	{TX_PSC_A0_LANE0,               0x00fb},
+	{TX_PSC_A0_LANE1,               0x00fb},
+	{TX_PSC_A0_LANE2,               0x00fb},
+	{TX_PSC_A0_LANE3,               0x00fb},
+	{TX_PSC_A2_LANE0,               0x04aa},
+	{TX_PSC_A2_LANE1,               0x04aa},
+	{TX_PSC_A2_LANE2,               0x04aa},
+	{TX_PSC_A2_LANE3,               0x04aa},
+	{TX_PSC_A3_LANE0,               0x04aa},
+	{TX_PSC_A3_LANE1,               0x04aa},
+	{TX_PSC_A3_LANE2,               0x04aa},
+	{TX_PSC_A3_LANE3,               0x04aa},
+	{RX_PSC_A0_LANE0,               0x0000},
+	{RX_PSC_A0_LANE1,               0x0000},
+	{RX_PSC_A0_LANE2,               0x0000},
+	{RX_PSC_A0_LANE3,               0x0000},
+	{RX_PSC_A2_LANE0,               0x0000},
+	{RX_PSC_A2_LANE1,               0x0000},
+	{RX_PSC_A2_LANE2,               0x0000},
+	{RX_PSC_A2_LANE3,               0x0000},
+	{RX_PSC_A3_LANE0,               0x0000},
+	{RX_PSC_A3_LANE1,               0x0000},
+	{RX_PSC_A3_LANE2,               0x0000},
+	{RX_PSC_A3_LANE3,               0x0000},
+	{RX_PSC_CAL_LANE0,              0x0000},
+	{RX_PSC_CAL_LANE1,              0x0000},
+	{RX_PSC_CAL_LANE2,              0x0000},
+	{RX_PSC_CAL_LANE3,              0x0000},
+	{XCVR_DIAG_BIDI_CTRL_LANE0,     0x000f},
+	{XCVR_DIAG_BIDI_CTRL_LANE1,     0x000f},
+	{XCVR_DIAG_BIDI_CTRL_LANE2,     0x000f},
+	{XCVR_DIAG_BIDI_CTRL_LANE3,     0x000f},
+	{RX_REE_GCSM1_CTRL_LANE0,       0x0000},
+	{RX_REE_GCSM1_CTRL_LANE1,       0x0000},
+	{RX_REE_GCSM1_CTRL_LANE2,       0x0000},
+	{RX_REE_GCSM1_CTRL_LANE3,       0x0000},
+	{RX_REE_GCSM2_CTRL_LANE0,       0x0000},
+	{RX_REE_GCSM2_CTRL_LANE1,       0x0000},
+	{RX_REE_GCSM2_CTRL_LANE2,       0x0000},
+	{RX_REE_GCSM2_CTRL_LANE3,       0x0000},
+	{RX_REE_PERGCSM_CTRL_LANE0,     0x0000},
+	{RX_REE_PERGCSM_CTRL_LANE1,     0x0000},
+	{RX_REE_PERGCSM_CTRL_LANE2,     0x0000},
+	{RX_REE_PERGCSM_CTRL_LANE3,     0x0000},
+	{CMN_DIAG_GPANA_0,              0x0100},
+};
+
+static const struct reg_sequence sky1_udphy_dp_8p1_conf[] = {
+	{CMN_PDIAG_PLL1_ITRIM_M0,       0x007f},
+	{CMN_PLL1_SS_CTRL2_M0,          0x0430},
+	{CMN_PLL1_SS_CTRL3_M0,          0x0062},
+	{CMN_PLL1_SS_CTRL4_M0,          0x0004},
+};
+
+static const struct reg_sequence sky1_udphy_dp_partial_conf[] = {
+	{CMN_PDIAG_PLL1_ITRIM_M0,       0x003f},
+	{CMN_PLL1_SS_CTRL2_M0,          0x044f},
+	{CMN_PLL1_SS_CTRL3_M0,          0x007f},
+	{CMN_PLL1_SS_CTRL4_M0,          0x0003},
+};
+
+static const struct reg_sequence sky1_udphy_usbdp_conf_flip[] = {
+	/* common_part */
+	{CMN_SSM_BIAS_TMR,             0x0018},
+	{CMN_PLLSM0_PLLPRE_TMR,        0x0030},
+	{CMN_PLLSM0_PLLLOCK_TMR,       0x00f0},
+	{CMN_PLLSM1_PLLPRE_TMR,        0x0030},
+	{CMN_PLLSM1_PLLLOCK_TMR,       0x00f0},
+	{CMN_BGCAL_INIT_TMR,           0x0078},
+	{CMN_BGCAL_ITER_TMR,           0x0078},
+	{CMN_IBCAL_INIT_TMR,           0x0018},
+	{CMN_TXPUCAL_INIT_TMR,         0x001d},
+	{CMN_TXPDCAL_INIT_TMR,         0x001d},
+	{CMN_RXCAL_INIT_TMR,           0x02d0},
+	{CMN_SD_CAL_PLLCNT_START,      0x0137},
+	{RX_SDCAL0_INIT_TMR_LANE0,     0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE1,     0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE2,     0x0018},
+	{RX_SDCAL0_INIT_TMR_LANE3,     0x0018},
+	{RX_SDCAL0_ITER_TMR_LANE0,     0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE1,     0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE2,     0x0078},
+	{RX_SDCAL0_ITER_TMR_LANE3,     0x0078},
+	{RX_SDCAL1_INIT_TMR_LANE0,     0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE1,     0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE2,     0x0018},
+	{RX_SDCAL1_INIT_TMR_LANE3,     0x0018},
+	{RX_SDCAL1_ITER_TMR_LANE0,     0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE1,     0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE2,     0x0078},
+	{RX_SDCAL1_ITER_TMR_LANE3,     0x0078},
+	{TX_RCVDET_ST_TMR_LANE0,       0x0960},
+	{TX_RCVDET_ST_TMR_LANE1,       0x0960},
+	{TX_RCVDET_ST_TMR_LANE2,       0x0960},
+	{TX_RCVDET_ST_TMR_LANE3,       0x0960},
+	{CMN_PDIAG_PLL0_CLK_SEL_M0,    0x8600},
+	{CMN_PDIAG_PLL1_CLK_SEL_M0,    0x0601},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE2,  0x0041},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE3,  0x0041},
+	{XCVR_DIAG_HSCLK_SEL_LANE0,    0x0001},
+	{XCVR_DIAG_HSCLK_SEL_LANE1,    0x0001},
+	{XCVR_DIAG_HSCLK_DIV_LANE0,    0x0000},
+	{XCVR_DIAG_HSCLK_DIV_LANE1,    0x0000},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE0,  0x0019},
+	{XCVR_DIAG_PLLDRC_CTRL_LANE1,  0x0019},
+	{CMN_PLL0_DSM_DIAG_M0,         0x0004},
+	{CMN_PLL1_DSM_DIAG_M0,         0x8004},
+	{CMN_PDIAG_PLL1_ITRIM_M0,      0x003f},
+	{CMN_PDIAG_PLL0_CP_PADJ_M0,    0x0b17},
+	{CMN_PDIAG_PLL1_CP_PADJ_M0,    0x0b17},
+	{CMN_PDIAG_PLL0_CP_IADJ_M0,    0x0e01},
+	{CMN_PDIAG_PLL1_CP_IADJ_M0,    0x0e01},
+	{CMN_PDIAG_PLL0_FILT_PADJ_M0,  0x0d05},
+	{CMN_PDIAG_PLL1_FILT_PADJ_M0,  0x0d05},
+
+	{CMN_PLL0_INTDIV_M0,           0x01a0},
+	{CMN_PLL1_INTDIV_M0,           0x01c2},
+	{CMN_PLL0_FRACDIVL_M0,         0xaaab},
+
+	{CMN_PLL1_FRACDIVL_M0,         0x0000}, /* reset value */
+
+	{CMN_PLL0_FRACDIVH_M0,         0x0002},
+	{CMN_PLL1_FRACDIVH_M0,         0x0002},
+	{CMN_PLL0_HIGH_THR_M0,         0x0116},
+	{CMN_PLL1_HIGH_THR_M0,         0x012c},
+	{CMN_PDIAG_PLL0_CTRL_M0,       0x1002},
+	{CMN_PDIAG_PLL1_CTRL_M0,       0x1002},
+	{CMN_PLL0_SS_CTRL1_M0,         0x0001},
+	{CMN_PLL1_SS_CTRL1_M0,         0x0001},
+	{CMN_PLL0_SS_CTRL2_M0,         0x0416},
+	{CMN_PLL1_SS_CTRL2_M0,         0x044f},
+	{CMN_PLL0_SS_CTRL3_M0,         0x007c},
+	{CMN_PLL1_SS_CTRL3_M0,         0x007f},
+	{CMN_PLL0_SS_CTRL4_M0,         0x0003},
+	{CMN_PLL1_SS_CTRL4_M0,         0x0003},
+	{CMN_PLL0_VCOCAL_INIT_TMR,     0x00f0},
+	{CMN_PLL1_VCOCAL_INIT_TMR,     0x00f0},
+	{CMN_PLL0_VCOCAL_ITER_TMR,     0x0004},
+	{CMN_PLL1_VCOCAL_ITER_TMR,     0x0004},
+	{CMN_PLL0_VCOCAL_REFTIM_START, 0x02f8},
+	{CMN_PLL1_VCOCAL_REFTIM_START, 0x02f8},
+	{CMN_PLL0_VCOCAL_PLLCNT_START, 0x02f6},
+	{CMN_PLL1_VCOCAL_PLLCNT_START, 0x02f6},
+	{CMN_PLL0_VCOCAL_TCTRL,        0x0003},
+	{CMN_PLL1_VCOCAL_TCTRL,        0x0003},
+	{CMN_PLL0_LOCK_REFCNT_START,   0x00bf},
+	{CMN_PLL1_LOCK_REFCNT_START,   0x00bf},
+	{CMN_PLL0_LOCK_PLLCNT_START,   0x00bf},
+	{CMN_PLL1_LOCK_PLLCNT_START,   0x00bf},
+	{CMN_PLL0_LOCK_PLLCNT_THR,     0x0005},
+	{CMN_PLL1_LOCK_PLLCNT_THR,     0x0005},
+	/* usb_part */
+	{PHY_PMA_LANE_MAP,             0x5100},
+	{PHY_LANE_OFF_CTRL,            0x0100},
+	{PHY_PIPE_USB3_GEN2_PRE_CFG0,  0x0a0a},
+	{PHY_PIPE_USB3_GEN2_POST_CFG0, 0x1000},
+	{PHY_PIPE_USB3_GEN2_POST_CFG1, 0x0010},
+	{CMN_CDIAG_CDB_PWRI_OVRD,      0x8200},
+	{CMN_CDIAG_XCVRC_PWRI_OVRD,    0x8200},
+	{TX_PSC_A0_LANE3,              0x02ff},
+	{TX_PSC_A1_LANE3,              0x06af},
+	{TX_PSC_A2_LANE3,              0x06ae},
+	{TX_PSC_A3_LANE3,              0x06ae},
+	{RX_PSC_A0_LANE2,              0x0d1d},
+	{RX_PSC_A1_LANE2,              0x0d1d},
+	{RX_PSC_A2_LANE2,              0x0d00},
+	{RX_PSC_A3_LANE2,              0x0500},
+	{TX_TXCC_CTRL_LANE3,           0x2a82},
+	{TX_TXCC_CPOST_MULT_01_LANE3,  0x0014},
+	{TX_TXCC_MGNFS_MULT_000_LANE3, 0x0007},
+	{RX_SIGDET_HL_FILT_TMR_LANE2,  0x0013},
+	{RX_REE_GCSM1_CTRL_LANE2,      0x0000},
+	{RX_REE_ATTEN_THR_LANE2,       0x0c02},
+	{RX_REE_SMGM_CTRL1_LANE2,      0x0330},
+	{RX_REE_SMGM_CTRL2_LANE2,      0x0300},
+	{XCVR_DIAG_PSC_OVRD_LANE2,     0x0003},
+	{RX_DIAG_SIGDET_TUNE_LANE2,    0x1004},
+	{RX_DIAG_NQST_CTRL_LANE2,      0x00f9},
+	{RX_DIAG_DFE_AMP_TUNE_2_LANE2, 0x0c01},
+	{RX_DIAG_DFE_AMP_TUNE_3_LANE2, 0x0002},
+	{RX_DIAG_PI_CAP_LANE2,         0x0000},
+	{RX_DIAG_PI_RATE_LANE2,        0x0031},
+	{RX_DIAG_ACYA_LANE3,           0x0002},
+	{RX_CDRLF_CNFG_LANE2,          0x018c},
+	{RX_CDRLF_CNFG3_LANE2,         0x0003},
+	/* usb adding to upspeed */
+	{XCVR_DIAG_BIDI_CTRL_LANE2,    0x00f0},
+	{XCVR_DIAG_BIDI_CTRL_LANE3,    0x000f},
+
+	/* dp_part */
+	{PHY_PMA_ISO_PLL_CTRL0,        0x000b},
+	{PHY_PMA_ISO_PLL_CTRL1,        0x2224},
+
+	/* lane0, lane1 */
+	{TX_PSC_A0_LANE0,              0x00fb},
+	{TX_PSC_A0_LANE1,              0x00fb},
+	{TX_PSC_A2_LANE0,              0x04aa},
+	{TX_PSC_A2_LANE1,              0x04aa},
+	{TX_PSC_A3_LANE0,              0x04aa},
+	{TX_PSC_A3_LANE1,              0x04aa},
+	{RX_PSC_A0_LANE0,              0x0000},
+	{RX_PSC_A0_LANE1,              0x0000},
+	{RX_PSC_A2_LANE0,              0x0000},
+	{RX_PSC_A2_LANE1,              0x0000},
+	{RX_PSC_A3_LANE0,              0x0000},
+	{RX_PSC_A3_LANE1,              0x0000},
+	{RX_PSC_CAL_LANE0,             0x0000},
+	{RX_PSC_CAL_LANE1,             0x0000},
+	{XCVR_DIAG_BIDI_CTRL_LANE0,    0x000f},
+	{XCVR_DIAG_BIDI_CTRL_LANE1,    0x000f},
+	{RX_REE_GCSM1_CTRL_LANE0,      0x0000},
+	{RX_REE_GCSM1_CTRL_LANE1,      0x0000},
+	{RX_REE_GCSM2_CTRL_LANE0,      0x0000},
+	{RX_REE_GCSM2_CTRL_LANE1,      0x0000},
+	{RX_REE_PERGCSM_CTRL_LANE0,    0x0000},
+	{RX_REE_PERGCSM_CTRL_LANE1,    0x0000},
+
+	{CMN_DIAG_GPANA_0,             0x0100},
+};
+
+static const struct cix_udphy_con_dir sky1_udphy_con_dir[] = {
+	{0x420, 0},
+	{0x420, 1},
+	{0x420, 2},
+	{0x420, 3}
+};
+
+struct cix_udphy {
+	struct device *dev;
+	void __iomem *base;
+	struct regmap *s5_syscon;
+	struct reset_control *preset;
+	struct reset_control *reset;
+	struct clk *apb_clk;
+	struct typec_switch_dev *sw;
+	struct typec_mux_dev *mux;
+	struct phy *u3_phy;
+	struct phy *dp_phy;
+	struct mutex mutex; /* mutex to protect access to individual PHYs */
+	const struct cix_udphy_cfg *cfg;
+	u32 id;
+	u8 cur_mode;
+	u8 next_mode;
+	u8 cur_dplane;		/* DP lanes of the programmed register table */
+	u8 dp_lanes;
+	bool flip;
+	bool active_flip;	/* orientation currently programmed */
+	bool lanes_configured;	/* dp_lanes was configured for this mode */
+	bool needs_reinit;
+	bool u3_initialized;
+	bool dp_powered;
+};
+
+static void udphy_update_bits(struct cix_udphy *udphy, u32 reg,
+			      u32 mask, u32 val)
+{
+	void __iomem *addr = udphy->base + reg * 4;
+	u32 tmp;
+
+	tmp = readl(addr);
+	writel((tmp & ~mask) | (val & mask), addr);
+}
+
+static void udphy_write_table(struct cix_udphy *udphy,
+			      const struct reg_sequence *seq,
+			      unsigned int num)
+{
+	unsigned int i;
+
+	for (i = 0; i < num; i++)
+		writel(seq[i].def, udphy->base + seq[i].reg * 4);
+}
+
+/* Link rate change */
+struct phy_link_cfg {
+	const struct reg_sequence *seq;
+	unsigned int num_seq;
+	u32 hsclk_div;
+	u32 clk_sel;
+	u32 pll_intdiv;
+	u32 pll_fracdivl;
+	u32 pll_high_thr;
+};
+
+static const struct phy_link_cfg link_cfg[] = {
+	{ sky1_udphy_dp_partial_conf, ARRAY_SIZE(sky1_udphy_dp_partial_conf),
+	  0x0002, 0x0f01, 0x0195, 0x0000, 0x010e },  /* 1.62 Gbps */
+	{ sky1_udphy_dp_partial_conf, ARRAY_SIZE(sky1_udphy_dp_partial_conf),
+	  0x0001, 0x0701, 0x01c2, 0x0000, 0x012c },  /* 2.70 Gbps */
+	{ sky1_udphy_dp_partial_conf, ARRAY_SIZE(sky1_udphy_dp_partial_conf),
+	  0x0000, 0x0301, 0x01c2, 0x0000, 0x012c },  /* 5.40 Gbps */
+	{ sky1_udphy_dp_8p1_conf, ARRAY_SIZE(sky1_udphy_dp_8p1_conf),
+	  0x0000, 0x0200, 0x0151, 0x8000, 0x00e2 },  /* 8.10 Gbps */
+};
+
+struct phy_voltage_conf {
+	u32 tx_txcc_ctrl;
+	u32 drv_diag_tx_drv;
+	u32 tx_txcc_mgnfc_mult_000;
+	u32 tx_txcc_cpost_mult_00;
+};
+
+static const struct phy_voltage_conf volt_cfg[] = {
+	{ 0x08a4, 0x0003, 0x0028, 0x0000 }, /* swing level == 0 */
+	{ 0x08a4, 0x0003, 0x001f, 0x0014 },
+	{ 0x08a4, 0x0003, 0x0012, 0x0020 },
+	{ 0x08a4, 0x0003, 0x0000, 0x0027 },
+	{ 0x08a4, 0x0003, 0x001f, 0x0000 }, /* swing level == 1 */
+	{ 0x08a4, 0x0003, 0x0013, 0x0012 },
+	{ 0x08a4, 0x0003, 0x0000, 0x001f },
+	{ 0x08a4, 0x0003, 0x0000, 0x001f },
+	{ 0x08a4, 0x0003, 0x0013, 0x0000 }, /* swing level == 2 */
+	{ 0x08a4, 0x0003, 0x0000, 0x0013 },
+	{ 0x08a4, 0x0003, 0x0000, 0x0013 },
+	{ 0x08a4, 0x0003, 0x0000, 0x0013 },
+	{ 0x08a4, 0x0003, 0x0000, 0x0000 }, /* swing level == 3 */
+	{ 0x08a4, 0x0003, 0x0000, 0x0000 },
+	{ 0x08a4, 0x0003, 0x0000, 0x0000 },
+	{ 0x08a4, 0x0003, 0x0000, 0x0000 },
+};
+
+static int udphy_dplane_get(struct cix_udphy *udphy)
+{
+	int dp_lanes;
+
+	switch (udphy->next_mode) {
+	case UDPHY_MODE_DP:
+		dp_lanes = 4;
+		break;
+	case UDPHY_MODE_DP_USB:
+		dp_lanes = 2;
+		break;
+	case UDPHY_MODE_USB:
+		fallthrough;
+	default:
+		dp_lanes = 0;
+		break;
+	}
+
+	return dp_lanes;
+}
+
+static int sky1_udphy_clk_enable(struct clk *clk)
+{
+	int i, ret;
+
+	/*
+	 * If the clock is not enabled after 10 attempts, consider it broken.
+	 */
+	for (i = 0; i < 10; i++) {
+		ret = clk_prepare_enable(clk);
+		if (!ret)
+			return 0;
+
+		usleep_range(5000, 6000);
+	}
+
+	return ret;
+}
+
+static int sky1_udphy_exit(struct cix_udphy *udphy)
+{
+	reset_control_assert(udphy->reset);
+	reset_control_assert(udphy->preset);
+	clk_disable_unprepare(udphy->apb_clk);
+	return 0;
+}
+
+static void sky1_udphy_set_orientation(struct cix_udphy *udphy)
+{
+	const struct cix_udphy_con_dir *con_dir =
+		&udphy->cfg->con_dir[udphy->id];
+
+	regmap_update_bits(udphy->s5_syscon, con_dir->offset,
+			   GENMASK(con_dir->bit, con_dir->bit),
+			   (u32)udphy->active_flip << con_dir->bit);
+
+	usleep_range(10, 20);
+}
+
+static void sky1_udphy_write_mode_table(struct cix_udphy *udphy)
+{
+	u8 dplane = 2;
+
+	if (udphy->next_mode == UDPHY_MODE_DP) {
+		udphy_write_table(udphy, sky1_udphy_dp_conf,
+				  ARRAY_SIZE(sky1_udphy_dp_conf));
+		dplane = 4;
+	} else if (!udphy->active_flip) {
+		udphy_write_table(udphy, sky1_udphy_usbdp_conf_normal,
+				  ARRAY_SIZE(sky1_udphy_usbdp_conf_normal));
+	} else {
+		udphy_write_table(udphy, sky1_udphy_usbdp_conf_flip,
+				  ARRAY_SIZE(sky1_udphy_usbdp_conf_flip));
+	}
+
+	/*
+	 * Remember the lane count this register table assigns to
+	 * DisplayPort. It is not necessarily the one of the requested mode:
+	 * the usbdp table is also used for USB-only operation and always
+	 * routes two lanes to DisplayPort.
+	 */
+	udphy->cur_dplane = dplane;
+}
+
+static int sky1_udphy_wait_common_ready(struct cix_udphy *udphy);
+
+/* Reprogram the PHY after the mode or the plug orientation has changed. */
+static int sky1_udphy_reinit(struct cix_udphy *udphy)
+{
+	int ret;
+
+	udphy->active_flip = udphy->flip;
+
+	sky1_udphy_set_orientation(udphy);
+
+	/*
+	 * The APB clock is still enabled, so the block can be reset without
+	 * running the full power-on sequence again.
+	 */
+	reset_control_assert(udphy->reset);
+	reset_control_assert(udphy->preset);
+	reset_control_deassert(udphy->preset);
+
+	sky1_udphy_write_mode_table(udphy);
+
+	reset_control_deassert(udphy->reset);
+
+	ret = sky1_udphy_wait_common_ready(udphy);
+	if (ret)
+		dev_err(udphy->dev, "PMA common block not ready\n");
+
+	return ret;
+}
+
+static int sky1_udphy_init(struct cix_udphy *udphy)
+{
+	int ret;
+
+	udphy->active_flip = udphy->flip;
+
+	sky1_udphy_set_orientation(udphy);
+
+	/* usb rcsu reset is default deassert */
+	reset_control_assert(udphy->reset);
+	reset_control_assert(udphy->preset);
+
+	ret = sky1_udphy_clk_enable(udphy->apb_clk);
+	if (ret) {
+		dev_err(udphy->dev, "failed to enable APB clock\n");
+		return ret;
+	}
+
+	reset_control_deassert(udphy->preset);
+
+	sky1_udphy_write_mode_table(udphy);
+
+	reset_control_deassert(udphy->reset);
+
+	ret = sky1_udphy_wait_common_ready(udphy);
+	if (ret) {
+		dev_err(udphy->dev, "PMA common block not ready\n");
+		sky1_udphy_exit(udphy);
+	}
+
+	return ret;
+}
+
+static const struct cix_udphy_cfg sky1_udphy_cfg = {
+	.con_dir = sky1_udphy_con_dir,
+	.udphy_init = sky1_udphy_init,
+	.udphy_reinit = sky1_udphy_reinit,
+	.udphy_exit = sky1_udphy_exit
+};
+
+static int cix_usbdp_phy_power_on(struct cix_udphy *udphy);
+static int cix_usbdp_phy_power_off(struct cix_udphy *udphy);
+
+/*
+ * Power the PHY on for DisplayPort. The caller must hold udphy->mutex and
+ * have verified that udphy->next_mode contains a DisplayPort mode.
+ */
+static int udphy_dp_phy_power_on_locked(struct cix_udphy *udphy)
+{
+	int ret;
+
+	ret = cix_usbdp_phy_power_on(udphy);
+	if (ret)
+		return ret;
+
+	/*
+	 * Only commit the lane count once the power-on succeeded: on failure
+	 * the register table has not been switched to the requested mode, and
+	 * the lane count of that mode would let the voltage programming reach
+	 * lanes that still belong to USB3.
+	 */
+	udphy->dp_lanes = udphy_dplane_get(udphy);
+	udphy->lanes_configured = false;
+
+	/*
+	 * With 4-lane DisplayPort the DP PHY owns the PMA lanes, so the USB3
+	 * function cannot be active anymore even if its consumer still holds
+	 * phy_init(). Drop the USB bit here so that the combo PHY can really
+	 * be powered off once the DP PHY releases the lanes.
+	 */
+	if (udphy->next_mode == UDPHY_MODE_DP)
+		udphy->cur_mode &= ~UDPHY_MODE_USB;
+
+	phy_set_bus_width(udphy->dp_phy, udphy->dp_lanes);
+	udphy->cur_mode |= UDPHY_MODE_DP;
+
+	/*
+	 * In the USB+DP modes the USB3 controller keeps using its lanes, so
+	 * keep the USB mode accounted for while its consumer is initialized.
+	 */
+	if ((udphy->next_mode & UDPHY_MODE_USB) && udphy->u3_initialized)
+		udphy->cur_mode |= UDPHY_MODE_USB;
+
+	return 0;
+}
+
+/*
+ * The PHY registers are only accessible while the PHY is powered, and the
+ * lanes must not be reprogrammed while the DP PHY is using them. Apply a
+ * deferred mode or orientation change as soon as both conditions are met,
+ * so that the next USB3 session cannot inherit a stale configuration.
+ */
+static int udphy_sync_mode(struct cix_udphy *udphy)
+{
+	int ret;
+
+	if (!udphy->needs_reinit || udphy->cur_mode == UDPHY_MODE_NONE ||
+	    (udphy->cur_mode & UDPHY_MODE_DP))
+		return 0;
+
+	/*
+	 * The DP-only table takes the lanes away from USB3, so do not keep
+	 * the PHY powered for a USB3 function that is disconnected from
+	 * them. The DP PHY powers the block up again, with the DP-only
+	 * table, when it is powered on.
+	 */
+	if (udphy->next_mode == UDPHY_MODE_DP) {
+		udphy->needs_reinit = false;
+		udphy->cur_mode &= ~UDPHY_MODE_USB;
+
+		if (udphy->cur_mode == UDPHY_MODE_NONE)
+			return cix_usbdp_phy_power_off(udphy);
+
+		return 0;
+	}
+
+	ret = udphy->cfg->udphy_reinit(udphy);
+	if (ret) {
+		dev_err(udphy->dev, "failed to reconfigure udphy\n");
+		return ret;
+	}
+
+	udphy->needs_reinit = false;
+
+	return 0;
+}
+
+/*
+ * The USB3 controller might keep the PHY initialized while a 4-lane DP
+ * configuration owns the lanes, and is not necessarily initialized again
+ * when the connector returns to USB. Power the PHY back up from the mux
+ * notification so that the controller does not end up driving an
+ * unpowered PHY.
+ */
+static int udphy_restore_usb(struct cix_udphy *udphy)
+{
+	int ret;
+
+	if (!udphy->u3_initialized || udphy->cur_mode != UDPHY_MODE_NONE ||
+	    !(udphy->next_mode & UDPHY_MODE_USB))
+		return 0;
+
+	ret = cix_usbdp_phy_power_on(udphy);
+	if (ret)
+		return ret;
+
+	udphy->cur_mode |= UDPHY_MODE_USB;
+
+	return 0;
+}
+
+static int udphy_orien_sw_set(struct typec_switch_dev *sw,
+			      enum typec_orientation orien)
+{
+	struct cix_udphy *udphy = typec_switch_get_drvdata(sw);
+	bool flip;
+
+	guard(mutex)(&udphy->mutex);
+
+	if (orien == TYPEC_ORIENTATION_NONE)
+		return 0;
+
+	flip = (orien == TYPEC_ORIENTATION_REVERSE);
+	if (udphy->flip != flip) {
+		dev_dbg(udphy->dev, "plug orientation changed, re-init required\n");
+		udphy->needs_reinit = true;
+	}
+
+	udphy->flip = flip;
+
+	return udphy_sync_mode(udphy);
+}
+
+static int udphy_setup_orien_switch(struct cix_udphy *udphy)
+{
+	struct typec_switch_desc sw_desc = { };
+
+	sw_desc.drvdata = udphy;
+	sw_desc.fwnode = dev_fwnode(udphy->dev);
+	sw_desc.set = udphy_orien_sw_set;
+
+	udphy->sw = typec_switch_register(udphy->dev, &sw_desc);
+	if (IS_ERR(udphy->sw))
+		return dev_err_probe(udphy->dev, PTR_ERR(udphy->sw),
+				     "failed to register orientation switch\n");
+
+	return 0;
+}
+
+static bool usbdp_typec_is_supported_mode(struct typec_mux_state *state)
+{
+	/* Handle Safe State and USB State */
+	if (state->mode < TYPEC_STATE_MODAL)
+		return true;
+
+	/* Handle DisplayPort Alt Mode, other alt modes are not muxed here */
+	if (state->alt && state->alt->svid == USB_TYPEC_DP_SID)
+		return true;
+
+	return false;
+}
+
+static int usbdp_typec_mux_set(struct typec_mux_dev *mux,
+			       struct typec_mux_state *state)
+{
+	struct cix_udphy *udphy = typec_mux_get_drvdata(mux);
+	u8 mode;
+	int ret;
+
+	/* Ignore mux events not involving USB or DisplayPort */
+	if (!usbdp_typec_is_supported_mode(state)) {
+		dev_dbg(udphy->dev, "ignore mux event with mode=%lu\n",
+			state->mode);
+		return 0;
+	}
+
+	if (state->mode < TYPEC_STATE_MODAL) {
+		/*
+		 * The DP altmode driver signals the safe and USB states
+		 * around a mode switch. The USB and the USB+DP modes share
+		 * one register table, so keep the DP lanes available for
+		 * those notifications.
+		 */
+		if (state->alt && state->alt->svid == USB_TYPEC_DP_SID)
+			mode = UDPHY_MODE_DP_USB;
+		else
+			mode = UDPHY_MODE_USB;
+	} else {
+		switch (state->mode) {
+		case TYPEC_DP_STATE_A:
+		case TYPEC_DP_STATE_C:
+		case TYPEC_DP_STATE_E:
+			mode = UDPHY_MODE_DP;
+			break;
+		case TYPEC_DP_STATE_B:
+		case TYPEC_DP_STATE_D:
+		case TYPEC_DP_STATE_F:
+			mode = UDPHY_MODE_DP_USB;
+			break;
+		default:
+			return 0;
+		}
+	}
+
+	guard(mutex)(&udphy->mutex);
+
+	if (udphy->next_mode != mode) {
+		dev_dbg(udphy->dev, "new mode: %u\n", mode);
+
+		/*
+		 * The USB and the USB+DP modes share one register table, only
+		 * the DP-only mode needs a different one.
+		 */
+		if (mode == UDPHY_MODE_DP || udphy->next_mode == UDPHY_MODE_DP)
+			udphy->needs_reinit = true;
+
+		/*
+		 * A lane count configured by the caller belongs to the mode
+		 * it was configured in, so let the lane count of the new mode
+		 * apply from the deferred reprogramming on.
+		 */
+		udphy->lanes_configured = false;
+	}
+
+	udphy->next_mode = mode;
+
+	/*
+	 * The DP controller reads the bus width before it configures the
+	 * link, so report the lane count of the new mode as soon as it is
+	 * known instead of waiting for the deferred reprogramming that runs
+	 * from phy_configure().
+	 *
+	 * Do not update udphy->dp_lanes here: the register table still
+	 * belongs to the previous mode until that reprogramming runs, so the
+	 * outer PMA lanes may still carry the USB3 signals. The lane count
+	 * used to program the voltage levels changes together with the
+	 * table, otherwise a voltage update arriving in between would write
+	 * DisplayPort levels to the USB3 lanes.
+	 */
+	if ((udphy->cur_mode & UDPHY_MODE_DP) &&
+	    (udphy->next_mode & UDPHY_MODE_DP))
+		phy_set_bus_width(udphy->dp_phy, udphy_dplane_get(udphy));
+
+	/*
+	 * The DP controller may have powered the PHY on before the mux
+	 * notification selecting the DisplayPort mode arrived. Complete that
+	 * power-on now that the lanes are available. The PHY core already
+	 * holds the power reference, so keep dp_powered set when this fails
+	 * and retry on the next notification.
+	 */
+	if (udphy->dp_powered && (udphy->next_mode & UDPHY_MODE_DP) &&
+	    !(udphy->cur_mode & UDPHY_MODE_DP)) {
+		ret = udphy_dp_phy_power_on_locked(udphy);
+		if (ret)
+			return ret;
+	}
+
+	/*
+	 * A previous 4-lane DP configuration may have powered the PHY down
+	 * while the USB3 controller still holds it initialized. Power it back
+	 * up as soon as any mux event asks for USB again.
+	 */
+	ret = udphy_restore_usb(udphy);
+	if (ret)
+		return ret;
+
+	return udphy_sync_mode(udphy);
+}
+
+static void udphy_orien_switch_unregister(void *data)
+{
+	struct cix_udphy *udphy = data;
+
+	typec_switch_unregister(udphy->sw);
+}
+
+static int udphy_setup_typec_mux(struct cix_udphy *udphy)
+{
+	struct typec_mux_desc mux_desc = {};
+
+	mux_desc.drvdata = udphy;
+	mux_desc.fwnode = dev_fwnode(udphy->dev);
+	mux_desc.set = usbdp_typec_mux_set;
+
+	udphy->mux = typec_mux_register(udphy->dev, &mux_desc);
+	if (IS_ERR(udphy->mux))
+		return dev_err_probe(udphy->dev, PTR_ERR(udphy->mux),
+				     "failed to register typec mux\n");
+
+	return 0;
+}
+
+static void udphy_typec_mux_unregister(void *data)
+{
+	struct cix_udphy *udphy = data;
+
+	typec_mux_unregister(udphy->mux);
+}
+
+static int cix_usbdp_phy_power_on(struct cix_udphy *udphy)
+{
+	int ret;
+
+	if (udphy->cur_mode == udphy->next_mode && !udphy->needs_reinit)
+		return 0;
+
+	if (udphy->cur_mode == UDPHY_MODE_NONE)
+		ret = udphy->cfg->udphy_init(udphy);
+	else if (udphy->needs_reinit && !(udphy->cur_mode & UDPHY_MODE_DP))
+		ret = udphy->cfg->udphy_reinit(udphy);
+	else
+		return 0;
+
+	if (ret) {
+		dev_err(udphy->dev, "failed to bring up udphy\n");
+		return ret;
+	}
+
+	udphy->needs_reinit = false;
+
+	return 0;
+}
+
+static int cix_usbdp_phy_power_off(struct cix_udphy *udphy)
+{
+	int ret;
+
+	ret = udphy->cfg->udphy_exit(udphy);
+	if (ret) {
+		dev_err(udphy->dev, "failed to exit udphy\n");
+		return ret;
+	}
+
+	udphy->cur_mode = UDPHY_MODE_NONE;
+
+	/*
+	 * The block has been fully powered down, so the next
+	 * sky1_udphy_init() programs the mode table for the requested mode and
+	 * plug orientation from scratch. Any reprogramming that was deferred
+	 * until the lanes were free is applied there as well; do not carry the
+	 * request over into the next session.
+	 */
+	udphy->needs_reinit = false;
+
+	return 0;
+}
+
+static int udphy_dp_phy_power_on(struct phy *phy)
+{
+	struct cix_udphy *udphy = phy_get_drvdata(phy);
+	int ret;
+
+	guard(mutex)(&udphy->mutex);
+
+	/*
+	 * The mux notification that selects the DisplayPort mode may not
+	 * have arrived yet, in which case the lanes cannot be configured for
+	 * DisplayPort now. Remember the request and complete the power-on
+	 * from the mux notification: the PHY core has already taken the
+	 * power reference, so it will not call this again.
+	 */
+	if (!(udphy->next_mode & UDPHY_MODE_DP)) {
+		udphy->dp_powered = true;
+		return 0;
+	}
+
+	ret = udphy_dp_phy_power_on_locked(udphy);
+	if (ret)
+		return ret;
+
+	/*
+	 * The PHY core only accounts the power reference when this callback
+	 * succeeds, so only remember it here. On failure the consumer is told
+	 * that the PHY is not powered and may retry, and the mux path must
+	 * not power the block up behind its back.
+	 */
+	udphy->dp_powered = true;
+
+	return 0;
+}
+
+static int udphy_dp_phy_power_off(struct phy *phy)
+{
+	struct cix_udphy *udphy = phy_get_drvdata(phy);
+
+	guard(mutex)(&udphy->mutex);
+
+	udphy->dp_powered = false;
+
+	if (!(udphy->cur_mode & UDPHY_MODE_DP))
+		return 0;
+
+	udphy->cur_mode &= ~UDPHY_MODE_DP;
+	phy_set_bus_width(phy, 0);
+
+	if (udphy->cur_mode != UDPHY_MODE_NONE)
+		return udphy_sync_mode(udphy);
+
+	/*
+	 * The DP PHY was the last user, but the USB3 controller may still hold
+	 * the PHY initialized. The PHY is still powered here, so account the
+	 * USB mode again and only apply a deferred reprogramming instead of
+	 * running the power-on sequence a second time.
+	 */
+	if (udphy->u3_initialized && (udphy->next_mode & UDPHY_MODE_USB)) {
+		udphy->cur_mode |= UDPHY_MODE_USB;
+		return udphy_sync_mode(udphy);
+	}
+
+	return cix_usbdp_phy_power_off(udphy);
+}
+
+/*
+ * Return the PMA lane the given DP lane is routed to. The two inner lanes
+ * of the Type-C connector are always used first, the outer lanes are only
+ * used by 4-lane DisplayPort operation.
+ */
+static u32 udphy_dp_lane_to_pma(struct cix_udphy *udphy, u32 lane)
+{
+	if (udphy->active_flip)
+		return lane ^ 1;
+
+	return (lane + 2) & 3;
+}
+
+static int udphy_dp_phy_verify_link_rate(struct phy_configure_opts_dp *dp)
+{
+	switch (dp->link_rate) {
+	case 1620:
+	case 2700:
+	case 5400:
+	case 8100:
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int udphy_dp_phy_verify_lanes(struct cix_udphy *udphy,
+				     struct phy_configure_opts_dp *dp)
+{
+	if (dp->lanes > udphy_dplane_get(udphy))
+		return -EINVAL;
+
+	switch (dp->lanes) {
+	case 1:
+	case 2:
+	case 4:
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+/*
+ * Lane count that applies once the deferred reprogramming has switched the
+ * register table to the requested mode. A lane count configured by the
+ * caller only applies to the mode it was configured in, so fall back to the
+ * lanes the new mode assigns to DisplayPort when the mode has changed since.
+ */
+static u8 udphy_dp_lanes_after_reinit(struct cix_udphy *udphy)
+{
+	if (!udphy->lanes_configured)
+		return udphy_dplane_get(udphy);
+
+	return min_t(u8, udphy->dp_lanes, udphy_dplane_get(udphy));
+}
+
+/*
+ * If changing voltages is required, check swing and pre-emphasis
+ * levels, per-lane.
+ */
+static int udphy_dp_phy_verify_voltages(struct cix_udphy *udphy,
+					struct phy_configure_opts_dp *dp)
+{
+	int lanes;
+	int i;
+
+	/*
+	 * When the deferred reprogramming runs in this call, the lane count
+	 * may change before the voltages are applied, so validate the lane
+	 * count that will actually be used.
+	 */
+	if (dp->set_lanes)
+		lanes = dp->lanes;
+	else if (dp->set_rate && udphy->needs_reinit)
+		lanes = udphy_dp_lanes_after_reinit(udphy);
+	else
+		lanes = udphy->dp_lanes;
+
+	/*
+	 * The deferred reprogramming runs from the rate-setting call, so as
+	 * long as it is still pending after this call, the register table
+	 * belongs to the previous mode and only the lanes that the table
+	 * assigns to DisplayPort may be programmed.
+	 */
+	if (udphy->needs_reinit && !dp->set_rate)
+		lanes = min(lanes, udphy->cur_dplane);
+
+	for (i = 0; i < lanes; i++) {
+		if (dp->voltage[i] > 3 || dp->pre[i] > 3)
+			return -EINVAL;
+
+		/*
+		 * Sum of voltage swing and pre-emphasis levels cannot
+		 * exceed 3.
+		 */
+		if (dp->voltage[i] + dp->pre[i] > 3)
+			return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int sky1_udphy_wait_common_ready(struct cix_udphy *udphy)
+{
+	u32 val;
+
+	return readl_poll_timeout(udphy->base + PHY_PMA_CMN_CTRL1 * 4, val,
+				  val & PHY_PMA_CMN_CTRL1_CMN_READY_BIT,
+				  UDPHY_POLL_SLEEP_US, UDPHY_POLL_TIMEOUT_US);
+}
+
+static int sky1_udphy_wait_pll1(struct cix_udphy *udphy, u32 mask)
+{
+	u32 val;
+
+	return readl_poll_timeout(udphy->base + PHY_PMA_CMN_CTRL2 * 4, val,
+				  val & mask, UDPHY_POLL_SLEEP_US,
+				  UDPHY_POLL_TIMEOUT_US);
+}
+
+static int udphy_dp_phy_set_rate(struct cix_udphy *udphy,
+				 struct phy_configure_opts_dp *dp)
+{
+	const struct phy_link_cfg *conf;
+	u32 i;
+	int ret;
+
+	switch (dp->link_rate) {
+	case 1620:
+		conf = &link_cfg[0];
+		break;
+	case 2700:
+		conf = &link_cfg[1];
+		break;
+	case 5400:
+		conf = &link_cfg[2];
+		break;
+	case 8100:
+		conf = &link_cfg[3];
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	dev_dbg(udphy->dev, "lane %u, rate %u\n", udphy->dp_lanes,
+		dp->link_rate);
+
+	/*
+	 * Disable PLL1 and wait until the request has been processed: the VCO
+	 * calibration and lock timers of the mode tables take more than the
+	 * short delay a reprogramming of a running PLL would leave.
+	 */
+	udphy_update_bits(udphy, PHY_PMA_PLL_CTRL, BIT(1), 0x0);
+	ret = sky1_udphy_wait_pll1(udphy, PHY_PMA_CMN_CTRL2_PLL1_DISABLED_BIT);
+	if (ret) {
+		dev_err(udphy->dev, "failed to disable PLL1\n");
+		return ret;
+	}
+
+	udphy_write_table(udphy, conf->seq, conf->num_seq);
+
+	/*
+	 * Program the divider of every lane assigned to DisplayPort, not just
+	 * the lanes of the previous configuration: the caller may raise the
+	 * lane count in a separate phy_configure() call, without repeating the
+	 * rate update.
+	 */
+	for (i = 0; i < udphy_dplane_get(udphy); i++) {
+		u32 lane = udphy_dp_lane_to_pma(udphy, i);
+		u32 reg = XCVR_DIAG_HSCLK_DIV_LANE0 + lane * PHY_LANE_STRIDE;
+
+		writel(conf->hsclk_div, udphy->base + reg * 4);
+	}
+
+	writel(conf->pll_intdiv, udphy->base + CMN_PLL1_INTDIV_M0 * 4);
+	writel(conf->pll_fracdivl, udphy->base + CMN_PLL1_FRACDIVL_M0 * 4);
+	writel(conf->pll_high_thr, udphy->base + CMN_PLL1_HIGH_THR_M0 * 4);
+	writel(conf->clk_sel, udphy->base + CMN_PDIAG_PLL1_CLK_SEL_M0 * 4);
+
+	/*
+	 * The mode tables enable spread-spectrum modulation unconditionally;
+	 * only use it when the sink supports downspread.
+	 */
+	writel(dp->ssc ? 0x0001 : 0x0000,
+	       udphy->base + CMN_PLL1_SS_CTRL1_M0 * 4);
+
+	udphy_update_bits(udphy, PHY_PMA_PLL_CTRL, BIT(1), BIT(1));
+	ret = sky1_udphy_wait_pll1(udphy, PHY_PMA_CMN_CTRL2_PLL1_READY_BIT);
+	if (ret) {
+		dev_err(udphy->dev, "PLL1 failed to become ready\n");
+		return ret;
+	}
+
+	return 0;
+}
+
+static void udphy_dp_phy_set_lane(struct cix_udphy *udphy, u32 lane,
+				  const struct phy_voltage_conf *cfg)
+{
+	u32 base = lane * PHY_LANE_STRIDE;
+
+	udphy_update_bits(udphy, TX_DIAG_ACYA_LANE0 + base, BIT(0), 0x1);
+	writel(cfg->tx_txcc_ctrl,
+	       udphy->base + (TX_TXCC_CTRL_LANE0 + base) * 4);
+	writel(cfg->drv_diag_tx_drv,
+	       udphy->base + (DRV_DIAG_TX_DRV_LANE0 + base) * 4);
+	writel(cfg->tx_txcc_mgnfc_mult_000,
+	       udphy->base + (TX_TXCC_MGNFS_MULT_000_LANE0 + base) * 4);
+	writel(cfg->tx_txcc_cpost_mult_00,
+	       udphy->base + (TX_TXCC_CPOST_MULT_00_LANE0 + base) * 4);
+	udphy_update_bits(udphy, TX_DIAG_ACYA_LANE0 + base, BIT(0), 0x0);
+}
+
+static int udphy_dp_phy_set_voltages(struct cix_udphy *udphy,
+				     struct phy_configure_opts_dp *dp)
+{
+	u32 i;
+	u8 lanes = udphy->dp_lanes;
+
+	/*
+	 * The lane count may already be the one of the new mode, while the
+	 * register table still belongs to the previous mode until the
+	 * deferred reprogramming runs. Do not program DisplayPort levels
+	 * onto lanes that still carry USB3 signals in that case.
+	 */
+	if (udphy->needs_reinit)
+		lanes = min_t(u8, lanes, udphy->cur_dplane);
+
+	for (i = 0; i < lanes; i++) {
+		const struct phy_voltage_conf *cfg =
+			&volt_cfg[dp->voltage[i] * 4 + dp->pre[i]];
+
+		dev_dbg(udphy->dev, "lane %u, vs %u, pe %u\n", i,
+			dp->voltage[i], dp->pre[i]);
+
+		udphy_dp_phy_set_lane(udphy, udphy_dp_lane_to_pma(udphy, i),
+				      cfg);
+	}
+
+	return 0;
+}
+
+static int udphy_dp_phy_configure(struct phy *phy,
+				  union phy_configure_opts *opts)
+{
+	struct cix_udphy *udphy = phy_get_drvdata(phy);
+	struct phy_configure_opts_dp *dp = &opts->dp;
+	int ret;
+
+	guard(mutex)(&udphy->mutex);
+
+	/*
+	 * The PHY registers are only clocked while the PHY is up, so there is
+	 * nothing that can be programmed before the link has been powered on.
+	 */
+	if (!(udphy->cur_mode & UDPHY_MODE_DP)) {
+		dev_dbg(udphy->dev, "PHY is down, ignoring configuration\n");
+		return 0;
+	}
+
+	/*
+	 * The connector may have left the DisplayPort alt mode while the DP
+	 * controller still holds the PHY powered.  The lanes no longer belong
+	 * to DisplayPort in that case, so ignore the stale configuration
+	 * request and let udphy_dp_phy_power_off() apply the deferred reinit.
+	 */
+	if (!(udphy->next_mode & UDPHY_MODE_DP)) {
+		dev_dbg(udphy->dev, "connector left DP mode, ignoring configuration\n");
+		return 0;
+	}
+
+	if (dp->set_rate) {
+		ret = udphy_dp_phy_verify_link_rate(dp);
+		if (ret)
+			return ret;
+	}
+
+	if (dp->set_lanes) {
+		ret = udphy_dp_phy_verify_lanes(udphy, dp);
+		if (ret)
+			return ret;
+	}
+
+	if (dp->set_voltages) {
+		ret = udphy_dp_phy_verify_voltages(udphy, dp);
+		if (ret)
+			return ret;
+	}
+
+	/*
+	 * The mode or the plug orientation may have changed while the DP PHY
+	 * was already powered with the previous configuration, in which case
+	 * the reprogramming was deferred until the lanes are free. Reprogram
+	 * the PHY from the rate-setting call, which starts every link
+	 * training run, and not from the voltage updates that follow it:
+	 * resetting the block there would wipe the training progress.
+	 * Otherwise the link would be trained against the previous lane
+	 * mapping.
+	 */
+	if (dp->set_rate && udphy->needs_reinit) {
+		ret = udphy->cfg->udphy_reinit(udphy);
+		if (ret) {
+			dev_err(udphy->dev, "failed to reconfigure udphy\n");
+			return ret;
+		}
+
+		udphy->needs_reinit = false;
+
+		/*
+		 * The lane count configured in the previous mode only applies
+		 * to that mode, so let the new mode's lane count apply unless
+		 * the caller configured one for this mode already. Keep the
+		 * bus width in sync as udphy_dp_phy_power_on() does.
+		 */
+		udphy->dp_lanes = udphy_dp_lanes_after_reinit(udphy);
+
+		phy_set_bus_width(phy, udphy_dplane_get(udphy));
+
+		if (udphy->next_mode == UDPHY_MODE_DP)
+			udphy->cur_mode &= ~UDPHY_MODE_USB;
+		else if (udphy->u3_initialized)
+			udphy->cur_mode |= UDPHY_MODE_USB;
+	}
+
+	/* All of the options are valid, so they can be applied now. */
+	if (dp->set_lanes) {
+		udphy->dp_lanes = dp->lanes;
+		udphy->lanes_configured = true;
+	}
+
+	if (dp->set_rate) {
+		ret = udphy_dp_phy_set_rate(udphy, dp);
+		if (ret) {
+			dev_err(udphy->dev, "failed to set DP link rate\n");
+			return ret;
+		}
+	}
+
+	if (dp->set_voltages) {
+		ret = udphy_dp_phy_set_voltages(udphy, dp);
+		if (ret) {
+			dev_err(udphy->dev, "failed to set DP voltages\n");
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static const struct phy_ops cix_dp_phy_ops = {
+	.power_on	= udphy_dp_phy_power_on,
+	.power_off	= udphy_dp_phy_power_off,
+	.configure	= udphy_dp_phy_configure,
+	.owner		= THIS_MODULE,
+};
+
+static int cix_u3phy_init(struct phy *phy)
+{
+	struct cix_udphy *udphy = phy_get_drvdata(phy);
+	bool was_initialized;
+	int ret;
+
+	guard(mutex)(&udphy->mutex);
+
+	/*
+	 * Remember that the USB3 controller holds the PHY initialized even
+	 * while the current mode does not allow USB3, so that the PHY can be
+	 * powered back up when the connector returns to USB.
+	 */
+	was_initialized = udphy->u3_initialized;
+	udphy->u3_initialized = true;
+
+	if (!(udphy->next_mode & UDPHY_MODE_USB))
+		return 0;
+
+	ret = cix_usbdp_phy_power_on(udphy);
+	if (ret) {
+		/*
+		 * set_mode() retries the pending reprogramming of an
+		 * already initialized controller and cdns3 ignores its error
+		 * and keeps using the PHY without calling phy_exit(), so only
+		 * clear the flag when this call is the one that set it.
+		 */
+		udphy->u3_initialized = was_initialized;
+		return ret;
+	}
+
+	udphy->cur_mode |= UDPHY_MODE_USB;
+
+	return 0;
+}
+
+static int cix_u3phy_exit(struct phy *phy)
+{
+	struct cix_udphy *udphy = phy_get_drvdata(phy);
+
+	guard(mutex)(&udphy->mutex);
+
+	udphy->u3_initialized = false;
+
+	if (!(udphy->cur_mode & UDPHY_MODE_USB))
+		return 0;
+
+	udphy->cur_mode &= ~UDPHY_MODE_USB;
+
+	if (udphy->cur_mode == UDPHY_MODE_NONE)
+		return cix_usbdp_phy_power_off(udphy);
+
+	return 0;
+}
+
+static int cix_u3phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
+{
+	/*
+	 * The USB3 controller calls set_mode() when the data role changes.
+	 * The PHY does not distinguish host from device mode, so a valid mode
+	 * only has to keep the block powered, while PHY_MODE_INVALID powers it
+	 * down when the role goes away.
+	 */
+	if (mode == PHY_MODE_INVALID)
+		return cix_u3phy_exit(phy);
+
+	return cix_u3phy_init(phy);
+}
+
+static const struct phy_ops cix_u3phy_ops = {
+	.init		= cix_u3phy_init,
+	.set_mode	= cix_u3phy_set_mode,
+	.exit		= cix_u3phy_exit,
+	.owner		= THIS_MODULE,
+};
+
+/*
+ * PHY lane to PMA lane mapping for a normal plug orientation
+ *
+ * PMA LANE     C       D                 E
+ * 0          DP TX2   USB TX0          DP TX2
+ * 1          DP TX3   USB RX0          DP TX3
+ * 2          DP TX0   USB RX1/DP TX0   DP TX0
+ * 3          DP TX1   USB TX1/DP TX1   DP TX1
+ *
+ * PHY lane to PMA lane mapping for a flipped plug orientation
+ *
+ * PMA LANE     C       D                 E
+ * 0          DP TX1   USB TX1/DP TX1   DP TX1
+ * 1          DP TX0   USB RX1/DP TX0   DP TX0
+ * 2          DP TX3   USB RX0          DP TX3
+ * 3          DP TX2   USB TX0          DP TX2
+ */
+static void udphy_set_default_mode(struct cix_udphy *udphy)
+{
+	udphy->cur_mode = UDPHY_MODE_NONE;
+
+	/* Until the connector driver reports the alt mode, expose both. */
+	udphy->next_mode = UDPHY_MODE_DP_USB;
+}
+
+static struct phy *cix_udphy_phy_xlate(struct device *dev,
+				       const struct of_phandle_args *args)
+{
+	struct cix_udphy *udphy = dev_get_drvdata(dev);
+
+	if (args->args_count != 1)
+		return ERR_PTR(-EINVAL);
+
+	switch (args->args[0]) {
+	case PHY_TYPE_USB3:
+		return udphy->u3_phy;
+	case PHY_TYPE_DP:
+		return udphy->dp_phy;
+	}
+
+	return ERR_PTR(-EINVAL);
+}
+
+/*
+ * Power the block down when the driver goes away. This runs as a devres
+ * action registered before the Type-C switch, the mux and the PHY provider,
+ * so the reverse teardown order unregisters them first and the PHY is the
+ * last thing to be touched: a Type-C notification racing with the unbind can
+ * no longer re-enable the APB clock or release the resets afterwards.
+ */
+static void cix_udphy_exit_action(void *data)
+{
+	struct cix_udphy *udphy = data;
+
+	guard(mutex)(&udphy->mutex);
+
+	if (udphy->cur_mode != UDPHY_MODE_NONE)
+		udphy->cfg->udphy_exit(udphy);
+}
+
+static int cix_udphy_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *np = dev->of_node;
+	struct phy_provider *phy_provider;
+	struct cix_udphy *udphy;
+	u32 id;
+	int ret;
+
+	udphy = devm_kzalloc(dev, sizeof(*udphy), GFP_KERNEL);
+	if (!udphy)
+		return -ENOMEM;
+
+	dev_set_drvdata(dev, udphy);
+	udphy->dev = dev;
+	udphy_set_default_mode(udphy);
+
+	udphy->s5_syscon =
+		syscon_regmap_lookup_by_phandle_args(np, "cix,s5-syscon", 1,
+						     &id);
+	if (IS_ERR(udphy->s5_syscon))
+		return dev_err_probe(dev, PTR_ERR(udphy->s5_syscon),
+				     "failed to get S5 syscon\n");
+
+	if (id >= ARRAY_SIZE(sky1_udphy_con_dir))
+		return dev_err_probe(dev, -EINVAL,
+				     "invalid S5 syscon id\n");
+
+	udphy->id = id;
+
+	udphy->cfg = device_get_match_data(dev);
+	if (!udphy->cfg)
+		return dev_err_probe(dev, -EINVAL,
+				     "failed to get match data\n");
+
+	udphy->reset = devm_reset_control_get_exclusive(dev, "core");
+	if (IS_ERR(udphy->reset))
+		return dev_err_probe(dev, PTR_ERR(udphy->reset),
+				     "failed to get reset\n");
+
+	udphy->preset = devm_reset_control_get_exclusive(dev, "apb");
+	if (IS_ERR(udphy->preset))
+		return dev_err_probe(dev, PTR_ERR(udphy->preset),
+				     "failed to get preset\n");
+
+	udphy->apb_clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(udphy->apb_clk))
+		return dev_err_probe(dev, PTR_ERR(udphy->apb_clk),
+				     "failed to get APB clock\n");
+
+	udphy->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(udphy->base))
+		return dev_err_probe(dev, PTR_ERR(udphy->base),
+				     "failed to remap registers\n");
+
+	ret = devm_mutex_init(dev, &udphy->mutex);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialize mutex\n");
+
+	udphy->u3_phy = devm_phy_create(dev, NULL, &cix_u3phy_ops);
+	if (IS_ERR(udphy->u3_phy))
+		return dev_err_probe(dev, PTR_ERR(udphy->u3_phy),
+				     "failed to create USB3 PHY\n");
+
+	phy_set_drvdata(udphy->u3_phy, udphy);
+
+	udphy->dp_phy = devm_phy_create(dev, NULL, &cix_dp_phy_ops);
+	if (IS_ERR(udphy->dp_phy))
+		return dev_err_probe(dev, PTR_ERR(udphy->dp_phy),
+				     "failed to create DP PHY\n");
+
+	phy_set_drvdata(udphy->dp_phy, udphy);
+	udphy->dp_phy->attrs.max_link_rate = 8100;
+
+	/*
+	 * Register the power-down action before the Type-C switch, the mux and
+	 * the PHY provider, so that the reverse devres teardown unregisters
+	 * them before it powers the block down.
+	 */
+	ret = devm_add_action_or_reset(dev, cix_udphy_exit_action, udphy);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to add power-down action\n");
+
+	/*
+	 * Register with the Type-C class before publishing the PHY provider.
+	 * The switch and mux callbacks only need the PHYs created above, and
+	 * a consumer can obtain a PHY as soon as the provider is published, so
+	 * nothing that can fail may follow the publication.
+	 */
+	if (device_property_present(dev, "orientation-switch")) {
+		ret = udphy_setup_orien_switch(udphy);
+		if (ret)
+			return ret;
+
+		ret = devm_add_action_or_reset(dev,
+					       udphy_orien_switch_unregister,
+					       udphy);
+		if (ret)
+			return ret;
+	}
+
+	if (device_property_present(dev, "mode-switch")) {
+		ret = udphy_setup_typec_mux(udphy);
+		if (ret)
+			return ret;
+
+		ret = devm_add_action_or_reset(dev, udphy_typec_mux_unregister,
+					       udphy);
+		if (ret)
+			return ret;
+	}
+
+	phy_provider = devm_of_phy_provider_register(dev, cix_udphy_phy_xlate);
+	if (IS_ERR(phy_provider))
+		return dev_err_probe(dev, PTR_ERR(phy_provider),
+				     "failed to register PHY provider\n");
+
+	return 0;
+}
+
+static const struct of_device_id cix_udphy_dt_match[] = {
+	{
+		.compatible = "cix,sky1-usbdp-phy",
+		.data = &sky1_udphy_cfg
+	},
+	{ /* sentinel */ }
+};
+
+MODULE_DEVICE_TABLE(of, cix_udphy_dt_match);
+
+static struct platform_driver cix_udphy_driver = {
+	.probe		= cix_udphy_probe,
+	.driver		= {
+		.name	= "cix-usbdp-phy",
+		.of_match_table = cix_udphy_dt_match,
+	},
+};
+
+module_platform_driver(cix_udphy_driver);
+
+MODULE_AUTHOR("Chao Zeng <chao.zeng@cixtech.com>");
+MODULE_DESCRIPTION("CIX Sky1 USB/DP combo PHY driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/phy/cix/phy-cix-usbdp.h b/drivers/phy/cix/phy-cix-usbdp.h
new file mode 100644
index 000000000000..84aced77ed47
--- /dev/null
+++ b/drivers/phy/cix/phy-cix-usbdp.h
@@ -0,0 +1,266 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 CIX Technology Group Co., Ltd.
+ *
+ * CIX Sky1 USB/DP combo PHY register definitions
+ */
+
+#ifndef _PHY_CIX_USBDP_H_
+#define _PHY_CIX_USBDP_H_
+
+#include <linux/bits.h>
+
+#define CMN_SSM_BIAS_TMR             0x0022
+#define CMN_PLLSM0_PLLPRE_TMR        0x002a
+#define CMN_PLLSM0_PLLLOCK_TMR       0x002c
+#define CMN_PLLSM1_PLLPRE_TMR        0x0032
+#define CMN_PLLSM1_PLLLOCK_TMR       0x0034
+#define CMN_BGCAL_INIT_TMR           0x0064
+#define CMN_BGCAL_ITER_TMR           0x0065
+#define CMN_IBCAL_INIT_TMR           0x0074
+#define CMN_PLL0_SS_CTRL1_M0         0x0098
+#define CMN_PLL0_SS_CTRL2_M0         0x0099
+#define CMN_PLL0_SS_CTRL3_M0         0x009a
+#define CMN_PLL0_SS_CTRL4_M0         0x009b
+#define CMN_PLL1_SS_CTRL1_M0         0x00d8
+#define CMN_PLL1_SS_CTRL2_M0         0x00d9
+#define CMN_PLL1_SS_CTRL3_M0         0x00da
+#define CMN_PLL1_SS_CTRL4_M0         0x00db
+#define CMN_TXPUCAL_INIT_TMR         0x0104
+#define CMN_TXPDCAL_INIT_TMR         0x010c
+#define CMN_RXCAL_INIT_TMR           0x0114
+#define CMN_SD_CAL_PLLCNT_START      0x0128
+#define CMN_PDIAG_PLL1_ITRIM_M0      0x01c3
+#define CMN_DIAG_GPANA_0             0x01f0
+
+#define RX_SDCAL0_INIT_TMR_LANE0     0x8044
+#define RX_SDCAL0_INIT_TMR_LANE1     0x8244
+#define RX_SDCAL0_INIT_TMR_LANE2     0x8444
+#define RX_SDCAL0_INIT_TMR_LANE3     0x8644
+
+#define RX_SDCAL0_ITER_TMR_LANE0     0x8045
+#define RX_SDCAL0_ITER_TMR_LANE1     0x8245
+#define RX_SDCAL0_ITER_TMR_LANE2     0x8445
+#define RX_SDCAL0_ITER_TMR_LANE3     0x8645
+
+#define RX_SDCAL1_INIT_TMR_LANE0     0x804c
+#define RX_SDCAL1_INIT_TMR_LANE1     0x824c
+#define RX_SDCAL1_INIT_TMR_LANE2     0x844c
+#define RX_SDCAL1_INIT_TMR_LANE3     0x864c
+
+#define RX_SDCAL1_ITER_TMR_LANE0     0x804d
+#define RX_SDCAL1_ITER_TMR_LANE1     0x824d
+#define RX_SDCAL1_ITER_TMR_LANE2     0x844d
+#define RX_SDCAL1_ITER_TMR_LANE3     0x864d
+
+#define TX_RCVDET_ST_TMR_LANE0       0x4123
+#define TX_RCVDET_ST_TMR_LANE1       0x4323
+#define TX_RCVDET_ST_TMR_LANE2       0x4523
+#define TX_RCVDET_ST_TMR_LANE3       0x4723
+
+#define CMN_PDIAG_PLL0_CLK_SEL_M0    0x01a1
+#define CMN_PDIAG_PLL1_CLK_SEL_M0    0x01c1
+
+#define XCVR_DIAG_HSCLK_SEL_LANE0    0x40e6
+#define XCVR_DIAG_HSCLK_SEL_LANE1    0x42e6
+#define XCVR_DIAG_HSCLK_SEL_LANE2    0x44e6
+#define XCVR_DIAG_HSCLK_SEL_LANE3    0x46e6
+
+#define XCVR_DIAG_HSCLK_DIV_LANE0    0x40e7
+#define XCVR_DIAG_HSCLK_DIV_LANE1    0x42e7
+#define XCVR_DIAG_HSCLK_DIV_LANE2    0x44e7
+#define XCVR_DIAG_HSCLK_DIV_LANE3    0x46e7
+
+#define XCVR_DIAG_PLLDRC_CTRL_LANE0  0x40e5
+#define XCVR_DIAG_PLLDRC_CTRL_LANE1  0x42e5
+#define XCVR_DIAG_PLLDRC_CTRL_LANE2  0x44e5
+#define XCVR_DIAG_PLLDRC_CTRL_LANE3  0x46e5
+
+#define XCVR_DIAG_BIDI_CTRL_LANE0    0x40ea
+#define XCVR_DIAG_BIDI_CTRL_LANE1    0x42ea
+#define XCVR_DIAG_BIDI_CTRL_LANE2    0x44ea
+#define XCVR_DIAG_BIDI_CTRL_LANE3    0x46ea
+
+#define CMN_PLL0_DSM_DIAG_M0         0x0094
+#define CMN_PLL1_DSM_DIAG_M0         0x00d4
+#define CMN_PDIAG_PLL0_CP_PADJ_M0    0x01a4
+#define CMN_PDIAG_PLL1_CP_PADJ_M0    0x01c4
+
+#define CMN_PDIAG_PLL0_CP_IADJ_M0    0x01a5
+#define CMN_PDIAG_PLL1_CP_IADJ_M0    0x01c5
+#define CMN_PDIAG_PLL0_FILT_PADJ_M0  0x01a6
+#define CMN_PDIAG_PLL1_FILT_PADJ_M0  0x01c6
+
+#define CMN_PLL0_INTDIV_M0           0x0090
+#define CMN_PLL1_INTDIV_M0           0x00d0
+#define CMN_PLL0_FRACDIVL_M0         0x0091
+#define CMN_PLL1_FRACDIVL_M0         0x00d1
+
+#define CMN_PLL0_FRACDIVH_M0         0x0092
+#define CMN_PLL1_FRACDIVH_M0         0x00d2
+#define CMN_PLL0_HIGH_THR_M0         0x0093
+#define CMN_PLL1_HIGH_THR_M0         0x00d3
+
+#define CMN_PDIAG_PLL0_CTRL_M0       0x01a0
+#define CMN_PDIAG_PLL1_CTRL_M0       0x01c0
+
+#define CMN_PLL0_VCOCAL_TCTRL        0x0082
+#define CMN_PLL1_VCOCAL_TCTRL        0x00c2
+
+#define CMN_PLL0_VCOCAL_INIT_TMR     0x0084
+#define CMN_PLL1_VCOCAL_INIT_TMR     0x00c4
+
+#define CMN_PLL0_VCOCAL_ITER_TMR     0x0085
+#define CMN_PLL1_VCOCAL_ITER_TMR     0x00c5
+
+#define CMN_PLL0_VCOCAL_REFTIM_START 0x0086
+#define CMN_PLL1_VCOCAL_REFTIM_START 0x00c6
+
+#define CMN_PLL0_VCOCAL_PLLCNT_START 0x0088
+#define CMN_PLL1_VCOCAL_PLLCNT_START 0x00c8
+
+#define CMN_PLL0_LOCK_REFCNT_START   0x009c
+#define CMN_PLL1_LOCK_REFCNT_START   0x00dc
+
+#define CMN_PLL0_LOCK_PLLCNT_START   0x009e
+#define CMN_PLL1_LOCK_PLLCNT_START   0x00de
+
+#define CMN_PLL0_LOCK_PLLCNT_THR     0x009f
+#define CMN_PLL1_LOCK_PLLCNT_THR     0x00df
+
+#define PHY_PMA_LANE_MAP             0xc010
+#define PHY_LANE_OFF_CTRL            0xc011
+
+#define PHY_PIPE_USB3_GEN2_PRE_CFG0  0xc018
+#define PHY_PIPE_USB3_GEN2_POST_CFG0 0xc01a
+#define PHY_PIPE_USB3_GEN2_POST_CFG1 0xc01b
+
+#define CMN_CDIAG_CDB_PWRI_OVRD      0x0041
+#define CMN_CDIAG_XCVRC_PWRI_OVRD    0x0047
+
+#define TX_PSC_A0_LANE0              0x4100
+#define TX_PSC_A0_LANE1              0x4300
+#define TX_PSC_A0_LANE2              0x4500
+#define TX_PSC_A0_LANE3              0x4700
+
+#define TX_PSC_A1_LANE0              0x4101
+#define TX_PSC_A1_LANE3              0x4701
+
+#define TX_PSC_A2_LANE0              0x4102
+#define TX_PSC_A2_LANE1              0x4302
+#define TX_PSC_A2_LANE2              0x4502
+#define TX_PSC_A2_LANE3              0x4702
+
+#define TX_PSC_A3_LANE0              0x4103
+#define TX_PSC_A3_LANE1              0x4303
+#define TX_PSC_A3_LANE2              0x4503
+#define TX_PSC_A3_LANE3              0x4703
+
+#define RX_PSC_A0_LANE0              0x8000
+#define RX_PSC_A0_LANE1              0x8200
+#define RX_PSC_A0_LANE2              0x8400
+#define RX_PSC_A0_LANE3              0x8600
+
+#define RX_PSC_A1_LANE1              0x8201
+#define RX_PSC_A1_LANE2              0x8401
+
+#define RX_PSC_A2_LANE0              0x8002
+#define RX_PSC_A2_LANE1              0x8202
+#define RX_PSC_A2_LANE2              0x8402
+#define RX_PSC_A2_LANE3              0x8602
+
+#define RX_PSC_A3_LANE0              0x8003
+#define RX_PSC_A3_LANE1              0x8203
+#define RX_PSC_A3_LANE2              0x8403
+#define RX_PSC_A3_LANE3              0x8603
+
+#define RX_PSC_CAL_LANE0             0x8006
+#define RX_PSC_CAL_LANE1             0x8206
+#define RX_PSC_CAL_LANE2             0x8406
+#define RX_PSC_CAL_LANE3             0x8606
+
+#define TX_TXCC_CTRL_LANE0           0x4040
+#define TX_TXCC_CTRL_LANE3           0x4640
+
+#define TX_TXCC_CPOST_MULT_00_LANE0  0x404c
+
+#define TX_TXCC_CPOST_MULT_01_LANE0  0x404d
+#define TX_TXCC_CPOST_MULT_01_LANE3  0x464d
+
+#define TX_TXCC_MGNFS_MULT_000_LANE0 0x4050
+#define TX_TXCC_MGNFS_MULT_000_LANE3 0x4650
+
+#define TX_DIAG_ACYA_LANE0           0x41e7
+
+#define DRV_DIAG_TX_DRV_LANE0        0x40c6
+
+#define RX_SIGDET_HL_FILT_TMR_LANE1  0x8290
+#define RX_SIGDET_HL_FILT_TMR_LANE2  0x8490
+
+#define RX_REE_GCSM1_CTRL_LANE0      0x8108
+#define RX_REE_GCSM1_CTRL_LANE1      0x8308
+#define RX_REE_GCSM1_CTRL_LANE2      0x8508
+#define RX_REE_GCSM1_CTRL_LANE3      0x8708
+
+#define RX_REE_GCSM2_CTRL_LANE0      0x8110
+#define RX_REE_GCSM2_CTRL_LANE1      0x8310
+#define RX_REE_GCSM2_CTRL_LANE2      0x8510
+#define RX_REE_GCSM2_CTRL_LANE3      0x8710
+
+#define RX_REE_PERGCSM_CTRL_LANE0    0x8118
+#define RX_REE_PERGCSM_CTRL_LANE1    0x8318
+#define RX_REE_PERGCSM_CTRL_LANE2    0x8518
+#define RX_REE_PERGCSM_CTRL_LANE3    0x8718
+
+#define RX_REE_ATTEN_THR_LANE1       0x8349
+#define RX_REE_ATTEN_THR_LANE2       0x8549
+
+#define RX_REE_SMGM_CTRL1_LANE1      0x8377
+#define RX_REE_SMGM_CTRL1_LANE2      0x8577
+
+#define RX_REE_SMGM_CTRL2_LANE1      0x8378
+#define RX_REE_SMGM_CTRL2_LANE2      0x8578
+
+#define XCVR_DIAG_PSC_OVRD_LANE1     0x42eb
+#define XCVR_DIAG_PSC_OVRD_LANE2     0x44eb
+
+#define RX_DIAG_SIGDET_TUNE_LANE1    0x83e8
+#define RX_DIAG_SIGDET_TUNE_LANE2    0x85e8
+
+#define RX_DIAG_NQST_CTRL_LANE1      0x83e5
+#define RX_DIAG_NQST_CTRL_LANE2      0x85e5
+
+#define RX_DIAG_DFE_AMP_TUNE_2_LANE1 0x83e2
+#define RX_DIAG_DFE_AMP_TUNE_2_LANE2 0x85e2
+
+#define RX_DIAG_DFE_AMP_TUNE_3_LANE1 0x83e3
+#define RX_DIAG_DFE_AMP_TUNE_3_LANE2 0x85e3
+
+#define RX_DIAG_PI_CAP_LANE1         0x83f5
+#define RX_DIAG_PI_CAP_LANE2         0x85f5
+
+#define RX_DIAG_PI_RATE_LANE1        0x83f4
+#define RX_DIAG_PI_RATE_LANE2        0x85f4
+
+#define RX_DIAG_ACYA_LANE0           0x81ff
+#define RX_DIAG_ACYA_LANE3           0x87ff
+
+#define RX_CDRLF_CNFG_LANE1          0x8280
+#define RX_CDRLF_CNFG_LANE2          0x8480
+
+#define RX_CDRLF_CNFG3_LANE1         0x8282
+#define RX_CDRLF_CNFG3_LANE2         0x8482
+
+#define PHY_PMA_CMN_CTRL1            0xe000
+#define PHY_PMA_CMN_CTRL1_CMN_READY_BIT BIT(0)
+
+#define PHY_PMA_CMN_CTRL2            0xe001
+#define PHY_PMA_CMN_CTRL2_PLL1_READY_BIT BIT(1)
+#define PHY_PMA_CMN_CTRL2_PLL1_DISABLED_BIT BIT(3)
+
+#define PHY_PMA_PLL_CTRL             0xe003
+
+#define PHY_PMA_ISO_PLL_CTRL0        0xe005
+#define PHY_PMA_ISO_PLL_CTRL1        0xe006
+
+#endif
-- 
2.50.1

