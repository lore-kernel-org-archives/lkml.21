Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942328;
	b=NqBoBOqwukPc8LRyFBHztVNglNNiJf/kCbqYf2zQUlRXaVtjkki30QGqJExKg/PE+kZc
	 lIB5K4/IzrIjycebsumFHqACyyY9Bqj68BhWDVODft4DtaOHDKvBXgG1oNEqYBIbFIxDY
	 1pUH2h6WH3qZWXZfkg/8TZhK9PmW7HagqyPGeDO6QU0L8otay94FS5FZka0PW5Wn+9H3P
	 trPiMU2gV6eV2thO/bl28ru7g560l4axzbE1RzFHO+XZX0KIjVKOB4n4hYNSgTsGedono
	 z7rNbkgvcWIE4PMNhla0IRcLZSi4OQlSTU/rtoCTbB1w3hOmlygADNB/dCW6MbQHtyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942328;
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
	bh=bebk8HhxbPuBjIyKaYC7M0hu4ASKEo8cZ2xehAAuAtY=;
	b=1ChWC5aFWzQs42jas9aAXkwVrXxdihbVewT7vDUn5o59TUAFaKDOeWHODskfJOJp//Ir
	 uUxONPE3KIb/mpG+O4Y7desEcLfT8HLQWLxTD4DLyQSTY1QxTp375mf3Si1QKrmj8VBMw
	 lj7JwzBGhDpa5IrZLd2sgDOlH2NtkTTIUlJdYsEiblMnGdHTTncm3P1jVGNLKQO55c3/3
	 lby0xES/7E5yJC4UIUHs08KkEJDSum0Idx+f1kB42ToeQBKlL3wurAlPqYlRE6ewTdnnY
	 sAPn9YDihfW4qlrwJpgJYcDpmnSBSlPbOGKzQlGI1E6q/eVQZfPSr4qQs+TMNqpJ/7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.117
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2117.outbound.protection.partner.outlook.cn [139.219.17.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1DC606A33F;
	Tue, 22 Dec 2026 12:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1DC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=eEi7aQnJtYY0muJT6t9+viX+/qR4gG2uDoSg3NkmFvP1pcziid1oakA1uwgTZl0TEMSs1crVIDACJ5eu99HEncQFDEkettJStQ2eRu8PkchtHkuV61pKAOVJQF3kUNOXnQx8KmsmMGRkTh/qI23CRmxdv+S0IMNngc4CqaAP8qc1MDq1NRQhRr0OH+dsEFmlYAn970Dd0qr3S+MGVoA2ZMY9GGIafuCoMgNm5tuplWyR3rkNpdJmGUD4oGqnFJcKr1d4ZbLtH/aDoqD7zcjeKV5HxHAi7RbwahrxJHTzKb7eEsmkD4ZjY7ADvOddwqpTvBG//5n2ANkw2RhCMzmVgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bebk8HhxbPuBjIyKaYC7M0hu4ASKEo8cZ2xehAAuAtY=;
 b=H/0iD7kFdT3dQPzssDhaH8mdc2FuUKcaooHgPYAFL7CfP5AzShI1VlWDZq89UwYgHThmcWLYy+P/9lD1yqj5ciRBzHkhBqXvyGo/OfRKDTXQpxNw+85lBfUv+6MV5qNOhtuEI7JkoJb0/HxFhGJUUVkC4sZicIMMUE64gidQwGyMaotxL2+W7MrURAN8yIp/LRWG48Ai7pIzRtzUIHhmABWVQovJNSVKXTzHxOMSceuEHE1UmDxEBqUOt6ESlX4qP1+NwvpuouwjEREMEw2mBMcbHPO3f234vJ01lQnWqZdxiuUQj08nrLxK1lo5wTkbI+0BsCz6R0osXIhiTC8aeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0482.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 12:25:15 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Tue, 22 Dec 2026 12:25:15 +0000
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
Subject: [PATCH v3 0/2] EDAC: Add RISC-V RERI error bank driver
Date: Tue, 22 Dec 2026 20:25:05 +0800
Message-Id: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::21) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0482:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a3f5af0-388d-49fa-fa3f-08df6026a1b9
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|7416014|18002099003|38350700014|10067099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261026140227099003|261022075727099003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	hojg+9JbElSTINKNjLm3xRtwaw6RsiEYuPc7qcezLmdhTvxm/FK0DXljWZTj4pNdiAJNpi3OWiCUf6nFoINEjbcvK20WEVUgMhnyl1Em+o5QHidiJn2ye7t4hBhh3O1uxIfzvHMEU9ybPdtPVcagoXo+v29KreK7RWHifpUeq9x0mCKNLgjhAyMr1t4y3DSBwUqEIc/OChLKrHII++SHJjaylriWuH+xRwIzgRLlr0GTn88w5QutjIIJ/yBU+fl85iObi02Eq434MzsIBijq4zKk2FxV/aO/sYU3jscMYTPebBRKYuelsinBpLWTguYlRAEW92y5EHmJVP91lNYPYNBfFIDXssD3wglu/fq3a/xGqU87anOjXyF49kG5WKx9UIeTBMqXn0qXnpFNepOgAZ8pfynjBi0VTs0ZxxPT57hnkZ8mzssN6TYgYPQI39ZXaDaufEIImN/C49zB+T5Fq4VQEJChEX9YXuIe7Fp8pcRGr6B0rPDYG9zIyNAbMTxvp1VE/hraLhOR3cR0i/xEOZhb2wx1V+GMJCt/04k95i55n5C68jX1Q5F7S2abwt0V
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(7416014)(18002099003)(38350700014)(10067099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026140227099003)(261022075727099003)(56012099006)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?m50L99gr6Fx/ULvW8+F2huVLpVdv+aV64Zt7YZCuXrg1rvRBxpoWAIkfEQ47?=
 =?us-ascii?Q?tLGCJiHjhflDb2L+BmOmanQxYQ9pveYTjCRt/jmTFOqfqPn2ynNuZh1Lg2TZ?=
 =?us-ascii?Q?Yz4o0OMpMwzsFy5hvHhgBRGg3h3Qn5RJiPSvRX8RRXNVNOB1KGYuzwRuohY9?=
 =?us-ascii?Q?WsOnZGTRIDSxxC4+czkIO5TQm3T9JYsL5peFHHR0UWV3kDF6mVBz/6F0Afdz?=
 =?us-ascii?Q?mWqEm0F6Gpgci5G6qtRd/1wbQDG/gFh8mUYQt4EvuebHDZ3y6AncCIhhGKS/?=
 =?us-ascii?Q?gsa9cX+k/ZbgnkOlRMpDFEIZqSxCD8UZbBLCGFY56EaCgK+tS2rVjyHTz4/V?=
 =?us-ascii?Q?PAurtC9/x4/dE/gGdbgVQXMqx98X5tzlKxR7O05Zo0FQYPYFqiiGsHIk/6Pf?=
 =?us-ascii?Q?r5VqbBKfil0JrdK1xfYa6J82wn5JZuIk15u0UQ4csPwRRPvCOJ4WgPn5Sh5H?=
 =?us-ascii?Q?21wnjFwB4u4qx5eIkBF+bWWribQnYSJbA2WFu0NnJ0bcd7SRiG5/TC1n+I9e?=
 =?us-ascii?Q?e66n62/3iNKDBZRr+nMvhhZukSkGbN35cpAxOaIIAGZyucZ71ask20aARVik?=
 =?us-ascii?Q?Q2hniMiY3hDoEOm/yDLXtRldwrodba6pFG7QtbknXe2MuRGvd6Qkl8LxreY/?=
 =?us-ascii?Q?WYwkYgXCTxlpWU3Tp1h1V0SJZgWHJgeyQHJYYFX0g1rM1D8ZCFJrSImdp2QK?=
 =?us-ascii?Q?A8T5JMU5IsL/440t2+tIdGM+N2selC5lu977c2fVLePOXHXgFalUfQ1e4Bom?=
 =?us-ascii?Q?RcIMX9HGvchBxPdTc7vuWK2igwRV7LV6GHTFlCSjntAbx/XAvlexhqOeQbsq?=
 =?us-ascii?Q?v2kQF/RHkr9BHFN1WaTAERxJpjYNNXpHB6IA4lGhO1RwoRBwkGQE8YGxo4xv?=
 =?us-ascii?Q?SWl9Tv1XMBgd+nm1YRdVzzibbX8pyUFHjrlMlbRRV8uOPKFy+tkiHdHoMYo5?=
 =?us-ascii?Q?nQAKW3fleqdZu2Jp0shto5+DnKqA0gNE+vnHar2cJj+XIyNwCYR7jfaJR4zb?=
 =?us-ascii?Q?+MiYhSS3Atj4ufJRhctCAXPyVG+n7TNHSKOdiHo+JouX3ov+EiToY0tj1U6g?=
 =?us-ascii?Q?4kyuET9Q4sOFpwoVQ1evcf4WJYw5ZkeO6cy/W+xVSvY8zJLCVwt2ZuJy6r/u?=
 =?us-ascii?Q?LVHqvUJV/hBXiMxhVANxBvjqd4WP6w9gr2I3ujb3fofYxdrZxqM3yRwAB8ir?=
 =?us-ascii?Q?aYw7LE5KqLkMUshLRrFnHJle0BjcF4unus36glDVhpltRie6UIaJ//vjAt8n?=
 =?us-ascii?Q?P19HDmxhGIm0h+M6eKtr7AY4LAPVf5YKKAj5zyE1srJZyNKE2QLQt1SMIKCp?=
 =?us-ascii?Q?X/D1NEQGioZKHbl1rLeAOoTkaXxNez7aNhhrzQgfv/uS/yZhG643RYB3XeYt?=
 =?us-ascii?Q?GhJjXgmQsn5YqNZsVsCmYPAvTOukRlf9t5LB+3bBNUUUDOQSqbAyXhMdfbUI?=
 =?us-ascii?Q?7tQ4C6RFGz3+7Z3F8BKqnGZxMfYUlGfxBzvo2ddC7Zx+rvhaRpSyBiSI6eoQ?=
 =?us-ascii?Q?c9Cfe2n3Wq5mRTfeslLwsiq69BeHp1LdHSz0TAIuJhIIbN7vl77mPFx+u4QQ?=
 =?us-ascii?Q?E1RDC0nRsD3pXQmqAf0fwnP5lpZzPuiPPnGZP5Qs54UHlxdsv0bS4mncxB57?=
 =?us-ascii?Q?dcQn6REQNO9sjUSTsUI6FdIk0Yld1/2cP9a3yK0YxKLzDVRXJIauoDFll+13?=
 =?us-ascii?Q?uY6KC1s9yMU7vhY6/BoFYOjoprPD8CrOTI2uJT20IBXwxhpzvwkIq8NRWcrA?=
 =?us-ascii?Q?C7IOEiEzx5SNwiMAWC+PznAQ/sDvnNJ17lO121FqO2dl4UCV2rg6?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a3f5af0-388d-49fa-fa3f-08df6026a1b9
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:25:14.9540
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5vjyUw6tPj2pUk9OafoSxs/fIjIGoDm0QXJ3QwXDKuHH236ADptHQNd6aT/a2HFqP1Bq4qdBLNHsWdIEZK5CUYYz9XdcppIzS/zLPlfxWqWwho4vlCuTmSFGlo/P7pPy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0482

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

