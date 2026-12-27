Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.150.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798354552;
	b=FrfgA6+0w6yMSFAME51F7YwSw3v/0GkhGdsnJS9EZHcQ3mCWZdBmEhNlESUDLjfIJ4d7
	 SVHQ5+6AO05uQLv5ZJSyZNFFWS7OXqDak0I86EWujtGuwjI+jNvlzp7OENSLri1IQOv13
	 RGSuSt4X/RvjwEfgvLfaTnb+/guAedpXXtrGb7oT+buBPHOvvTakDZ3RAiCY9nNZRiSkE
	 FO46nyu6dvX0+Qj4ivBPdyPgGMEQ91URD2mpwd8pCpGUVIxD5mJ/6oibN/pdMvgIHgB6C
	 j4NQKLoV/Y+OXPPjPkG+wE+DA7T7Qz+Fo2CnMvT+3tlF+qzXykD4rVM+qGpXBDHVSKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354552;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/N5E+Rdij7LRLvu+O0HOoXVkrRvR6BbiHnDmii9pqIE=;
	b=F0A1LZpua+MwDWd/vu2vM7cGi85GLIeB++TB2jCFuR7x4KYb8oMWSfCov8wL0hDadbA9
	 FmvpRevlwOzDFaWp6sxglgN7VgL19jRzDRjzF1zgw9xHoB1wg3zFuaCx+jGsSMXcu3aJU
	 Iu0KnVcq2ztfR+XVOdAHrOpA/3M/RSLtV+ST2MpYcrnqjkSwKkao5uDFZSkCUuVrn3BZ3
	 1ddZYthNCvC4Ecj9akevBmh5KKhGUlrfmW7mA1ydvh4DKSJsQFvn6bcmUOjpNRy1qWEk9
	 iOpvDnscTH8b8cp05HU0GCo7QWqMr0e5co7gz2sMzE4EBnRYYRvjcTAeBidny5edrRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=heitbaum.com;
	spf=pass smtp.mailfrom=heitbaum.com;
	dkim=pass header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=tKCXnt2F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.150.93
Received: from SY8PR01CU002.outbound.protection.outlook.com (mail-australiaeastazon11020093.outbound.protection.outlook.com [52.101.150.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EDE606A323;
	Sun, 27 Dec 2026 06:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EDE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=tKCXnt2F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f/FAOrWIgwb+Y2ZATKLXogybL0bNUF7tvMPmaIHqiZQbyGFhEFk17+0AONL0MYPXqFix+Q5oSbmZ905lT0M4FOTnMBJBkcuggt9dTdhH0iNxUtwTtcXqxBwCyKPGcxegdvO5e45qF0X6D3RiluvOfC1+kyo9awxKAoNvPhI4WKcdC8fHeEyg9UfcNhJY/kvUsHzm4ia2p1km9F2NQg5IeyGILjYwupfm6n1c240fRuYvm7WLQFHZDzno42WUBQuFnE3PTY+8/oWUVsMCSjttOpvDWF+a8Cy+aQk/OIVaXpwLgjkTE57s8BmQYy4UboajHVZypEjfUFGjIVxdTmNq/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/N5E+Rdij7LRLvu+O0HOoXVkrRvR6BbiHnDmii9pqIE=;
 b=R/DsbbcGJVsy7FY27K6Etwl6O8NDIiX6V+nLIOxC+YDx6XxhzeC27edw5dF2SRlV6QZRNvR15MBAm//SN3IQN85IxW041FKWZARa5d7Yf8DK8esQM/Phl5PFibi2G1gT15Mi3NTOoFVNuPatH5fDKaVqbf8o+h7lsO8PwRZN2uCUIvORSVFi7p20rgd1qCC8cYbf7w+RPrP3YLrm/0RsiHfxqX05gmcDWDc+3RuiFI8lF/ckDYOdwVlNWwNqGzrM870r8+aX9Ks260J+B+LMlw98wmgZe+rQxaPpEzH5FI054BtlEU917c2HWPtRqG4GJ0sH/IF4XMrnxeF/9h1Pwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=heitbaum.com; dmarc=pass action=none header.from=heitbaum.com;
 dkim=pass header.d=heitbaum.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heitbaum.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/N5E+Rdij7LRLvu+O0HOoXVkrRvR6BbiHnDmii9pqIE=;
 b=tKCXnt2FjpVpVa+UVzGoEA36n0iaXi89hP2HFIfHVqCLbU3DHlOQn6q4oG66XADQFezWcOmSya4NfBhEab+ZEb1w0RKapxUcxI0Og3uGrv5tAka1J7ZxQeguGgIQKBz10QDQ6dLLp9MoTcGzjLbEiww6SctFBkMATjvIMtfdomBLlo1bMZ4N2ex4dRZ2cd/FIO/ytHtYIjfHgMxc0sI7jmMnyg/oLYTYFIySq6mTuKuuZjT2LDMwX7NHsIXk3MNtAjXsnup+5shakrp4fiBbxl3vb4rRnjpXEpISh4L5ReJIEAUG0nXQSl+JzSLGsCmVDD88H5XNwruyhVwihnNSIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=heitbaum.com;
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:369::12)
 by SY5P282MB4512.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:271::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 06:55:48 +0000
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777]) by SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 06:55:48 +0000
From: Rudi Heitbaum <rudi@heitbaum.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Rudi Heitbaum <rudi@heitbaum.com>
Subject: [PATCH 2/2] arm64: dts: rockchip: rk3399pro-vmarc-som: describe the npu
Date: Sun, 27 Dec 2026 17:55:25 +1100
Message-ID: <20261227065525.1579-3-rudi@heitbaum.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261227065525.1579-1-rudi@heitbaum.com>
References: <20261227065525.1579-1-rudi@heitbaum.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MEWPR01CA0044.ausprd01.prod.outlook.com
 (2603:10c6:220:1e5::19) To SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:369::12)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY1P282MB6587:EE_|SY5P282MB4512:EE_
