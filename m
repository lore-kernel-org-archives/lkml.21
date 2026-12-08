Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718986;
	b=Y4ZEYdbZ5mn+QyIRGhRTn6/vitibUl0kPbpTUSutP2NbyeOr7n6Ku6QCO/10buCDqp8I
	 ikxPXxMXN6Kmoq1/F1sgJaCrFPZRYeZK4x4WDlUNG2qMGSrDhCll997fNVV6FywkzJ0xn
	 0pD1rveg3k5+XMQR84eW2/5GksRVqltKjWzDsZJPcWFpCXbr6Jx7fmVB6jZZKTIr66xvT
	 QANi6oTR4fEnqqOFLNY8eMz720IlQwifA0+R0lmg23c4rqMJtDUl0r8gC59TSMvBlTpTK
	 FNmhAlEXe+K6hmyl070XWhfyxbujJmTdCbiNj1t832/WFDOzwTE125vSpiSKvUhDZug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718986;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=gr1moW9Uahg5ByHEVjIls76MhAErXZQ1Wit6sjlwgVc=;
	b=DHcZAy7YHBb9liVx4t2WkNboJ2bFgnN7ms18NURv4GtY1KDvpJqA1sg/5TR86wTIunJf
	 3L6U5jsYqQt7TyF0J9OyUcoe4CQS27uT7MM/TZ7ekyMxE4bIPRWMtur3+3OBv/1EyJMtU
	 IZeKbKdEV3hA1OZ0FvDS4AeTGsTdBsrLe3kUR28yLD6ur4yTPDBenrkBXexo0GbqdbnRJ
	 aeoKKhBYsQkPpumAO4NyRcTOxsksIN4Ec8ukXF5W3z/fyOli42dK4L9XoBAHqaHGt0x1x
	 BakaahNSBvVaMIlgUSJZTpOedywaURzO02daPHcT4pf9iYfb1m6URUemvlHbFCevSBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.99
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2099.outbound.protection.partner.outlook.cn [139.219.146.99])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A91C606A333;
	Tue,  8 Dec 2026 08:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A91C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=g9nsbpo2mBrTLdfK5ZXkI82P9rtmXWUaZF1nvN94pDd9JYVYm/bjP4GuxpDUcFHVZaW7ewKAk4T1LXk2TPSNojbshc3vBLNBfjN8nMZkscRVQzdWGVrtBr7mBXBhry+GJ6dOZZ3Rnyu3MFe0ZaHklZ+DGwBmJnN1E/O3IYDVzHGcv2TGeVKiY/rrEnKxs1oamm/k8ouiQfAvm8HIIrqyQyncSc9l3nJWtXqc4a6CEKiS9QJ1AfrfT5eMteTFp6W/d4etBuh1ySbrDIBfSn6K5peFTBnsIX3k9LWZp3owCx4UPElzN7XcsVqdRGRNBgzGsrih+113rJTAfL//mm96KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gr1moW9Uahg5ByHEVjIls76MhAErXZQ1Wit6sjlwgVc=;
 b=KrNX7enxHK8QQoZwW5xufdDOP7ta8OX5xLmB+is5U+BF/+7K0JN0qOXJbx+leZf77oAE7l/bnC0e7fCLR10SmRrWAsRh+LKviqNihQYRMQOgo7TquzhazoOrmxRm8RqGlbQEMKgyzIatK3F0Lazp8/qVKrUw+gq8fJ8zOGKhbKnFRcKmPvHjh9IG5W8uEW1Iu6s8Cw4md/s3St5udnH9CHmyLCqUevorqR8esE+EJg69s18gNhUOUr2M09qjwBKTCEi2fA3hpPC8zk4RweD+UHKVUuLJy2qk8c1BHCJBjvFHt/4HIW8UtTA59lSyQ6iAO4Z50BirC05ol47y6NuKiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:36:05 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Tue, 8 Dec 2026 08:36:05 +0000
