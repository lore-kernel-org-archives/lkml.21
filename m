Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233817;
	b=fEzUvn3w8qHq1/37Q4HY9bqOnC3OwazZry8JFDgNOhWjl4GqoWb95pfcdsewOpw1mozk
	 XIPbhUqXCd3QnEmi5P5m6uflC5qHDA3kSKi63X3FFz2tGZK9EICHkLkXwl2k0/PKn8l0Z
	 fHoxQaVwMXeFE0B2RBxVB+eJfMXCx86ArzhHHzBRq2jW2dwLhvN22t6Ko8JMEnJKsUNTz
	 BKaiBQP7l4+lVRQI/a825VKKSGi8J0L8wJNW8nIbHZYeqpmgiWsgHCU4l4x1IY8vQOPoS
	 o388vZQC6rouWESPOeSx+L8HJCmh9Z5G7HHx1lniUNhkKGrNmCSzczAHQN3GP+XIjGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233817;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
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
	bh=LrygGNc+TLTzcZ/lzPEnOGBcaLI/p4AjB45WbvDs+OM=;
	b=JZ5eSS1WDaYSyl4VttiskQI7krkyx82sFE4VLsX4W88DJvhaI/jkxYyipUEg9NdAtX0o
	 h2G5FECRLCUhCnU4CCyNJAye36spediVndZB2sQw3rpjS5H3O3MoCjJFNxOGU7cFs4rxu
	 sehHv2u5SkHGehMGVh0iEhDLp4Gdz/5hCZMXmDHAjWEGhb7eTYFGkRs0/Jq+mjax0hKle
	 V9VU8DiSWZRfEk1xQ7veTXnR/1Am69cg4x451binQLjcM6KjyF2ayLTdcJ1npPJf1w+6U
	 myoCAf2Ao9ZTDbPcTnoYXlkD2uAeDS1LtGQoEqC/XYPMb3tBaTDeaDagr3FynlxwEtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.120
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2120.outbound.protection.partner.outlook.cn [139.219.17.120])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC2D606A33A;
	Mon, 14 Dec 2026 07:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC2D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=I6cXHKkS3bhwXS4UFImzNlaljhjgekKHYcuOppozLGRa8T0NCoT5jtH80/OyTXaRipPjuxVR2CNGsZZKAXy4JmuVmbyY6dxNThCQ7ayfktslWHmrpihnI4dxhQ9glTRepxmmmL8W/QY0I0Ra3/9QtfzuSOnkY0hHERBuwJ6igUNrTh+U6eLpS6IJkBGfVk9xcSSH8OiPjcCZlB1+jB8BcH/E1sjdy/o1ZWb0sPH538s4OcbnCzZQ2zD2+eYoADek9IRmrWdEvNjAznlM/Sncwsa8IcA2VODFECnpmWaeQeZ4MOGnXsfXssikWrr1M4Z8mx/3yhzKVCxjqdYHdHB0BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LrygGNc+TLTzcZ/lzPEnOGBcaLI/p4AjB45WbvDs+OM=;
 b=dY/fV90BdyTgdcAF/uqp+ByUAKNbAxIetB32+Bpl1iUyeGC2IKvXdpsJ5KgglYTYbeNtiZVxoLfZmkGFVUCaNeRcmVZBGfsMe/EBZMLJjeCrLUX3vYPN0A1qwKDApaX/+RA96ZNf9ABUd4M4FxkcsAxsRoDxeH0Wbhp96R8JnBIoxkbGzgYpe/8oxv5efrAcDTo4yOqSYxq7JazsCw5hozC767Hvzgct9BpnKTnR1zVAI0did3tHKj8ej+kiUEwm1Hvwa85/cLcGofk3hSnIzZw99Q+iGgg0OB/DokD5INckpQtjeiWOvXouOA+yndA9YLlYlfVwqNpWp5dOc+CZgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0484.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:10::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 07:36:38 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Mon, 14 Dec 2026 07:36:38 +0000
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
Subject: [PATCH v2 2/2] EDAC/riscv-reri: Add RISC-V RERI error bank driver
Date: Mon, 14 Dec 2026 15:36:29 +0800
Message-Id: <20261214073629.3042-3-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
References: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0484:EE_
X-MS-Office365-Filtering-Correlation-Id: f50cba35-bba6-4dc1-9a56-08df59b4fd20
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|52116014|376014|22082099003|18002099003|38350700014|10067099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	3RLwnjYMMhZM0dcI51qndY9GsM2Tj7ktNR5VpjmoXVWYHBeQjoJFBizK054RtLjXAt8on4Lctcq8iNctZvk/nfq7leDrdGuvTh91v3vav4mzeWRJVWgsbEaAL2AgmnuNxB7ekqkdqYDwqYh9Ir5ZDHbuBxF5xMNSEl72TZTXQgUYko9EY+/BTvFqUW8uMk6c7k6Vtm+Lk7DBLDmCdjvCrMf0vsL1sCQdSwOVvrslRWxRxhnCZTUWlrdn0qu+D1q16A4o57BMQLKxiI/AlKEM2SVM/bFXo5BOWM9WJ0ydMtwP158pZHBmSCgAFQaI20dfGyaNOL5QLNFrL7DROMqXp+Qysci64mx2cgPC+CoWjE1FT6/IKqQpOM3SwPL+U+jw1Amn4MGEqlhx2KPHGkUQNgM1eehFGRtfOWsnGMyrlb+/YGuodn1T47uy4NfNQZmAvB+v6pCNbSnBxKFQf+Swtue1jgqgMIcDZ/0L8dRiwCsYu2g82gzcIwhqmxZYfk98Qz0BBfUsIXlobzLl5obDWAAuqw9UnwMO297d8iHvovenM7j8ulxdTZiOGF5JEQw9
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SC5IisqCrm6dPMU8bAVx6U3vDDKyTG0NHoJGf7QujRq5hKQYrGg4u1iNLjKn?=
 =?us-ascii?Q?ojTF7LPeBA7OF9pDEFqdHc2W/GFhO0o/cjLBrl8M+zKh46LvYWn9RUttim4M?=
 =?us-ascii?Q?9jaGTVd0SlBiHj7rYlx72AE7rwRJ/OeL6R50IqBZ5U5Xj8FFLTxN93ChLOog?=
 =?us-ascii?Q?GB6fZYtnB9nuEwJMKnvpvH/TzaUE6gVa70D2JFDhxdTquowj3Vdzhih0Lhtv?=
 =?us-ascii?Q?I+6cQ+b+93xCqjSgAZS8Njf7OlMP8M5R07TyvV0+q+XAJNkCHQ0l/BYfKwv8?=
 =?us-ascii?Q?r2lOJZZrQNDJ4SNIZSpnPU9eVCYHCNyp11mV3qZLoJQjZX8rD4xLrHoVAD77?=
 =?us-ascii?Q?kwxpNlVxzeKxs1kjdeTTxb9G71ipbn5su5f6ps3O6db4xhLX2+hlkfrvq+XV?=
 =?us-ascii?Q?fweugVaon5FJ85hezDPFXtp6cfNLqoUo+4PvIGJvw+4eecis/05VrWu4XvFH?=
 =?us-ascii?Q?uzjW9o7cvgRpKa7/I2Jn5hhrBv9sj5FXi5D1bFCLXTGEDNAEXfe65alNAcl4?=
 =?us-ascii?Q?zMaGKPx/8BmigYFqTTz8+sKDe/cD9wt41cJAJ4oa28oJM8MjWPgTs42rrekP?=
 =?us-ascii?Q?04gnwCVZcjK92V8BljT6KzKEBtbfQGceGHXjqGINs9Gf3ACTUbqtCNW+Y6kT?=
 =?us-ascii?Q?4+e6Sac3kkqmk0KJPiHKX0HO1yrhvofs7U+0e6gf496FIZMeYzErgdpWjSwx?=
 =?us-ascii?Q?zkPuNC7AkznizFt/h2ggJTHP0AnXkytj7j08WYVpPFuReadKoqAcqE6On6bb?=
 =?us-ascii?Q?4HxkXyhuMqa69d+ZuE45aDNIUJmiolauZrcsipcHlKLQADB2Ft9FUu7f8BOu?=
 =?us-ascii?Q?M6EjFr97PyL3mbMsAxCc2HW8SCtIgnT+9Sct4uWEuvDoeGGTRT38VG0RQk5i?=
 =?us-ascii?Q?sUwdxPz4Pa3MGRUF3WnwFcl9CVCqkFgN7//BFvutPJNKUWcz1IZ9CVby0xTd?=
 =?us-ascii?Q?aHPkWCfOZdssyVraNTfva9XpCYv+DkK3aC54hAStQgCqRKME3ZYzcTmJ+kHz?=
 =?us-ascii?Q?IzOeB2sjZJIdYMRLaYDwUsHIqTGWR1FRWE6MMYs3RYqJB3MoSOPfzliFpIMq?=
 =?us-ascii?Q?jfQ4J4YWTb9bdwthtCypThP5d+2ZH5xSWcKOe//Y1wHGQ/hlNaB09r+urHGm?=
 =?us-ascii?Q?mzJcOFQ+a1mdZa0AlDBA88fhqyEJWktWMmv24ctPE1l7OECNjqkITulNI9te?=
 =?us-ascii?Q?mf9CWkqpaJPtz6bF65wWAfiMDNr1acgLwu1j6EoV5UQGQ4UPlIAuvGWD6rP+?=
 =?us-ascii?Q?WsCE+4x49FjlHsWUUvKakgk9IMJhn1/V8mKawBcTHrq0YWNXgFAJSqJjKEHA?=
 =?us-ascii?Q?JhgyliBNzgnKhnDWlZA9aJhkRr4IqDXQ11g2/ru8ACKPOJ4hvnX8ap4U74tZ?=
 =?us-ascii?Q?OHaOUcsBXgxQWmoNVRCXO7gYmat0+ds8k2zvjGsq1hhSl3u6ew+hun1ya/iN?=
 =?us-ascii?Q?OlVbcOIREQp87rlFu9tXNg3elaJRQsogrUxKJb2pYRv+zwL0VdzJrtrLLUG3?=
 =?us-ascii?Q?zO7dcPfXLK7dsFe/rOOvLzokBVF6u+h1nRUOygDvp3z9rOVNE5qsZ+fbKO7+?=
 =?us-ascii?Q?6VJUXbX8G7R0PfU/Sf3wUnsC2RSoaYnoVAFUMbScWkYxs2oZdYqwszIsFGwk?=
 =?us-ascii?Q?5kWsqlOM6aIxBkQGnOzqwTJxaXtn8NvZWCq4dTmecgdsyYs12yrp29TVr5/I?=
 =?us-ascii?Q?GH/oNd9lc1ZtcUC+CjhVpHFiqKhw8OPVy9XD+svXSdVAfqW8baB26m2bfFl1?=
 =?us-ascii?Q?qXZjXqIYl8rIpXPrcNUO75ihC7pdEaasjmkA2PWWfvVtGlQdWjeU?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f50cba35-bba6-4dc1-9a56-08df59b4fd20
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:36:38.6967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i/Iof6nWfAM1wy38Rh8yhA7k0ropxrfjcBmiSaf3BY7qdHnEz+XCxBQaxeTSIylpaOIKVXFrsdupDnWrHkk+lcmia3RLKOE7ngg15Ib2lhNqfPUeBfpikCo24dExjGw4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0484

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

