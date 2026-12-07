Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651596;
	b=imk8gWU5NhpF9mc+ryKXqjHqmE5wJqmbGXY7J+YxUd8fAFp7gcG8wLV0M6d1ksGqUcgR
	 TPB+DMCvZWohHbM8yaZFxJEYNTDtGZK39x3HVypNiwSLnk9yMm7TTUDryQvX9FB9mmR9O
	 g1hc1rVW4jgVo9KVSdLgj/8JCcNKm5jPChGpuw1iS6BsPxr08W2aA/Z5aVBwqHRDBqOLt
	 qMz0i7NxAcD/6eNoguHYW9DktOPOxVqt8Mthfxq+isW6CkFXKpX/fBNqu7i+Nk5wDuQAY
	 SuYY4b5I1IrPN4ia/wDUTko1RjPmMIUJ/8QI7a8bfhzE830THX91F3XJoHkksxRW7uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651596;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=LtrEj1vL6c5155qMvOA19QcGw8HNlaa4jRJiMScaoxg=;
	b=J5AkLeRLVes6iuoa1kpa3mZFFPD+f1LbGTSlU8+VI8I0q7gavDB+zrYFwClrEd7aK836
	 CyJBlVsKS/hPCw3m71fB5EGUG7Jpc/jOKA9bVmPzodi98GSnZBlgtG9IyC1hOTNAFbew5
	 S0+KUXm0cAQrlWS+GGJ9NbwOqY2QMrlgG9DvJw7AP2mGytn6xY0m8sqrxzSTH6biLCzWK
	 QpOoHkfG/wH+MKaf4SrK+I4dQvhk9byU4wJIciqgyYEFh+RKZqrhllGSvxaxqxsc9gARs
	 /QvDJiGHIJ0Jargrabaz+JsaF20OOngrhJzKbqKErN4T9IzQyQ88GvNBb/FOYw6MelQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="dGfK/ST6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.52
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010052.outbound.protection.outlook.com [52.101.84.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B8E606A31D;
	Mon,  7 Dec 2026 13:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dGfK/ST6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yH829kesffAUgYYoOFftxPh5mRnYm8PTVWe/HJreQ593Wk7S3d+Swv9OiA/cQqe2i1MIphI1SK4gRQTcD+y59gODA7luKqlFpsKUp20uepACUDsMagv+Bkpjg3t57vcEIV0tayiz0R5MMELr6XDzl6FZf2/xTZJmZ2G0BNoQX6OaoJM3XkS2o3Hy9LAyTgEy8XLxE8f9C7HaQwR3MKldlw2rOXqKGcmNoJaEFQEYbg9YsAGJ+8PcylnfYFbur7PIM9NmrDw71ERNnHm3xZHgptUE05o99L8fe3kTHDSJyT+dStV9FOHYQ/JefxTRz9Sp3wtdyVj1B8aXtXxDHYTb5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LtrEj1vL6c5155qMvOA19QcGw8HNlaa4jRJiMScaoxg=;
 b=BosrAJk1yYLn8hWWsdm+XaQ3n4V+luXvi46YX+fnZB03RvprrKdsoaUibcjtmK8guXflPD1j/oECvddH8GL0ra1h+rZTMjPNA8tQAtiMrh2lfWFMSdnOGhVKbClB9xpfD7zJO9VFC4sOcDbCBZN9s0lpGY8qCee++bNYyKGbhys5IqLSenVKVm4DSAls1c6mWrpvb6emN2DdmMxbCyPcnvjKUQaAC4NmXZ/Wb2CsZ9X04ucbeLmSUKdsnA3E7MVwO8Zq+yVAkiFm1/+xB9p4x8PSCSzasEtzRY8aDoDZxrzC43+rpTiJccCT4GLIJFIpZuQSVqtG7lKkkazLOvSIdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LtrEj1vL6c5155qMvOA19QcGw8HNlaa4jRJiMScaoxg=;
 b=dGfK/ST67Xl5FePk8EYFHz8L4ZAEuaADbSSef974FJKZqFSOPTb5juDWZO0FDpyzmUWeP+Y+oy00ax0l3NsuNat2hFpzXmv3KlSWevo+tuaoINJU97LBtGX0c0N57OuRpwJRGktC85g9ukEQCJUwO1q+C6ip7egs7lxpAxBzQLLkNO71fK4ooRdEL0q3Hz2zvNqGfnu7SxodoloMAY3ZOi5jSfGsPaKSzfL65CQ7evbNxKQ08x2oqIYCTrI9rPAMtR/yaNYUm0Nh44mSK01Jg2vIyd7IG/fs0OpVqNwvqZ5l9rZK8aigYPkbFA6OlKCc+fRWMrSoxXNNePHnVWCSuA==
Received: from AS9PR04CA0137.eurprd04.prod.outlook.com (2603:10a6:20b:48a::12)
 by AMBPR10MB070616.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:814::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:53:09 +0000
Received: from CPH1EPF0000052C.eurprd05.prod.outlook.com
 (2603:10a6:20b:48a:cafe::7d) by AS9PR04CA0137.outlook.office365.com
 (2603:10a6:20b:48a::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:53:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000052C.mail.protection.outlook.com (10.167.241.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:53:09 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:54:31 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:53:08 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH v9 0/5] Add boot phase tags for STMicroelectronics boards
Date: Mon, 7 Dec 2026 14:53:00 +0100
Message-ID: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIADy6FmsC/43RwWrDMAwG4FcpPi/Fkm3Z2WnvMUaJbWXNoXWw0
 7BR+u5zC1s7MsKOv0CfhHQWhfPARTxvziLzPJQhHWtonzYi7LvjOzdDrFmgRAMA2JzGMmXuDru
 TT2najTmNnKdKNIjaSS+99hBE7R8z98PHzX59q3k/lCnlz9uoGa7V/6gzNLKRHlpQyoJk9dKnU
 rZl2oZ0EFd3xkdLr1lYLWWd7nsi17FcWurbIgnSrVmqWgF8G3WPgV1cWvrRatcsXS1rWBIZG0j
 +sZd5sFCtWaZaBsi22EbT9WZp0d1CuWrR9fYdopPsdFSwtOzdMkhrlq0Wgw1Ro44m+qXlfixAu
 fpHV61IEZgcEYTw27pcLl/zfFDR2AIAAA==
X-Change-ID: 20251112-upstream_uboot_properties-22480b0b4b1c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>, Christoph Niedermaier
	<cniedermaier@dh-electronics.com>, Marek Vasut <marex@denx.de>, Marek Vasut
	<marex@nabladev.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<kernel@dh-electronics.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052C:EE_|AMBPR10MB070616:EE_
X-MS-Office365-Filtering-Correlation-Id: 35be7ef0-e942-4e18-faf3-08df54696d87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|23010399003|82310400026|18002099003|10067099003|56012099006|261022105027099003|261022113327099003|261021135927099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	6Pp2bjoB/Vp73s27Ud8LNnoFYkcIgrOSwGhs1KgRft3DjwWZLsi4RbhRxZDjoTuBCu53YqVIuRAbT3ybTBrp7wpnvbXjUE2o4BeP4EKVKF8vQDcWsJSvAdUmJJR0D6AcMsoND+ER4BT9Mxq0no6lp0KAQB2fihhFrgZgzB2p5KDl9fjBhqNd23u0sLY2tyiM6K4ZfZXAUkUIbCHSbxieh/8PIsVmsfmBLGBkUR8ihhtBw5sXNWBRcAFpaMsXyvyBIwYdqK9YDmPKVd6W1jiqEjJw0f6UiyQvqkFi7sw3cON4iW2fSlINrUeE9hgf1fQx+i33S4Yeunmr5BKAIJOOKOp5LMMxVyjGGOz1Gt9/fexxlAxejfy/Pv2J2Bx9Fr9VJ7lMxlwMhfjLcBF6QdkwbMp1pkN8eyop8J6O+2Ap5Z6bOO2xOMg4u9p6ygeKwMjpkBDk+2IbrY6SS2zDMOBP6vinLRufzSJKs2M8Zz5tx40R+sf5g7bdyiAGXBWUXDVcAVbDnLhxa3u/lTV0V+2OnRJGGRB0eoOVSNVEhkNbL/knkRtmq+Rf+BcMJOerEOMxMVcgwwH69gvMBMNOzik4mk+ilPOvYRuB3P0lb8YFWc4YYYVMIL7Xg2st3hCVyX8hL/X6jGn29AsDzLO5Lm2VwrYlBop7ZhdQYFf0lkCii/4=
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(23010399003)(82310400026)(18002099003)(10067099003)(56012099006)(261022105027099003)(261022113327099003)(261021135927099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mfeaxwo3TNxS94KYH0IgcoAtv6JxvE66Tx4GOXo78zTjxNv+ttwid7KRofgaXkkyVTJP9SvooUMlIGmH/We3jSRyR9ZEidNOHW2VXZzIM8G5FNyWRSf67pKW05zHVb3AlMaAXHY9FBU4RIIMFd7TKkaxtoWY5jZ0VjUxLwswHY+uZn6bCf6HIjEaeaA3n8KhETZl7qvgGz6Gd+MOWDBwWckBNWrHHb4w9f3kRJSqOVQT3CgSKHxIEgtSSa5LIl26/J92UMgnrhywumqAEuChFo7Hg7972+t6gdfoVkD+SYFb5GLiiOaOvPM5mmTZrDbecXj2quUuTryRBCX65u7cjQGIC27ODUaB9pLijcrQp9MsM/9bbXlI8JkLsVEmMiWN8c5ZOW01IxXnVLpreJY/n8P3AhXO9lpNrTwGTKtsn9d6lv5YeBRuCRbQs+DgEngm
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:09.4967
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35be7ef0-e942-4e18-faf3-08df54696d87
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052C.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB070616

The bootph-all flag was introduced in dt-schema
(dtschema/schemas/bootph.yaml) to define node usage across
different boot phases.
    
To ensure SD boot, timer, gpio, syscfg, clock and uart nodes need to be
present in all boot stages, so add missing bootph-all phase flag
to these nodes to support SD boot.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Changes in v9:
- Fix part of Sashiko remarks for patch 2,3,4 and 5.
- Link to v8: https://patch.msgid.link/20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com

Changes in v8:
- Rebase on top of stm32-dt-for-v7.5-1.
- Fix issues found by Sashiko ran locally.
- Remove patchs related to STM32 F4/F7/H7 as these platforms are deprecated and will be removed.
- Link to v7: https://lore.kernel.org/r/20260526-upstream_uboot_properties-v7-0-e17cd424d5db@foss.st.com

Changes in v7:
- Rebase on top of stm32-next.
_ Fix sdmmc2_b4_pins_a's node in stm32mp15xx-dhcom-som.dtsi.
- Link to v6: https://lore.kernel.org/r/20260203-upstream_uboot_properties-v6-0-0a2280e84d31@foss.st.com

Changes in v6:
- Add bootph-all property in syscfg node of stm32mp215f-dk.dtsi.
- Split patch 4 in 2 parts, first part for reordering nodes, second part
  for adding bootph-all property.
- Rebase on top of stm32-dt-for-v6.20-1.
- Link to v5: https://lore.kernel.org/r/20260123-upstream_uboot_properties-v5-0-5167929d5af5@foss.st.com

Changes in v5:
- Initial implementation allows to factorize and add bootph-* properties in a limited number of DT files.
  After internal discussion with Alexandre, choice has been done to add bootph-* properties only
  in board DT files instead of SoCs/pinctrl/boards DT files.This impacts a greater number of DT boards files.
- Link to v4: https://lore.kernel.org/r/20260109-upstream_uboot_properties-v4-0-75e06657c600@foss.st.com

Changes in v4:
- Remove useless nodes in stm32mp15-scmi.dtsi
- Link to v3: https://lore.kernel.org/r/20260108-upstream_uboot_properties-v3-0-c1b9d4f2ce8d@foss.st.com

Changes in v3:
- Remove duplicate bootph-all property in ltdc node
- Link to v2: https://lore.kernel.org/r/20251114-upstream_uboot_properties-v2-0-3784ff668ae0@foss.st.com

Changes in v2:
- Fix 'pinmux' is a required property for arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dtb
bash: line 1: q: command not found

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Christoph Niedermaier <cniedermaier@dh-electronics.com>
To: Marek Vasut <marex@nabladev.com>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: devicetree@vger.kernel.org
Cc: kernel@dh-electronics.com
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org

---
Patrice Chotard (5):
      arm: dts: st: add bootph properties for STM32MP13 boards
      arm: dts: st: add bootph properties for STM32MP15 boards
      arm64: dts: st: add bootph properties for STM32MP21 boards
      arm64: dts: st: add bootph properties for STM32MP23 boards
      arm64: dts: st: add bootph properties for STM32MP25 boards

 arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts   | 126 ++++++++++
 arch/arm/boot/dts/st/stm32mp135f-dk.dts            |  96 ++++++++
 .../boot/dts/st/stm32mp151a-dhcor-testbench.dts    | 262 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts   | 261 ++++++++++++++++++++
 .../boot/dts/st/stm32mp153c-dhcor-drc-compact.dts  | 262 ++++++++++++++++++++
 .../boot/dts/st/stm32mp157a-dhcor-avenger96.dts    | 266 +++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts      |  53 ++++
 arch/arm/boot/dts/st/stm32mp157a-dk1.dts           | 157 ++++++++++++
 .../dts/st/stm32mp157a-icore-stm32mp1-ctouch2.dts  | 180 ++++++++++++++
 .../dts/st/stm32mp157a-icore-stm32mp1-edimm2.2.dts | 177 ++++++++++++++
 ...m32mp157a-microgea-stm32mp1-microdev2.0-of7.dts | 146 +++++++++++
 .../stm32mp157a-microgea-stm32mp1-microdev2.0.dts  | 152 ++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dhcom-pdk2.dts    | 261 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dhcom-picoitx.dts | 261 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts      |  53 ++++
 arch/arm/boot/dts/st/stm32mp157c-dk2.dts           | 154 ++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts      |  86 +++++++
 arch/arm/boot/dts/st/stm32mp157c-ed1.dts           | 172 +++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts      | 108 ++++++++-
 arch/arm/boot/dts/st/stm32mp157c-ev1.dts           | 221 +++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-odyssey.dts       | 172 +++++++++++++
 arch/arm64/boot/dts/st/stm32mp215f-dk.dts          |  35 +++
 arch/arm64/boot/dts/st/stm32mp235f-dk.dts          |  96 ++++++++
 arch/arm64/boot/dts/st/stm32mp257f-dk.dts          | 105 ++++++++
 arch/arm64/boot/dts/st/stm32mp257f-ev1.dts         | 105 ++++++++
 25 files changed, 3963 insertions(+), 4 deletions(-)
---
base-commit: be2b11562f8376102c9ec69f7116be873242ba1e
change-id: 20251112-upstream_uboot_properties-22480b0b4b1c

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