X-MS-Office365-Filtering-Correlation-Id: 373ecccd-43ad-487d-7e37-08df63e66f85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|261223233116899003|1800799024|5023799004|56012099006|3023799007|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fENO0pRWsmYRLuLWvjriNX0nWgI7ppyKR6rsjkFPuQOS1U/Pq2MPUw1zrM3QeYwHLo9lylzhtDLKDwhqIdNEp9yVDXtaZumQsZ+hHujd5bEM+eYYNkHq0hO+whzGhJEydfs5fL0LkCdLdyfkn2J60J0Xpky1PxFQ4ZSwP2ci9PdChM02mEphlV3DyVp8V5M9LB3lGISzxNSy+yvbGV49JRzJD1GqRbp7Lz6qgeqa18m7uC7RwANieq+KftjGQRB2gN+o4luwiwc4E9tjKl3hEuhOZFiB/6l/LanD6nW6Cu5dnzb9HEny8Cxw7I/It7f7Hv2qCzGYEqZ0j7o5PXc+dIb3y6R5jaGV+IegedY87SuyhFZuiOHsU4FkB6eYDIzUPI+/gtZ33uEBEP3h7L6zRvyRa9Rd+L0Pj63zEy1jr1+Ps5a2rLPQN6yBtiBakYpm9XvIbmai8v5u+AY0erPwZ0rjkfFqMcg914zuvdiwa+7CNST11DsR7VG1X338lWCGczEGrBMxMshBIpFEYNlYFT3ZPpAX4xpT8Jw8TdugmdhzWTgVzUhcN3rSC8dcfS/rV5NLpusZOHQroltpr/DHIOFg6cL7h9laRc+Vaubf+y5ZT1xzwnSXFIjoq7QHhWtU8BzabaTISlLZR6ruBn13X8485RbQwdABi2NoBish8pE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(261223233116899003)(1800799024)(5023799004)(56012099006)(3023799007)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Y16SA1wvnH85jp+L4qLuzF8FQrWMKdmQN0kbp7tnXpGXPhytQi4AQfi519R1?=
 =?us-ascii?Q?OQBXirOV7uJmq+H/o4MkTVpXC4VmbYPWhjMhkN7WC2dRiwJgHop1kp9Z1JdB?=
 =?us-ascii?Q?sjOMzYrJhQTVt986wRssQbuNCs9zjwzbWDqii0t4Wzvgk5ZwSM59f4G8WNm9?=
 =?us-ascii?Q?5JRORzreQA7wIL7RxvLRAIpipLw3qisS1Vlu39wFLNJJNZCf3TJFgMGhMxd/?=
 =?us-ascii?Q?qhJIvKCD/i1H/4fxI7N+4M8laZCRe0YpmTp4Nc84DvpHFV2BylBrQuGvOUj8?=
 =?us-ascii?Q?euzgYB2Ivmc00EswniRCJHrySt9LFnXryJdXYt9e334Mk5rNC8BXuZoHdlt+?=
 =?us-ascii?Q?6bpwUTZXY/lu0bUREBUaP6KXLutUqNrnuDUo+Cjno+atqsnaJzRJLUor9Acg?=
 =?us-ascii?Q?Co18Ig6lGr2VTxGZRRT7cQxb+M1gy3gT2c2ZvSfbrUbMCWGOgy0/5CXgGuVd?=
 =?us-ascii?Q?MRetGkejPwiCx4utck8F3TXjkJ3OxBSN7/ULBEo3ArsAfmSVbgX6Eos/fmhh?=
 =?us-ascii?Q?1z66Jujy42p+ojupXmYsjwvEKah9BQxS/U3rG78599N2Bn+VKMrAEqxfghIK?=
 =?us-ascii?Q?z0FtGmsCVkJjXV3ii5pUUaMYqLfgGimzjmpSKsvMOqa0BrD9epc/Xiazt+sT?=
 =?us-ascii?Q?XfO78a6aNQwzO3zePIHJvP9E8dOP8i5zhuwrzD9YASlnfQSMsDqlLWG3uyao?=
 =?us-ascii?Q?BayGKXupYJoLpRYVRi6P8XUPILkkN+2tCYpWnv2G23YVVSiW8m6kO6AvrSSW?=
 =?us-ascii?Q?DM4R8FTHmN/zSxR1TFF2uzd2V3h1+X9XylqYUtZzvtMb5bCuFWXQ0FEVob3p?=
 =?us-ascii?Q?qo7BIgwnKaC1EXcuZbqkt7q8P3j2PD89oo40c02Uds5EBc0C5rS6vw1a4xC0?=
 =?us-ascii?Q?6VLLccqy9rB4u5dN4XxcMhMIus+O+PwKNx85p5DSiWx5c8A/9zGBBi+Hl50W?=
 =?us-ascii?Q?5bZC67dD0ddsxMsIKqAKmRQTNNjxKFauF3AY5gjZLbLv8ifmg/W+W5tIH38k?=
 =?us-ascii?Q?sgCW7kh3LyWFQbmJtACdhYaIX1qfdoRvwUJWee8U6gGfHXsek9tsGlktpcwz?=
 =?us-ascii?Q?HL7JBsUsCNPaoYqQ0jsVeG3WLJYpGSg/JflgtNrAprDNfjLsmmZVyccxg3gq?=
 =?us-ascii?Q?yDIqUqhxrq+xBhlT5DhzTAfy6/yEOhajkolVffM6/OSnXiq3GrDsM3b2Joxg?=
 =?us-ascii?Q?ldws2Tyr1nRiuTdoWBSVDZyasAKtnvAqBqWI15YO+p54YHW/HPTDgSS8S+yK?=
 =?us-ascii?Q?sL5RaxPuUQlb2LG/BINcoVN1Txghe+ErACZm2x5aRMhBt/7d3maZOcYrVIKZ?=
 =?us-ascii?Q?5bsRqDGybqr2y4W6VMOQsYlGkWZTCq4eVNiDBcCqsRL67dmQhfn+15pARRft?=
 =?us-ascii?Q?3QWFiHQVI9y6XqVVofc7gIoG6xOFotWP6uDO79ud3rWxbMhfWt77TfxkocQ3?=
 =?us-ascii?Q?FEzmIQril15vRxeOw7mtpMXU8bUnA66lgvhZitQXYtlKpUvvEtBnRpjkSnZk?=
 =?us-ascii?Q?qCh4AVLL1Jozi5H6/Vg+cmjUF3zi31WvPE4NUzxTF2m0Ic0VDbsBlwJCVXoY?=
 =?us-ascii?Q?pgDOL02fuft/o651qqYti+qTovevL01lE19DBCZY6nYA7Y9mB4qSCof6RZm6?=
 =?us-ascii?Q?I4ymPIIlcZrFMvb/7dRLejjSDqi4FE1zuW7kSJcC6MWANYpGnyMLbCObSAJS?=
 =?us-ascii?Q?zIpGzW5NHuYG+d4E2RnHdnKFOvd9lGxLPbobvmWUlU+912i7?=
