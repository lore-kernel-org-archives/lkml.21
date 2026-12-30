Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798616372;
	b=LwymSjwLHPug1D3bERTMmzoi+uDKHaBh4UssswTg5/aNRdWJSHVBrfkaAA1J7ozxEavv
	 f82wxb4b/NBN+wwoxgivlpSRL80t71qW6fSpZwm3e/dp7397sNmyS41FjfEAsci2LP5j/
	 swLcTSWUI3drWznHzwB32QJOskcL7eFaO4tT05K0d1DZzcZb28V7Rb20zROzi20+PDzI1
	 wmNLlf2NhNca+vOVaguagzoUXgv+RcGPikN3Yz3V7OgT8dbWJPj2OGSry+lCB+HigHTQ2
	 kFfNiFvMHzbWrYnP6A67sm4lJsgukSQoxsuBgDXM7LRTuJUNQ8Uh19wG3Uc+LL4Nysw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616372;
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
	bh=5PJf0x+7nSGstd+ABumm1sZGyPYTHgvVu4+WjFCRrzI=;
	b=PM3/y2vmFnrAyV2QRcCm01O5NXQhEXlmIjLDlTzHpKdcN9z3B/p4rA91JxJ5KhewA3Wj
	 NS+YP+NH0r9nDr+6QIodTejIRSRvdas6aLiLzejHTSQuOl1VBp4WjJaeLc1QlDVKkg/YR
	 QBC46JK9oqWxeqBQcrCYYF7YkYDuFhbe4NB+0PmwjSUgNAqQw1o7qA2ChgHeY7oDmLwAJ
	 OCloJv2WbjrYNyFP8YEVbTezfTZ9SEphdEO9Az2/NlkZRuS5kHwl4iS/n+iFXcdNRgxCU
	 LmS/4wVL2N2iaJJPwu5R6cDYV60TtU5dwRK/ES1rtc23DqA38x3EOC7V0d9S1QaO4HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.131
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2131.outbound.protection.partner.outlook.cn [139.219.146.131])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CFB606A686;
	Wed, 30 Dec 2026 07:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CFB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=J3sFhG3C9bk1UEcWkMmTjLxIc8/6nfEoc1wBerYAxLV3JP3JNGmkaOJKAK2S/ewwWUXNyyMyEu6Q9FXFOdqMh7+BaB3JKvQxxWEmltwukzZxNG5EE36VdQx9jxi1vdCsu6q86qQcHlFxG0/BcMGIelat8ilmfPtIHUYw+HQCSQrkCGZMDT3VUNiA2i23nLZvyB0+aTYUTNYsDIjzIlGSosXxt/34Ouuo4NrhSim53s11VNbvUsL35WBKEYFjgKYV6kjQL+HA0hWPW7JNXCVR85hya0lfQECWoCnGzKjbNG6imubiUKDuJpzUun1EzPvjeGhubJ/9mJgYOhGxHSeqYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5PJf0x+7nSGstd+ABumm1sZGyPYTHgvVu4+WjFCRrzI=;
 b=Wfu0XO2qRfV7rDN4hlGUNunnmu424oAW01pU5brm3SPWSxTxjMS5YbDyMPgjhLDlIhYpoUriH4b4I2l3SGfKIyLMlqgLVKK7vur9VtPpdlC3LWoI6nLCMZiN9pz2JiK+6RbUfoxUW+Zlc1hTQPMgWM1Kxq3/vRTmPJLs4bx1Jq9CtLtlr9aTY+1r3WLjbO2IEl0W9aomoOeHa6T59az7NeZi+kQ/vAeUk1i0xp3M725DDUz/rjQeAVngJewDuo8jwfR5pQfFl2RATGFoRVlfJ37dEjDieKM3nJUvy3clOuLUAaYYmdn9R5SfrTBr0ol4KMWUz/UWYEVeJiITsq2fGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0803.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 07:39:17 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0755.011; Wed, 30 Dec 2026 07:39:17 +0000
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
Subject: [PATCH v4 0/2] EDAC: Add RISC-V RERI error bank driver
Date: Wed, 30 Dec 2026 15:39:07 +0800
Message-Id: <20261230073909.3459-1-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0004.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::13) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0803:EE_
X-MS-Office365-Filtering-Correlation-Id: d191bb22-e694-475b-dc6c-08df6648022e
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|52116014|376014|7416014|18002099003|38350700014|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	V8rifrhNJkVOPk5DmCwUyd0TcPQ7xHsiwEDoG2iJwlGv6U92X3FhYhELigKxNZui49psxoYAGJuZvOrMjKgqSGNUlcWE0dk4vzdbXL0eRRpss4iMV0GCm16P1II/OMryKcp6DHdXIET12ESZO3Lbf3onBXnytvYoizzsVlNb+98euPWf4FTkdmiDdcPUrnNmG+T9m7wLpN8k7cx5NOfnkRfaxpBIWFUw3CoQCU4lX2Jz7QS8zcQdNhaTmnByplMFj8+YrIWR5w2bs8tAInmPLLpEYyk14UPRUObqu1IH2jBbnpn0T/i0AubzzFRcGcNAg3aRq7hKU6NVZw83KHK/PCkzgl9o7BqjyX0w/fOUhUrHwi32/T5llB/RQcqleBaW827I9Bzu5gbpuwbGBWCkivg67g5Iyu0LC4KtoBtWRxPrRUdDrn7SijpesJav2g+gdvpy+wu7VxKAh1HKjle8mOvcMm0sCYCvcPF8w2r3Hc67ibcMh8HOBnezBOGrIWOi/gSQinNMirItJJMsQqWZoPF5c4YI87/DGK3FGie6rboXhjNQKCM6v/1GVTdnasm4
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(52116014)(376014)(7416014)(18002099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(5023799004)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DpSv1hrVJrxcvOqmzJphzivIAsPUEufMuHpahMiyMZa5vmK56i2AiLnNhJ4/?=
 =?us-ascii?Q?TBr7gbvW78GEXpbEQU5/0LvDSkpoMn37/xNcgog/Nm2HC/Tja/qoe+RNtAAn?=
 =?us-ascii?Q?/OY8Gu11QPREHesJLlNnNBSqgd5uF+wDIKa5lFA70FOHbZgyhNn10ri+OGWD?=
 =?us-ascii?Q?aFA/UXm9upz0FULr4cTQnIBG4nx7l/7aMkT82z5nRmg1+Pg+QvTN6floIY2C?=
 =?us-ascii?Q?1zOqX0Q94ZaFkWmIlbakcQbQxifH9IpvZW48ZJIqweEurXfhlw18K52JykNQ?=
 =?us-ascii?Q?aXddtiTdSZbecZa/xzLAE4suA+likmpl/QW6mPaTSPhL/ApcY2nwCcFlkVIv?=
 =?us-ascii?Q?PWP8aJmM9NesfMnIDkmblwaz+RqjTBb+YRMW7D4JdhPoaB8Pj39POvWGWook?=
 =?us-ascii?Q?l7Q7G8phrur4Z0/ZuJYtFDJcEln4mrdqvBNHbUKOOf28tvbyhViwreVkfUWl?=
 =?us-ascii?Q?mfkyv7DWF5rAbO5+7jpUmkKRD9IKW9wku1v39LhO8I5MnIyZNZLFt/aJWV+S?=
 =?us-ascii?Q?vdEaoEnakL7NkRDoYwWrxBSLjCqIVSC1OE8BvlWs4eQG/11lxcZ+X3GCs1aA?=
 =?us-ascii?Q?WANSBLzDFcaxswT99ky+Uo4iyCt3NU24QKWG67pxX4yxdTp1zG6/AH3lMZBn?=
 =?us-ascii?Q?fsESJubUmgPbTdBtmhSS6Pv8G2oyoR1KOHlhQUtFrSdWJ3koieAJoWFqxvqS?=
 =?us-ascii?Q?bKn75pH/ArNBV9cmQXUXgDN7IIYkZir5My7/hV8UwLMaYLkdG/qfQIX+FdOt?=
 =?us-ascii?Q?+aWwup66r4qYkWPw4EruuC9G+PrYgsYhI1LHJa6NqWeCNPL0o5alebZ4Dtye?=
 =?us-ascii?Q?fDXzckhvb9qSCARPd9Mi2/GZXFa/UBConWguATE/lCCVOmZbdEqa45xZitQj?=
 =?us-ascii?Q?TkTzXeIBSIbExmbyVAFwnwlsm2qQcLL6eDYBGtk/QjRpFuuxfoIcSvlvXVU2?=
 =?us-ascii?Q?IHIu5Fvqai6QYzvRviH5MuUP4bbhibUpbmZJjA/pj6HtrhdSIX0X/9lnM1el?=
 =?us-ascii?Q?SJBYK9w16WQET3XeTBfCJPfibApOUib3f9d6+YKLKREhrqwFeRSQH8CAWihW?=
 =?us-ascii?Q?IIvR3f7QZ9b6fhrS6Vviilg7Z68L5NyCmctRlbdhKTpePFxVpzT57NxSY/UF?=
 =?us-ascii?Q?geD7MH1UlvpClce+Ooj5edtZg1Lh89mFXFiQoxaVwUE6Z4liwwCiI4HG7pCq?=
 =?us-ascii?Q?IN3u/nVvJWs4r4fJ38va4DzoXJZzojcMlEDo6Y1+431BJYR/rxJuUmQ2r+oN?=
 =?us-ascii?Q?KDcvZDqhicySyRqO7RdRTKhFS5JC724jszo9i5sldSUBYIx3eU2dnmvMe0ig?=
 =?us-ascii?Q?xWKfEpntB/KQgBd0D3EvM5zutYcttFmx5dZeJF2Z1B4jTwnxCef+ZW5Wlft1?=
 =?us-ascii?Q?u5C3/ADfLucld4m6r69e3Q4GunsAYjcXPnftX+g+RMBT6eWAqJxJmKRtmKGR?=
 =?us-ascii?Q?G2ubtAb98FFbUApksuv40C7rWGCpNqbMhnKlboYmRCyCLErb+HRAg5Rw1vdd?=
 =?us-ascii?Q?xl3JijBPcZNbVzq6rxkSO1cqVkHqmHrmUQzGKHUcUfbEXiKHiAUbpSbU/b+Z?=
 =?us-ascii?Q?LRS8/GBMBpt7GLoEX13ChFeU8FgZ7/vBxJlMot4iSscbyXxHSQ0TqFWLU+VS?=
 =?us-ascii?Q?ENjybCDQV4wPkn6DpzA6A5mjTSMdthTcuV243Z+CNVNxx3p+g8CZpiO6lKHE?=
 =?us-ascii?Q?Y6oazhMeBibhu//BJ9p1PpnZhuulv0P5GiSW53wB+pF2KBcCyvKMJYZwrRRT?=
 =?us-ascii?Q?NrnWIJwplx0FboLd5Nr2Fw/MmKW4d7/Nj0cgDRRA7Eo6i6pfESlC?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d191bb22-e694-475b-dc6c-08df6648022e
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 07:39:17.3375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dzw5LuaAdO97TnzR4aeHkCPAr0lL8wYRMNFpy9hBVNFW2b6R9mYdlhrvOT2uLt+qmxE98dHD5WXNTaWc4Ni/MdI4WQBF3NHpdaXkiszuEdssfKl8WCZT7WLKEokIQqWA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0803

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

v4 was tested on a JHB100 EVB1 board, with a kernel based on v7.4-rc6
(7.4.0-rc6-g5a670e7f370b) and CONFIG_EDAC_DEBUG=y. The driver bound to
all five error banks. The devicetree used for the test still names the
error bank nodes reri@, hence 130e0000.reri below.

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

The two uncorrected errors had raised the high-priority interrupt twice.
Another corrected and another uncorrected error in record 0 raised it
once more, for the uncorrected one. The low-priority interrupt was not
raised, the corrected errors were reported by the poll.

Then the driver was unbound from the DDRSS error bank and bound again,
and it did not report any of the errors above again:

  # echo 130e0000.reri > /sys/bus/platform/drivers/riscv-reri/unbind
  EDAC MC: Removed device 0 for riscv-reri riscv-reri: DEV 130e0000.reri
  # echo 130e0000.reri > /sys/bus/platform/drivers/riscv-reri/bind
  EDAC DEVICE5: Giving out device to module riscv-reri controller riscv-reri: DEV 130e0000.reri (POLLED)

Changes in v4:
- dt-bindings: add the Reviewed-by tags of Krzysztof and Drew, no other
  changes
- Fix the issues found by the Sashiko AI review of v3 [5]:
  - Do not drop or undercount the logged corrected errors if the CE
    counter does not count them
  - Never combine a CE counter that wrapped around with the overflow
    flag from before that
  - Only write the lower half of the status register, to not overwrite
    the CE counter
  - Tell injected errors from the ones that hardware detected also when
    one of them arrives while a record is read or an injection is set up
  - Return -EOPNOTSUPP if an error record does not support error
    injection
  - Take the lock for each record rather than for the whole bank, and
    only read the control register of a record that holds an error
- Still leave the clock and the reset of an error bank alone, as
  explained above
- Drop the register definitions that the driver does not use
- Update the date and the kernel version in the ABI documentation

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
[5] https://sashiko.dev/#/patchset/20261222122507.3572-1-lianfeng.ouyang@starfivetech.com

---
v1: https://lore.kernel.org/r/20261208083558.2658-1-lianfeng.ouyang@starfivetech.com
v2: https://lore.kernel.org/r/20261214073629.3042-1-lianfeng.ouyang@starfivetech.com
v3: https://lore.kernel.org/r/20261222122507.3572-1-lianfeng.ouyang@starfivetech.com

Lianfeng Ouyang (2):
  dt-bindings: edac: Add RISC-V RERI error bank
  EDAC/riscv-reri: Add RISC-V RERI error bank driver

 .../ABI/testing/sysfs-devices-edac-riscv-reri |   8 +
 .../devicetree/bindings/edac/riscv,reri.yaml  |  97 +++
 MAINTAINERS                                   |   9 +
 drivers/edac/Kconfig                          |  16 +
 drivers/edac/Makefile                         |   1 +
 drivers/edac/riscv_reri_edac.c                | 809 ++++++++++++++++++
 6 files changed, 940 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-edac-riscv-reri
 create mode 100644 Documentation/devicetree/bindings/edac/riscv,reri.yaml
 create mode 100644 drivers/edac/riscv_reri_edac.c

-- 
2.43.0

