Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.40.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449976;
	b=WQ7B5OeUuU5AoDsNmfiBuT92WVrpaCBPaelDMyMkWJuiNTS6B3ANXvMeolBqHW9WcftQ
	 artDQBhGSFQhbyjXp7g7uf+0HYnFx6eJHcYFiAHsWI2b54GulkpUVIUOg7yj9DeojIXW/
	 sxWTes2vQ+Gg4DzkF0LGet2FbfjrRFeX4E//hwoekXM+xRe2mxslmSZ9al6Sk2SwcqLv7
	 OzWFgIa5Tz5pI5YT2p5qVEBkt8BqTpzY5dQJ3RV++PiXNPDptxaFGU7mfaoWBB5WkmJA0
	 KXAoecXnw7Z2qDm1lg9ZNOrD6+7ffMT+K+mGGqzf5m2PdeTgpiZeasozAjXTY1Crv4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449976;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kZS/UCA0GL2QkoBirBtyNb8QnT+BGcw1LVizJDLxnXU=;
	b=pZ6AD0oMtcMjQgCINxjc5gwjZRfPF/10rESF6rQuoZf2eNPEwJUb3fBcRApEeqozj8Bc
	 U4KnmQHf+cOt4XhKptYa3oYxMYrqBjeQLVycv7XPJT1sRWZq5B9KkmwPd0nP1BktQg3Nh
	 5VB/a70rVyaNi8nlcHFOlC0ixL3TPhU0rytww2m1eGAKYpqSqHiBRyS103ev4xhobQhQ8
	 HkpAGA1VZYfFy9eszRnCCQLAnewhkvXS+mWDf9dR27q1Jd8clVptNwETx5bTB2gQOJJd4
	 iXsnRoth1UL5desrgQ/I6a3KNJxIkcw4GwVdi7vcoIxVZwtR+YS9DeuIjvyvLwCtaZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=heitbaum.com;
	spf=pass smtp.mailfrom=heitbaum.com;
	dkim=pass header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=POc3TNOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.40.90