X-OriginatorOrg: heitbaum.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 373ecccd-43ad-487d-7e37-08df63e66f85
X-MS-Exchange-CrossTenant-AuthSource: SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 06:55:47.5039
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 35ffebb5-7282-4da6-8519-efab29b0108e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DpvEWst7J/JP5WOim0jbyW6ZLYUM10ylrk10lanTeWWMGezz0u+vlIMLSv7EFjEZDWwTec/AQ+iLBO8wYXOZPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY5P282MB4512

The rk1808 npu die in the rk3399pro package is wired to the second usb3
controller rather than to any external port, so nothing enumerates it
unless the som describes it.

It needs three things. Its reference clock has to be running at 24 MHz
before it will boot, and nothing else in the system claims that clock.
Its six rails have to be up: vdd, vddlog, vddcpu, vdd0v8, vcc1v8 and
vccio, all fixed regulators gated by gpios on this som. And its reset
has to be released after those rails are stable.

Describing the die as a device under the usb controller lets the onboard
device driver do all of that, so the rest of the bring up is just the
firmware download over usb, which stays in userspace.

None of the path to the die was enabled, so enable the controller in
host mode, its type-c phy and the otg port of its usb2 phy. The die
first appears at high speed on the usb2 side, in maskrom.

npu_vdd is the tcs4525 rail. It is declared without a voltage because
the die sets its own over the npu's own i2c, so the som only gates it.

