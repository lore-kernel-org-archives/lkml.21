Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233816;
	b=N6+wa7k5lqOT+B3v+u+Q7Dn/bWMF3aeQhYWD+Y7YyacDlWDa2YZyigt69VLX17YFFY/r
	 JffM3ZGfIroegO91dw4d4eq3+NMAQfSXFaHJKgG1I/dZmxkEoPZqGfetdDPTUibFLf8/2
	 zTPp0I4LoDtZlpyXqteJsVL5wn8Q6qEn20gE6YLF7y//H8XXfQBZaKwSOkjbhzPg9sk31
	 dvu/LYZ+ilzSwcPXkotndA88Cldf2K7i6jFw7GPIeGU8ZPtW8lZHJn4ApRZLEnUO3jmCW
	 NCcrBnNsVd3ZrWziF+SgrnaPXJueAYvMnwWNTtDuYQZJOTu0vwyxjZQr2SKRqVNHnGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233816;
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
	bh=abeu1Dcc5ssk10p7rs6DEwmcgfpOrsZXZiHxLOeKqn0=;
	b=WFjRfaGeA7OuVMFJnWMZjHwXkBed3DC7MZW63WIT2eVlV2MY8QYl0qxopJ4cIQBB3KHQ
	 UjJlMWYmBKLUmnjAu23YiLU9ALfPtl9Uc5oniJ6diFm8WPuCdjRrzBixXRkNHZkLU+sL0
	 yfw+ZWNgBFe2lLFBDZGJ5i6xED23ldrncaqKlTQX1V6Vvh9Dtgxqt3klml9tQV2hSbhSt
	 6hH8T4G51KeLQcI6KxGK7hbpIu54rqNLfIQQZBvO0wGxQgd19R+UVw5R7OLIGhK4pU7cU
	 xAy3698FFwqMIU8Lv/baCp0jBCEHxYKTJOXmzdlTaU+1gOMvYQ0g9kRERjKxaG+Uiqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2138.outbound.protection.partner.outlook.cn [139.219.17.138])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31ED606A327;
	Mon, 14 Dec 2026 07:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YOfRRDxeA5SFCnwXWnDBskASnliWGXZPRlGUSrVvX+FN0Wn1pYQikupvyJs+v8b/Ohet511/t9vkkyq/YstRPVmW4yY4FCbHLYoUNkBUVGpsNCwDQxlMY1JQEoIGPeV8yXbPDIghwofufv5mRkKjkMKogjgp8sJKQ/TEshRKTaLG7ld/sg+XRUBGwEG+HFkJLfZoaMpxgw9f7CRszqpm3wLAsLqwOiH7Eo2IuPh/FoRpf7QBY3jJpgJw5Uh4hV7MJPD+pudxLaTUOsNxsiv/5aJPXPP9+Sty2QiyMzovjjoWzWf6aqXQa7ufqQ0R3Ey+9PHVJ+KuqapmSgdvy3RnmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=abeu1Dcc5ssk10p7rs6DEwmcgfpOrsZXZiHxLOeKqn0=;
 b=DBNaWZJ7dvjoxjc6DorTpcYUyH2Ys/7CgdOHrp2PdJzNOAM8tr+ugP76m503A+u4Clocd3HUdvrreD723LJ0EXOaOgVRlillZSAtyD+Ni1S5j7l81Oqjb+BTpmmswRNejdNBjiuIU54QePI0YmAm6BBDPpnaAcIXxB5lhEwg02EDvOi1svtdGMjk9IEAXspEPTgj1gx1qYFFkJYSJlYxYaWVkH89NvIzy3/y0USx/13v5rfGcGz0k2VK0D3QRJs3QmZrxEDAX2mV195DvuN9ucA0dA6TgkJ2sn3IEwuW4uU6TINLnV7Dl+dFqlqefW0dOqutlVm50xPOGyNBFYamog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0561.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 07:36:36 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Mon, 14 Dec 2026 07:36:36 +0000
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
Subject: [PATCH v2 0/2] EDAC: Add RISC-V RERI error bank driver
Date: Mon, 14 Dec 2026 15:36:27 +0800
Message-Id: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::33) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0561:EE_
X-MS-Office365-Filtering-Correlation-Id: a328f784-3edc-45fb-de4f-08df59b4fbf1
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|52116014|23010399003|366016|56012099006|5023799004|261009223027099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	rx7QBW2XJ0K8PeQvcd32ITFc4CvhcUfn2sz9c9JhSdn0g3fhR5GIicSCeFZMOwApAhiBcx8/vJ2bG7Buu1W7a4+7X0wsAK0E6XEDlqtpYgOf9s9sAYEtwXkqM1dR7Oaw03UXtz+2C6xRMwNArZV69FR3Xu58qjVl8QspC3SRLLkhEkwzFddYQsdTVCl5m6qhhcBnbKTB5oS+uvqZAFlxaIQ+JgkXN3zWaMlA8Nh+PqLKGjCbhiHWsyOSqXGOoscICilnvvgzJ7n1dFyAwomMinVOKtj0UTfGOL8MI9CWi+FzL8RZvWMvwSttXO8aypdmiWR6UxdQ5wHsm0yoddDFpP3y01sqWfW8GJcGAUnMlOp5CjmRHr9xaY1YM1oz5l5AWr863/C4r/jeDpiJ4oRvAKl6spRDGca396nUjtBFsmUhtNcqDo2FxKoEJVYMZK39i5cqgiAYXp+M0pYdODeYygG8D/cQdbHhy3emvGplwWYM0oQqx6ZSvWJR7yKBdzhPu4wNea3Cu2WXN3gwGfXszDDmcGxV1vKv0no5+V0+HbJv91aI8foX58MKfUdm0vfE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(52116014)(23010399003)(366016)(56012099006)(5023799004)(261009223027099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+Qz1aQ5YBy8HusAI1SbJ/kAoNJoDEiG1gZ2PkMtMqLgv+UPMWlY+R4pIgDau?=
 =?us-ascii?Q?BSsbCt7/mkH4GScpEBGO0QrnlmRrulA1bkIMrW/gSPOOuwQ7O0/jSeziczyf?=
 =?us-ascii?Q?zi3jQCZrFUHWd61GCNKihGxeS6F6CFlzxWFpkB0KSi712TIWTefEj+gv37Kh?=
 =?us-ascii?Q?IIz1CVBpQeS09zMiPcnv17/wgSEQS1QSfI0M0R0YPhmcr2SZDYcdmgjuXvJH?=
 =?us-ascii?Q?66Npcu5jLo3cCCSNnTFMf/cVcMGXjGi3kh/4TkCH4XM+DeXzEn8fJ8ldRhwI?=
 =?us-ascii?Q?LyxmDyg6xXcxUDlqwstPZY5+FA9+yIhmJUmF/A500uBn+ztDXwJ6i3P1WQwI?=
 =?us-ascii?Q?TPWa9ofoKS5QhhsXEFWYFgpUZnoSE3mkJGwPn7SYg7uwLYQsHj3MMCNJy+WX?=
 =?us-ascii?Q?cTqrwOCb+K2+5BpotoY95mEgcDzha2sG/IsPWTRKuPaezOMhFHJGb74350gS?=
 =?us-ascii?Q?DpwPJAs1233t8NhIb7ccIaWgOtJ/UPsjkvqxQRoesELtLAUObKe+ja2IdDck?=
 =?us-ascii?Q?3WmmOdd4IK30o1foXgoGaa+EFINn1kDpVbhTJtabWWYEoweAaZSfHKQ29p52?=
 =?us-ascii?Q?zedKwbCZywKhtDKWtd4UUgNzlKFuIk9THTkYw1FnAyfJI8c5LV+8nQchEwvV?=
 =?us-ascii?Q?Dteqff/sWmwN8WlyWXfi/LcfozXI0HUsK7w2dm/4dY9EW9ct0q3FptSrKa2i?=
 =?us-ascii?Q?2xPGqG2CF/+2XyXiFRTLW/ttIn9mRJAqRBJG00B2rD5fh54NoDhg4MfCjM9u?=
 =?us-ascii?Q?5dEnqanZ1orMotEKQM2tvjTfXjZuBkUjmj+EoLczOVJadAL+tRiMQXvikqJU?=
 =?us-ascii?Q?Lu9ePKaEPDK8AJijqRgNcfccr9gHvqzvrg1ZtOz2IY2HMzBXzCHE69ttcby6?=
 =?us-ascii?Q?nv3GGn9PV0vUszrqPvuwvgZgduc7rK6aK7Dlj3VvlNk3fn39EfbCi7qteKBC?=
 =?us-ascii?Q?8nCjvsvI9SNGIJKVcTGmqRdZDxSLasFIKrRLhP0Srq0tg3kCc73ebPRSbdNW?=
 =?us-ascii?Q?aBgAi14BDihKIV6kieww70CoVmSYeCTBIY8qAJP8Ra0+pLhs52jaL8t6s1xb?=
 =?us-ascii?Q?KG1/ma10JW7Iff8eJepuUvuGL+lcIqnKdclasv5bEDAn/oRE/P01QZEw19In?=
 =?us-ascii?Q?fLqDf4lOqw6fvtNJXiWEShKApbWHF5ovqjU6d8eZhAP0eY/nhQrgf1pj8Qn4?=
 =?us-ascii?Q?/C2ku0Y584m/XljWIQJYJcGcRAw30mgbNH6T1N9R4mYbWT5dekGgwdPbf0nC?=
 =?us-ascii?Q?nhJft4Z3uxkMzWCSgzpum08f/V/mFuVKHeHbo3J8nQ+6I4qRi0hyerOV7Lry?=
 =?us-ascii?Q?q/PyfahEt2miYhk8lAamH7c0+KcYVtWctQCO9/6pP0FFd0+ZewPFIr5m/aeg?=
 =?us-ascii?Q?VOAW9m8ZCkeYCCeF1nsrIjwc3hvg2moEHu8Pp4YaaFZrhZ3m3XCH/BC1TXR/?=
 =?us-ascii?Q?2IYjNtgzUj2yEJij5YuCQyY2D/aXVRxv6MiH0UwFdeLy2UI/MESYX+PLoIMI?=
 =?us-ascii?Q?QdXRbFdR8NtcJ0xKuFD/4ooJqEF+kHJuH1tIWeJw1VV7O/F2L2IwKFP/BeIV?=
 =?us-ascii?Q?IRTUInM28YYa7RsWrf9UV4t5z2O6FGFEGhwKAC6u8OcaAKIkOVSRnfKAN7h5?=
 =?us-ascii?Q?qykzUvB2L3yHZ4m5J7FbVBBJf91SChr2HB6rBRU8P0T7/qyARyDQccxyfsgc?=
 =?us-ascii?Q?hopIHZPe6hsLB3gxWqwkzHM+1VrkdnVSgfn7cuZOWnapxf/41y3YgU2FL+UB?=
 =?us-ascii?Q?x11Dx80y9osags13uDztmfrKMCbGC+7cn8B0z3tSJgjHVVZHN/jR?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a328f784-3edc-45fb-de4f-08df59b4fbf1
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:36:36.7607
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eAEgZhXvTT3Canu32otitRqpYwZLQVIVDfF9jpIpM6b9A41rloH7QrK3WCuuSB+4iNRsReMSbF4ijUqXOEvkBsupENKsFw6BFcZNTQI4XSPaz2mLxFoAvhkaQbI6qPwZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0561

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
the nodes for the error banks. Neither is the JHB100 clock driver, which
has to keep the clock of the error banks running: the driver leaves it
alone, as the error banks do not record errors while it is gated.

The driver was developed with the help of an AI coding assistant. It
proposed most of the code as diffs over several review rounds and
drafted the changelogs. I reviewed, applied and built every change, and
tested the result as described below.

v2 was tested on a JHB100 EVB1 board, with a kernel based on v7.4-rc6
(7.4.0-rc6-gcd04a6dbfcf8-dirty) and CONFIG_EDAC_DEBUG=y. All five error
banks report version 1 and layout 0 in bank_info.

The driver was unbound from the DDRSS error bank. A corrected error with
the custom error code 0x40 was then written into record 1 with devmem
and made valid through eid; a second write to the status register while
v was 1 was ignored, as RERI requires. When the driver was bound again,
it reported the error as a custom one, not as an injected one:

  # echo 130e0000.reri > /sys/bus/platform/drivers/riscv-reri/unbind
  EDAC MC: Removed device 0 for riscv-reri riscv-reri: DEV 130e0000.reri
  # echo 130e0000.reri > /sys/bus/platform/drivers/riscv-reri/bind
  EDAC DEVICE5: Giving out device to module riscv-reri controller riscv-reri: DEV 130e0000.reri (POLLED)
  EDAC DEVICE5: CE: riscv-reri instance: reri-DDRSS0 block: DDRSS1 count: 1 'Unspecified custom error'

Then a corrected and an uncorrected error were injected through debugfs
into each of the records 0 and 3. Before that, ce_count was 1 for the
instance reri-DDRSS0 (the error above) and 0 for the block DDRSS0, and
ue_count was 0 for both:

  # echo 0 > /sys/kernel/debug/edac/reri-DDRSS/inject_ce
  EDAC DEVICE5: CE: riscv-reri instance: reri-DDRSS0 block: DDRSS0 count: 1 'Manual Error Inject CE'
  # echo 3 > /sys/kernel/debug/edac/reri-DDRSS/inject_ce
  EDAC DEVICE5: CE: riscv-reri instance: reri-DDRSS0 block: DDRSS3 count: 1 'Manual Error Inject CE'
  # echo 0 > /sys/kernel/debug/edac/reri-DDRSS/inject_ue
  EDAC DEVICE5: UE: riscv-reri instance: reri-DDRSS0 block: DDRSS0 count: 1 'Manual Error Inject UEC'
  # echo 3 > /sys/kernel/debug/edac/reri-DDRSS/inject_ue
  EDAC DEVICE5: UE: riscv-reri instance: reri-DDRSS0 block: DDRSS3 count: 1 'Manual Error Inject UEC'

Afterwards ce_count was 3 for the instance and 1 for DDRSS0, and
ue_count was 2 for the instance and 1 for DDRSS0. Each injected
uncorrected error raised the high-priority interrupt once, the injected
corrected errors were reported by the poll without an interrupt.

The name attribute of DDRSS0 read "Port 0 Read SRAM ECC".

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

---
v1: https://lore.kernel.org/r/20261208083558.2658-1-lianfeng.ouyang@starfivetech.com

Lianfeng Ouyang (2):
  dt-bindings: edac: Add RISC-V RERI error bank
  EDAC/riscv-reri: Add RISC-V RERI error bank driver

 .../ABI/testing/sysfs-devices-edac-riscv-reri |   8 +
 .../devicetree/bindings/edac/riscv,reri.yaml  |  96 +++
 MAINTAINERS                                   |   9 +
 drivers/edac/Kconfig                          |  16 +
 drivers/edac/Makefile                         |   1 +
 drivers/edac/riscv_reri_edac.c                | 721 ++++++++++++++++++
 6 files changed, 851 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-edac-riscv-reri
 create mode 100644 Documentation/devicetree/bindings/edac/riscv,reri.yaml
 create mode 100644 drivers/edac/riscv_reri_edac.c

--
2.43.0