Add a driver that reports the errors logged in the error banks that
implement the RISC-V RAS Error-record Register Interface (RERI) through
the EDAC device interface. It only relies on the registers and fields
that RERI defines, and binds to the "riscv,reri" compatible. The first
user is the StarFive JHB100 SoC, which logs the SRAM ECC and datapath
parity errors of its partitions in RERI error banks.

Each error bank is an EDAC device with one block per error record, and
the "name" attribute of a block tells which error source the record
belongs to.

Only support the register layout of RERI version 1.0, and do not bind to
an error bank that reports another version or layout.

Route uncorrected errors to the high-priority RAS signal. Let hardware
count the corrected errors and only signal a counter overflow, through
the low-priority signal, and report the count when the EDAC core polls
the device. Deferred uncorrected errors are not signalled and are
reported by the poll as well. A record counts one uncorrected error for
each class of uncorrected error it logged, and one more if it flags
multiple occurrences, as the number of the lost ones is unknown.

The CE counters keep counting across a reboot and while the driver is
not bound. Start from their current values when the driver is bound, so
that corrected errors are not reported twice.

Read an error record as the RERI specification describes it: flag the
read as being in progress, read the record, check that hardware did not
update it in the meantime, and only then invalidate it.

Leave the clock and the reset of the error banks alone. The error banks
of the JHB100 do not record errors while the clock is gated or the reset
is asserted, and they have to keep recording errors while the driver is
not bound.

