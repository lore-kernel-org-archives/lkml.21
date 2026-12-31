Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689247;
	b=0ZLGcQDiBdV3k/ZfU324DyAdQ5BTOw1kCERfooMCQbH9SsPFUVt+PAEnBrKRJWwNSe5I
	 y513nu9ARl15eYDhdB4XvBKEkoaosrH0PMP9zs9kndT6Bteidop8paCZb4wFEFetrCUZv
	 N82ECf/1jOdNvpf9AaCazbZoVGigEezmoB8EESCRLe5YZBLAAbBB+rajNyAVvpd2miYZk
	 HbkfWE2aHDhW77Jjs85DcYYtE5v111wwmKkGxzvUlClOUqAKeRnzBRfBhgYU0lbiQ86zX
	 mJPSkJpBJWB3TbzzQ2OHDP9ThuxJgnBXYUUmUMYsPDfENLRriOQRoNzCge8R5eaPb7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689247;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RlI5byz3Zg4m8+p0QQaFSy0NJry10GTdbUN82SAAkGg=;
	b=hR/T0sQvqKlkWltmSPllHuAxZkPRILvZueJTqFd4VK6ZGb5GS8pq+W/C0p8Tw8P67mja
	 ZXJeZ9jdGkdZrewuOHAsgIZN+yt2zgkJgeJgkZY7skJw3dGICYzPkRagJgQrZgH/8RWW/
	 xkxkFoj7SvH7CpM2iLJxF/AY8SCuigWDsKkyNI1shu1mdY0ACOx8UddtEMA2cABVIFwWX
	 pHWdo6IPhvLU/HOg+DJFMQDl+5Vl0vunTKHV/bE7K+ESPLUD6+LgZmBB6pudaMnApjH/c
	 zmOvf4Z2Hptuz2jcu0HVFckActT+9Hj9E38J3vTmq6hixq0JP8axYfHwv6VkbulDSLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=N5b4rqdY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.32
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011032.outbound.protection.outlook.com [52.101.65.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C151606A31F;
	Thu, 31 Dec 2026 03:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C151606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=N5b4rqdY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vkQmxojoWzjt/Ujbi1FacvRpbJhL7od4Q1u2WsH6QBHjaF56rXLGpF0djBZLywttR17vFq48SPamuPsUC2NwucXOchj27mij5Bwato9RAIIEZ/VmVtiswu0zroES8meureqdGb/XBWLF0dbGbRsRcaNp28eBQFIHiAr7Zef2tisKS8HfotQk+XrnhzmDiF3vxbZhDSo3ABWSpV9UbDULogQbcaVeRU8bZPSgKIh8lqvOw8Kany8A5vB3B2p8qIKsKQFIPXMCJjke0hW6SpaNyml+U+Yf2UJcguAAPK41Q+g5s11bB1DgmJILQLiWqvV/FmCJuQVJjaKc8ndRQqe5Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RlI5byz3Zg4m8+p0QQaFSy0NJry10GTdbUN82SAAkGg=;
 b=HmCiO8TB7C6Ntbut97O3+CkJkcswV5h3KnZ4r3AL2B2xloJC410unzYAkaemPGuCHzieWnOhQjRfWDXufOtOcQC0ZsIVM9RjOwDWN68i6t+yuTOvqIEpS/zlB1G7mtmdby0QtF8M4eC/AjuSJ7CIh8LvFqBYjTDpnyzBydXxuERTOii88tYUSdsdZj8TiLrBaz9YMO4oRWL2aBa5H7tGN8NkEYe+mlPz/siCIg+NF7yhPzczvOVbZkR6xPjkvTqgESokUtacd1OR+52dZ8YZv+VhksUjASTYBFbiPna2Qp+BKGL9JDh1JczWXVPRYVffSUSQwvc/L9wgN/ZXdXjLLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RlI5byz3Zg4m8+p0QQaFSy0NJry10GTdbUN82SAAkGg=;
 b=N5b4rqdY5O2oH9HjaIPUs+nYFdHJxP+S4yA9jgZZIMywKTRPzwPkqkyq7r96ZQHfKyhu2oYd0CdeQ5GPc3exjLtI7z7z3S82QmU2lqg9DwIw8etqOB7nnUwGFG91KQmwcBTNAr/qDKulr4d3twvwZuX+TlszHEK4V2w83RnMaZA=
Received: from DU2PR04CA0165.eurprd04.prod.outlook.com (2603:10a6:10:2b0::20)
 by DBAPR06MB7048.eurprd06.prod.outlook.com (2603:10a6:10:1b0::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Thu, 31 Dec
 2026 03:54:03 +0000
Received: from DB1PEPF000509ED.eurprd03.prod.outlook.com
 (2603:10a6:10:2b0:cafe::94) by DU2PR04CA0165.outlook.office365.com
 (2603:10a6:10:2b0::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 03:54:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 DB1PEPF000509ED.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 03:54:02 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Thu, 31 Dec 2026 04:53:59 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Ding Hui <dinghui1111@163.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghui@lixiang.com,
	xiasanbo@lixiang.com,
	yangchen11@lixiang.com,
	liuxuanjun@lixiang.com,
	fujiahui@lixiang.com,
	zhoujing3@lixiang.com
Subject: Re: [PATCH net v8 3/4] net: stmmac: restore RX descriptor buffer addresses on resume
Date: Thu, 31 Dec 2026 03:53:59 +0000
Message-ID: <20261231035359.2680496-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <52672e4d879760b1434a92e12f3c7d5b2287e086.1795096430.git.dinghui@lixiang.com>
References: <52672e4d879760b1434a92e12f3c7d5b2287e086.1795096430.git.dinghui@lixiang.com>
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
X-OriginalArrivalTime: 31 Dec 2026 03:53:59.0978 (UTC) FILETIME=[9158A0A0:01DD98DA]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509ED:EE_|DBAPR06MB7048:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a1b605a4-bc21-46db-cc6c-08df66f1b52b
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|261223233116899003|376014|1800799024|36860700016|5023799004|11063799006|56012099006|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261009223027099003|261021135927099003|261022075727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vhrzMbEie0TGFmzABAz05jOpvWZFSwhC0zd8qrqr4mfxLzAFdvZklUTAq372MvfDeUHcOaor9HG5K9ZlQEDNkrfB85e0uaq+OJiUPe8w42tKhh+vscRFbeyOdk/JYsfYGhm9OOfiCANQAHuPpZh4v6UmOQtZ5nNsL1caAAQyQExF4BmjyLlNsSEUTZ9H2PvlznipHMEl2ADy27016+livia/an2qVBBm4gu+b+utBp4vSfgQ4przLYukpFQ/mOThfNu4TH1gtFtHnUcK7QudY9LWGBhsd/zx7LEM5XC1aunEEusXiWKTHKY1TOQ8dWN9uMhE4J0pSkbrkSYuvqbRCJ7/7w1D/er4cXxHLzqyhLMQKzUQSd8Mmd3fd8A3Pv2XlzUvNiTAEswEN3VMtBPWzYwgHzCvSxid1VgpubR5HhAAtDP5O1mWOrR0tLXde60c26rHiwSBWNfdLa4MgE8bWnz08Dc3FJriVz3uGGe7rDr0hHdktN+D2T3AdA9hlGq2XM2qYemMWgU/1IVwYP5Egowy+dYAOcyisvXOFz89a7fC7Td1l2X2zyJ390cuGkj/BGr77mMEzGT3QAhh51YWNDuI/qZbMPASHTSAvbx6Rgr9QRlKJfZlVHfGHmjS2Ypvn7fNWxzc+bOWHPpxKFilxLqD0twACA4wsiWcDR6QLhVf22sma3foNFFzcUWpqoRGlF/fDdPFkavM7UJUFiHnUg==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(261223233116899003)(376014)(1800799024)(36860700016)(5023799004)(11063799006)(56012099006)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261009223027099003)(261021135927099003)(261022075727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2o+0L8S+Wy/Tu3LlyiyGSTTRUTdw6dINwMQPwoKqbWNxpXfgHOuRBbRHkFyy7bcg3CxnUQtjx54WtOKGCJDDojEte3hc7spK/geOve1Cac85IiZ+rawQ1Id7apT1zv68z9LYAKfw1OCQi1O7kogMjbhFAIJAafJNCkqMtS4xVBN5zqIaqBBsJkym3qri8e/sUWKwyVvGwnoUzu5sCREZ3SECnpgNeqXjXWt3+7NWWRsGAxTen8FKz6iBK3ATcah3HcZh5Fu5ljlKTWnU8vI7zLjEYuY7eW9E4tNP0P6fngFAB4JI8Ifi5Jxz27B3VNQzlhemzR1PdS44cf8+Vs+jV36Ww1RoHH5LQQv72QX81MkekB8jLfQx1/YHOCRB7S9IE5E3Jpgy+uWW09tHSktwlQW2W+sB4uSNKm9VQ9WgfhHtYF2TP63+Nv3hisis4Pns
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 03:54:02.1137
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1b605a4-bc21-46db-cc6c-08df66f1b52b
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509ED.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR06MB7048

Hi Ding Hui,

I tested patches 1-3 on an i.MX8MP board (dwmac-imx, RMII, DP83826 PHY,
100 Mbit/s, no XSK), backported to v7.3.9. 1/4 and 2/4 applied as posted,
the refill-loop hunks of 3/4 needed manual placement.

Normal path, all passed:
- 30 suspend-to-RAM cycles with ~20k packets/s unicast RX running across
  every suspend and resume
- 10 hibernation cycles
- 40 further suspend-to-RAM cycles
- no bus error, no RX stall, link back after every resume

Without any RX address restore the same board fails, at a rate that
depends on the RX load during suspend:
- ~20k packets/s:  3 of 30 suspend-to-RAM cycles
- ~140k packets/s (64-byte frames, 100 Mbit/s line rate): 6 of 20
With the series (plus the one-line change below) at ~140k packets/s:
0 of 20.

It does not show as a fatal bus error here, which supports the review
remark that the commit message frames the bug too narrowly. No DMA
error interrupt is logged; shortly after link-up on resume an unrelated
allocation oopses, 13 of 14 times at the same place:

  Unable to handle kernel paging request at virtual address ffff8000811f6ed0
  Internal error: Oops: 0000000096000047 [#1] SMP
  pc : queued_spin_lock_slowpath+0x418
  lr : _raw_spin_lock_irqsave+0x74
    refill_objects
    __pcs_replace_empty_main
    __kmalloc_noprof
    usb_alloc_urb
    usb_control_msg
    hub_ext_port_status

That is consistent with RX DMA writing through descriptors that hold
write-back status in place of buffer addresses, i.e. memory corruption
on a platform where the stray address happens to be writable.

For patches 1-3, with the caveat about the backport:
Tested-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>  # i.MX8MP

Failure path of 3/4:

The Sashiko review of this patch asked whether NAPI stays disabled when
stmmac_resume_descriptors() fails. It does, and the close hangs as
predicted there. I forced it to return -ENOMEM once (a debug module
parameter, nothing else changed) and suspended to RAM.

1. Resume returns -12 as intended ("PM: failed to resume: error -12").

2. The next "ip link set <if> down" never returns, and holds rtnl:

     napi_disable_locked+0x128/0x180
     napi_disable+0x30/0x60
     __stmmac_disable_all_queues+0xac/0x108 [stmmac]
     __stmmac_release+0x70/0x278 [stmmac]
     stmmac_release+0x48/0xa0 [stmmac]
     __dev_close_many+0xc8/0x200
     __dev_change_flags+0xbc/0x1f0

   NetworkManager and a kworker then hang on rtnl behind it; the
   interface needs a reboot.

   This makes the close return (tested, one fault cycle):

     error_unlock:
     	stmmac_legacy_serdes_power_down(priv);
    +	stmmac_enable_all_queues(priv);
     	mutex_unlock(&priv->lock);

3. The close also warns, with and without the change above:

     called from state HALTED
     WARNING: drivers/net/phy/phy.c:1670 at phy_stop+0x128/0x188
       phy_stop
       phylink_stop
       __stmmac_release
       stmmac_release

   phylink_suspend() stopped the PHY and phylink_resume() was skipped.

4. With the device left detached, "ip link set <if> up" fails with
   -ENODEV after the close. A transient allocation failure at resume
   takes the interface away until the driver is rebound.

Questions:
1. Should error_unlock re-enable NAPI as above, or should the failure
   path close the device (dev_close()) so that nothing is left half
   suspended?
2. Is the permanent detach in 4. intended? Re-attaching and refilling at
   the next open would let the interface recover.

I can test a v9 on this board, including the forced failure.

Prepared with help from an LLM-based assistant.

Best regards,
Johannes
