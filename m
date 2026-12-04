Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402333;
	b=ovKZvM6JmSqpsoZQ3vUtBN+iulXX10ow6u0UFbH1pqnfRKTi8c2FXX0aP6xnW41pLVBu
	 syKBaEkSBulltM5EIbRmUmxUIRWjxWTXcFyNJ4JiarX3YOOZeXIifGvn5km7+VqZ2OI2b
	 1A9tVOoo53nEjTSOccrqxg0xosxKt6U45rS74sZFIG5en456nokFQy/Oo9P4wbv7T30ha
	 gqGumoTBJyyp7kBq8A3GnPMdX4RllygSF7+Yz7WEF4XNIYY8mJS1DTn/1Y5teAss1cOyv
	 A2aafGGc99BJupTG56m6riinCw2QfH22GOxbVQFrXOfcEz6gTGDEOwrGmTQ78DvYvNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402333;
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
	bh=DJPsfPd5AoOBrPh7iTjkCGJfKU1vBqpGKSD+r1ohZh4=;
	b=pUv2UjH/yIDBfcK18e72j0RTzEwy4pSCSZL6qvZIL5QT4QY4j0q5dTatLKfdIL59j6TJ
	 qIKlpueIvkhg7A86Bq9am4P9YWNNTGIun2tPS11HF0BwrVdVnpZflupg+2V5PDehUhtOp
	 ui957jIHHMpO1cwa+S6qDejE8z3f+q98DemkLkyOyD6n+qPGLPsCA+1kFsf/Rm+oSPoxK
	 zmGUQc/8gv3zHvNrwrg0nXDkZP8qoQKcNNNpcg5pWxFvgHO77UhY60S8wgPFqnHYw88E3
	 IVQFGlTQGX2fFGy8KCTt5zRdziB49o2eem0EOsOsKT4gVqarGKi8mDCsIUmIG1hzVQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=X2HCXpcN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.67
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013067.outbound.protection.outlook.com [40.107.162.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32CF606A33F;
	Fri,  4 Dec 2026 16:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32CF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=X2HCXpcN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ImmcCnFffHupYHRqusndPZ7EVzKINHz3Z6k+lIFvESjLR5IfigP2VAvNQtdcmR5wz38PuPI3E8ajyV64K6MCA/hIxE95anvWAdCqPVGvFWKofV0AVul29ZXipRNGjLXUGWlZ4UaPq+3coECE4Z0AjzJR/nEY2yjQuBAobO79Dh3jmJkxMKdfDx7wqiQtooUJ4bp0I73aHV94fhMCCTsO41BGHyKxqdVYRrjyBO+VmncWzEXsEb/KT57L/s5c7YN0vM3UCfIz1vp+1T4jZ4foQts6bAL3tvoyO1Swi9Za2CpVu9rBL93zUZbIZvKkfoYIuYeU8r02KHXbVn7rK/2CZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DJPsfPd5AoOBrPh7iTjkCGJfKU1vBqpGKSD+r1ohZh4=;
 b=HYCisZ4oYv/xvoDzNR84K48KW9jAV72Km8fPiY8bOt5lRVNCiVozYxxQmLRA/CECJ4+emuf/AdXdAay0kUWgsBCU6XXg6df3cnk6O4DrGpZi0S1FyaH3U7RT2LUhiE4y7cXWzE3Imt1wOLu29A4sc/SefMRQD2h99b02qjepI3X0dtu9DyqzSL+5J0CO0a5mSTZ7/ep1t1lwR+4JQPGZ0zSUgOSnhcda5zXpNZmjOTR258LjWptxRfn5930q+UagHFDblBAgmE9YuVHm5tbbGAHehmMzHKIIJNo20aFB0nUDKjqL8mx52nV1dvGKk5v56rgUNPYS4fxqV3y3fM+6KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DJPsfPd5AoOBrPh7iTjkCGJfKU1vBqpGKSD+r1ohZh4=;
 b=X2HCXpcN6vaMZaLSAFEyE/A9jAiuQrL6/ApeFn8J3yFzn/1ACBsG6n18CZH+QP3x17OxH29qGp+R/hjMRU2M7klIYaVSRgWZtNGhSgBDvfgl5bhADNbu7ziOqO+K2S9QIaaQWx2kDOZYpeeD0rR//VPm1LDK57Z+MCONcGK5cKMTihCBPrU24+6ocYDk2A1xXcdN+9bkpU5HDjg9mJP5nKCAkSUE2KJi7lYydzE8HLcopNbxS7pj5cAAxgOKzureXjSNJWtEO6Y+N30cGnmoWgb0XohNRqeMOEkmk2yblw4cEQ4DsrErzsbaQGxSQlwc4HZNtZw+FqWbuC7wGZIMOA==
Received: from PAYP264CA0002.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:11e::7)
 by DB9PR10MB7313.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:45c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 16:38:48 +0000
