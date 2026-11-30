Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035519;
	b=vT7V7k+rN0gOhPDLaP6ZKe5L4rymPfGiKO7AdCQCWHQanOl5E+nAdaIkS6Ih0hEbts1P
	 r9XjGyecL7lQ76dt3pueoWK13z6BPOIDupiPcv7mq6w9Zw5HfhfJfXqCCZLBgPaXXbxGC
	 ZF5SQwaoXc4Nd7tMqWgNFgIsi1ZGhVMwlQdQRClmXnKWfD56huv5Ob9wSLzPTYbTGd4tP
	 x4yiNROnRyDf/J18lKkSOu6JcNgAv+sZUJFtZfZLqCy7txp19GpoPUWYd6ScnOdoXevtY
	 JQDTO0Uw30hQbh6hgii9ON0hQSa2Dh14jjnQVQjTN4IeOFvoXnj6k4maKaqfpnywCbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035519;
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
	bh=D+NHb9aKSjRHc/XmsXsAqZ1RbyowtM5tgUSXLNbV+bc=;
	b=LfDAkxwjbcPFWpEXWaij+wyDcQ7lJlbvwjqL/4bwTgjmojJACHXHmAwVEhKE7B+jlXs7
	 3mWuFWpeKiDl/5OdcAUnTenzbjLMUdYNUspzsJkFrgQXpSsV40CKXL05lUsuM5/jU7cpt
	 wmOsVwgFEd9w2IMQOsfCp1cBziLULVqcTzVKmGXyf33XuHA8EPlsHy9JrUgQ1CdDFxAAV
	 wesuDaDCTzA/3OzC2fExt5LCN9wzy9O7RcHgbo9sWO7xpXfREGB4U/+fNXAJ/oFXtN713
	 SB+vf0PgaSGh4NDnA3s3pLj4o8wdC9jzrRbgN+4kMHcXZ53/JG7zW9u4j/k1CEoa3vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.74
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023074.outbound.protection.outlook.com [40.107.44.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633C5606A331;
	Mon, 30 Nov 2026 10:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633C5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rNNBj3eA/X+DzKPQAfRRdVNLbx0ozHLVhFV/VSdAvs9wlMICxDiOFGj9mUFt8ujfF3C59s5pUQpGTQYxWWlw9lWBMhWtPNix5M9GXJ2YgJQssN+G32andKTXEjY8iCOQrC2c8+chUMj/AKi4U3n5f/X/j2xQGGMAlHedTIpvNb9r6stI8ZCvpK4Pjb+2OtMaCd8x6Y1IilnzLhH5ufIsghr4EJFCsbsT4B7DcQazXTpGjZwUy0guVW3JzSTUsvNpleMA7ulLVi13K2dxM+0/2EJewtPh12b51o/c+ch0Fb2g00MLYuYIOd0k/ya0WMuLZle0UWo6ovhlk8lampJ0/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D+NHb9aKSjRHc/XmsXsAqZ1RbyowtM5tgUSXLNbV+bc=;
 b=xW5CHv5mF/rSmL2nAEpjy1v6yRWs8K3I7AF1VRoXEsouJmS0KMNPdKeJetV9wYv1xCTATgAGW95pKLnDS4PfHwfjd+qXE47BMiv5rotLasEOnz8qaDdhIHxiMhgxKUEVAgWlnneMZRCEKSK7iG1Gjh2Ek63mUT9Xrz5xadix/A6m7QzJWr4yHH3SIVczacHLzmAXQZmZPLo7VADelxDpyS1LyOoizs24NOU70gIt58NQ+vkVM2w0buUongByMT1K23C0brdjsf3KkV6atq3QnTHdKfmKjK+c4jOYxDMybjx9Dh1jVj3g9kUIwQSyYu3JN+tZ/h/y2YOaA6xC5YgjyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI2P153CA0027.APCP153.PROD.OUTLOOK.COM (2603:1096:4:190::22) by
 SEZPR06MB015322.apcprd06.prod.outlook.com (2603:1096:101:27::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 10:45:14 +0000
Received: from SG2PEPF000B66C9.apcprd03.prod.outlook.com
 (2603:1096:4:190:cafe::99) by SI2P153CA0027.outlook.office365.com
 (2603:1096:4:190::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.3 via Frontend Transport; Mon, 30
 Nov 2026 10:45:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG2PEPF000B66C9.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:45:12 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 1A37E427EFC0;
	Mon, 30 Nov 2026 18:45:12 +0800 (CST)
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
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] phy: cix: add Sky1 USB/DP combo PHY support
Date: Mon, 30 Nov 2026 18:45:09 +0800
Message-ID: <20261130104511.3639267-1-gary.yang@cixtech.com>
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
X-MS-TrafficTypeDiagnostic: SG2PEPF000B66C9:EE_|SEZPR06MB015322:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a3ada8d7-4e43-493d-f480-08df4ecf0371
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|6133799003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022113327099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	UGLbgECXfEfqyupWgp2TLRfMo7UZV9+uPUO2TwpVBUI/sTXjB7akmYxGQ/5Vs5rvJpreOXo8vZ9hKynjRDwuc7prrv+KMzun9yy7hD5gPg/e6Ay3zdL7UYJHX9amMlASs3biHEfFF/7mD5ZIi8mE/Lf6zsoALyrDtrLgVI8neP32wvrvB8qYN7cDEAFNRKzMxXFNjCnLId17PHgN0vdog7d+1vtzsK27WEIEBUUY9Q+P1a22DBi/ie1YBGTIXY5NmOXme4EQUYhmbH4xwWuwIaYbqfvs606sOWd+ZC9WEgpP8LVhghAdYJk9b8zu3gP63KFGncjZtht8JgOWUVVHCO1E9oA8rF6vQ2bEJvdecfW/zI3eFOwuuLCqTbvOZJNPr52zxt52vC7V6K4UYnACjG9WLJa7/k2GS55xglu6eFyau3QDQV7VEMDNhBFBUTAWtkGowvITjhKVedYF78/h4m2tSGzT/acxHy3UqXmSgiQspih4a4Vucfp8gpq6c5Ozqh+Gnoq+OTVfiafwmStEne7Owwz+4kjX8quc5WvRVXZdfK4aoCbv31MjmtKHW/9AVnq75B2n0b31E0ZB67b5vbeH+Y9d2w3W5NwH+9IDvdp6/7dRHdJMIm+RUPAbY4TuSb6RP79jSoRvvMgADTLVUIscjAFMOY2f6fkZuvX08LU=
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XSL01ZnXh/NMKtBGDpLk4AvpvTk2aPKrSTY3NyxO8z5v306XMrv1NX8lXQXv8fJdy5PxMnswNk7Pr1iIeqfX1zn35uHotcg/K0OGQk/A1RqQucL2smaWdmm4zshMDDnsldA6b7T6TCTeWxJkCVJ9Go2/zAWN1pSCr+dxAXt0+U7z89LcZ+bxGAydqYCuK/Oq/O1LtinRY6Z83KzJFoGnxOOZih2RDTYxq3/qkhZq+bKscWQiJCj6D7wLI3FIjAn1KXd5LSRF7VJ9NCpQpCTwPCnLUWVtCPD1RQpD6OETj0dppCtC3nGKbjCxVMB/ic7w8S9IJ1LW9p6V3+3gwkjLx1kW/PuJu1Ik6U6Ru1tTsxTAH36H4IMkfNyqVgdylKbu5ENFyiWN3NLMXTGu778AavYKWMfbUKyGCz2+hieqxCgpBiHnT0monAkTPBcpZi3R
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:45:12.7429
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3ada8d7-4e43-493d-f480-08df4ecf0371
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG2PEPF000B66C9.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB015322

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

Patch 1 is unchanged from v3.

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
 drivers/phy/cix/phy-cix-usbdp.c               | 1539 +++++++++++++++++
 drivers/phy/cix/phy-cix-usbdp.h               |  257 +++
 6 files changed, 1966 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
 create mode 100644 drivers/phy/cix/phy-cix-usbdp.c
 create mode 100644 drivers/phy/cix/phy-cix-usbdp.h

--
2.50.1
