Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.150.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798354553;
	b=1oqVtu4qutzFdhBzi4xCiEcOKIj+qBSlAQSoBnmXyLMr7yUqsEoa8Uh4cp2H/Nn3MNsU
	 FerRl962hzgjjheVWrDsrOzRdcj7ymsT3AazH2ZZ7snHiV8iIojW44ThRrq/VqOS1BzK0
	 RTk4ZXgkwMBMPzcbkn1Uy9NHleF7zjCEYQXZbegiTqoRGeui4Dk6J4dMZljPNBMCAFoVP
	 UNTGlmngRGGfXiggPWA5s6mYaglVyOtPeAyqEaH7pkPF5OV7ENNrno/zSHzvXJscFp+at
	 QVrndxCxCJccHYnvR8iON/BcRbKI078oX5HninzscGdvsRhQaxZmx0OGbQiPlC8kaLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354553;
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
	bh=qlWmKWfWowFTUFhVujSHEet9u0TwA2TvvUobzyDsSsc=;
	b=zqy8tWLptg33wgjxuWh8A7S5T+J2Y8nR9ClgWy3Ae7bb8YJb6zsvzxzP0aSCpkolN3Bt
	 N8mCA23uBZN14D5dlroosfEbPAOJRwGSiJYcbMJIXqj84Xd5j1nrNI/hxxyRzgFbXZxwe
	 NBrz053UiICKeg8DnBVod1RyBZfOZty/0xSclLCw9R4uUcXOH4nee1U+jDoa8voBQD3Qt
	 m9Ecl1QZPn6JJo6AKZPwC1fbD787uZ2Qrfku4QOn2KJVK4xrDRtB/9cSyUq5tfozBK6Ws
	 PxOa4wVigc4MBtinc6UNtEUeqeH8phTy14Tmt+mp1jVJTY9vm568bu4/OifGemyvvbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=heitbaum.com;
	spf=pass smtp.mailfrom=heitbaum.com;
	dkim=pass header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=NYxWpNOW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.150.93