Error banks that implement the RISC-V RAS Error-record Register
Interface (RERI) [1] log the errors detected by a hardware component in
error records. This series adds a common DT binding for them and an EDAC
driver that reports the errors logged in them. The first user is the
StarFive JHB100 SoC, which collects the SRAM ECC and datapath parity
errors of its partitions in five RERI error banks.

Patch 1 adds the DT binding, patch 2 adds the driver.

RERI error records can also be handled by firmware, which then reports
the errors to the kernel through SSE and APEI/GHES, as proposed in [2].
That depends on ACPI. This driver is for systems that boot with a
devicetree and leave the error banks to the kernel.

The JHB100 devicetree is not upstream yet, so this series does not add
the nodes for the error banks. Neither is the JHB100 clock driver. The
driver leaves the clock and the reset of an error bank alone: the error
banks do not record errors while the clock is gated or the reset is
asserted, and have to record them also while the driver is not bound.
The clock driver has to keep the clock running, e.g. with
CLK_IS_CRITICAL.

The driver was developed with the help of an AI coding assistant. It
proposed most of the code as diffs over several review rounds and
drafted the changelogs. I reviewed, applied and built every change, and
tested the result as described below.

v3 was tested on a JHB100 EVB1 board, with a kernel based on v7.4-rc6
(7.4.0-rc6-gf8425944f914) and CONFIG_EDAC_DEBUG=y. All five error banks
report version 1 and layout 0 in bank_info. The devicetree used for the
test still names the error bank nodes reri@, hence 130e0000.reri below.