From: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-edac@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
Subject: [PATCH 0/2] EDAC: Add StarFive JHB100 RERI driver
Date: Tue,  8 Dec 2026 16:35:56 +0800
Message-Id: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::33) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11)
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f1287af-25f3-4551-df1b-08df55064c97
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|52116014|18002099003|38350700014|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|5023799004;
X-Microsoft-Antispam-Message-Info:
	m5Dll0iMPc+l8aka7YYZpP2jKqIS55kInvXPsA2DC8f5i05IfYYFZpMU2RQVVuH93zdjSzA4huu/HtJNsVCncBBWxShkL2wDDEfq+k5KuaicCPddkqOlz0X227vnCe3FmYHw2LYRhzzZPHqaroQHu16EguofQF4m465v3LmSlb23nd1lHGivrGPcUyLuPI+Njg8frTQG9f+47lSxSHGhj250ekufZeMaRE+gCxwyq/R4l1EWbOyh7sVGTIVrEHE9d3MxAJQxECvah80RyM/7Bx+u5x7OTVDJJ/F5mpmpfAznKnJ2MZ3Mb+AXn9he37mfOm3pj4NLiYVX87uq/2CmOoRvBX5D8HqJWMhQnuuXi2S3qMukSB84M9hySD7rm/fTsJUrVXOS91gOw/hI3ExxTrKaPqdtO09Nn+69l/I9rZHE1RkN3bBlVUKGZVi2bcm38KSIgljt24F+xK9/1ezbyNnuX+Yu8oGmRbZQ//w088wSnRbftQy6Pib3lupGyhwQDrhAotzQwqnkrWxMRxGpRftB5opN4duw92QnF6RSm+vL843+gioBrNuiPAFZg6rd
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(52116014)(18002099003)(38350700014)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?R7wOPAc2woMgAn5HoS/7Ikoyp+OZVhwm+RqmW1TvPhZUBEof/jBGU/Wyizw8?=
 =?us-ascii?Q?b5YAN1N7ZCt+Lim2s/YEWF9efGp9H5zyRq8K4gErNhfkqQeFcv7aKuLh3yxn?=
 =?us-ascii?Q?ahPQ6AJaQGnMucwlfB+XMkTVj3XCPJWHutNdDH+ULgRkvEujbPN7fFDqM/rF?=
 =?us-ascii?Q?XUtq2XSFDMaRhoUkQyUp+jv7xp4xCboM9y6DLi8Opbxqhz5N0Lh/nwH5fNfU?=
 =?us-ascii?Q?B9Ph0sG11eS0OPM443hQ90UNUTwHX8zeF4W+j8b22Gg2/479vNwiB+goupcq?=
 =?us-ascii?Q?FwHkZs1DlUndE5di/fvX6RB0eN3AO8Hn0+VNLSZtqrh3OmVKytjFe/+fx3Gh?=
 =?us-ascii?Q?mloudQAfSCoZtxbiFypNC7emIquQTrw0mLk3w2yQ5lyACYktL2QityouMJxk?=
 =?us-ascii?Q?/tWsxZTmY7WR1CESZnnaqNBlBGTV+Y2VsqKZVxxarz/vlLsR4CuAhNEN6IJD?=
 =?us-ascii?Q?uUDDtv8TCU/RPXZj75rPyng3mNUndSGC7Y3ILtWMQMgg3FsPomJxBgEFX8Mw?=
 =?us-ascii?Q?20R45rFQtVJ93TG0LOjZa7WqmSX1nwVfIO+gPEZz5FiwDxvOgVadHpjqg/CB?=
 =?us-ascii?Q?aBsPCOJCrI3IAn3xjtb88xC6NS4F31Fy+uRSeuoik+FwVXgpeMc0IzfOZjrp?=
 =?us-ascii?Q?JxBmvsCTBbEUZkLQK0wfralct7Wt2N1UdaHXFzeUMRYOFsieysRO7sm9hZKW?=
 =?us-ascii?Q?PPQg/47b+t8VY15j6N6JmNSz2AgUjOhKqoHnNOcV/+62qe6dwKA3rtGUmaAf?=
 =?us-ascii?Q?w4Cyhz006lc71JJDVU6A+DPtcNXLMcKVGd937pcTI00WSIgA0LH0rL4EnBqa?=
 =?us-ascii?Q?meHB/DRXYu1xdWXdZedoj1EF73ggAHdmRACaU+dqyCZr/zZlSuPnvpSKVTzb?=
 =?us-ascii?Q?6HfhjMdiHlpd3zNgeUzFQuWJ+RkKb4CF2L9+Wy2aSqWgE760x7iCAuVz79Hv?=
 =?us-ascii?Q?vYDN1de1ThMoWvKvWEGdC6SWAE2J1apY33yFC5wUV/brO0KGLtD0ka6meCpA?=
 =?us-ascii?Q?NOGXtOaok9KGwLJEBV+ju1JgUIZnJgs14Ad7N49L8DYREoE48tPLfljQFAaw?=
 =?us-ascii?Q?+bFtIYJ90YgiNZAep3xjzDGfqhCP9EzeyYcmORqwQ9BAPQ27ZaAYeB6OOSGQ?=
 =?us-ascii?Q?6avl7fZ/RnHKUKTugsVP8QLdWMpsbja1VnQdA2PqvzI9qrORa8f8dZVzBbdP?=
 =?us-ascii?Q?zKFjGr+edJqLLsdppCMQdPJsuVnus1OqUtJ0IDHOjh7r2JeNtT5amsz5AUX4?=
 =?us-ascii?Q?5B3WAyBn5AbkIhUdXewpH9zO35/u4OQCEDqeKggppGQrTK5X3HBdtSoAJ3H6?=
 =?us-ascii?Q?YDi4p+IYtDFjCs2ZSKvOszE6L5mwbnH1soGKArWFgZJb6Ir4a37NTuveXJza?=
 =?us-ascii?Q?1Oag0+z0QkLfxZRXcFwbmBmjhkaoDRADJg9rlMVba/TNbcWGFVbnZwAEzJj1?=
 =?us-ascii?Q?Vvy+EoPFmYZq7179zLatNZNhhE4wpC9dIh9FOnESR1PLAJcyWi4vxyXgCh1+?=
 =?us-ascii?Q?9CswkWy559ljAdb8EqF94ZYc/HiZiFWa1wt13lQVRbnFx6Y8WhivbLYU5ont?=
 =?us-ascii?Q?WhKTWordjuMhTg+hKufc9COrx09ydPcOHePhZu5SX6gu43M3N/CfHwH/6wyP?=
 =?us-ascii?Q?TBtTJ4g876sj+hbnn1TvnCGGOqIZFIgmnXoZGQJcqP5M/V6FQ55ujr3jUvRa?=
 =?us-ascii?Q?TIpxb8YqbbyItH2eLhIWYpFdKstKMHCzqfjSKNrT1wFdGTyDeDncNqTMMslK?=
 =?us-ascii?Q?4mLS6pDOrG5Dw0M+41UL+irb3Q1dNoV1zmmdVwi+Pmg7ez5A4pf6?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f1287af-25f3-4551-df1b-08df55064c97
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:36:05.4924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /y53yn/KfAvwMZz0HVp26DbexL7M3NlpI/u5wKtaWfzkwkwNz0cACclDNSg5sFhFb9TFQkCFRv8AyTtckAgX26kqOhoC8cbSNLkpEPFhO3lvGlVC7VH6seWbgchrs/Pz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0756

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

