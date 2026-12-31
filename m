Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689249;
	b=PKsv/CL6gVqWRk8wkKcd9NRkc/gFzBPfTZAaFDhiRrU6w/I3sgF/dMGRHfqLAn4BC3pR
	 lI42T6frlZ4lgsWzXlC6Kp3dWGEpx+XTZTvttk72yKPQMSGAJ79LqCokdqQsKsQEAyvOd
	 b6b/3dcughjC1LabY/dTcmJBWxNmBWVL0N/yZNVwsT4WN6adORt5yIxfbpYT8Rwm4t6iS
	 PaIycnUnQeTgiWH2GWj9s0E20+Ox6m7dcqpUAyK9+/USFAi49qDcsSDe9xVm9W0zi9pfG
	 glgolgz5qmv1z5MzdUmJJmVpBVyuxCtkpK9Y2rdoS+3a325BOMHdukIbiJm4EU5PNYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689249;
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
	bh=XLBY2U8n4Qh5NiZGimoooHz8cwcUkj0IgdqZKS6+AyQ=;
	b=xQ9RKNnvSqdrfELSbl6Q25uYc+lGQyKLMw4G3DAJYzI2OyQ1hN2fXv8EvMyRW2THCRrh
	 yAkhdcmNnKFcSGtiht9rYBEntiVXHIVMrzXIVQEzKxdtI3ke8lZzIXJsaP1bvU2f0xDNP
	 fcjp1QYeuhDonvW7hVfFlKgSBeEtoqzmjJXQz99XjsipoGZffkIyKDd0fjCcZeH8N9d52
	 1T4iMqppwaZQNvUkh+pqUpZQ+zKBGHGBnQgXGFqW+l6JvYapJX3Vn+Xm94OWC0qZCH3HX
	 Acaoez3VjGEg9HBCtHsJlL54NNaT8q5c2akgei5CprdzxT2ZWBJR6sn5LfVG60kAX4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b="gZqcEyU/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.49
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013049.outbound.protection.outlook.com [40.107.162.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C9F606A68B;
	Thu, 31 Dec 2026 03:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C9F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=gZqcEyU/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I7gAuXztxAzYkLr6uLxfHeOnmaxB0soTHtTg5bMINay2nbEI0ygft1kDENyoZ1dMROX/GVG3i3obPuTW0kGn22HNKMao14ybm6iTkhz+2loch8qEbdBex1/hSOYcvh7Cnn7B27hbK6NnM9GL9YvylJne7z/BRv2TjZbs1++tZ10iaPZJgVz0P9maKrnydsvCKo0LfwLuqJgbptpmbnq20buyFnLMhn1vYIS0b85UuAfgmCy5BH4HRQBlQ1oZGrk4SnthBnOJl0HHVpmcq/XkjCV90IJo/G29glg+6Mcja7GDhjIktQ4BidDiLX6HjF+1sDf7Rl76xfPKuyd5aocsfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XLBY2U8n4Qh5NiZGimoooHz8cwcUkj0IgdqZKS6+AyQ=;
 b=l0WmhWcontS5HIADmqelgu81AG9VM6GzHolQemPf0EV6VrrzWdUsS7XO3uvfbaAFFdSOz+uk8EFryRGXSVtsSgyDBNhi7kYc2sz9keVXrRpjqA9cCv71zT9YB9RTLV1O8TjRiq5dRrl8PYoEC+jFw/dy4Kp3/DSuH72hozLbN1ZdnPABXC24/JP+7RtqhMmaNhPlO7BNdD0n6s8/pS9snfi+KzYiyJO2Q+bwSKkH0a+A1TwD7LBcml38BkuPGy4UcmGUKs7SY73QI3yQroEzB1Vs8KPNIV5v2Ew5Rx+IsvMXN7SWzY6GkXgGxomANNl81KlhjGjfbbtxAUDk/JreCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XLBY2U8n4Qh5NiZGimoooHz8cwcUkj0IgdqZKS6+AyQ=;
 b=gZqcEyU/pz0CvaD7RH776VmLe9tKnUnwze4m5u89UxOrdIygrHiueyHUv5rD780VpBjKLM3Fhkfan02HBc/kH/2ceGlxW8ecN/Czo16E5Lvx+Y1QYxIXZFGsaMubU8qrHIOefK4c3A/5bKI18Tl13doPelz2/R594bD5fbc4/00=
Received: from DU2PR04CA0173.eurprd04.prod.outlook.com (2603:10a6:10:2b0::28)
 by GV1PR06MB8404.eurprd06.prod.outlook.com (2603:10a6:150:23::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Thu, 31 Dec
 2026 03:54:01 +0000
Received: from DB1PEPF000509ED.eurprd03.prod.outlook.com
 (2603:10a6:10:2b0:cafe::7d) by DU2PR04CA0173.outlook.office365.com
 (2603:10a6:10:2b0::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 03:54:01 +0000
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
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 03:54:00 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Thu, 31 Dec 2026 04:53:59 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Giuseppe Cavallaro <peppe.cavallaro@st.com>
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	tomm.merciai@gmail.com,
	dinghui@lixiang.com,
	dinghui1111@163.com
Subject: Re: [PATCH net] net: stmmac: stop Tx NAPI before disabling the queues
Date: Thu, 31 Dec 2026 03:53:59 +0000
Message-ID: <20261231035359.2680488-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261116-tm-stmmac-eth-s2idle-v1-1-bbe165b743b5@bp.renesas.com>
References: <20261116-tm-stmmac-eth-s2idle-v1-1-bbe165b743b5@bp.renesas.com>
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
X-OriginalArrivalTime: 31 Dec 2026 03:53:59.0775 (UTC) FILETIME=[9139A6F0:01DD98DA]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509ED:EE_|GV1PR06MB8404:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 5a5b7212-2075-451b-3fd4-08df66f1b3f8
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|921020|261028144727099003|261009223027099003|10067099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	8m6uQ0H0ySvajzZIqP1P8Upy2upkgLpULERtGN68CXSa+vna/TLaTraYxM9XCQmf0l6xIBpCGblbgtzsgNNnWuMD0Jjdfv2x14a3S5UgmP6Smxdk/kZSiMtNeU7bXhxcD0eAd2GEP8DmCr8cYBU0s9uJxITNMP9/N8+BgawXtx5oC2grxOAicLwrGpsEiQViZwRYk/DO8UqfYoEHetckNxE8mv13jMLbzDHfmC1RVAGExaAUctAmgrqifAjM+2A/ASx7ItWL0+/DWQ3TYaBMPeH4lIHRosQaR3VCGx1kwcZggQy3MiXcXUYjGw1xyfq8m/EqqwPJBu6fHRPXDW7512vBaWXaUct3Rj1ph64FJ5bguq7+AH6OKfMgSVd2VRLRSkPrzYQs0Gu+BPk09N9OtbX0taMhOXqbRGNXO+Lui6XskGvlpypj99FeRVUHxtt1vsvYQWletZl/RKi8C+p9ntw5+znP43IMA7JX9uduVPbSbh8dECl8tMIgXLnGX2eWU+yai4wLbODYBlZXwf750fa/C5oaYdmkd9UNb2Ms1+6j4gfS8pJzyUwDKJBeiM6Busbo6npIpbrCIwauYVXDQjFTpiH5zeiJBr/j20kPFB7D6ZPq6ENW7Ed4h1pyvrzFFqz2H5u9aUJ+0vOOoQvbi6E3cv11Hnm/TsnA59ykWCweR9h6iNi0oBdO/Edwdcqs+nKvHt9uanlzH6dKfhfY6WLeh6ph6aikyLqlGvehvXS0egmi2iL9DoF5sACHZZfu
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(261223233116899003)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(921020)(261028144727099003)(261009223027099003)(10067099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qidWZMJqJPVUi1RqLT9LmiXa0ADjjRka9YNOJ1J8RWTFq0lAx56E4l/wbhbmGzlE7nVVjw/AyKhbg7loOm74zeCJ88JdfUF8v+Vrnp1wD49QdigF9HiJE4ovoTHp+aV+y1GZRyolv+7n5fyGf5DLJThT7Mz4aRn0D0oawfG+TdexsJRDNfGHvI5Wib/MrSs9xUU+BmaOLjEq3OHzNNv+GIawqMP4MrxqW+DBEc1pL/EFcHxWgdBrTG0HeBMekwwhvCozO+xdC0FZVYayNOX+RWI7e/55EzV+Qo6jDuF+mwuTr8LdGp6HYYyRod4FDwpz/nv5rvPXf2Y9lILzb6t4O6isCKKzXKlsnKI3JLVNCle31XrMXHvMbAxeNIQtJvucGrFWJg2jxZK6OWmXxbHGOT9u0DrASN54PxlBfNqQKQGQVzEmBCY6QokLn2PYsDxA
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 03:54:00.0994
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a5b7212-2075-451b-3fd4-08df66f1b3f8
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509ED.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR06MB8404

Hi Tommaso,

we hit this bug independently on an i.MX8MP board (dwmac-imx, RMII,
100 Mbit/s, no Wake-on-LAN, no XDP) and traced it down before finding
your patch. Some data, in case it helps to get the patch moving.

The race happens at a measurable rate. With a debug print of the Tx
queue state in stmmac_suspend() (v7.3.9, without the patch):
- idle link: queue awake after the detach in 2 of 300 suspends
- 250 ICMP echo requests/s across the suspend: 5 of 50
The queue was still awake after stmmac_stop_all_dma() in each of them.

What it costs on i.MX8MP: with stmmac_pltfr_noirq_suspend() and no
Wake-on-LAN the clocks are off until stmmac_pltfr_noirq_resume(). A
packet sent from a kernel timer in that window reaches stmmac_xmit(),
and the DMA register write hangs the SoC until the watchdog resets it;
there is no oops and no bus error. With the queue woken deliberately
after the DMA stop:
- 9 of 9 suspends with a timer transmit between the two noirq
  callbacks hung (5 IGMP reports answering the LAN's querier, 4 ARP
  requests from neigh_timer_handler)
- 0 of 26 suspends without such a transmit hung
One hang seen without forcing ended in the same IGMP timer.

With your patch as posted (applies unchanged to v7.3.9), 304 suspends
with the 250/s ping:
- the queue had been woken before netif_tx_disable() in 15 of them
- it was stopped after netif_tx_disable() and after the DMA stop in
  all 304, and no suspend hung
- in 2 of the 15 the IGMP timer also fired with the clocks off, which
  is the combination that hangs without the patch; both resumed

This was one board, on v7.3.9 with our pending suspend patches and the
debug prints on top, not on net/main.

Tested-by: Johannes Schneider <johannes.schneider@leica-geosystems.com> # i.MX8MP

On the two points of the automated review, from reading net/main:

1. stmmac_tx_err(): I agree that it can still wake a queue after
   netif_tx_disable(). stmmac_dma_interrupt() and stmmac_msi_intr_tx()
   call it on tx_hard_error, and the channel interrupts are masked only
   in stmmac_deinit_chan(), after stmmac_stop_all_dma() has stopped RX
   and TX. We never saw it: no queue was awake after the DMA stop in
   the 304 suspends above, nor in 1261 more with a variant of the fix
   (NAPI disabled before the detach). It also restarts the Tx DMA, so
   it looks like a separate problem to me.

2. stmmac_xdp_xmit(): not exercised here, no XDP program was attached
   in any of our tests, so I cannot add data.

Best regards,
Johannes

Prepared with help from an LLM-based assistant.