With ce_count and ue_count at 0 for both the instance reri-DDRSS0 and
the block DDRSS0, a corrected and an uncorrected error were injected
through debugfs into each of the records 0 and 3 of the DDRSS error
bank:

  # echo 0 > /sys/kernel/debug/edac/reri-DDRSS/inject_ce
  EDAC DEVICE0: CE: riscv-reri instance: reri-DDRSS0 block: DDRSS0 count: 1 'Manual Error Inject CE'
  # echo 3 > /sys/kernel/debug/edac/reri-DDRSS/inject_ce
  EDAC DEVICE0: CE: riscv-reri instance: reri-DDRSS0 block: DDRSS3 count: 1 'Manual Error Inject CE'
  # echo 0 > /sys/kernel/debug/edac/reri-DDRSS/inject_ue
  EDAC DEVICE0: UE: riscv-reri instance: reri-DDRSS0 block: DDRSS0 count: 1 'Manual Error Inject UEC'
  # echo 3 > /sys/kernel/debug/edac/reri-DDRSS/inject_ue
  EDAC DEVICE0: UE: riscv-reri instance: reri-DDRSS0 block: DDRSS3 count: 1 'Manual Error Inject UEC'

Afterwards ce_count and ue_count were 2 for the instance and 1 for
DDRSS0, and the name attribute of DDRSS0 read "Port 0 Read SRAM ECC".