Received: from SY8PR01CU002.outbound.protection.outlook.com (mail-australiaeastazon11020093.outbound.protection.outlook.com [52.101.150.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A3B606A32C;
	Sun, 27 Dec 2026 06:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A3B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=NYxWpNOW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZJhIrSbcLfSIXf8gYUjdvz9xNFkGwIb1PhEYQZtNE8diWoXTkx0ZHf+W0gDBkhoCf4MC4twvvkkbC6w5f4NxrzGxpribreoefoKVwBJYktyM66SXepF1pBeB0I1LKo6PiQrMXedYSQL2S/JNPC28HMq1rv20jNLloGESbDSAyK9cocf3lN0OErDsYud1e/i/fRvUe4kAwlcAAQgFLokYRqlbIWvYLF8nb5oo2ro0Wm1sVK2bYIESsy/RQ1ROZKyRKCDZgakHj9PXH2PLG8MIc58NPOroph2rDthfFLl/djo+9Jpp0Hfo8SgJQ0w8pw46nHy5wdq2BArkBNLE1BpkKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qlWmKWfWowFTUFhVujSHEet9u0TwA2TvvUobzyDsSsc=;
 b=vKxPB1UkLEpfQgVenvacMy8/iNVSRbERQq2yRsNdOnJ5LsHkDaU8ccHLkY98UAXKN+L03DkHOB7tFfDekrY/r/B3tN0CW6WPSXcZe5hs5PTP1CWzGb7yXtMcHUJ/6+1Pb2904DXUWCWDZVghHqWaFZQVvEaZ8a8S8yrSWgnFxIsnLIZctpoZg9cwNZRVg1fkmsI4sZpX5SN+eIm0bMzOLXSvoST+4eiwAKAozbMit1NNNXW+xzYj4fRVHDukGWwICUAMxzj3rkBh8Vgz85Mmfpvlx37Lceym3WWtK/paWZY1tviXgrn+QiTv2Ow6kWdNkJ70r8QhhE7ZIGvZBW6d2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=heitbaum.com; dmarc=pass action=none header.from=heitbaum.com;
 dkim=pass header.d=heitbaum.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heitbaum.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qlWmKWfWowFTUFhVujSHEet9u0TwA2TvvUobzyDsSsc=;
 b=NYxWpNOWKJQVMveizXMYjPG6lKswQs5xQmecE4eSNu2YFeeLgFLvVz2eCDUyRqPdc/XHuBdhkop83JnKL2spfDR3Itz6Ialnjxj+L5V2w+SYOnthmgDAhQMPYvIgJAnKCL4dCxtxWLU4y91svBw8nbNoG0UMpwDGxTBtlLnOOjJ65D6g+3snFpW/Rn6IvkqHqKA8a0lgySeql1qDx/MiJelEbL6I+VNzPRjOzUJtR/awuptGaeA/2gZmEyDVntMyX0tnk4F+VC9XIkhnULQF6b2HD30N5e6MpAF7+TVC4XVgo0/Wu2aBegNE5Hi+Ac6cbjymv36G6w04/e46vhu7Cg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=heitbaum.com;
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:369::12)
 by SY5P282MB4512.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:271::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 06:55:46 +0000
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777]) by SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 06:55:46 +0000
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
Subject: [PATCH 0/2] arm64: dts: rockchip: rk3399pro-vmarc-som: core regulators and npu
Date: Sun, 27 Dec 2026 17:55:23 +1100
Message-ID: <20261227065525.1579-1-rudi@heitbaum.com>
X-Mailer: git-send-email 2.55.0.windows.5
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
X-MS-Office365-Filtering-Correlation-Id: 7eaa00e6-471c-4ace-ed0b-08df63e66eed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|261223233116899003|1800799024|5023799004|56012099006|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xuD8Gc7jwhKmptgsnP2FO+6zDMUK7drnNyA61o277PjiWUBsBwFz8+/tOZa7wrSLArSR/gKBZeZ7QyZT1qr68VJkqif+4O0sO/ztmtBD4S2DtjOUlHwcstEvuJnHQ6qPnpYxSOJp8E3sk6WU5mbHDhSotQtVF/5vPqEfX/z7owP7je6e+q7qrViyeuWisQyG/MltBJH/ha7q+F3AzaobU+FeF/x04RYmJV4xcEPIRzyYamgVlABMYRjNruv5EjG9DZR3sNj+Ip7Z/L6Y8qxHjgraWzq5R9nd3AQX9wa90G8No+eH13elfuEllrr9HcN/BC3NlvJBlB7Hjid7tPsO44MWdhTok3xxbc42Oi3O7Cr6+9d4MpGQoqqKyXqPV+p4HmTCIF8F5GMapGmuTITiGwiXqD3pDoKyAuA5m35ev/ouNijRP7lHoGJKkHVZcXo4JfkDpLrHW5amJCGCMrBJFBX0arAIhVj/bwUxvyZ10rgs2qMI4P89XSKzprIrLRQAOi8xO/nDNErIuHMZZ8tbRgdVbrFv8MOm/ecdve6KC6i7MkUTk/mYvm9nKRMpj0kDhCYos0yW7b3hywRaNMvgmyLLjfCOUvoLJUocmHdmx/RHYkDMauYa/0hyictbTRdHEd22qDbivhPc23+xF3jIaJ76ru+xgZx44c0THf7Doxc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(261223233116899003)(1800799024)(5023799004)(56012099006)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oWTr2OH05Km2xQHnTsIQ0zf62vT0HYlA5i5BwegOC1mQGuH8cnwQt4UGcolJ?=
 =?us-ascii?Q?0IPJEqyv9AiG79A7XgtOUjDcitSaxvboSQndUImvZkr/m0PVfLXUKJ/um7Bm?=
 =?us-ascii?Q?oU+6pbqWgcwvO9EIvcg6C5ttXhWaPNj3LQMmbW/S1DviFRou0sMsZoM+FW3Y?=
 =?us-ascii?Q?os3aZc+tMxiAyxIH9LpeyslKkHGwQAb/gz+x+K5Knl0UqpHlqGwP7qX+dH4z?=
 =?us-ascii?Q?xGbBwUUbl27k8cE4EjjWZ+wEoi+ihXfKnZzch5uAQMFECXSZJsKamiPtErKr?=
 =?us-ascii?Q?HvQXtRPWU+NLYsvjD1bswiFW1xPVJ0MPPlj+Pg+kzOCZUdaDSgHhjrO1FuGh?=
 =?us-ascii?Q?fGFmgosvhGn9VTUTh/68SQGPUS0Ht2++4zhGnJ/GcgzTSo7WjOBqXsRLVVDt?=
 =?us-ascii?Q?aIhrXi0DV/2LcVmpeN/140/MYSUgwIVYtcHyY4STTqIg/KjgDvhCYhpiWQzQ?=
 =?us-ascii?Q?R70m2Ovg1e6dBbYr0BnOHIiXFyQP0ELo9G7cecSlRIdKRqpkVdSqnw5r+KxA?=
 =?us-ascii?Q?YvHuTGFk0JD+aplUudpdBxv3n/ix6ufOTweiGoJIlHlnSRnNu4dGszfhO6QT?=
 =?us-ascii?Q?+902L3/metXQ3BKQXMxgY5EXqKbiHgijFvcAyNsnd2ik036h6xC986EE/Cgb?=
 =?us-ascii?Q?Mep67RKkdvvlJS4DTfoUMEoxbHzg140jTdRb6gKabzjehI9g2ArRk+s+ndIA?=
 =?us-ascii?Q?yI8BSNvHpda7bhXBSQS/FdBZx8HKPg9X1M2MAm2rOEQPBarngNbjxyV7aX0H?=
 =?us-ascii?Q?SX3590ZVUTU6ci7Dk9ONYn995YO/cd1YL9GSPw4Rqs5C5FOVmTHlX859/LZd?=
 =?us-ascii?Q?kWYfeuc5TubnoysWElsKld5M9MtgNT8xEVAHKELmN+Oei1BGw7J48SuH0hOg?=
 =?us-ascii?Q?FrMNkttH6kpbtVZwDjcG0dzkjYODqFBQRrMZlzOms2ybGibBBtwZxN4dgxC9?=
 =?us-ascii?Q?7zicU41aRfGbEXXtljfyfBoypQUYmGDV7duzO1muXAtzzQEQEqoJnC4vtlNJ?=
 =?us-ascii?Q?wgeaIhfHboQzvAGAjaLW/97aY1hgX5e2alWw1lDAuIY0A3Z38z3m88pcnrQA?=
 =?us-ascii?Q?nelfaky4JMgidyYa6sFhcGruRR/Qs3YVvUhDlpLSNY0Ehnf64GEMQurLDja6?=
 =?us-ascii?Q?qWYMP67R/S4rZ0zGOakZAsPXm8ubMo7slboD3Zgbq92x7bILtsw3MJv2G6do?=
 =?us-ascii?Q?hiWdS1X+3iY0L6afRUnGRz54PLIbwWjrilJkRx3DnGZWYMHMw9SEFpHnMvhx?=
 =?us-ascii?Q?WDg25xqJPeHQF6QHr72uC72bfVlPVPXT+BxbitmlMUYadOf/3CrjH6M0j10E?=
 =?us-ascii?Q?AQmzIlrwFTa/f0bOFZT+ZhJ1UA1jazhqDL/t7PWGUTzwiXI5zizsPSacvnEZ?=
 =?us-ascii?Q?C70zYtLhHUoyrFzVMRXLxEuff5K4EhzC8WwaSELBbND5dti7uW1XdlE4bDFi?=
 =?us-ascii?Q?LylMmTeh+z6QC/1+KdLRgN8yyGwoAS5pbWNc3dg/bGAgoqmyHV1FRRqDpydl?=
 =?us-ascii?Q?9HIjQVLDypuXhkj2+lPcCYJaMUD4PbA8/lFqCWn38yutDqluhcithvqPMxAa?=
 =?us-ascii?Q?WH1lep8YDvQIeoA+PHsb6r2+wuOe6SgDcD4Sv9Ia7mczwmeK8/hpZ/BJUeS+?=
 =?us-ascii?Q?Nf15Cm0GH2n+qwUBRum6N5ZKyuEcV8fvh7Xusj9r69d7aRGUUjzPrkABQf+W?=
 =?us-ascii?Q?xaJ9Iz7Fnj0uG1asUMzEt0vV1SxFsItmYVGrB6Nf8p8Zei2l?=