Received: from SY5PR01CU010.outbound.protection.outlook.com (mail-australiaeastazon11022090.outbound.protection.outlook.com [40.107.40.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73A7606A31F;
	Mon, 28 Dec 2026 09:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=POc3TNOr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RgfrGS9T3T+f0gYBK49x331sl2kuyhq9MD+MMa9SmUCep0rezke9350W4wVMmqYT/E6LjDe3zPdw86mR5oECFQQY66H0+iIXvZhCg+Pbtsjg1TtrBPnPAf6jfu/PCBf/5K2PEJXQFHYp5Lp1NHguXLFmZ3wbNuUfubg44J1sltZoGcixAEMG4B/RjuuL2ebjqVl1Pc36w2rEjcI3UF7IdBoE2JKRHN5HcEUS0wGJuRp1Kz8oZNepCrXBaviYD6tHsS3l6wLqY0ei7S6GLOh9J+lszuE4/PjwULRbuOCxLNhRYA88bj48MnVqoJJ5OOPpfcm8/bYnwfrf+6ajQ3i6hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kZS/UCA0GL2QkoBirBtyNb8QnT+BGcw1LVizJDLxnXU=;
 b=P8ktiQNJVazJF6A5Bo7B9JzdQiQVzs57dfJTWtH9RLHo4YGJ5tgM5aajpXCDpDbMNQt51uFWoPv2nYycZUtrwoKaqmfzDwaFceKyK2p3RJvLHzZe6CqLFxzfmCxslj/hDBKE7c/tDdk1mn6iq5bY6yN84S6U3bKTpeOnLKqNDIrO09hHWrnfRW1KxVeOAaHPPBwfAgvsfRZ6VfIVuZsfA7HxjvOfa3lK6soGXEKqNG+6im/kkxMDXCsprrdyjrejydkN/iAZQ3ia76RgYBBE/tuPU9cOHYUHIltQnuTOLUKVM+yf5aVvA5NDOaJGX7IaKPloekY0TkAnYg9ITB7HhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=heitbaum.com; dmarc=pass action=none header.from=heitbaum.com;
 dkim=pass header.d=heitbaum.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heitbaum.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kZS/UCA0GL2QkoBirBtyNb8QnT+BGcw1LVizJDLxnXU=;
 b=POc3TNOrj7ZH29eLEmbgspXol4aVhdMuRTMUkvI965auYiPimz26nmQL7yuXfjqYS7nHd0bSDUkYc3zkMKV+ypCJPXt8qqlULPT64sdak2kKzpyOHuOWNZijY6whTRUlVEFoRS4XJbHeaAeHTIX2w+W13RT9ODLDdhSdb0opNfrVH3/VaUx2oqSI8mzqJF/JJNDjlDcvXiAn1pIXYTNn3zMEYGNgPSYiHCwCmr6lfi1eVPibxR86jGjwqtibNP6yi8isRZJy3J3JHqBGK/OyF+MTi5/jR1o4tUY3yNZ5iMDpWhx+0ZdCzFVkqgO+FQ/J/uDpmq+XGbZtaAGWS9euvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=heitbaum.com;
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:369::12)
 by ME5P282MB440030.AUSP282.PROD.OUTLOOK.COM (2603:10c6:220:29d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:26:11 +0000
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777]) by SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:26:10 +0000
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
Subject: [PATCH] arm64: dts: rockchip: add an overlay for the ROCK Pi N10 bluetooth
Date: Mon, 28 Dec 2026 20:25:51 +1100
Message-ID: <20261228092551.8527-1-rudi@heitbaum.com>
X-Mailer: git-send-email 2.55.0.windows.5
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MEWP282CA0206.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1da::6) To SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: SY1P282MB6587:EE_|ME5P282MB440030:EE_
X-MS-Office365-Filtering-Correlation-Id: c198eb30-997f-4304-9101-08df64c49c3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|261223233116899003|376014|366016|1800799024|56012099006|3023799007|18002099003|261102123227099003|261026121527099003|261021121427099003|261022113327099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	N8niw0JPm/3Y64bQygTGwNfGkvWVqkX3bUI6jygBJyifn+tNyUXI8p6N0praOs4Vi+GLkft8Q2r6gVK47AODtBHKf52J+MJxCULA+LZbV9l3ra/JVgZe5x08U/P+Q1423v4aGxI51MAGMJMIhYSznNvvEZ8rbPIqEf0V8cijhz0N/efMdl/lqcR1un5e8wUOmz3PifGX9NS15dOcUaugw3HlvjdyuegRj/FDiVEjGkctSSqhv9PImXFTUG0IV2Srg6AFiGVeVx5RhBkb0XLXOpEqqqxAl/JQhwMkgrCHGDq/MwTxIxflvXpxOgr0tzRmyLJYQ/gZ54bwCMRByMcLC4wQkvz8rk11P8Y5BR90CYlShgmowkX/FHVLLbZGVyIBoOk3hUj1z3awpm/BRm+A0m41+QlxUH2gyyE/K0tvUGChFzfOKIpC1dnjNa5rp6//ESL7hVp5ZO4CIDA7VMsWNnEZVCwQ9uvNqmZLIxGGXm437duDI+zPrrHAWPBlP0qNtTX8XXeVPgIlzIthWH/GhrW02Zi1Y1VMAyeKo5AFF2afwjA74mX0OMXesDgM+37IUSSoIw2CWGV5kD/bHtXxUbOeuvw+sao5TShLMntlIn0HFFV1KP0WOZQQMA71uoFKnUNAe6iuF3hiMAp+nZE9AQasgNIzOBIawwcUMFfju9Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(376014)(366016)(1800799024)(56012099006)(3023799007)(18002099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022113327099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tQZdE6RH6JbGZteX/5uynmLtNdWxkFPufCIu961NJ4O+t6xMw9EWBQaT8vq2?=
 =?us-ascii?Q?k3T+6JCL4JbNHG83YpFGL9WPIDI8EzV1DhJ8TgEpcjx8UmlrDsn25MluN6ci?=
 =?us-ascii?Q?gPBpkkDvRZ31s0Ky7aQfxOtlzBv6jPDfCPQyftZwBeIpt4onZtnJKE7Wx1T0?=
 =?us-ascii?Q?6KXv72WRIpmG2ElPeFJ7gf1vW2wqkmvMEoCTZmkcLUh9y9eGA2YUYyLx2Bnr?=
 =?us-ascii?Q?GbNqfJJo/EXI3OqccYocVy9ofhvRyEuKdU8ChBmMUpfweSzQxWRLz+mxpGQt?=
 =?us-ascii?Q?8cnJEqpd/UWqc61v5zZjI4g1xStCx7pz40tv2ENYNVJQjBuHiItO+QJ05VqC?=
 =?us-ascii?Q?NBcJ63RUExW1hf/Vk9xB91Oircoz6Tr1l4cXNEpfYBM+Enb4OsQ0riFFrNTz?=
 =?us-ascii?Q?HLRjAbVmPnWDAkY2hj+IC6+pPZcLCb1FLhWo963Gnf87eGmL1rz6UVbVKIPn?=
 =?us-ascii?Q?3cVGcHub/pGP7wAioYiXHO+IN4yz/spwJ9SS6kYi8NXNSum2JfcftuJpQlgM?=
 =?us-ascii?Q?thPH7UB93fzuKERvWIKRkAJ09hF6ojNQcmVizjkese5BcY1b/yDCkfPd2it/?=
 =?us-ascii?Q?FDZ9M8Rpi9BOHQnCPtGA8BtgUH2fVeYBcQRNvF/7MKoav48EN+oOZlwrga4F?=
 =?us-ascii?Q?hqi3/koT/oqySoC9fbq7ckO+YtlTSlyRgvDVTnAKTxAysUgI3yr6sBJPodWd?=
 =?us-ascii?Q?IhzrrifsbvgFmb/nrRmYilJjV5cbg95aghS93vH8EV6ipZFx9noczj28BClG?=
 =?us-ascii?Q?zlXVLrRnFIOWfIu6rF+WNM7FHekActyMOukqvjcS/aLrnUyfmCbv/JJN26Va?=
 =?us-ascii?Q?X4dtsocXXtu84KQ8vAU4U2DDK7bfRym53yK94TjybABBdLCqMcvlCL2LyG3E?=
 =?us-ascii?Q?24ZZfDaN2I5f6RIvb1ftWUmTRzDXzhlPXGIsSzss+t8otUMo3ts46ERZxKgT?=
 =?us-ascii?Q?zK1wh6N+txOI1+sypG8ubpoqNvgD2mR6cDUf3XcQHz3nWaoxgSAKcS0imuLr?=
 =?us-ascii?Q?6MFutvabBChDJ3uVjgk13lv8WIu/2KF+u1l4V0w0XaNoSRPy+BklgM5uC2jg?=
 =?us-ascii?Q?DuTU9HvXiuHOH6kVGk7Dxznn918upvtKmraU0tiGjOib9oO7hHbbo5uCW1+Q?=
 =?us-ascii?Q?pdF7K+VmM6CcHOHbVpXcg60m79qPjg/7ivAv0oxXL81aIdfrkVCEacmOFYNg?=
 =?us-ascii?Q?etePVEeDIDI/zZLXylJxXsZOr/kyDpOZcXZBsIQaxA+y2luAOfaHwXZW1/5i?=
 =?us-ascii?Q?MkBNuJ/5J6EVUpSQoEHM8a0s++P3QXY3Puo/JtH8yUaIQVpvRs+mwglMlGpW?=
 =?us-ascii?Q?qIZUiuvLj7vYwa5vhSNSoiC6YcqHpCzGP8eJ2wT4eY9zx0X9DzuEZx18SRPx?=
 =?us-ascii?Q?yj8WnWOB5aMg0ew2ZVZrfURP8co0NDYEDUYteOW4qjKae3UCnZk2wT3l1LUB?=
 =?us-ascii?Q?ne81iQlNKFYWNFTjY4SHj8ckV8yJEaSYKZEJ1p3vcfJzR8mkjkElD5lCnUO4?=
 =?us-ascii?Q?lyB8y7lAheNZjn1iwCM23zDY96Sp+tzEuTxBZCp/t9xXO6WfwyiKFD0w4a6A?=
 =?us-ascii?Q?B1kkRC/bjB200z6D6EtS3SytyWlTGd4niVn8MnlLuK5tyMHhGvbNkVN1lynh?=
 =?us-ascii?Q?rInqaHjH2MDjFFEY1ytWdIclbsi7pURDkdPUhRHenGPk4KW6WbFwxVIfbOMs?=
 =?us-ascii?Q?aHvO6Haw/getQDq1GuroA302qIFeWG8tPGbu6Nu17hpbqP+A?=