Then the driver was unbound from the DDRSS error bank and bound again,
and it did not report any of the errors above again:

  # echo 130e0000.reri > /sys/bus/platform/drivers/riscv-reri/unbind
  EDAC MC: Removed device 0 for riscv-reri riscv-reri: DEV 130e0000.reri
  # echo 130e0000.reri > /sys/bus/platform/drivers/riscv-reri/bind
  EDAC DEVICE5: Giving out device to module riscv-reri controller riscv-reri: DEV 130e0000.reri (POLLED)

Each injected uncorrected error raised the high-priority interrupt once,
the injected corrected errors were reported by the poll without an
interrupt.

Changes in v3:
- dt-bindings: only require interrupts and interrupt-names for the
  JHB100, RERI does not specify how the RAS signals are wired, and use
  edac as the node name in the example (Drew)
- Do not require the interrupts, and only route errors to a RAS signal
  that is wired to an interrupt, the poll reports the others (Drew)
- Fix the issues found by the Sashiko AI review of v2 [4]:
  - Read the status register as two 4-byte accesses and read its upper
    half again until it is stable, an 8-byte access may be split and
    tear the CE counter from its overflow flag
  - Do not count the overflow of a CE counter that wrapped around again
    while its overflow flag was cleared as already accounted for
  - Do not count a CE again that was counted while hardware kept
    updating the record
  - Forget an error injection that is stopped before the record became
    valid
  - Handle the low-priority interrupt when only the CE counter overflow
    flag is set
  - Drop the unused bank_name member
- Still leave the clock and the reset of an error bank alone, as
  explained above, rather than enabling them as Sashiko [4] suggested

Changes in v2:
- Make the binding and the driver generic for RERI error banks, as
  Drew suggested: the binding is riscv,reri.yaml, with the "riscv,reri"
  fallback compatible and the "riscv,record-names" property, and the
  driver, now riscv_reri_edac, binds to "riscv,reri". The driver does
  not bind to an error bank with an unsupported register layout, and
  only decodes the custom error codes of the errors it injected.
- Fix the issues found by the Sashiko AI review of v1 [3]: the EDAC core
  freed the devres allocated private data on unbind, a CE counter
  overflow and a record that logged both a deferred and an uncorrected
  error were undercounted, corrected errors were reported again after
  the driver was bound again, a record could be invalidated before
  checking whether it was updated while it was read, and the error
  injection delay was written back to the control register.
- dt-bindings: add the clocks and resets properties, the JHB100 error
  banks are clocked and reset by the Peripheral-1 clock and reset
  generator. The driver leaves both alone.

[1] https://github.com/riscv-non-isa/riscv-ras-eri
[2] https://lwn.net/Articles/1096717/
[3] https://sashiko.dev/#/patchset/20261208083558.2658-1-lianfeng.ouyang@starfivetech.com
[4] https://sashiko.dev/#/patchset/20261214073629.3042-1-lianfeng.ouyang@starfivetech.com

---
v1: https://lore.kernel.org/r/20261208083558.2658-1-lianfeng.ouyang@starfivetech.com
v2: https://lore.kernel.org/r/20261214073629.3042-1-lianfeng.ouyang@starfivetech.com

Lianfeng Ouyang (2):
  dt-bindings: edac: Add RISC-V RERI error bank
  EDAC/riscv-reri: Add RISC-V RERI error bank driver

 .../ABI/testing/sysfs-devices-edac-riscv-reri |   8 +
 .../devicetree/bindings/edac/riscv,reri.yaml  |  97 +++
 MAINTAINERS                                   |   9 +
 drivers/edac/Kconfig                          |  16 +
 drivers/edac/Makefile                         |   1 +
 drivers/edac/riscv_reri_edac.c                | 787 ++++++++++++++++++
 6 files changed, 918 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-edac-riscv-reri
 create mode 100644 Documentation/devicetree/bindings/edac/riscv,reri.yaml
 create mode 100644 drivers/edac/riscv_reri_edac.c

-- 
2.43.0

