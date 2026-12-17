Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492089;
	b=CqX3/LvVsgd16B0wQX+RdFjrCw76wm0BhgzzW/u4727/DQeSaOb+qFrQFGDePJ64X01D
	 g0ACy9hkyKaO1kYORsuRv5f/BoUs+v44ktCOmEnQwK1TQoQ4d4bB9yfJLgNBoVUtp70Sa
	 TmBB7aYu1ZPaV7+etQZQT+9LDyGnpGvM+TLFKk9nHj1oxbb9115tdNh4Kf9B2RQWBJgCU
	 9dKOVqadbEurgFNSSJsVE7TD8fK1U7RNc3mbORjdMaDhkMh5VAU7qGH+iUzvAwFHG0gAW
	 P2ujjYwhk9ce1sOVEs8ZQr2j6UOttyeFHo17+ye+CczlAwz4kCSImArAxzCwoZaNJjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492089;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=o4uq8vWQKJHSsURgpFDKFwnn5ujfHnltqd4/H3aAcic=;
	b=kKYg/9XxKkolx/bxgemMkSSa5B1ZkYD7qYxJdAFCW4dC5Oo0vKftdlGC9u9nijsLn+Vi
	 IYJ/rqARvFOj9suAymYQscIt9W1NfEPgKtYpHTfdmWSNhEQt8cbSv48iDaLnbhAvVFKD4
	 t1dDGw3G8tLyTHBkKWwXOFAEXwV0lHzLsf1+1I03Iu/DXKPYLo9xWe89PDHm9RPqhGvDc
	 N7uPIClENCYxcqm2ZrhUJBem2rws7rTzUv/x5TaiUFSR8GtKl85T2gY3IAbvN9dFwHtfJ
	 I/MnNRMcg6c/9/jyN7bOZnBeB/ZUr6Dw2KAADvQXImcmZ23LY2ok6tUpWX0W7uE5b2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o1EfQDW6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.71
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011071.outbound.protection.outlook.com [40.107.208.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896FF606A32F;
	Thu, 17 Dec 2026 07:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896FF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o1EfQDW6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C5dntUapkaFtJL+ECNjLOBLoJtfRqnehQyKwOo8Sh+r0ZB+A604UmrTff0FbPeviqK0Gppo0xxGi0ec0DkL2Da9VkVupSDGksCrXuGbZH1gra4F5sTTEkJCaVHfKGqdtOFxV9yVv9/dZS82RiS5ZIHsrxtTJrQnnhD3URPCG2/ItAfhSDBMc+koxovf035CY6dYIsXjkFjYuMkbiNOE43Jetbc9kLiMMjtEVoV904wcgNdSn+OKG8veVZxxTcJ6HogObvpN/R48Xijzfz1sxPEuhfgcUfFnGkkPI5pHzqHJSLn6qt32Ah4upNVBpMQc3Tk3Gbe6F57HiYliCtRxU1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o4uq8vWQKJHSsURgpFDKFwnn5ujfHnltqd4/H3aAcic=;
 b=Yc/Y9SCXkuTX9ptnYTjK46NwUxt8ZetMchcuE0FBcVBVidqq+cwnIXmmSOO4BrCi1pXvd6/GnfhJQ0eq6Gh17n1w/o4tHyMUhtUiMUkaFbfEKS6VXI2TyZihe8ArpPss8IpMCgvWuW1XRSPcpeHZ/cp1OCcWvwBob5ugDFXl5O8igS0AZgvsIRMkZW+uNj5fFPUzrhwNadBj26QICSLazDqRdt8zRvVu+rZMo4SdMAwB30X6DJYO4TBXkOH7zVPqokpFIiv+nJCrzadZ7U/1PW4LpUEb4a7QNJQBV3MLpjdTiUGcINkSkeKYiB8jgFc50OtbpyCH22wwHOp0o1BOeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o4uq8vWQKJHSsURgpFDKFwnn5ujfHnltqd4/H3aAcic=;
 b=o1EfQDW6IQMODWryPHL57uzezVH/2oEZRAc2U+aS+rf94qj8OkMTT9R15LppyTFuG7RaSYtkYhbtXJ0v+Oc/9stj86vH4bKXzi96ohUKlistWO7cXoQOLxtsKVRrdt3VaP1dZ4q9eve18wbOyKLtL4gJPUrnUDM5rclpFIb9PTQ=
Received: from MW4PR03CA0287.namprd03.prod.outlook.com (2603:10b6:303:b5::22)
 by CY8PR12MB7313.namprd12.prod.outlook.com (2603:10b6:930:53::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 07:21:21 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:303:b5:cafe::6b) by MW4PR03CA0287.outlook.office365.com
 (2603:10b6:303:b5::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 07:21:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000D8952.mail.protection.outlook.com (10.167.249.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 07:21:20 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 01:21:19 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 01:21:15 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek
	<michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
	<netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>
Subject: [PATCH net-next v6 0/5] net: xilinx: axienet: Add 10G/25G (XXV) ethernet support
Date: Thu, 17 Dec 2026 12:51:09 +0530
Message-ID: <20261217072114.3620317-1-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|CY8PR12MB7313:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dbb4d71-20d9-42c5-861c-08df5c0e596b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|7416014|376014|56012099006|11063799006|261009223027099003|3023799007|13003099007|18002099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2/LnxA2VkufHTAp0RnXflOn5UQUpFrG14Rjngp3W2gXQ82/DJLgzcMGDFXgB6plKMDDZCRwdQDRJIgBuWfnNrKAO3nNLgUjIHk0NkKunP/XnMVQfpxoDB0wf7U5tty027IJtZDu++lb9qf/wf4mnYzlXV2fquiSfU85GuaVJ7Fp+XgSZjjAsO5lq2JJK/ZFjP9XRdxV+C0hTNZXHBf8Tx2wT9Ghfe76jywHfB55rlsI+v0SOSIbXs368RnY7IhKHsOr2zAbWTPyaCN8b/RzYP2KWqQVc21qMI5waRtrO5TpTVBt3Ly95WJ9cdYW4PjbNNY5Hlb/WLFznt3hWUVNEUjTr47Mrb5JncaNPDGiSes1mIAUuB7WLs305D5xf3SYI/LdNMjZEgDtj+AN3vYj49oXbzt0FNJysMSKb7SuyeNP6KOhO5zuUg6o5Ku2wUYoSMS9iq19BERMlBkjVY3Ow63qsNwVEduJiJuERj2Q/kF5StvwaQ9c2Wgx7NfKMDJipjJzFESI9OpHMC53v24H60WF9VVMJ8rilZdDswRJCfXsGJ/3XvTCLemOTv2g7O28vCNf3byejTD+lpeVnSGw4/Ha2JFva2a0kQzaROvHWNYwLagbTPoBunMJ1mGLp5zJWQC+Zg6NEzHvs4P1qYMK1cQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(261009223027099003)(3023799007)(13003099007)(18002099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LkCFQWhbvtOvZd9zHqY/ybv+tfg/qEa8AHHPMdhLlS1LEuuXQVU/Z/zuQeGiPJ+dQ+sEmh/gi1VKpvKjBZ1etQJ8ZPBnkQQuxnAy1u/LH4ivTibIzXN1vUoz9qh7YBgzlXKzyjmoMct91rnHRMLoHoaOKKht9aS3mnj0CfsM0ZrjxlY/d6YTJycTKHB/K40kf7h+zTUV/1AxjciRGeJC0y/NiUtqXbOFryAu0OmuM+2GymHlnefNcZxQVvdVTQRh7iCbttUZluFFT+Ut++oH620DWsX53n+wa+/1f35bWOIuXtfWc+sjU0ifv+s2lGo3Vv11ir3WZN24+iqUgxcpwh9n3xiPH8EZ3d6hICX4YXpOsLRwzYUfead8E7/qGSHFJNhRC9NKcgXRXw/YZ7hFOLIlXL66mn6zQyhrF6IElmpaQ41ZwY41nkfuUL+QYBos
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 07:21:20.8076
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dbb4d71-20d9-42c5-861c-08df5c0e596b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7313

This patch series extends the AXI Ethernet driver to support the
XXV Ethernet subsystem.

- Refactor through struct axienet_config so per-MAC behaviour is
  expressed as capability flags and callbacks instead of runtime
  MAC-type checks in the shared code.

- Document the XXV IP in Devicetree.

- Add support for the XXV Ethernet subsystem.

- Refactor the statistics into struct axienet_config ops, and add
  ethtool / ndo_get_stats64 counter reporting for XXV.
---
Notes:
- This series depends on:
  * the net series "net: xilinx: axienet: Fix teardown after failed MDIO
    setup and open" [1]. Its ndo_open fixes are needed because the XXV
    mac_init() can fail on a GT reset-done timeout.
  * "net: xilinx: axienet: Derive RX frame length from residue in
    dmaengine path" [2], which XXV needs for the RX completion length, as
    the MAC has no status stream to fill the APP length word.
  Neither is included here to avoid duplication.
- The series advertises the core's active 10G or 25G rate only. Runtime
  switching between 10GBASE-R and 25GBASE-R is not supported and can be
  added later.
- Pause/flow control is not advertised for XXV yet; it is not validated
  on this IP and will be enabled in a later change.

[1]: https://lore.kernel.org/r/20261209174554.547951-1-suraj.gupta2@amd.com
[2]: https://lore.kernel.org/r/20261214144754.501532-1-srinivas.neeli@amd.com

Changes in v6:
- Drop v5 3/6. Its ndo_open reset check moves, with the mii_bus guard,
  to a separate net series [1]; the resume handling is left for a later
  change.
- Patch 1/5: Skip the XAE_IE write and the missing MAC IRQ message on
  MACs without a MAC interrupt.
- Patch 2/5: Disallow fixed-link.
- Patch 3/5:
  * Poll the latched-low link status bit; use STAT_RX_BLOCK_LOCK on
    cores older than v3.2.
  * Limit ethtool -d to registers present in every build and stop
    reading the AN status register.
  * Update the Kconfig prompt and help text for XXV.
- Patch 5/5:
  * Latch the counters in the ethtool statistics callbacks while the
    interface is up.
  * Make the statistics work interval per MAC (1G 13 s, XXV 1 s).
  * Do not start the statistics work when the counters are absent.
  * Report FrameTooLongErrors from the RX oversize counter.

V5: https://lore.kernel.org/r/20261114182947.2908628-1-suraj.gupta2@amd.com

Changes in v5:
- Patch 1/6:
  * Move the comment on why axienet_dma_err_handler() ignores the
    mac_init() return value into the patch that adds the call.
  * Explain the lp->mii_bus NULL guard in the commit message, and fix the
    axienet_config kernel-doc for pcs_ops, stats_update and internal_pcs.
  * Keep a single axienet_setoptions() and put the option table in
    axienet_config instead of adding a setoptions callback, which every
    MAC would have implemented identically.
- Patch 2/6:
  * Constrain "managed" to in-band-status and disallow phy-handle,
    pcs-handle and the deprecated phy and phy-device spellings.
  * Add an optional "ref" GT reference clock, clarify that the second
    clock is the GT helper (dclk), and require the first Tx/Rx DMA
    channel pair. Note that dmas and dma-names pair up by position.
  * Add xlnx,has-statistics-counters: the counters are a PG210 build
    option and no ability register reports whether they were included.
  * Explain in the commit message why xlnx,rxmem is required: probe reads
    it unconditionally and it bounds the largest frame accepted.
  * Drop Rob Herring's Reviewed-by, as the binding has changed since v3.
- Patch 3/6 (new):
  * Split the ndo_open / ndo_stop / resume changes out of the XXV patch,
    as they change 1G behaviour and are a prerequisite for it.
  * Propagate the axienet_device_reset() error, previously overwritten
    by phylink_fwnode_phy_connect() before being checked.
  * Clear reset_in_progress on the __axienet_device_reset() error paths,
    which the propagated error would otherwise leave set, freezing the 1G
    statistics readers.
  * Make axienet_stop() a no-op after a failed open, replacing the
    per-pointer NULL checks posted earlier, which covered neither the
    NAPI and interrupt paths nor a failed dma_request_chan().
- Patch 4/6:
  * Derive the line rate from phy-mode instead of STAT_CORE_SPEED, which
    PG210 provides only on 64-bit AXI4-Stream builds.
  * Program the MAC RX max packet length from max_frm_size so oversized
    frames are truncated rather than spilling across descriptors, and
    finalize max_mtu from the MAC's jumbo capability.
  * Set default_an_inband, request the optional "ref" clock, and skip the
    GT registers in ethtool -d on IP versions that lack them.
  * Stop advertising pause until flow control is validated, and demote
    the RX block-lock timeout to a debug message.
  * Name the XXV status registers after PG210; two of them described the
    wrong register (0x0400 is STAT_TX_STATUS, 0x0408 is STAT_STATUS).
- Drop the "Make axienet_rmon_ranges non-static for reuse" patch. The XXV
  RMON callback reports only aggregate counters and leaves ranges NULL, so
  the table was never reused and can stay static.
- Patch 6/6:
  * Gate XAE_FEATURE_STATS on xlnx,has-statistics-counters, and gate the
    TICK drain, the periodic work and the final snapshot on it, so a
    design without the block is never touched.
  * Move the draining tick after GT reset-done, as the readable STAT_*
    registers hold unknown data until the first TICK.
  * Mask the counter MSB to its low 16 bits, so bits outside the 48-bit
    counter are not accumulated.
  * Report FrameCheckSequenceErrors / rx_crc_errors from
    stat_rx_packet_bad_fcs, and drop "TX Bad FCS" and "TX Frame Error"
    from ethtool -S, as both are already folded into tx_errors.
  * Keep collection on the periodic work; queries copy the software
    accumulator and can therefore lag it.

V4: https://lore.kernel.org/all/20261006110550.1990213-1-suraj.gupta2@amd.com/

Changes in v4:
- Drop the "legacy" nomenclature and use dmaengine / non-dmaengine terminology
 as it might confuse with MAC instead of driver flow (Andrew Lunn).
- Patch 1/6: Gate the "xlnx,txcsum" DT property behind the MAC's tx_csum
  capability, so TX checksum offload is not advertised for a MAC whose
  hardware cannot complete checksums.
- Patch 2/6: Reword the binding description to state that the
  PCS/PMA is integrated into the IP, and that MDIO bus unavailability and
  SFP module (I2C) management are detailed in the IP (Andrew Lunn).
- Patch 3/6: Reword the dma_err_handler comment from "legacy embedded-DMA
  (1G) path" to "non-dmaengine flow (1G MAC)" (Andrew Lunn).
- Advertise only the core's active line rate.

V3: https://lore.kernel.org/all/20260831150816.1020883-1-suraj.gupta2@amd.com/

Changes in v3:
- Dropped patch 1/7 ("clk: Add devm_clk_bulk_get_enable()"); it has been
  applied to mainline as commit b698927accb1.
- Patch 2/6 (dt-bindings):
  * Added Reviewed-by from Rob Herring. Thanks Rob!

V2: https://lore.kernel.org/all/20260806181153.1213996-1-suraj.gupta2@amd.com/

Changes in v2:
- Patch 1/7:
  * Add Reviewed-by: Brian Masney <bmasney@redhat.com>. Thanks Brian!
- Patch 3/7:
  * Split the XXV binding into its own schema file
    (xlnx,xxv-ethernet.yaml) instead of extending xlnx,axi-ethernet.yaml
    with if/then branches, per Rob Herring's review.
  * Add a multichannel (MCDMA) example.
- Patch 4/7:
  * Require both GT reset-done bits in axienet_xxv_poll_link_ready()
    so polling does not exit before both the TX and RX resets complete.
V1: https://lore.kernel.org/all/20260723123838.125145-1-suraj.gupta2@amd.com/


Suraj Gupta (5):
  net: xilinx: axienet: Introduce axienet_config for MAC-specific ops
  dt-bindings: net: xlnx,xxv-ethernet: Add Xilinx XXV 10G/25G Ethernet
  net: xilinx: axienet: Add 10G/25G (XXV) ethernet support
  net: xilinx: axienet: Dispatch statistics through axienet_config ops
  net: xilinx: axienet: Add statistics support for XXV ethernet

 .../bindings/net/xlnx,xxv-ethernet.yaml       | 148 ++++
 MAINTAINERS                                   |   1 +
 drivers/net/ethernet/xilinx/Kconfig           |   7 +-
 drivers/net/ethernet/xilinx/Makefile          |   3 +-
 drivers/net/ethernet/xilinx/xilinx_axienet.h  | 101 ++-
 .../net/ethernet/xilinx/xilinx_axienet_main.c | 621 +++++++++++-----
 .../net/ethernet/xilinx/xilinx_axienet_xxv.c  | 661 ++++++++++++++++++
 .../net/ethernet/xilinx/xilinx_axienet_xxv.h  | 118 ++++
 8 files changed, 1474 insertions(+), 186 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
 create mode 100644 drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c
 create mode 100644 drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h


base-commit: 3a3cf3118f1f4fa3b5a51f5d88b27dd43737c380
prerequisite-patch-id: c8894e69d68c93bfa735633e114d5e13473ef683
prerequisite-patch-id: f5bf34385c746239e83d1a9754f9e2c8d1508385
prerequisite-patch-id: ad35df3f48ea4049f4b5bcad8d3ce738936245ce
prerequisite-patch-id: 8105f0d3af85df7aff29219b541efded94a10c77
-- 
2.25.1