X-OriginatorOrg: heitbaum.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c198eb30-997f-4304-9101-08df64c49c3d
X-MS-Exchange-CrossTenant-AuthSource: SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:26:10.8564
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 35ffebb5-7282-4da6-8519-efab29b0108e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nTUTTd9ucNoBeOoJ3VStf7jkE0N4Z97Rb1gD9cmxq1OAmT7Tn66xBI++tMYmBXSo/OPdzvy5Xa90RB40ZTX33Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ME5P282MB440030

The M.2 E-key socket on the Dalang carrier takes an optional wireless
module. With the Radxa A3 (AMPAK AP6398S, BCM4359C0) fitted, the wifi side
on sdio0 enumerates by itself, but the bluetooth side on uart0 is a serdev
device and has to be described.

The module is an option, so describe it in an overlay: the uart0 RTS pin
the socket routes to E-key pin 38, the RTC clkout that feeds the module's
32.768 kHz LPO on pin 52, and the control lines, which reach the socket
through the som:

  BT_REG_ON  gpio2 RK_PD4  shutdown-gpios
  BT_WAKE    gpio2 RK_PD2  device-wakeup-gpios
  BT_HOST    gpio0 RK_PA5  host-wakeup interrupt

Values read from the vendor device tree's bluetooth-platdata node.
hci_bcm has no bcm4359 compatible, so use the generic brcm,bcm4329-bt.