Signed-off-by: Rudi Heitbaum <rudi@heitbaum.com>
---
 .../dts/rockchip/rk3399pro-vmarc-som.dtsi     | 140 ++++++++++++++++++
 1 file changed, 140 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi b/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
index 46ef524ed368..d06ecd6663aa 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3399pro-vmarc-som.dtsi
@@ -5,6 +5,7 @@
  * Copyright (c) 2019 Amarula Solutions(India)
  */
 
+#include <dt-bindings/clock/rk3399-cru.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/rockchip.h>
 #include <dt-bindings/pwm/pwm.h>
@@ -18,6 +19,78 @@
 		mmc1 = &sdmmc;
 	};
 
+	npu_vdd0v8: regulator-npu-vdd0v8 {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio0 RK_PA4 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&npu_vdd0v8_h>;
+		regulator-name = "npu_vdd_0v8_s0";
+		regulator-min-microvolt = <800000>;
+		regulator-max-microvolt = <800000>;
+		vin-supply = <&vcc5v0_sys>;
+	};
+
+	npu_vddlog: regulator-npu-vddlog {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio0 RK_PB2 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&npu_vddlog_h>;
+		regulator-name = "npu_vdd_log_s0";
+		regulator-min-microvolt = <850000>;
+		regulator-max-microvolt = <850000>;
+		vin-supply = <&vcc5v0_sys>;
+	};
+
+	/* NPU_PWREN_3 also enables NPU_VCC_DDR_S3 through NPU_PWREN_H3 */
+	npu_vcc1v8: regulator-npu-vcc1v8 {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio0 RK_PB3 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&npu_vcc1v8_h>;
+		regulator-name = "npu_vcc_1v8_s3";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vcc5v0_sys>;
+	};
+
+	npu_vddcpu: regulator-npu-vddcpu {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio1 RK_PC6 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&npu_vddcpu_h>;
+		regulator-name = "npu_vdd_cpu_s0";
+		regulator-min-microvolt = <850000>;
+		regulator-max-microvolt = <850000>;
+		vin-supply = <&vcc5v0_sys>;
+	};
+
+	npu_vccio: regulator-npu-vccio {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio1 RK_PC7 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&npu_vccio_h>;
+		regulator-name = "npu_vccio_3v3_s3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&vcc5v0_sys>;
+	};
+
+	/* tcs4525; the rk1808 sets its own voltage over the npu's i2c1 */
+	npu_vdd: regulator-npu-vdd {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&npu_vdd_h>;
+		regulator-name = "npu_vdd_s0";
+		vin-supply = <&vcc5v0_sys>;
+	};
+
 	vcc3v3_pcie: regulator-vcc-pcie {
 		compatible = "regulator-fixed";
 		enable-active-high;
@@ -397,12 +470,45 @@
 };
 
 &pinctrl {
+	pinctrl-names = "default";
+	pinctrl-0 = <&npu_ref_clk>;
+
 	hym8563 {
 		hym8563_int: hym8563-int {
 			rockchip,pins = <4 RK_PD6 0 &pcfg_pull_up>;
 		};
 	};
 
+	npu {
+		npu_ref_clk: npu-ref-clk {
+			rockchip,pins = <0 RK_PA2 1 &pcfg_pull_none>;
+		};
+
+		npu_vdd0v8_h: npu-vdd0v8-h {
+			rockchip,pins = <0 RK_PA4 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		npu_vddlog_h: npu-vddlog-h {
+			rockchip,pins = <0 RK_PB2 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		npu_vcc1v8_h: npu-vcc1v8-h {
+			rockchip,pins = <0 RK_PB3 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		npu_vddcpu_h: npu-vddcpu-h {
+			rockchip,pins = <1 RK_PC6 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		npu_vccio_h: npu-vccio-h {
+			rockchip,pins = <1 RK_PC7 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		npu_vdd_h: npu-vdd-h {
+			rockchip,pins = <1 RK_PD0 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	pcie {
 		pcie_pwr: pcie-pwr {
 			rockchip,pins = <4 RK_PD4 RK_FUNC_GPIO &pcfg_pull_up>;
@@ -476,6 +582,10 @@
 	status = "okay";
 };
 
+&tcphy1 {
+	status = "okay";
+};
+
 &tsadc {
 	rockchip,hw-tshut-mode = <1>;
 	rockchip,hw-tshut-polarity = <1>;
@@ -500,6 +610,10 @@
 &u2phy1 {
 	status = "okay";
 
+	u2phy1_otg: otg-port {
+		status = "okay";
+	};
+
 	u2phy1_host: host-port {
 		phy-supply = <&vbus_host>;
 		status = "okay";
@@ -526,10 +640,36 @@
 	status = "okay";
 };
 
+&usbdrd3_1 {
+	status = "okay";
+};
+
 &usbdrd_dwc3_0 {
 	status = "okay";
 };
 
+&usbdrd_dwc3_1 {
+	dr_mode = "host";
+	status = "okay";
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	npu: device@1 {
+		compatible = "usb2207,180a";
+		reg = <1>;
+		clocks = <&pmucru SCLK_WIFI_PMU>;
+		assigned-clocks = <&pmucru SCLK_WIFI_PMU>;
+		assigned-clock-rates = <24000000>;
+		vdd0v8-supply = <&npu_vdd0v8>;
+		vddlog-supply = <&npu_vddlog>;
+		vcc1v8-supply = <&npu_vcc1v8>;
+		vddcpu-supply = <&npu_vddcpu>;
+		vccio-supply = <&npu_vccio>;
+		vdd-supply = <&npu_vdd>;
+		reset-gpios = <&gpio1 RK_PA0 GPIO_ACTIVE_LOW>;
+	};
+};
+
 &vbus_host {
 	enable-active-high;
 	gpio = <&gpio4 RK_PD1 GPIO_ACTIVE_HIGH>; /* USB1_EN_OC# */
-- 
2.55.0.windows.5