With CONFIG_EDAC_DEBUG, provide debugfs files that inject a corrected or
an uncorrected error into an error record. The injected errors carry
error codes from the range that RERI designates for custom use. Only
decode them as injected errors for a record that an error was injected
into, the vendor of an error bank defines what they mean otherwise.

Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
---
Changes in v2:
- Make it a driver for any RERI error bank: rename it to
  riscv_reri_edac, bind to "riscv,reri" and read "riscv,record-names"
  (Drew)
- Do not bind to an error bank with a register layout other than the one
  of RERI version 1.0
- Only decode the custom error codes of the injected errors for the
  records that an error was injected into
- Let the EDAC core allocate the private data, it freed the devres
  allocated one on unbind (Sashiko)
- Count a CE counter overflow also when the counter went past its last
  value (Sashiko)
- Check that a record was not updated while it was read before
  invalidating it, rather than after (Sashiko)
- Start from the current CE counter values when the driver is bound
  (Sashiko)
- Count a deferred and an uncorrected error that are logged in the same
  record as two uncorrected errors (Sashiko)
- Never write back the error injection delay (Sashiko)
---
 .../ABI/testing/sysfs-devices-edac-riscv-reri |   8 +
 MAINTAINERS                                   |   9 +
 drivers/edac/Kconfig                          |  16 +
 drivers/edac/Makefile                         |   1 +
 drivers/edac/riscv_reri_edac.c                | 721 ++++++++++++++++++
 5 files changed, 755 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-edac-riscv-reri
 create mode 100644 drivers/edac/riscv_reri_edac.c

diff --git a/Documentation/ABI/testing/sysfs-devices-edac-riscv-reri b/Documentation/ABI/testing/sysfs-devices-edac-riscv-reri
new file mode 100644
index 000000000000..3b07e7464ba3
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-devices-edac-riscv-reri
@@ -0,0 +1,8 @@
+What:		/sys/devices/system/edac/reri-<bank>/reri-<bank>0/<bank><N>/name
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	linux-edac@vger.kernel.org
+Description:	(RO) Name of the error source that is wired to error record
+		<N> of the RISC-V RERI error bank <bank>, as given by the
+		"riscv,record-names" property of the device tree node of the
+		error bank.
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..11ce52ee3529 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9777,6 +9777,15 @@ L:	linux-edac@vger.kernel.org
 S:	Maintained
 F:	drivers/edac/qcom_edac.c
 
+EDAC-RISCV-RERI
+M:	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
+L:	linux-edac@vger.kernel.org
+L:	linux-riscv@lists.infradead.org
+S:	Supported
+F:	Documentation/ABI/testing/sysfs-devices-edac-riscv-reri
+F:	Documentation/devicetree/bindings/edac/riscv,reri.yaml
+F:	drivers/edac/riscv_reri_edac.c
+
 EDAC-SBRIDGE
 M:	Tony Luck <tony.luck@intel.com>
 R:	Qiuxu Zhuo <qzhuo@nvidia.com>
diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 4c70729b0d3a..e799fb6bb8ed 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -586,6 +586,22 @@ config EDAC_CORTEX_A72
 	  The detected and reported errors are from reading CPU/L2 memory error
 	  syndrome registers.
 
+config EDAC_RISCV_RERI
+	tristate "RISC-V RERI error banks"
+	depends on RISCV || COMPILE_TEST
+	help
+	  Support for the error banks that report hardware errors through
+	  the RISC-V RAS Error-record Register Interface (RERI), such as the
+	  ones that report the SRAM ECC and datapath parity errors of the
+	  StarFive JHB100 SoC.
+
+	  With CONFIG_EDAC_DEBUG, the "inject_ce" and "inject_ue" files in
+	  the EDAC debugfs directory of an error bank inject an error into
+	  one of its error records.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called riscv_reri_edac.
+
 config EDAC_VERSALNET
 	tristate "AMD VersalNET DDR Controller"
 	depends on CDX_CONTROLLER && ARCH_ZYNQMP