Signed-off-by: Rudi Heitbaum <rudi@heitbaum.com>
---
 arch/arm64/boot/dts/rockchip/Makefile         |  5 ++
 .../rk3399pro-rock-pi-n10-ap6398s.dtso        | 46 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3399pro-rock-pi-n10-ap6398s.dtso

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 175c788e698a..40f8a75f5f41 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -92,6 +92,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-screen.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-sapphire.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-sapphire-excavator.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-vicharak-vaaman.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399pro-rock-pi-n10-ap6398s.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399pro-rock-pi-n10.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3528-armsom-sige1.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3528-hinlink-h28k.dtb
@@ -309,6 +310,10 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-v2-screen.dtb
 rk3399-rockpro64-v2-screen-dtbs := rk3399-rockpro64-v2.dtb \
 	rk3399-rockpro64-screen.dtbo
 
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399pro-rock-pi-n10-ap6398s.dtb
+rk3399pro-rock-pi-n10-ap6398s-dtbs := rk3399pro-rock-pi-n10.dtb \
+	rk3399pro-rock-pi-n10-ap6398s.dtbo
+
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-qnap-ts133-pcb-13.dtb
 rk3566-qnap-ts133-pcb-13-dtbs := rk3566-qnap-ts133.dtb \
 	rk3566-qnap-ts133-pcb-13.dtbo
diff --git a/arch/arm64/boot/dts/rockchip/rk3399pro-rock-pi-n10-ap6398s.dtso b/arch/arm64/boot/dts/rockchip/rk3399pro-rock-pi-n10-ap6398s.dtso
new file mode 100644
index 000000000000..8da2fe1af3ed
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3399pro-rock-pi-n10-ap6398s.dtso
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * DT-overlay for the AMPAK AP6398S wifi/bluetooth module in the M.2 E-key
+ * socket of the Radxa ROCK Pi N10. The wifi side on sdio0 enumerates by
+ * itself; this describes the bluetooth side on uart0.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/pinctrl/rockchip.h>
+
+&pinctrl {
+	bluetooth {
+		bt_enable_h: bt-enable-h {
+			rockchip,pins = <2 RK_PD4 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		bt_host_wake_l: bt-host-wake-l {
+			rockchip,pins = <0 RK_PA5 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		bt_wake_l: bt-wake-l {
+			rockchip,pins = <2 RK_PD2 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+};
+
+&uart0 {
+	pinctrl-0 = <&uart0_xfer &uart0_cts &uart0_rts>;
+
+	bluetooth {
+		compatible = "brcm,bcm4329-bt";
+		clocks = <&hym8563>;
+		clock-names = "lpo";
+		device-wakeup-gpios = <&gpio2 RK_PD2 GPIO_ACTIVE_HIGH>;
+		interrupt-names = "host-wakeup";
+		interrupt-parent = <&gpio0>;
+		interrupts = <RK_PA5 IRQ_TYPE_LEVEL_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&bt_enable_h &bt_host_wake_l &bt_wake_l>;
+		shutdown-gpios = <&gpio2 RK_PD4 GPIO_ACTIVE_HIGH>;
+	};
+};

base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.53.0