Received: from MAD0EPF000008AC.eurprd04.prod.outlook.com
 (2603:10a6:102:11e:cafe::3e) by PAYP264CA0002.outlook.office365.com
 (2603:10a6:102:11e::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:38:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008AC.mail.protection.outlook.com (10.167.241.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Fri, 4 Dec 2026 16:38:47 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:39:53 +0100
Received: from localhost (10.252.10.163) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:38:45 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH v8 0/5] Add boot phase tags for STMicroelectronics boards
Date: Fri, 4 Dec 2026 17:38:27 +0100
Message-ID: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAIPsEmsC/43Q3WrDMAwF4Fcpvl6KJP+mV3uPMUpsK2suWgc7D
 Rul7z63MNqREXZ5BPqO0EUUzgMXsdtcROZ5KEM61eBeNiIcutMHN0OsWRCQRkRqzmOZMnfH/dm
 nNO3HnEbOUyUaIuXAg1ceg6j7Y+Z++Lzbb+81H4Yypfx1r5rxNv2POmMDDXhsUUqLwPK1T6Vsy
 7QN6Shu7kzPllqzqFrSOtX3xriOYWnJH8sAgluzZLUC+jaqngK7uLTUs9WuWapaVjMYo20w8Md
 d+skiuWbpamk0tqU26q7XS8s8LIJVy9x+3xE5YKeixKVlH5Yms2bZajHaEBWpqKP/bV2v12+EX
 CS6jAIAAA==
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
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AC:EE_|DB9PR10MB7313:EE_
X-MS-Office365-Filtering-Correlation-Id: 54d42911-8981-4150-5851-08df522511ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261021123027099003|261022113327099003|261021121427099003|261022075727099003|261021135927099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|18002099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	zUmuxbsr6MD/FV81iMYeMCdx3UGrLseQgq2J1JZPZ9ihpt3R2aTiUop4i3x3+3NJXbOOF6YXyx41frOPw7M7iMAav6sMVD+nYbhM6mOTudU9Eqa2phpNfedzN6QmgGji5DFKjdAoWWgf1URFu5kmNM0q33Lq5WGe4q7ZzSeZYLZP94FVJDlLJbuCJEIdHemiXbUpNkbtmKo5hXHVkJH2QxtG5bG2sQNatzGOUEGLXohOQGJ3JrxokzZvaXgo6JNZHOiBwEytHRb19CI+e1QrVXVYpZuEuT3Zm0xMcFN+QHtGXpr6elHSe6I6Nu3BrYRjm695X6QxgwZR3HnpbFE22HclBsTyg/MqOE16/r0YEJYazuUfaJgmcG+so4k/iJp2x6XUeDMx6q3oLlGbHAbMS8bjTgllCGCDW7PvQgr5ei+4iKHbMKsHoaTKCSQ2bcofbCm62ajsacQIR0VeD4DkFZpK2jT8q9By3MBFhLFNviVaVn1MFb3ur8pMctFmw18kgOQL8wndPsuuUj/RZS72/f4yYXRPkATz2dFOKm355NPhdk3JQmxHfTblne3dzDZ6HpTl4i6kXMKWcB/o0+QXn6K314sa4a36qzfwmiAelEjvWDph42IQ7esWsOz1su3lsiVjdaGjn0iSfMnYKwGWPw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261021123027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261021135927099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FbPK7A5J/g7LFWM/mdWEhVoB3Wu8rRuwBnSI7B2BDQXsqAWO/JlBB93zUtH/zlLywdOmRiSpqMivBEusXsc3ivueCdGwOoBOWdC2lJtaioRuh2Qn6erX063j5qduYTTS81ZsJoMe1Az6yQgZC59mBxKfeAemFtsmtlRj/TXA7/A6UeSckEgYXt+g3ZHCyM2/yeiJnLeCZXKnOn0prtichIskuyWhYCh0HibvSKm/yNV+d14mtwWKSol2MDMKMX+PJ9AblL9a9L2+S6qXQRugTm7JqgWvaUtVLtFwk2oTkZXbooa1lIpS3zlcYnaUyfqHGNLcpSe62ferDTwrPWWklL9lowjAaRAuOOWjfnBcziIrF5S4WZR0917WeUS6RY8dxC0sydkceEHEoDGaqEeWjp98NJlBUJXrYWB2KpwE3B7G53jksp7b1/plvLaQX/07
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:38:47.6883
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 54d42911-8981-4150-5851-08df522511ef
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008AC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7313

The bootph-all flag was introduced in dt-schema
(dtschema/schemas/bootph.yaml) to define node usage across
different boot phases.
    
To ensure SD boot, timer, gpio, syscfg, clock and uart nodes need to be
present in all boot stages, so add missing bootph-all phase flag
to these nodes to support SD boot.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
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
 .../boot/dts/st/stm32mp151a-dhcor-testbench.dts    | 259 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts   | 258 ++++++++++++++++++++
 .../boot/dts/st/stm32mp153c-dhcor-drc-compact.dts  | 259 ++++++++++++++++++++
 .../boot/dts/st/stm32mp157a-dhcor-avenger96.dts    | 263 +++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts      |  90 +++++++
 arch/arm/boot/dts/st/stm32mp157a-dk1.dts           | 157 ++++++++++++
 .../dts/st/stm32mp157a-icore-stm32mp1-ctouch2.dts  | 180 ++++++++++++++
 .../dts/st/stm32mp157a-icore-stm32mp1-edimm2.2.dts | 177 ++++++++++++++
 ...m32mp157a-microgea-stm32mp1-microdev2.0-of7.dts | 146 ++++++++++++
 .../stm32mp157a-microgea-stm32mp1-microdev2.0.dts  | 152 ++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dhcom-pdk2.dts    | 258 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dhcom-picoitx.dts | 258 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts      |  90 +++++++
 arch/arm/boot/dts/st/stm32mp157c-dk2.dts           | 154 ++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts      |  90 +++++++
 arch/arm/boot/dts/st/stm32mp157c-ed1.dts           | 172 ++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts      | 119 +++++++++-
 arch/arm/boot/dts/st/stm32mp157c-ev1.dts           | 221 +++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-odyssey.dts       | 172 ++++++++++++++
 arch/arm64/boot/dts/st/stm32mp215f-dk.dts          |   5 +
 arch/arm64/boot/dts/st/stm32mp235f-dk.dts          |  92 +++++++
 arch/arm64/boot/dts/st/stm32mp257f-dk.dts          | 101 ++++++++
 arch/arm64/boot/dts/st/stm32mp257f-ev1.dts         | 101 ++++++++
 25 files changed, 3994 insertions(+), 2 deletions(-)
---
base-commit: be2b11562f8376102c9ec69f7116be873242ba1e
change-id: 20251112-upstream_uboot_properties-22480b0b4b1c

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

