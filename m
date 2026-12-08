Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718991;
	b=gbspH9/IAz/4jzojw99HVYwg+ne9q266WvkCu9lgp+qf4DtrdF64JqYU9ZGSPtX1mSFT
	 7qSXUKdT47rRTTOhpFLRk7fybu2zG+/exiJmEIwUr2y5iMsqs3cuLAxamt7aeb1puLWq2
	 INMr8U2Oo6pXN/ATMQ/u5MgK+hrJx3LEnOSOjOEcoLdkLSVflxBDpDjo5YnckI0FCMzvc
	 J1o+Lh+EQtjVqCrqc9EWfpi4IAK4GKTxl7kzZzkPpHQTm2QrG45AgUz5CvcAdG9LyUqU8
	 e4MKBX9cr8Ez7pv/Hoh7gw9YvKmSTZUll4MzTnAG/yj7lRIHQ+X9NtoaKDaJOsIMzog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718991;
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
	bh=LDXW+dZVvzeG/xJvdLvhQUwax6A+spT4KVG3RSACjPE=;
	b=5g/wjneYdUkYGHsx754BbydlQVmAghJjlbri2g48lnkN+PM7oQzvc2MaUC5+HmMbTLIf
	 Xv72+9nf2F44ZaISCQIjqav1LYWkJIu7GCoDkxFK0ISiMmtYSguaXEeZ+hGtHA7Plgv5m
	 K8xQze1eYVlZYJHWJSci+zU/I05gpJkZc8TtG+uwbqi2QH3I2t9W3w4Q//wObyJhR4jAT
	 kx9eZb8lbpofHhyQbMRIIRXeZfYMVwfVBnstDrUAR3LWaW9qPvalK/MWfP5Z1QamKzxSo
	 3kMjG1Z8aKOtgW6xXZp/dDG12U0WkwU656pPzjdqFyyga/xVdHLi0qKSxPrRgE03l/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.99
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2099.outbound.protection.partner.outlook.cn [139.219.146.99])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0426D606A33A;
	Tue,  8 Dec 2026 08:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0426D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AVGGZKn7lEtLp1Z4jXexZ0Q3QywZZHW1RxN8yT6KD6aQfqYVQBxdsg5mFp8Kdg6apPIEjTBEOQ8daDw2oAP+lnBYGApoxX+n0UMtXeuoWmz2ICKQseXpqqBHpx0VlMRMejRvun9ncU/uXF8vMUsdA26/EfBrlTUM0l5mdda2cyY8an9uvxqbb/LgFEmx2nB/RowefTziq9iDyqjT2LeVr6YFL9Uk5pC1PL2VPxTKJsD8JYSzCGA6QTzHDtGJji8mUkJxZscJjCWjLcChP54apMD0XlhZBnHMkXJSPJBcCtcgtB3xHD9xkxaUu+vAzhIor/ZD1uNLBRW538oLYW6X1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LDXW+dZVvzeG/xJvdLvhQUwax6A+spT4KVG3RSACjPE=;
 b=MPbI/lZW5LBjzVvnDEcpsPbnI0vwVdDOaIKRJqWgnf0i/FdZvdLvY73x9mou6bU6YLSGbJBmsidwEYGNn2OWZ+Qs+A/a1dsfvsOj4M3pPN2QMG7fR7/Yp7phu8Bu03ja1m/j86OMQ0ImB6R3An8w5w9CQWgpksA18drpFrknDQ+ezuJmF5mqwmmlMz4SVavoLkVma1UNF+oKbBBbyqeXPMXGUjyD8U2g25ojnASQMoMIy0z1wSTv9d7GgjwFh25Cv1rFuji04sv0zxQAC5kDxifJ+vaqTCYx7UKMJgF1xwW2mOAvKz5JhOXQhIVawgbIxJQ6nKHF3MUTJJoVOvEphw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:36:07 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Tue, 8 Dec 2026 08:36:07 +0000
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
Subject: [PATCH 2/2] EDAC/starfive-reri: Add JHB100 RERI driver
Date: Tue,  8 Dec 2026 16:35:58 +0800
Message-Id: <20261208083558.2658-3-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
References: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 88f5dc73-ccec-434c-254c-08df55064dce
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|52116014|22082099003|18002099003|38350700014|261022075727099003|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	3589b5LmVD6DDnBvf8AHa+pXtPNxGNXDZMR9LMgh9/RAzUtC84EPXTA04xWnS7l5c3OwffnbMUkHxNoPs2Ahb2fj5Ft2cHpgik358DqvoabNd02/zIJdECcBJJ0jqX/c5W0eAMv0Q6K85IbLc4cUkGvbew8YX11yJg8ouWQq+gpk+aDqwO85Co5rkMcjWx7Z16FPaW9MSY+PyKLAwPFUXh/8wIzDmvR+vpHKxUvM5d+bJJyzb6hy/3eeKHzBSGq2qci+UVrEUTwytTtpCFbFq3TvEsyyuLUaGL7TkMaIchnqez5LKPiH62fgxTaBWM2FphYQkSxCg0Q2NNEfIMsKLenTxexsyyBZtkv7RhL5S1Y0DjBxb9L6MpGKQuq4Uhq4ovAii2PIWMN287KDEzNZSotcngqdtrYRT0T+4h6z1K2GzmRytYlW9i0mVrF/0eoGieH2vyuHIhutH8c4r+aGYtGGqpvP/dvDnD83LJO9EvHFAEKdBIjBr7b9K8InHrPpoyN5VfaYKFRfLwIncSbysnDj0jz6Z+i7qceHo8o1Lk+QrrJKUMg/QJHqa+/+0Why
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(52116014)(22082099003)(18002099003)(38350700014)(261022075727099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KMD9IBCSkSZ690XbnZK032wXK6mjGF6zZ6rAqf1aYfJorolSU6bXWb9iT9e7?=
 =?us-ascii?Q?2rBkETzujYaVu3ywJZYGzwJLb/qyu1QDc4UA5lAeiwPBTMavoEkXoXEdYECU?=
 =?us-ascii?Q?n+Tfew3k8KssR8WiVPJx7+Yes7tLsdQ8HRM4XBJNSfjEyKpkfJD7ncpmgMXJ?=
 =?us-ascii?Q?a/WA99XS0r9WxuEUPQCU8aa63u7xJaY77V6M0Vpen0jcOPXhghv5ee0H7Amc?=
 =?us-ascii?Q?W4CMqffZ2BdTxdjpC7FQmJsU5W/UxxQxtGvyYlY3e5quIxSGgOWfNSqoOtUU?=
 =?us-ascii?Q?emeWQce323rcOMVMk3fCk7oecnwxNSue94qKoJID9jSkPLvPcMj3vjZXlUa9?=
 =?us-ascii?Q?8kZeRv5qmjINVVUwCaYzs4hRTZqiApffwXFXR0LCCEKmcsj3HwzaO61KAh2+?=
 =?us-ascii?Q?/NWBT1p4MYMhRZRosSmpcCDjXNsiUSesY3QJFaeENuQcl6dFrTcrugTyPsBQ?=
 =?us-ascii?Q?bn22/TIlYsQu6L+41RTPhYq1PiQw1N2UXFzu5n3lNujBP/9HAunkCx0LbiPd?=
 =?us-ascii?Q?S7AE3+gmpuo5xdjrVFDqcHIFY6cWdGNe+TAOFo1CH2gj9qBEjethFw53U8RO?=
 =?us-ascii?Q?VE01J3FYDFJTNtqc1n+2hcvqFri3mZSzlrtHSczQfjqbiRUG43TN3hbWFIkj?=
 =?us-ascii?Q?+e7nh7mhZuoyzLwBinRE0DgQS19KE8uDGdPBCwyuzIKFEUdkYIRttJJmVasU?=
 =?us-ascii?Q?6W1/S30XpTdVtS+qTOn/QEkm12lx8qM6DO1aIgYSXRkD5jQE6b9Q7c9YD8Ya?=
 =?us-ascii?Q?kn8MXCEydRlg4uFAxwP1heuv27SogOrAVOl1/Q4pyfnSqtyepIjwp6o0lsHo?=
 =?us-ascii?Q?pD4vpEh03SIEcgRxupXdpJzcrs9N6grRQrNmrixGCfzlHcnsdAIM0n5ljl8T?=
 =?us-ascii?Q?gy97bs/NsaZFiRqpfzrWGZOKs/dpAOSkcBaiVsvjIDFbdPrAGhtQQcaXFJQd?=
 =?us-ascii?Q?T92oD7ZB4UyqM9AWpJ43XAYVpigsPsa/goUmo8sucVz4iykZLlSETXQx9fc6?=
 =?us-ascii?Q?uF81eG4ytu3rBH2gFySXvG0HkDWRT+Yl++kopOMae3twAZ+8UeT29xjMho3g?=
 =?us-ascii?Q?RgDHTnXXHH1KeKNusUpH6P7gVzIQ5cw7JGDN8IDq6Reas9QReVmiwXFHpBBD?=
 =?us-ascii?Q?VvKedZqG5T0ICXM8sI5OhfEUAvi6yrYyVtPYbfTMrytL0UxUrPchQsJzfkJm?=
 =?us-ascii?Q?NmiA2GY8U+CMSDqKWQujW2q3p0PPuTpkodXxjv4f9fs8IciqVBL29FQkZiJm?=
 =?us-ascii?Q?H3Q7kzEKLp5NBf88XbJK6x0yM+/zOgUZASZiIFgO/7BmlhYbcGOmCAoMp0T8?=
 =?us-ascii?Q?4dKhKnbCO72VXmZhWxnbuqbXnps0gjOPz7oKEwAGAfvxosTBqMjBkSrspr1c?=
 =?us-ascii?Q?7gBL0RXzesJklaJ1vmJGe+5C2vkYpK1RDbf9MrIOAD/zROG0xujOgCXUozfO?=
 =?us-ascii?Q?2dFQL9Mgi+5QbvHEbEYlAlWQ2FpxEhAWs8Y/gDl8RrUaCaWYIHo22psrHY7f?=
 =?us-ascii?Q?WpVJ+MebhPwqmuZRg55DIcjOA2B0g42xrfGjy8hlR4KbvGxA0svRq1Pgj3kV?=
 =?us-ascii?Q?1XJ5GG4r5znqJ5jGQC9WsxVsTlWoMiil2C2pY8x5vDMgUb4iWscjrUvaSU8i?=
 =?us-ascii?Q?RV2+nwmxVnp4cScDHXFWSefkZHQzPeNz3ATc7M3jlUKeK7UZfp3Plqm2tJD8?=
 =?us-ascii?Q?YugAgoyzcGA+yXEnw8hw7RK8a8OG7dzXlfbbqJZYSl8Dvk/UtdGo0hmDJbku?=
 =?us-ascii?Q?FkrH9vAetHsZULNJFeqBWXvze3TT8Yk4pnS+ZZ1pfp7oYXIQAfn9?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88f5dc73-ccec-434c-254c-08df55064dce
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:36:07.4932
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h14Dh0MJ+ITl4sXNwj4Rk/Flt2R3ekEQ8kzERNLnZLvgPcdEeJGtet1wwbtfFkE8k9sBJsu6A5LzYdkvPbxd7njkGENYAVDCwKtm91SkexXna/Lmd4s0WNSXrtCZJz6D
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0756

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

The StarFive JHB100 SoC logs the SRAM ECC and datapath parity errors of
its partitions in error banks that implement the RISC-V RAS Error-record
Register Interface (RERI).

Add a driver that reports these errors through the EDAC device interface.
Each error bank is an EDAC device with one block per error record, and
the "name" attribute of a block tells which error source the record
belongs to.

Route uncorrected errors to the high-priority RAS signal. Let hardware
count the corrected errors and only signal a counter overflow, through
the low-priority signal, and report the count when the EDAC core polls
the device. Deferred uncorrected errors are not signalled and are
reported by the poll as well. A record that flags multiple occurrences
of an uncorrected error is counted as two uncorrected errors, as the
number of the lost ones is unknown.

Read an error record as the RERI specification describes it: flag the
read as being in progress, read the record, and invalidate it only if
hardware did not overwrite it in the meantime.

With CONFIG_EDAC_DEBUG, provide debugfs files that inject a corrected or
an uncorrected error into an error record.

Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
---
 .../testing/sysfs-devices-edac-starfive-reri  |   8 +
 MAINTAINERS                                   |   8 +
 drivers/edac/Kconfig                          |  15 +
 drivers/edac/Makefile                         |   1 +
 drivers/edac/starfive_reri_edac.c             | 654 ++++++++++++++++++
 5 files changed, 686 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-edac-starfive-reri
 create mode 100644 drivers/edac/starfive_reri_edac.c

diff --git a/Documentation/ABI/testing/sysfs-devices-edac-starfive-reri b/Documentation/ABI/testing/sysfs-devices-edac-starfive-reri
new file mode 100644
index 000000000000..5192da95f1a5
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-devices-edac-starfive-reri
@@ -0,0 +1,8 @@
+What:		/sys/devices/system/edac/reri-<bank>/reri-<bank>0/<bank><N>/name
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	linux-edac@vger.kernel.org
+Description:	(RO) Name of the error source that is wired to error record
+		<N> of the StarFive JHB100 RERI error bank <bank>, as given by
+		the "starfive,record-names" property of the device tree node
+		of the error bank.
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..34de1afc0275 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9790,6 +9790,14 @@ L:	linux-edac@vger.kernel.org
 S:	Maintained
 F:	drivers/edac/skx_*.[ch]
 
+EDAC-STARFIVE-RERI
+M:	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
+L:	linux-edac@vger.kernel.org
+S:	Supported
+F:	Documentation/ABI/testing/sysfs-devices-edac-starfive-reri
+F:	Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
+F:	drivers/edac/starfive_reri_edac.c
+
 EDAC-TI
 M:	Tero Kristo <kristo@kernel.org>
 L:	linux-edac@vger.kernel.org
diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 4c70729b0d3a..9b22e1754b0d 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -586,6 +586,21 @@ config EDAC_CORTEX_A72
 	  The detected and reported errors are from reading CPU/L2 memory error
 	  syndrome registers.
 
+config EDAC_STARFIVE_RERI
+	tristate "StarFive JHB100 RERI error banks"
+	depends on ARCH_STARFIVE || COMPILE_TEST
+	help
+	  Support for the error banks of the StarFive JHB100 SoC, which
+	  report SRAM ECC and datapath parity errors through the RISC-V
+	  RAS Error-record Register Interface (RERI).
+
+	  With CONFIG_EDAC_DEBUG, the "inject_ce" and "inject_ue" files in
+	  the EDAC debugfs directory of an error bank inject an error into
+	  one of its error records.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called starfive_reri_edac.
+
 config EDAC_VERSALNET
 	tristate "AMD VersalNET DDR Controller"
 	depends on CDX_CONTROLLER && ARCH_ZYNQMP
diff --git a/drivers/edac/Makefile b/drivers/edac/Makefile
index 4020ea60738a..477aed8bbe9c 100644
--- a/drivers/edac/Makefile
+++ b/drivers/edac/Makefile
@@ -93,4 +93,5 @@ obj-$(CONFIG_EDAC_VERSAL)		+= versal_edac.o
 obj-$(CONFIG_EDAC_LOONGSON)		+= loongson_edac.o
 obj-$(CONFIG_EDAC_VERSALNET)		+= versalnet_edac.o
 obj-$(CONFIG_EDAC_CORTEX_A72)		+= a72_edac.o
+obj-$(CONFIG_EDAC_STARFIVE_RERI)	+= starfive_reri_edac.o
 obj-$(CONFIG_EDAC_DUMMY)		+= dummy_edac.o
diff --git a/drivers/edac/starfive_reri_edac.c b/drivers/edac/starfive_reri_edac.c
new file mode 100644
index 000000000000..308e307e8121
--- /dev/null
+++ b/drivers/edac/starfive_reri_edac.c
@@ -0,0 +1,654 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * StarFive RERI (RISC-V RAS Error-record Register Interface) EDAC driver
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
+/* Error codes 64 - 255 are designated for custom use */
+#define RERI_EC_CUSTOM_BASE		0x40
+#define RERI_EC_INJECT_CE		0x40
+#define RERI_EC_INJECT_UED		0x41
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
+struct starfive_reri_record {
+	/* Value of the hardware CE counter that is already accounted for */
+	u16 last_cec;
+	/* The pending CE counter overflow is already accounted for */
+	bool ceco_counted;
+};
+
+/* The registers that describe a logged error */
+struct starfive_reri_error {
+	u64 status;
+	u64 addr_info;
+	u64 info;
+	u64 suppl_info;
+};
+
+struct starfive_reri_device {
+	void __iomem *base;
+	const char *bank_name;
+	const char **record_name;
+	struct starfive_reri_record *records;
+	unsigned int total_record;
+	struct edac_device_ctl_info *edac_dev;
+	/* Serializes the access to the error records and the EDAC counters */
+	spinlock_t lock;
+};
+
+static const char * const starfive_reri_ec_desc[] = {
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
+	[RERI_EC_INJECT_CE]  = "Manual Error Inject CE",
+	[RERI_EC_INJECT_UED] = "Manual Error Inject UED",
+	[RERI_EC_INJECT_UEC] = "Manual Error Inject UEC",
+};
+
+static const char *starfive_reri_error_encoding(u8 ec)
+{
+	if (ec < ARRAY_SIZE(starfive_reri_ec_desc) && starfive_reri_ec_desc[ec])
+		return starfive_reri_ec_desc[ec];
+
+	if (ec < RERI_EC_CUSTOM_BASE)
+		return "Unspecified standard error";
+
+	return "Unspecified custom error";
+}
+
+/* The information registers only hold defined values when flagged as valid */
+static void starfive_reri_read_error(struct starfive_reri_device *reri,
+				     unsigned int idx,
+				     struct starfive_reri_error *err)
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
+static void starfive_reri_log_error_info(struct starfive_reri_device *reri,
+					 unsigned int idx,
+					 const struct starfive_reri_error *err)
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
+static bool starfive_reri_check_record(struct starfive_reri_device *reri,
+				       unsigned int idx)
+{
+	void __iomem *control_reg = reri->base + RERI_RECORD_CONTROL(idx);
+	void __iomem *status_reg = reri->base + RERI_RECORD_STATUS(idx);
+	const char *ce_msg = "CE not logged in the error record";
+	struct edac_device_ctl_info *edac_dev = reri->edac_dev;
+	struct starfive_reri_record *record = &reri->records[idx];
+	unsigned int ce_count, ue_count, i;
+	struct starfive_reri_error err;
+	u64 control, status;
+	bool ce_logged = false;
+	bool handled = false;
+	const char *msg;
+	u16 cec;
+
+	lockdep_assert_held(&reri->lock);
+
+	/* sinv and srdp always read as zero */
+	control = readq(control_reg);
+	status = readq(status_reg);
+
+	for (i = 0; (status & RERI_STATUS_V) && i < RERI_MAX_READS; i++) {
+		handled = true;
+
+		/*
+		 * Flag the read as being in progress. Hardware clears rdip
+		 * again when it overwrites the record with a new error.
+		 */
+		writeq(control | RERI_CONTROL_SRDP, control_reg);
+		starfive_reri_read_error(reri, idx, &err);
+
+		/* The record is only invalidated while rdip is still set */
+		writeq(control | RERI_CONTROL_SINV, control_reg);
+		status = readq(status_reg);
+
+		/* Overwritten while it was read, read the new error instead */
+		if ((status & RERI_STATUS_V) && !(status & RERI_STATUS_RDIP))
+			continue;
+
+		starfive_reri_log_error_info(reri, idx, &err);
+
+		/* ec describes the most severe error class that is logged */
+		msg = starfive_reri_error_encoding(FIELD_GET(RERI_STATUS_EC,
+							     err.status));
+		if (err.status & (RERI_STATUS_UEC | RERI_STATUS_UED)) {
+			/* mo: at least one more error of this class occurred */
+			ue_count = err.status & RERI_STATUS_MO ? 2 : 1;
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
+	record->last_cec = cec;
+
+	if (!(status & RERI_STATUS_CECO)) {
+		record->ceco_counted = false;
+	} else {
+		/* The counter went all the way around */
+		if (!ce_count && !record->ceco_counted)
+			ce_count = RERI_CEC_OVERFLOW;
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
+static bool starfive_reri_check_records(struct starfive_reri_device *reri)
+{
+	bool handled = false;
+	unsigned int i;
+
+	guard(spinlock_irqsave)(&reri->lock);
+
+	for (i = 0; i < reri->total_record; i++)
+		handled |= starfive_reri_check_record(reri, i);
+
+	return handled;
+}
+
+/*
+ * Both RAS signals are handled alike: whichever handler runs first reports
+ * every record that holds an error, regardless of its severity.
+ */
+static irqreturn_t starfive_reri_irq_handler(int irq, void *dev_id)
+{
+	return IRQ_RETVAL(starfive_reri_check_records(dev_id));
+}
+
+/*
+ * With cece set a CE is only signalled when the CE counter overflows, poll
+ * the records to report the corrected errors in time.
+ */
+static void starfive_reri_check(struct edac_device_ctl_info *edac_dev)
+{
+	starfive_reri_check_records(edac_dev->pvt_info);
+}
+
+static int starfive_reri_parse_dt(struct platform_device *pdev,
+				  struct starfive_reri_device *reri)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *np = dev->of_node;
+	unsigned int nr_records;
+	int count, ret;
+
+	reri->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(reri->base))
+		return PTR_ERR(reri->base);
+
+	nr_records = FIELD_GET(RERI_BANK_NUMBER_RECORD,
+			       readq(reri->base + RERI_BANK_INFO));
+
+	ret = of_property_read_string(np, "label", &reri->bank_name);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read label\n");
+
+	count = of_property_count_strings(np, "starfive,record-names");
+	if (count < 0)
+		return dev_err_probe(dev, count,
+				     "failed to read starfive,record-names\n");
+
+	if (count != nr_records)
+		return dev_err_probe(dev, -EINVAL,
+				     "%d record names for %u records\n",
+				     count, nr_records);
+
+	reri->record_name = devm_kcalloc(dev, count, sizeof(*reri->record_name),
+					 GFP_KERNEL);
+	reri->records = devm_kcalloc(dev, count, sizeof(*reri->records),
+				     GFP_KERNEL);
+	if (!reri->record_name || !reri->records)
+		return -ENOMEM;
+
+	ret = of_property_read_string_array(np, "starfive,record-names",
+					    reri->record_name, count);
+	if (ret < 0)
+		return dev_err_probe(dev, ret,
+				     "failed to read starfive,record-names\n");
+
+	reri->total_record = count;
+
+	return 0;
+}
+
+static ssize_t starfive_reri_block_name_show(struct kobject *kobj,
+					     struct attribute *attr, char *data)
+{
+	struct edac_device_block *block =
+		container_of(kobj, struct edac_device_block, kobj);
+	struct starfive_reri_device *reri = block->instance->ctl->pvt_info;
+
+	return sysfs_emit(data, "%s\n",
+			  reri->record_name[block - block->instance->blocks]);
+}
+
+/* The attributes carry no per-block data, all blocks share them */
+static struct edac_dev_sysfs_block_attribute starfive_reri_block_attrs[] = {
+	{
+		.attr = {
+			.name = "name",
+			.mode = 0444,
+		},
+		.show = starfive_reri_block_name_show,
+	},
+};
+
+static int starfive_reri_inject(struct starfive_reri_device *reri, u64 idx,
+				bool ue)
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
+	starfive_reri_check_record(reri, idx);
+
+	/* Keep hardware from logging into the record while it is written */
+	control = readq(control_reg);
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
+
+	/*
+	 * The record becomes valid once eid has counted down to zero. An UE
+	 * is then signalled, a CE is picked up by the next poll.
+	 */
+	control &= ~RERI_CONTROL_EID;
+	control |= FIELD_PREP(RERI_CONTROL_EID, RERI_EID_MAX);
+	writeq(control, control_reg);
+
+	return 0;
+}
+
+static int starfive_reri_inject_ce_set(void *data, u64 val)
+{
+	return starfive_reri_inject(data, val, false);
+}
+DEFINE_SIMPLE_ATTRIBUTE(starfive_reri_inject_ce_fops, NULL,
+			starfive_reri_inject_ce_set, "%llu\n");
+
+static int starfive_reri_inject_ue_set(void *data, u64 val)
+{
+	return starfive_reri_inject(data, val, true);
+}
+DEFINE_SIMPLE_ATTRIBUTE(starfive_reri_inject_ue_fops, NULL,
+			starfive_reri_inject_ue_set, "%llu\n");
+
+static void starfive_reri_debugfs_remove(void *data)
+{
+	edac_debugfs_remove_recursive(data);
+}
+
+/* Writing a record number to the files injects an error into that record */
+static int starfive_reri_debugfs_init(struct starfive_reri_device *reri,
+				      const char *name)
+{
+	struct dentry *dir;
+
+	if (!IS_ENABLED(CONFIG_EDAC_DEBUG))
+		return 0;
+
+	dir = edac_debugfs_create_dir(name);
+	edac_debugfs_create_file("inject_ce", 0200, dir, reri,
+				 &starfive_reri_inject_ce_fops);
+	edac_debugfs_create_file("inject_ue", 0200, dir, reri,
+				 &starfive_reri_inject_ue_fops);
+
+	return devm_add_action_or_reset(reri->edac_dev->dev,
+					starfive_reri_debugfs_remove, dir);
+}
+
+/* Route UEC to the high and CE counter overflows to the low priority signal */
+static void starfive_reri_enable_signals(struct starfive_reri_device *reri)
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
+/* Errors are still logged and are reported when the driver is bound again */
+static void starfive_reri_disable_signals(void *data)
+{
+	struct starfive_reri_device *reri = data;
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
+static void starfive_reri_free_ctl_info(void *data)
+{
+	edac_device_free_ctl_info(data);
+}
+
+static void starfive_reri_del_device(void *data)
+{
+	edac_device_del_device(data);
+}
+
+static int starfive_reri_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct edac_device_ctl_info *edac_dev;
+	char edac_name[EDAC_DEVICE_NAME_LEN];
+	struct starfive_reri_device *reri;
+	struct edac_device_block *block;
+	const char *hi_name, *lo_name;
+	int high_irq, low_irq, ret;
+	unsigned int i;
+
+	reri = devm_kzalloc(dev, sizeof(*reri), GFP_KERNEL);
+	if (!reri)
+		return -ENOMEM;
+
+	spin_lock_init(&reri->lock);
+
+	ret = starfive_reri_parse_dt(pdev, reri);
+	if (ret)
+		return ret;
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
+		     reri->bank_name) >= sizeof(edac_name))
+		return dev_err_probe(dev, -EINVAL, "label \"%s\" is too long\n",
+				     reri->bank_name);
+
+	/* The EDAC core only copies the names, it does not modify them */
+	edac_dev = edac_device_alloc_ctl_info(0, edac_name, 1,
+					      (char *)reri->bank_name,
+					      reri->total_record, 0,
+					      edac_device_alloc_index());
+	if (!edac_dev)
+		return -ENOMEM;
+
+	/*
+	 * Registered before the interrupts are requested, so that it is
+	 * released after the interrupt handlers are gone.
+	 */
+	ret = devm_add_action_or_reset(dev, starfive_reri_free_ctl_info,
+				       edac_dev);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < reri->total_record; i++) {
+		block = &edac_dev->blocks[i];
+		block->block_attributes = starfive_reri_block_attrs;
+		block->nr_attribs = ARRAY_SIZE(starfive_reri_block_attrs);
+	}
+
+	/* Everything the interrupt handlers use must be set up from here on */
+	reri->edac_dev = edac_dev;
+	edac_dev->pvt_info = reri;
+	edac_dev->dev = dev;
+	edac_dev->mod_name = dev->driver->name;
+	edac_dev->ctl_name = dev->driver->name;
+	edac_dev->dev_name = dev_name(dev);
+	edac_dev->edac_check = starfive_reri_check;
+
+	ret = devm_request_irq(dev, high_irq, starfive_reri_irq_handler, 0,
+			       hi_name, reri);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request hp interrupt\n");
+
+	ret = devm_request_irq(dev, low_irq, starfive_reri_irq_handler, 0,
+			       lo_name, reri);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request lp interrupt\n");
+
+	/* edac_device_add_device() does not return an errno */
+	if (edac_device_add_device(edac_dev))
+		return dev_err_probe(dev, -ENXIO, "failed to register EDAC device\n");
+
+	ret = devm_add_action_or_reset(dev, starfive_reri_del_device, dev);
+	if (ret)
+		return ret;
+
+	starfive_reri_enable_signals(reri);
+
+	ret = devm_add_action_or_reset(dev, starfive_reri_disable_signals,
+				       reri);
+	if (ret)
+		return ret;
+
+	return starfive_reri_debugfs_init(reri, edac_name);
+}
+
+static const struct of_device_id starfive_reri_of_match[] = {
+	{ .compatible = "starfive,jhb100-reri" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, starfive_reri_of_match);
+
+static struct platform_driver starfive_reri_driver = {
+	.probe = starfive_reri_probe,
+	.driver = {
+		.name = "starfive-reri",
+		.of_match_table = starfive_reri_of_match,
+	},
+};
+module_platform_driver(starfive_reri_driver);
+
+MODULE_DESCRIPTION("StarFive RERI EDAC driver");
+MODULE_AUTHOR("Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