X-OriginatorOrg: heitbaum.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7eaa00e6-471c-4ace-ed0b-08df63e66eed
X-MS-Exchange-CrossTenant-AuthSource: SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 06:55:46.6048
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 35ffebb5-7282-4da6-8519-efab29b0108e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 27CJCHSR/LwHj7sDppZOm9g450cM+5nyeMdB31hHO9iMec/jk06kun9FXtCqPAIFdw9Gt5nw005oopEsnLT33g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY5P282MB4512

Two additions to the rk3399pro vmarc som, both tested on a Radxa
ROCK Pi N10.

The first describes the tcs4526 regulators for the A72 cluster and the
gpu, so the big cores can scale and the gpu comes up, and gives the hdmi
phy its analog supplies.

The second describes the rk1808 npu die as an onboard usb device, with
its reference clock, its six rails and its reset. This answers Heiko's
question on the onboard_dev v1 thread about who enables the npu supplies:
until now nothing did. With it the die reaches maskrom at boot with no
userspace involvement, and the firmware download then takes it to
runtime.

Patch 2 needs the rk1808 ids in onboard_dev, which are in usb-next as
dd5e3884d650 ("usb: onboard_dev: add the Rockchip rk1808") and expected
in v7.5-rc1. Patch 1 has no dependency.

Based on linux-rockchip for-next.

Rudi Heitbaum (2):
  arm64: dts: rockchip: rk3399pro-vmarc-som: add the core regulators
  arm64: dts: rockchip: rk3399pro-vmarc-som: describe the npu

 .../dts/rockchip/rk3399pro-vmarc-som.dtsi     | 206 ++++++++++++++++++
 1 file changed, 206 insertions(+)

-- 
2.55.0.windows.5