The StarFive JHB100 SoC collects the SRAM ECC and datapath parity errors
of its partitions in five error banks that implement the RISC-V RAS
Error-record Register Interface (RERI) [1]. Each error source of a
partition is wired to one error record of its bank.

Patch 1 adds the DT binding for the error banks, patch 2 adds a driver
that reports the errors logged in them through the EDAC device interface.

RERI error records can also be handled by firmware, which then reports
the errors to the kernel through SSE and APEI/GHES, as proposed in [2].
That depends on ACPI. This driver is for systems that boot with a
devicetree and leave the error banks to the kernel.

The JHB100 devicetree is not upstream yet, so this series does not add
the nodes for the error banks.

The driver was developed with the help of an AI coding assistant. It
proposed most of the code as diffs over several review rounds and
drafted the changelogs. I reviewed, applied and built every change, and
tested the result as described below.

Tested on a JHB100 EVB1 board with CONFIG_EDAC_DEBUG=y. A corrected
and an uncorrected error were injected through debugfs into each of the
records 0 and 3 of the DDRSS error bank:

  # echo 0 > /sys/kernel/debug/edac/reri-DDRSS/inject_ce
  EDAC DEVICE0: CE: starfive-reri instance: reri-DDRSS0 block: DDRSS0 count: 1 'Manual Error Inject CE'
  # echo 3 > /sys/kernel/debug/edac/reri-DDRSS/inject_ce
  EDAC DEVICE0: CE: starfive-reri instance: reri-DDRSS0 block: DDRSS3 count: 1 'Manual Error Inject CE'
  # echo 0 > /sys/kernel/debug/edac/reri-DDRSS/inject_ue
  EDAC DEVICE0: UE: starfive-reri instance: reri-DDRSS0 block: DDRSS0 count: 1 'Manual Error Inject UEC'
  # echo 3 > /sys/kernel/debug/edac/reri-DDRSS/inject_ue
  EDAC DEVICE0: UE: starfive-reri instance: reri-DDRSS0 block: DDRSS3 count: 1 'Manual Error Inject UEC'

Afterwards ce_count and ue_count were 1 for the block DDRSS0 and 2 for
the instance reri-DDRSS0.

The name attribute of DDRSS0 read "Port 0 Read SRAM ECC"

[1] https://github.com/riscv-non-isa/riscv-ras-eri
[2] https://lwn.net/Articles/1096717/

Lianfeng Ouyang (2):
  dt-bindings: edac: Add StarFive JHB100 RERI error bank
  EDAC/starfive-reri: Add JHB100 RERI driver

 .../testing/sysfs-devices-edac-starfive-reri  |   8 +
 .../bindings/edac/starfive,jhb100-reri.yaml   |  68 ++
 MAINTAINERS                                   |   8 +
 drivers/edac/Kconfig                          |  15 +
 drivers/edac/Makefile                         |   1 +
 drivers/edac/starfive_reri_edac.c             | 654 ++++++++++++++++++
 6 files changed, 754 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-edac-starfive-reri
 create mode 100644 Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
 create mode 100644 drivers/edac/starfive_reri_edac.c

-- 
2.43.0