diff --git a/drivers/edac/Makefile b/drivers/edac/Makefile
index 4020ea60738a..f5f62510243d 100644
--- a/drivers/edac/Makefile
+++ b/drivers/edac/Makefile
@@ -93,4 +93,5 @@ obj-$(CONFIG_EDAC_VERSAL)		+= versal_edac.o
 obj-$(CONFIG_EDAC_LOONGSON)		+= loongson_edac.o
 obj-$(CONFIG_EDAC_VERSALNET)		+= versalnet_edac.o
 obj-$(CONFIG_EDAC_CORTEX_A72)		+= a72_edac.o
+obj-$(CONFIG_EDAC_RISCV_RERI)		+= riscv_reri_edac.o
 obj-$(CONFIG_EDAC_DUMMY)		+= dummy_edac.o
diff --git a/drivers/edac/riscv_reri_edac.c b/drivers/edac/riscv_reri_edac.c
new file mode 100644
index 000000000000..c736fab24225
--- /dev/null
+++ b/drivers/edac/riscv_reri_edac.c
@@ -0,0 +1,721 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * RISC-V RAS Error-record Register Interface (RERI) EDAC driver
+ *
+ * Copyright (C) 2024 StarFive Technology Co., Ltd.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/debugfs.h>
+#include <linux/device.h>
+#include <linux/edac.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/lockdep.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+#include <linux/sysfs.h>
+#include <linux/types.h>
+
+#include "edac_module.h"
+
+#define RERI_VENDOR_IMPL_ID		0x0
+#define RERI_VENDOR_ID			GENMASK_ULL(31, 0)
+#define RERI_IMPL_ID			GENMASK_ULL(63, 32)
+
+#define RERI_BANK_INFO			0x8
+#define RERI_BANK_VERSION		GENMASK_ULL(63, 56)
+#define RERI_BANK_VERSION_1		0x1
+#define RERI_BANK_LAYOUT		GENMASK_ULL(23, 22)
+#define RERI_BANK_NUMBER_RECORD		GENMASK_ULL(21, 16)
+#define RERI_BANK_INSTANCE_ID		GENMASK_ULL(15, 0)
+
+#define RERI_VALID_SUMMARY		0x10
+#define RERI_VALID_BITMAP		GENMASK_ULL(63, 1)
+#define RERI_VALID_SV			BIT_ULL(0)
+
+#define RERI_RECORD_OFFSET(x)		(0x40 + ((x) << 6))
+
+#define RERI_RECORD_CONTROL(x)		RERI_RECORD_OFFSET(x)
+#define RERI_CONTROL_CUSTOM		GENMASK_ULL(63, 60)
+#define RERI_CONTROL_SRDP		BIT_ULL(49)
+#define RERI_CONTROL_SINV		BIT_ULL(48)
+#define RERI_CONTROL_EID		GENMASK_ULL(47, 32)
+#define RERI_CONTROL_UECS		GENMASK_ULL(7, 6)
+#define RERI_CONTROL_UEDS		GENMASK_ULL(5, 4)
+#define RERI_CONTROL_CES		GENMASK_ULL(3, 2)
+#define RERI_CONTROL_CECE		BIT_ULL(1)
+#define RERI_CONTROL_ELSE		BIT_ULL(0)
+
+#define RERI_EID_MAX			0xFFFF
+#define RERI_SIGNAL_LOW			0x1
+#define RERI_SIGNAL_HIGH		0x2
+
+#define RERI_RECORD_STATUS(x)		(RERI_RECORD_OFFSET(x) + 0x08)
+#define RERI_STATUS_CEC			GENMASK_ULL(63, 48)
+#define RERI_STATUS_EC			GENMASK_ULL(31, 24)
+#define RERI_STATUS_RDIP		BIT_ULL(23)
+#define RERI_STATUS_CECO		BIT_ULL(21)
+#define RERI_STATUS_SCRUB		BIT_ULL(20)
+#define RERI_STATUS_TSV			BIT_ULL(17)
+#define RERI_STATUS_SIV			BIT_ULL(16)
+#define RERI_STATUS_AIT			GENMASK_ULL(15, 12)
+#define RERI_STATUS_IV			BIT_ULL(11)
+#define RERI_STATUS_TT			GENMASK_ULL(10, 8)
+#define RERI_STATUS_C			BIT_ULL(7)
+#define RERI_STATUS_MO			BIT_ULL(6)
+#define RERI_STATUS_PRI			GENMASK_ULL(5, 4)
+#define RERI_STATUS_UEC			BIT_ULL(3)
+#define RERI_STATUS_UED			BIT_ULL(2)
+#define RERI_STATUS_CE			BIT_ULL(1)
+#define RERI_STATUS_V			BIT_ULL(0)
+
+#define RERI_CEC_OVERFLOW		0x10000
+
+/*
+ * Error codes 64 - 255 are designated for custom use. The driver uses two
+ * of them for the errors it injects.
+ */
+#define RERI_EC_CUSTOM_BASE		0x40
+#define RERI_EC_INJECT_CE		0x40
+#define RERI_EC_INJECT_UEC		0x42
+
+#define RERI_RECORD_ADDR_INFO(x)	(RERI_RECORD_OFFSET(x) + 0x10)
+#define RERI_RECORD_INFO(x)		(RERI_RECORD_OFFSET(x) + 0x18)
+#define RERI_RECORD_SUPPL_INFO(x)	(RERI_RECORD_OFFSET(x) + 0x20)
+#define RERI_RECORD_TIMESTAMP(x)	(RERI_RECORD_OFFSET(x) + 0x28)
+
+/*
+ * How many times a record is read again when hardware keeps overwriting it
+ * while it is being read.
+ */
+#define RERI_MAX_READS			4
+
+/* Software state of an error record */
+struct riscv_reri_record {
+	/* Value of the hardware CE counter that is already accounted for */
+	u16 last_cec;
+	/* The pending CE counter overflow is already accounted for */
+	bool ceco_counted;
+	/* An error was injected and not reported yet */
+	bool injected;
+};
+
+/* The registers that describe a logged error */
+struct riscv_reri_error {
+	u64 status;
+	u64 addr_info;
+	u64 info;
+	u64 suppl_info;
+};
+
+struct riscv_reri_device {
+	void __iomem *base;
+	const char *bank_name;
+	const char **record_name;
+	struct riscv_reri_record *records;
+	unsigned int total_record;
+	struct edac_device_ctl_info *edac_dev;
+	/* Serializes the access to the error records and the EDAC counters */
+	spinlock_t lock;
+};
+
+static const char * const riscv_reri_ec_desc[] = {
+	[0]  = "None",
+	[1]  = "Other unspecified error",
+	[2]  = "Corrupted data access error",
+	[3]  = "Cache block data error",
+	[4]  = "Cache scrubbing detected error",
+	[5]  = "Cache address/control state error",
+	[6]  = "Cache unspecified error",
+	[7]  = "Snoop-filter/directory address/control state error",
+	[8]  = "Snoop-filter/directory unspecified error",
+	[9]  = "TLB/Page-walk cache data error",
+	[10] = "TLB/Page-walk cache address/control state error",
+	[11] = "TLB/Page-walk cache unspecified error",
+	[12] = "Hart state error",
+	[13] = "Interrupt controller state error",
+	[14] = "Interconnect data error",
+	[15] = "Interconnect other error",
+	[16] = "Internal watchdog error",
+	[17] = "Internal datapath, memory or execution error",
+	[18] = "System memory command/address bus error",
+	[19] = "System memory unspecified error",
+	[20] = "System memory data error",
+	[21] = "System Memory scrubbing detected error",
+	[22] = "Protocol Error - illegal input/output error",
+	[23] = "Protocol Error - illegal/unexpected state error",
+	[24] = "Protocol Error - timeout error",
+	[25] = "System internal controller error",
+	[26] = "Deferred error pass-through not supported",
+	[27] = "PCIe/CXL detected error",
+	/* 28 - 63 are reserved for future standard use */
+};
+
+static const char *riscv_reri_error_encoding(u8 ec, bool injected)
+{
+	/*
+	 * The vendor of the error bank defines what the custom error codes
+	 * mean, the driver only knows the ones of the errors it injected.
+	 */
+	if (injected && ec == RERI_EC_INJECT_CE)
+		return "Manual Error Inject CE";
+
+	if (injected && ec == RERI_EC_INJECT_UEC)
+		return "Manual Error Inject UEC";
+
+	if (ec < ARRAY_SIZE(riscv_reri_ec_desc) && riscv_reri_ec_desc[ec])
+		return riscv_reri_ec_desc[ec];
+
+	if (ec < RERI_EC_CUSTOM_BASE)
+		return "Unspecified standard error";
+
+	return "Unspecified custom error";
+}
+
+/* The information registers only hold defined values when flagged as valid */
+static void riscv_reri_read_error(struct riscv_reri_device *reri,
+				  unsigned int idx,
+				  struct riscv_reri_error *err)
+{
+	err->status = readq(reri->base + RERI_RECORD_STATUS(idx));
+
+	if (FIELD_GET(RERI_STATUS_AIT, err->status))
+		err->addr_info = readq(reri->base + RERI_RECORD_ADDR_INFO(idx));
+
+	if (err->status & RERI_STATUS_IV)
+		err->info = readq(reri->base + RERI_RECORD_INFO(idx));
+
+	if (err->status & RERI_STATUS_SIV)
+		err->suppl_info = readq(reri->base + RERI_RECORD_SUPPL_INFO(idx));
+}
+
+static void riscv_reri_log_error_info(struct riscv_reri_device *reri,
+				      unsigned int idx,
+				      const struct riscv_reri_error *err)
+{
+	struct device *dev = reri->edac_dev->dev;
+	const char *name = reri->record_name[idx];
+
+	if (FIELD_GET(RERI_STATUS_AIT, err->status))
+		dev_warn(dev, "%s: address/info type %llu: %#llx\n", name,
+			 FIELD_GET(RERI_STATUS_AIT, err->status),
+			 err->addr_info);
+
+	if (err->status & RERI_STATUS_IV)
+		dev_warn(dev, "%s: info: %#llx\n", name, err->info);
+
+	if (err->status & RERI_STATUS_SIV)
+		dev_warn(dev, "%s: supplemental info: %#llx\n", name,
+			 err->suppl_info);
+}
+
+/*
+ * Report and invalidate the error logged in a record and account for the
+ * corrected errors counted by it.
+ *
+ * Returns true if there was anything to report.
+ */
+static bool riscv_reri_check_record(struct riscv_reri_device *reri,
+				    unsigned int idx)
+{
+	void __iomem *control_reg = reri->base + RERI_RECORD_CONTROL(idx);
+	void __iomem *status_reg = reri->base + RERI_RECORD_STATUS(idx);
+	const char *ce_msg = "CE not logged in the error record";
+	struct edac_device_ctl_info *edac_dev = reri->edac_dev;
+	struct riscv_reri_record *record = &reri->records[idx];
+	unsigned int ce_count, ue_count, i;
+	struct riscv_reri_error err;
+	u64 control, status;
+	bool ce_logged = false;
+	bool handled = false;
+	const char *msg;
+	u16 cec;
+	u8 ec;
+
+	lockdep_assert_held(&reri->lock);
+
+	/*
+	 * sinv and srdp always read as zero. eid is left out, writing it back
+	 * would start an error injection again.
+	 */
+	control = readq(control_reg) & ~RERI_CONTROL_EID;
+	status = readq(status_reg);
+
+	for (i = 0; (status & RERI_STATUS_V) && i < RERI_MAX_READS; i++) {
+		handled = true;
+
+		/*
+		 * Flag the read as being in progress. Hardware clears rdip
+		 * again when a new error updates the record.
+		 */
+		writeq(control | RERI_CONTROL_SRDP, control_reg);
+		riscv_reri_read_error(reri, idx, &err);
+
+		/* Updated while it was read, read the new error instead */
+		status = readq(status_reg);
+		if (!(status & RERI_STATUS_RDIP))
+			continue;
+
+		/*
+		 * Hardware does not invalidate the record if a new error has
+		 * updated it since, the next iteration reads that error.
+		 */
+		writeq(control | RERI_CONTROL_SINV, control_reg);
+		status = readq(status_reg);
+
+		riscv_reri_log_error_info(reri, idx, &err);
+
+		/* ec describes the most severe error class that is logged */
+		ec = FIELD_GET(RERI_STATUS_EC, err.status);
+		msg = riscv_reri_error_encoding(ec, record->injected);
+		record->injected = false;
+		if (err.status & (RERI_STATUS_UEC | RERI_STATUS_UED)) {
+			/*
+			 * uec and ued are sticky, both are set if errors of both
+			 * classes occurred. mo: at least one more error of the
+			 * most severe class occurred.
+			 */
+			ue_count = !!(err.status & RERI_STATUS_UEC) +
+				   !!(err.status & RERI_STATUS_UED) +
+				   !!(err.status & RERI_STATUS_MO);
+			edac_device_handle_ue_count(edac_dev, ue_count, 0, idx,
+						    msg);
+		} else if (err.status & RERI_STATUS_CE) {
+			ce_logged = true;
+			ce_msg = msg;
+		}
+	}
+
+	/* cec keeps counting no matter what the record holds, it wraps around */
+	cec = FIELD_GET(RERI_STATUS_CEC, status);
+	ce_count = (u16)(cec - record->last_cec);
+
+	if (!(status & RERI_STATUS_CECO)) {
+		record->ceco_counted = false;
+	} else {
+		/*
+		 * The counter wrapped around. Unless it ended up below its
+		 * last value, the difference does not show the wrap.
+		 */
+		if (!record->ceco_counted && cec >= record->last_cec)
+			ce_count += RERI_CEC_OVERFLOW;
+
+		/*
+		 * ceco is cleared by writing the status register. Hardware
+		 * only accepts the write while the record is invalid, so a
+		 * corrected error that is logged in between makes hardware
+		 * drop the write instead of losing the new count.
+		 */
+		if (!(status & RERI_STATUS_V))
+			writeq(status & ~RERI_STATUS_CECO, status_reg);
+
+		record->ceco_counted = !!(readq(status_reg) & RERI_STATUS_CECO);
+	}
+
+	record->last_cec = cec;
+
+	/* A logged CE that was not counted, e.g. an injected one */
+	if (ce_logged && !ce_count)
+		ce_count = 1;
+
+	if (ce_count) {
+		handled = true;
+		edac_device_handle_ce_count(edac_dev, ce_count, 0, idx, ce_msg);
+	}
+
+	return handled;
+}
+
+static bool riscv_reri_check_records(struct riscv_reri_device *reri)
+{
+	bool handled = false;
+	unsigned int i;
+
+	guard(spinlock_irqsave)(&reri->lock);
+
+	for (i = 0; i < reri->total_record; i++)
+		handled |= riscv_reri_check_record(reri, i);
+
+	return handled;
+}
+
+/*
+ * Both RAS signals are handled alike: whichever handler runs first reports
+ * every record that holds an error, regardless of its severity.
+ */
+static irqreturn_t riscv_reri_irq_handler(int irq, void *dev_id)
+{
+	return IRQ_RETVAL(riscv_reri_check_records(dev_id));
+}
+
+/*
+ * With cece set a CE is only signalled when the CE counter overflows, poll
+ * the records to report the corrected errors in time.
+ */
+static void riscv_reri_check(struct edac_device_ctl_info *edac_dev)
+{
+	riscv_reri_check_records(edac_dev->pvt_info);
+}
+
+/* Returns the number of records of the bank, which must have a name each */
+static int riscv_reri_count_records(struct device *dev, void __iomem *base)
+{
+	unsigned int nr_records;
+	u64 bank_info;
+	int count;
+
+	/* The layout of the registers depends on version and layout */
+	bank_info = readq(base + RERI_BANK_INFO);
+	if (FIELD_GET(RERI_BANK_VERSION, bank_info) != RERI_BANK_VERSION_1 ||
+	    FIELD_GET(RERI_BANK_LAYOUT, bank_info))
+		return dev_err_probe(dev, -ENODEV,
+				     "unsupported register layout: version %llu layout %llu\n",
+				     FIELD_GET(RERI_BANK_VERSION, bank_info),
+				     FIELD_GET(RERI_BANK_LAYOUT, bank_info));
+
+	nr_records = FIELD_GET(RERI_BANK_NUMBER_RECORD, bank_info);
+
+	count = of_property_count_strings(dev->of_node, "riscv,record-names");
+	if (count < 0)
+		return dev_err_probe(dev, count,
+				     "failed to read riscv,record-names\n");
+
+	if (count != nr_records)
+		return dev_err_probe(dev, -EINVAL,
+				     "%d record names for %u records\n",
+				     count, nr_records);
+
+	return count;
+}
+
+static int riscv_reri_init_records(struct device *dev,
+				   struct riscv_reri_device *reri,
+				   unsigned int count)
+{
+	unsigned int i;
+	u64 status;
+	int ret;
+
+	reri->record_name = devm_kcalloc(dev, count, sizeof(*reri->record_name),
+					 GFP_KERNEL);
+	reri->records = devm_kcalloc(dev, count, sizeof(*reri->records),
+				     GFP_KERNEL);
+	if (!reri->record_name || !reri->records)
+		return -ENOMEM;
+
+	ret = of_property_read_string_array(dev->of_node, "riscv,record-names",
+					    reri->record_name, count);
+	if (ret < 0)
+		return dev_err_probe(dev, ret,
+				     "failed to read riscv,record-names\n");
+
+	/*
+	 * The CE counters keep counting while the driver is not bound and
+	 * across a reboot. Start from their current values, so that the
+	 * corrected errors that were already reported are not reported again.
+	 */
+	for (i = 0; i < count; i++) {
+		status = readq(reri->base + RERI_RECORD_STATUS(i));
+		reri->records[i].last_cec = FIELD_GET(RERI_STATUS_CEC, status);
+		reri->records[i].ceco_counted = !!(status & RERI_STATUS_CECO);
+	}
+
+	reri->total_record = count;
+
+	return 0;
+}
+
+static ssize_t riscv_reri_block_name_show(struct kobject *kobj,
+					  struct attribute *attr, char *data)
+{
+	struct edac_device_block *block =
+		container_of(kobj, struct edac_device_block, kobj);
+	struct riscv_reri_device *reri = block->instance->ctl->pvt_info;
+
+	return sysfs_emit(data, "%s\n",
+			  reri->record_name[block - block->instance->blocks]);
+}
+
+/* The attributes carry no per-block data, all blocks share them */
+static struct edac_dev_sysfs_block_attribute riscv_reri_block_attrs[] = {
+	{
+		.attr = {
+			.name = "name",
+			.mode = 0444,
+		},
+		.show = riscv_reri_block_name_show,
+	},
+};
+
+static int riscv_reri_inject(struct riscv_reri_device *reri, u64 idx, bool ue)
+{
+	void __iomem *control_reg, *status_reg;
+	u64 control, status;
+
+	if (idx >= reri->total_record)
+		return -EINVAL;
+
+	control_reg = reri->base + RERI_RECORD_CONTROL(idx);
+	status_reg = reri->base + RERI_RECORD_STATUS(idx);
+
+	guard(spinlock_irqsave)(&reri->lock);
+
+	/* Report what the record holds, it must be invalid to be written */
+	riscv_reri_check_record(reri, idx);
+
+	/*
+	 * Keep hardware from logging into the record while it is written,
+	 * and stop an injection that is still counting down.
+	 */
+	control = readq(control_reg) & ~RERI_CONTROL_EID;
+	writeq(control & ~RERI_CONTROL_ELSE, control_reg);
+
+	status = readq(status_reg);
+	if (status & RERI_STATUS_V) {
+		writeq(control, control_reg);
+		return -EBUSY;
+	}
+
+	/* Keep the CE counter and describe the error to inject */
+	status &= RERI_STATUS_CEC | RERI_STATUS_CECO;
+	if (ue)
+		status |= RERI_STATUS_UEC |
+			  FIELD_PREP(RERI_STATUS_EC, RERI_EC_INJECT_UEC);
+	else
+		status |= RERI_STATUS_CE |
+			  FIELD_PREP(RERI_STATUS_EC, RERI_EC_INJECT_CE);
+	writeq(status, status_reg);
+	reri->records[idx].injected = true;
+
+	/*
+	 * The record becomes valid once eid has counted down to zero. An UE
+	 * is then signalled, a CE is picked up by the next poll.
+	 */
+	control |= FIELD_PREP(RERI_CONTROL_EID, RERI_EID_MAX);
+	writeq(control, control_reg);
+
+	return 0;
+}
+
+static int riscv_reri_inject_ce_set(void *data, u64 val)
+{
+	return riscv_reri_inject(data, val, false);
+}
+DEFINE_SIMPLE_ATTRIBUTE(riscv_reri_inject_ce_fops, NULL,
+			riscv_reri_inject_ce_set, "%llu\n");
+
+static int riscv_reri_inject_ue_set(void *data, u64 val)
+{
+	return riscv_reri_inject(data, val, true);
+}
+DEFINE_SIMPLE_ATTRIBUTE(riscv_reri_inject_ue_fops, NULL,
+			riscv_reri_inject_ue_set, "%llu\n");
+
+static void riscv_reri_debugfs_remove(void *data)
+{
+	edac_debugfs_remove_recursive(data);
+}
+
+/* Writing a record number to the files injects an error into that record */
+static int riscv_reri_debugfs_init(struct riscv_reri_device *reri,
+				   const char *name)
+{
+	struct dentry *dir;
+
+	if (!IS_ENABLED(CONFIG_EDAC_DEBUG))
+		return 0;
+
+	dir = edac_debugfs_create_dir(name);
+	edac_debugfs_create_file("inject_ce", 0200, dir, reri,
+				 &riscv_reri_inject_ce_fops);
+	edac_debugfs_create_file("inject_ue", 0200, dir, reri,
+				 &riscv_reri_inject_ue_fops);
+
+	return devm_add_action_or_reset(reri->edac_dev->dev,
+					riscv_reri_debugfs_remove, dir);
+}
+
+/* Route UEC to the high and CE counter overflows to the low priority signal */
+static void riscv_reri_enable_signals(struct riscv_reri_device *reri)
+{
+	unsigned int i;
+	u64 control;
+
+	guard(spinlock_irqsave)(&reri->lock);
+
+	for (i = 0; i < reri->total_record; i++) {
+		control = readq(reri->base + RERI_RECORD_CONTROL(i));
+		control &= ~(RERI_CONTROL_UECS | RERI_CONTROL_UEDS |
+			     RERI_CONTROL_CES | RERI_CONTROL_EID);
+		control |= FIELD_PREP(RERI_CONTROL_UECS, RERI_SIGNAL_HIGH) |
+			   FIELD_PREP(RERI_CONTROL_CES, RERI_SIGNAL_LOW) |
+			   RERI_CONTROL_CECE | RERI_CONTROL_ELSE;
+		writeq(control, reri->base + RERI_RECORD_CONTROL(i));
+	}
+}
+
+/* A logged error is reported when the driver is bound again */
+static void riscv_reri_disable_signals(void *data)
+{
+	struct riscv_reri_device *reri = data;
+	unsigned int i;
+	u64 control;
+
+	guard(spinlock_irqsave)(&reri->lock);
+
+	for (i = 0; i < reri->total_record; i++) {
+		control = readq(reri->base + RERI_RECORD_CONTROL(i));
+		control &= ~(RERI_CONTROL_UECS | RERI_CONTROL_UEDS |
+			     RERI_CONTROL_CES | RERI_CONTROL_EID);
+		writeq(control, reri->base + RERI_RECORD_CONTROL(i));
+	}
+}
+
+static void riscv_reri_free_ctl_info(void *data)
+{
+	edac_device_free_ctl_info(data);
+}
+
+static void riscv_reri_del_device(void *data)
+{
+	edac_device_del_device(data);
+}
+
+static int riscv_reri_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct edac_device_ctl_info *edac_dev;
+	char edac_name[EDAC_DEVICE_NAME_LEN];
+	struct riscv_reri_device *reri;
+	struct edac_device_block *block;
+	const char *hi_name, *lo_name, *bank_name;
+	int high_irq, low_irq, count, ret;
+	void __iomem *base;
+	unsigned int i;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	ret = of_property_read_string(dev->of_node, "label", &bank_name);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read label\n");
+
+	count = riscv_reri_count_records(dev, base);
+	if (count < 0)
+		return count;
+
+	high_irq = platform_get_irq_byname(pdev, "hp");
+	if (high_irq < 0)
+		return high_irq;
+
+	low_irq = platform_get_irq_byname(pdev, "lp");
+	if (low_irq < 0)
+		return low_irq;
+
+	hi_name = devm_kasprintf(dev, GFP_KERNEL, "%s-hi", dev_name(dev));
+	lo_name = devm_kasprintf(dev, GFP_KERNEL, "%s-lo", dev_name(dev));
+	if (!hi_name || !lo_name)
+		return -ENOMEM;
+
+	/* The EDAC core would silently truncate a longer name */
+	if (snprintf(edac_name, sizeof(edac_name), "reri-%s",
+		     bank_name) >= sizeof(edac_name))
+		return dev_err_probe(dev, -EINVAL, "label \"%s\" is too long\n",
+				     bank_name);
+
+	/*
+	 * The EDAC core allocates reri as private data and frees it with the
+	 * EDAC device. It only copies the names, it does not modify them.
+	 */
+	edac_dev = edac_device_alloc_ctl_info(sizeof(*reri), edac_name, 1,
+					      (char *)bank_name, count, 0,
+					      edac_device_alloc_index());
+	if (!edac_dev)
+		return -ENOMEM;
+
+	/*
+	 * Registered before the interrupts are requested, so that it is
+	 * released after the interrupt handlers are gone.
+	 */
+	ret = devm_add_action_or_reset(dev, riscv_reri_free_ctl_info,
+				       edac_dev);
+	if (ret)
+		return ret;
+
+	reri = edac_dev->pvt_info;
+	spin_lock_init(&reri->lock);
+	reri->base = base;
+	reri->bank_name = bank_name;
+
+	ret = riscv_reri_init_records(dev, reri, count);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < reri->total_record; i++) {
+		block = &edac_dev->blocks[i];
+		block->block_attributes = riscv_reri_block_attrs;
+		block->nr_attribs = ARRAY_SIZE(riscv_reri_block_attrs);
+	}
+
+	/* Everything the interrupt handlers use must be set up from here on */
+	reri->edac_dev = edac_dev;
+	edac_dev->dev = dev;
+	edac_dev->mod_name = dev->driver->name;
+	edac_dev->ctl_name = dev->driver->name;
+	edac_dev->dev_name = dev_name(dev);
+	edac_dev->edac_check = riscv_reri_check;
+
+	ret = devm_request_irq(dev, high_irq, riscv_reri_irq_handler, 0,
+			       hi_name, reri);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request hp interrupt\n");
+
+	ret = devm_request_irq(dev, low_irq, riscv_reri_irq_handler, 0,
+			       lo_name, reri);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request lp interrupt\n");
+
+	/* edac_device_add_device() does not return an errno */
+	if (edac_device_add_device(edac_dev))
+		return dev_err_probe(dev, -ENXIO, "failed to register EDAC device\n");
+
+	ret = devm_add_action_or_reset(dev, riscv_reri_del_device, dev);
+	if (ret)
+		return ret;
+
+	riscv_reri_enable_signals(reri);
+
+	ret = devm_add_action_or_reset(dev, riscv_reri_disable_signals,
+				       reri);
+	if (ret)
+		return ret;
+
+	return riscv_reri_debugfs_init(reri, edac_name);
+}
+
+static const struct of_device_id riscv_reri_of_match[] = {
+	{ .compatible = "riscv,reri" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, riscv_reri_of_match);
+
+static struct platform_driver riscv_reri_driver = {
+	.probe = riscv_reri_probe,
+	.driver = {
+		.name = "riscv-reri",
+		.of_match_table = riscv_reri_of_match,
+	},
+};
+module_platform_driver(riscv_reri_driver);
+
+MODULE_DESCRIPTION("RISC-V RERI EDAC driver");
+MODULE_AUTHOR("Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

