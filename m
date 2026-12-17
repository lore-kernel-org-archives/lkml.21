Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492171;
	b=G0iX0ZMnaTybSgTEXVb0MnaoLWPQZjmbn9Ak3wsl1KYkDO0AO0+vfLYz5ioo1Vajxpkn
	 +UZ7Ox2OAJq/TxgfYkeDnph//b66H6tOockJKqIyB52ynZkZ/MDasENW3CcwF2Wn+ZbeW
	 o0yGyniqTIJILyt1akTRW8G+k1YVk1lj8HOr6dQvukcwTZHuE+P65mjv0LS5xoNkdNBHy
	 dOHpS0kNkgozjpo5RBa1NB6uYHNfpdMC934cIBEZvQjCxWfEpML4CPJTc1bj9Y/zzs1nw
	 KbNBU2ev8SCZKN6SBGp3xl+B9M4WXfQ5UwV4lBm74AgIO1g6VE2LPeT7FGeTSDrHmmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492171;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=BKVa2F4bHx2H7L1QGSiqnlWAPKLeaKVA4/ksYyoC/0g=;
	b=RtrrL5f5/IiXO6hsi51FQVpj1DPDfXXEVDJMQjkmB8ZDe2/OnQEma7Q565h3PnaujnqI
	 plB8g4YNo2XjtdjZEVjoZoMKCMHOWFM4vAAVGEBQ/OHJyHGu8pnPHPJfiwUyKNFwQ8sER
	 fNhgzRsEwx7/k9SphHDhh+vi7YkGkmtRumofaQaRtoChiM3YoAVqhusfLEg8qAOw0rnWv
	 CWUL0Q79CMPq5u0LuVnJ/qwbQkzUl/QvUosygWsf1mPX+rmtDD8Hete72W3vRQg5K2vrW
	 iDz0hXOIRRpnnwRV01g8EOG5i/OW30iqw1RZMmHALwq8YEZO6kfLoWZd8GfjJIQKZ3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2amvu4z8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.42
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010042.outbound.protection.outlook.com [52.101.46.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC068606A33F;
	Thu, 17 Dec 2026 07:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC068606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2amvu4z8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PEESAVUWPkjR3N4KQeUeGF0cLedF44SAVlH2XwPZ+4GH4ji2os+BBYXaJtkwNVoCQpi36ghHpKqfe5tSltQlOaR6QHxBqXnWlure/+PBHYl2IB9dGKekpdfNjBu0QotZrLXbKlUGMVYmR1ABldZI1l1BYXaPCzH9h3KeygscxxWJuYjX18yFJyprmnypvANvJDbDJcI5ZZrPkgHp+Q7k85ltqr4/TJyR5CAjKpD13zJiMnB8jTA2VWZRy24s4CeliPGn/UfnLDf/Diw7b2wP2grmJZgMviq2jHO/5yAfl0z1eUKMaQ1q4J8+okutrLomsK6JAxrXUag53qzdfWOHTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BKVa2F4bHx2H7L1QGSiqnlWAPKLeaKVA4/ksYyoC/0g=;
 b=yfzdZUHnC01N6DeFn1ep4o5YKaBScNjQhX7DZyVHCaQrur+EHWiygUGWlGdgeZgZSdi8KR8x/70Uurs6QI+MW9KtA6i7AtRFHQddVqRj2+j6k6d2P745lf9ZT9QSVnysR6qaYC/XzvAafPUB5DjXD2TvMNLBmYv9CpiaMjLXVyicmB4pxEOCZMMmCiSMLNr0F/tq/oYIaxZCKavx/9Vfg5H11JT9NChd1xgGV5xr/GriDuISR2K4iT1q5zOk7aKBqqRJ548KXYyyxGMsTpzALBQI72457ipm1SSn9oUT9QnVVi5mRipP2uC9BgDyjoCCTLXe+oa3dhQHjNaEFcf06Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BKVa2F4bHx2H7L1QGSiqnlWAPKLeaKVA4/ksYyoC/0g=;
 b=2amvu4z8ad1OdDj3dwn348jvOY5CZ7hJSZrZNG+eDfsecADMVVbyyYXZizSfDaZHsVXby3V/FV1+T26tHYtvgSecVh2aG9DD0N1BxQP7gBq56jsI+kzK8IO1ROLxqFZ72ZkN7Sy1eW3CcCq3kVWaXZYAJFK/zLlfEXsdfZp1fQA=
Received: from DM6PR04CA0028.namprd04.prod.outlook.com (2603:10b6:5:334::33)
 by DM4PR12MB7598.namprd12.prod.outlook.com (2603:10b6:8:10a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 07:21:35 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:5:334:cafe::5f) by DM6PR04CA0028.outlook.office365.com
 (2603:10b6:5:334::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 07:21:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 07:21:34 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 01:21:32 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 01:21:28 -0600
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
Subject: [PATCH net-next v6 3/5] net: xilinx: axienet: Add 10G/25G (XXV) ethernet support
Date: Thu, 17 Dec 2026 12:51:12 +0530
Message-ID: <20261217072114.3620317-4-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217072114.3620317-1-suraj.gupta2@amd.com>
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|DM4PR12MB7598:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ef3cd79-4a17-49a4-85ec-08df5c0e614c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|7416014|82310400026|18002099003|22082099003|261026140227099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|6133799003|11063799006|56012099006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	78cwqFnS12mUzL0nYGMUdU13EfM7HzX7AGfjBkHCM9IKg9NKrcTmb57Nb0SNqdtvYqtbhEaiWybMDL+fBlogki4fL3ljKzswXYzrcSMtWEbssR7f8ewzUsy0ZuNaHa0REKUndyEk4HxBV0mbKB53+i0hw+sReD8kgR9iNtCleMng4gtJpBF+Bt1vp85d19W+vQKXSQVw0UHx0Ul1ReldnTQIlE4rZHJYwYLgN8nA6lL3kDler+4cOHKxj/0IZIbmP9cXmHap4gwWPHuEH2HY4FDurlndHi9h2Q+VjzdgVcXp7FG//odiYSwXWWZS+7OGkn5J+SsEkMg/moKFKuPlAcPm/9WBXBTSjFQv2howyVep265IIyR240N7R8y/82DDjpPqjRZ+MnJCHeLaWz/sFM7yQlZPSsbRNp38DHncKtdkptefQLamRtWo44FrL/GShoQ/45byJAGs2EqBvmLAGay/ktxgDZcRDabBSQYPxKzhNVAqZBDsK1KImeFyMtm+bzalBKH5g67AqekF33vsgSHeMzYu+45JXBJFBVAScLqJsOx2ci6WneIgITkuNw5zBQkXfHF3xuzKw6Gi6DxahNE3XjNL/6flpfuTsEhr+2FNpuj32ztPSCzlXNtJvNTspFEexyaAfbg7FEbI9a9632vqZoRvAYn0qDwNXZ1pve7arnUqDNf3wKW/pG/dKfmVACAHdECsSvRQDZ0dWxfiIQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(7416014)(82310400026)(18002099003)(22082099003)(261026140227099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(6133799003)(11063799006)(56012099006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7LgElyMbktL41kRgBk/SZjeXSsIl2EQrrmIE7oUwdW69V23MIH+9+jfxhNM5D2Z6umqME1Ow+wwA0BAwCe/YF00KN5lW7E/E8x9Jr9FO1T1tvZhiFyVIMCNVGIQJY6clGmQdTmQg70g56UBG/o+pYYylWH9EGi3Yw4ZNCKk6nxT91mJ6+agjwZrF/1lsqf52kaRVe9uS3iuvcorVBUevgvFuhbUiUMxXBZsurdzqPsLftCNGIab9Ga4JFKgZyCFaqIlqxiJn0GB1T8mdIIMtQAivHB0s9HPnLW42QqRbzKmgJfWMv37kp6IcHjwQ2ufE58wsRwF2YoCrR7NhKpKeyIZwvSZz8p3DkWsVldoxzk81hQnwSH3x59JnGgqJNRRxGg34ISMqLv9Wik3Zfeqo7Pwfh7nfMFIT2r06LqHrRmLDAOsZGW9wyguQWpGgytyX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 07:21:34.1054
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ef3cd79-4a17-49a4-85ec-08df5c0e614c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7598

The AXI Ethernet driver currently supports only the AXI 1G Ethernet IP.
Add support for the Xilinx XXV Ethernet IP [1], a 10G/25G Ethernet MAC
with an in-core PCS/PMA driving a high-speed serial transceiver.

The XXV logic lives in new xilinx_axienet_xxv.c/.h files and is plugged
in through an axienet_10g25g_config, so the shared paths need no MAC-type
checks beyond handling 10GBASER/25GBASER in axienet_mac_select_pcs().

The GT reference clock is optional, as it is usually a fixed oscillator
that Linux does not model.

The rate comes from the phy-mode property, because STAT_CORE_SPEED only
exists on 64-bit AXI4-Stream builds. Runtime rate switching and flow
control are not supported, so pause is not advertised.

The link state comes from bit 0 of STAT_RX_STATUS on v3.2 cores and from
STAT_RX_BLOCK_LOCK on older ones. Both latch low, so pcs_get_state()
polls the bit for up to 1 ms to report the current state.

The ethtool -d dump covers only the registers that every build has,
because the registers of optional features are reserved when the feature
is absent.

[1]: https://docs.amd.com/r/en-US/pg210-25g-ethernet

Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/Kconfig           |   7 +-
 drivers/net/ethernet/xilinx/Makefile          |   3 +-
 drivers/net/ethernet/xilinx/xilinx_axienet.h  |   9 +
 .../net/ethernet/xilinx/xilinx_axienet_main.c |  23 +-
 .../net/ethernet/xilinx/xilinx_axienet_xxv.c  | 347 ++++++++++++++++++
 .../net/ethernet/xilinx/xilinx_axienet_xxv.h  |  60 +++
 6 files changed, 437 insertions(+), 12 deletions(-)
 create mode 100644 drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c
 create mode 100644 drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h

diff --git a/drivers/net/ethernet/xilinx/Kconfig b/drivers/net/ethernet/xilinx/Kconfig
index 7502214cc7d5..2f9b83dedca4 100644
--- a/drivers/net/ethernet/xilinx/Kconfig
+++ b/drivers/net/ethernet/xilinx/Kconfig
@@ -24,14 +24,15 @@ config XILINX_EMACLITE
 	  This driver supports the 10/100 Ethernet Lite from Xilinx.
 
 config XILINX_AXI_EMAC
-	tristate "Xilinx 10/100/1000 AXI Ethernet support"
+	tristate "Xilinx AXI Ethernet and 10G/25G (XXV) Ethernet support"
 	depends on HAS_IOMEM
 	depends on XILINX_DMA
 	select PHYLINK
 	select DIMLIB
 	help
-	  This driver supports the 10/100/1000 Ethernet from Xilinx for the
-	  AXI bus interface used in Xilinx Virtex FPGAs and Soc's.
+	  This driver supports the Xilinx 10/100/1000 AXI Ethernet and the
+	  Xilinx 10G/25G (XXV) Ethernet subsystems for the AXI bus interface
+	  used in Xilinx FPGAs and SoCs.
 
 config XILINX_LL_TEMAC
 	tristate "Xilinx LL TEMAC (LocalLink Tri-mode Ethernet MAC) driver"
diff --git a/drivers/net/ethernet/xilinx/Makefile b/drivers/net/ethernet/xilinx/Makefile
index 7d7dc1771423..db90e691fec5 100644
--- a/drivers/net/ethernet/xilinx/Makefile
+++ b/drivers/net/ethernet/xilinx/Makefile
@@ -6,5 +6,6 @@
 ll_temac-objs := ll_temac_main.o ll_temac_mdio.o
 obj-$(CONFIG_XILINX_LL_TEMAC) += ll_temac.o
 obj-$(CONFIG_XILINX_EMACLITE) += xilinx_emaclite.o
-xilinx_emac-objs := xilinx_axienet_main.o xilinx_axienet_mdio.o
+xilinx_emac-objs := xilinx_axienet_main.o xilinx_axienet_mdio.o \
+		    xilinx_axienet_xxv.o
 obj-$(CONFIG_XILINX_AXI_EMAC) += xilinx_emac.o
diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet.h b/drivers/net/ethernet/xilinx/xilinx_axienet.h
index a87cfa079502..49fd39ea9e86 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet.h
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet.h
@@ -17,6 +17,8 @@
 #include <linux/phylink.h>
 #include <linux/skbuff.h>
 
+#include "xilinx_axienet_xxv.h"
+
 /* Packet size info */
 #define XAE_HDR_SIZE			14 /* Size of Ethernet header */
 #define XAE_TRL_SIZE			 4 /* Size of Ethernet trailer (FCS) */
@@ -547,6 +549,7 @@ struct skbuf_dma_descriptor {
  * @rx_ring_head: RX skb ring buffer head index.
  * @rx_ring_tail: RX skb ring buffer tail index.
  * @rx_submit_lock: Protects RX ring resubmission vs teardown in dmaengine path.
+ * @xxv_ip_version: XXV IP version.
  * @axienet_config: MAC-type specific configuration and operations.
  */
 struct axienet_local {
@@ -630,6 +633,7 @@ struct axienet_local {
 	int rx_ring_head;
 	int rx_ring_tail;
 	spinlock_t rx_submit_lock;
+	u32 xxv_ip_version;
 	const struct axienet_config *axienet_config;
 };
 
@@ -687,6 +691,11 @@ struct axienet_config {
 	void (*stats_update)(struct axienet_local *lp);
 };
 
+static inline struct axienet_local *pcs_to_axienet_local(struct phylink_pcs *pcs)
+{
+	return container_of(pcs, struct axienet_local, pcs);
+}
+
 /**
  * struct axienet_option - Used to set axi ethernet hardware options
  * @opt:	Option to be set.
diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 76445b2d2928..3efeeb8c12ed 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -789,6 +789,12 @@ static int axienet_1g_mac_init(struct net_device *ndev)
  * Ethernet core. No separate hardware reset is done for the Axi Ethernet
  * core.
  *
+ * It also recomputes @max_frm_size from the current MTU and runs the
+ * MAC-specific mac_init() callback, so it is the point at which length-related
+ * MAC configuration (such as the XXV RX max-packet-length) is reprogrammed.
+ * Because it is reached from the open path, a new MTU takes effect on the next
+ * interface up.
+ *
  * Return: 0 on success or a negative error number otherwise.
  */
 static int axienet_device_reset(struct net_device *ndev)
@@ -2707,11 +2713,6 @@ static const struct ethtool_ops axienet_ethtool_dmaengine_ops = {
 	.get_rmon_stats = axienet_ethtool_get_rmon_stats,
 };
 
-static struct axienet_local *pcs_to_axienet_local(struct phylink_pcs *pcs)
-{
-	return container_of(pcs, struct axienet_local, pcs);
-}
-
 static void axienet_pcs_get_state(struct phylink_pcs *pcs,
 				  unsigned int neg_mode,
 				  struct phylink_link_state *state)
@@ -2771,7 +2772,9 @@ static struct phylink_pcs *axienet_mac_select_pcs(struct phylink_config *config,
 	struct axienet_local *lp = netdev_priv(ndev);
 
 	if (interface == PHY_INTERFACE_MODE_1000BASEX ||
-	    interface ==  PHY_INTERFACE_MODE_SGMII)
+	    interface == PHY_INTERFACE_MODE_SGMII ||
+	    interface == PHY_INTERFACE_MODE_10GBASER ||
+	    interface == PHY_INTERFACE_MODE_25GBASER)
 		return &lp->pcs;
 
 	return NULL;
@@ -3001,6 +3004,7 @@ static const struct of_device_id axienet_of_match[] = {
 	{ .compatible = "xlnx,axi-ethernet-1.00.a", .data = &axienet_1g_config },
 	{ .compatible = "xlnx,axi-ethernet-1.01.a", .data = &axienet_1g_config },
 	{ .compatible = "xlnx,axi-ethernet-2.01.a", .data = &axienet_1g_config },
+	{ .compatible = "xlnx,xxv-ethernet-1.0", .data = &axienet_10g25g_config },
 	{},
 };
 
@@ -3038,9 +3042,10 @@ static int axienet_probe(struct platform_device *pdev)
 	SET_NETDEV_DEV(ndev, &pdev->dev);
 	ndev->features = NETIF_F_SG;
 
-	/* MTU range: 64 - 9000 */
+	/* MTU range: min is 64; max is finalized once the MAC config (which
+	 * tells us whether jumbo frames are supported) is known, see below.
+	 */
 	ndev->min_mtu = 64;
-	ndev->max_mtu = XAE_JUMBO_MTU;
 
 	lp = netdev_priv(ndev);
 	lp->ndev = ndev;
@@ -3060,6 +3065,8 @@ static int axienet_probe(struct platform_device *pdev)
 	if (!lp->axienet_config)
 		return -ENODEV;
 
+	ndev->max_mtu = lp->axienet_config->jumbo ? XAE_JUMBO_MTU : XAE_MTU;
+
 	ret = lp->axienet_config->clk_init(lp);
 	if (ret)
 		return ret;
diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c b/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c
new file mode 100644
index 000000000000..7ee6bccfb4bb
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c
@@ -0,0 +1,347 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * XXV (10G/25G) support
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/iopoll.h>
+#include <linux/netdevice.h>
+#include <linux/phylink.h>
+
+#include "xilinx_axienet.h"
+#include "xilinx_axienet_xxv.h"
+
+/* readl_poll_timeout() sleep interval (us) for the GT reset-done and link
+ * status polls, which all run to a DELAY_OF_ONE_MILLISEC timeout. The
+ * interval and that bound come from ZynqMP/Versal bring-up; PG210 does not
+ * specify either.
+ */
+#define XXV_LINK_POLL_INTERVAL_US	10
+
+/* XXV (10G/25G) MAC registers exposed via ethtool -d: the PG210
+ * configuration and status registers present in every MAC+PCS build. The
+ * registers of optional features (flow control, FEC, AN/LT, 1588, runtime
+ * rate switching, preemption) are RESERVED when the feature is not built in,
+ * and the core answers reads of those with SLVERR by default (MODE_REG).
+ */
+static const u32 axienet_xxv_reg_dump_offsets[XXV_REGS_N] = {
+	XXV_GT_RESET_OFFSET,
+	XXV_RESET_OFFSET,
+	XXV_MODE_OFFSET,
+	XXV_TC_OFFSET,
+	XXV_RCW1_OFFSET,
+	XXV_JUM_OFFSET,
+	XXV_VL_LENGTH_OFFSET,
+	XXV_TICKREG_OFFSET,
+	XXV_CONFIG_REVISION_OFFSET,
+	XXV_STAT_TX_STATUS_OFFSET,
+	XXV_STAT_RX_STATUS_OFFSET,
+	XXV_STAT_STATUS_OFFSET,
+	XXV_STAT_RX_BLOCK_LOCK_OFFSET,
+	XXV_STAT_RX_VALID_CTRL_CODE_OFFSET,
+	XXV_STAT_GT_OFFSET,
+};
+
+/* Option table for setting up XXV Ethernet hardware options */
+static const struct axienet_option xxvenet_options[] = {
+	{ /* Turn on FCS stripping on receive packets */
+		.opt = XAE_OPTION_FCS_STRIP,
+		.reg = XXV_RCW1_OFFSET,
+		.m_or = XXV_RCW1_FCS_MASK,
+	}, { /* Turn on FCS insertion on transmit packets */
+		.opt = XAE_OPTION_FCS_INSERT,
+		.reg = XXV_TC_OFFSET,
+		.m_or = XXV_TC_FCS_MASK,
+	}, { /* Enable transmitter */
+		.opt = XAE_OPTION_TXEN,
+		.reg = XXV_TC_OFFSET,
+		.m_or = XXV_TC_TX_MASK,
+	}, { /* Enable receiver */
+		.opt = XAE_OPTION_RXEN,
+		.reg = XXV_RCW1_OFFSET,
+		.m_or = XXV_RCW1_RX_MASK,
+	},
+	{}
+};
+
+/* PG210 v3.2 adds the GT status register (STAT_GT_WIZ) and bit 0 of
+ * STAT_RX_STATUS. GT_RESET_REG exists on every revision.
+ */
+static bool axienet_xxv_ip_is_v3_2(u32 ip_version)
+{
+	u8 minor = FIELD_GET(XXV_MIN_MASK, ip_version);
+	u8 maj = FIELD_GET(XXV_MAJ_MASK, ip_version);
+
+	if (maj == XXV_IP_VER_3_2_MAJ)
+		return minor >= XXV_IP_VER_3_2_MIN;
+	return maj > XXV_IP_VER_3_2_MAJ;
+}
+
+/**
+ * axienet_xxv_probe_init - Initialize XXV-specific state at probe time
+ * @lp: Pointer to the axienet_local structure
+ */
+static void axienet_xxv_probe_init(struct axienet_local *lp)
+{
+	lp->xxv_ip_version = axienet_ior(lp, XXV_CONFIG_REVISION_OFFSET);
+}
+
+/**
+ * axienet_xxv_gt_reset - Pulse the XXV GT reset line
+ * @lp: Pointer to the axienet_local structure
+ */
+static void axienet_xxv_gt_reset(struct axienet_local *lp)
+{
+	u32 val;
+
+	val = axienet_ior(lp, XXV_GT_RESET_OFFSET);
+	val |= XXV_GT_RESET_MASK;
+	axienet_iow(lp, XXV_GT_RESET_OFFSET, val);
+	/* Give the GT time to enter reset so that axienet_xxv_poll_link_ready()
+	 * cannot sample a reset-done left over from before the pulse. The delay
+	 * is not a documented hold time (see timeout note above).
+	 */
+	usleep_range(1000, 2000);
+	val = axienet_ior(lp, XXV_GT_RESET_OFFSET);
+	val &= ~XXV_GT_RESET_MASK;
+	axienet_iow(lp, XXV_GT_RESET_OFFSET, val);
+}
+
+/**
+ * axienet_xxv_poll_link_ready - Wait for XXV GT and PCS block lock
+ * @ndev: Pointer to the net_device structure
+ *
+ * Poll GT reset-done on IP v3.2+, then RX PCS block lock. GT reset-done
+ * depends only on the GT reference clock, so its timeout is treated as fatal.
+ * Block-lock additionally needs a live link partner, so its failure is logged
+ * but not propagated: an unplugged cable must not fail device bring-up.
+ *
+ * Return: 0 on success, or a negative error if GT reset-done times out.
+ */
+static int axienet_xxv_poll_link_ready(struct net_device *ndev)
+{
+	struct axienet_local *lp = netdev_priv(ndev);
+	u32 val;
+	int ret;
+
+	/* Confirm XXV Ethernet is up: the GT status register exists only
+	 * on IP v3.2+, so wait there for GT reset-done, then poll until
+	 * RX PCS block lock is asserted.
+	 */
+	if (axienet_xxv_ip_is_v3_2(lp->xxv_ip_version)) {
+		ret = readl_poll_timeout(lp->regs + XXV_STAT_GT_OFFSET,
+					 val,
+					 (val & XXV_GT_RESET_DONE) == XXV_GT_RESET_DONE,
+					 XXV_LINK_POLL_INTERVAL_US,
+					 DELAY_OF_ONE_MILLISEC);
+		if (ret) {
+			netdev_err(ndev, "XXV MAC GT reset not complete! Cross-check the MAC ref clock configuration\n");
+			return ret;
+		}
+	}
+
+	ret = readl_poll_timeout(lp->regs + XXV_STAT_RX_BLOCK_LOCK_OFFSET,
+				 val, (val & XXV_STAT_RX_BLOCK_LOCK_MASK),
+				 XXV_LINK_POLL_INTERVAL_US,
+				 DELAY_OF_ONE_MILLISEC);
+	if (ret)
+		netdev_dbg(ndev, "XXV RX block lock not yet asserted (no link partner?)\n");
+
+	return 0;
+}
+
+/**
+ * axienet_xxv_mac_init - XXV MAC-specific bring-up after the DMA reset
+ * @ndev: Pointer to the net_device structure
+ *
+ * Return: 0 on success or a negative error number otherwise.
+ */
+static int axienet_xxv_mac_init(struct net_device *ndev)
+{
+	struct axienet_local *lp = netdev_priv(ndev);
+	int ret;
+
+	ret = axienet_xxv_poll_link_ready(ndev);
+	if (ret)
+		return ret;
+
+	/* Bound the MAC's RX max packet length to the posted buffer size. PG210
+	 * truncates a longer frame to this length and ends it with tlast, so it
+	 * fits a single buffer instead of spilling across several DMA
+	 * descriptors (CONFIGURATION_RX_MTU).
+	 */
+	axienet_iow(lp, XXV_JUM_OFFSET,
+		    FIELD_PREP(XXV_RX_MAX_LEN_MASK, lp->max_frm_size) |
+		    XXV_RX_MIN_LEN_DEFAULT);
+
+	lp->options |= XAE_OPTION_FCS_STRIP;
+	lp->options |= XAE_OPTION_FCS_INSERT;
+
+	return 0;
+}
+
+static void axienet_xxv_phylink_set_capabilities(struct axienet_local *lp,
+						 struct phylink_config *cfg)
+{
+	switch (lp->phy_mode) {
+	case PHY_INTERFACE_MODE_10GBASER:
+		cfg->mac_capabilities |= MAC_10000FD;
+		break;
+	case PHY_INTERFACE_MODE_25GBASER:
+		cfg->mac_capabilities |= MAC_25000FD;
+		break;
+	default:
+		/* The binding allows only the two rates above. Leave
+		 * supported_interfaces empty rather than guessing a rate;
+		 * phylink_create() then rejects the devicetree and probe
+		 * fails.
+		 */
+		dev_err(lp->dev, "unsupported phy-mode %s for XXV ethernet\n",
+			phy_modes(lp->phy_mode));
+		return;
+	}
+
+	__set_bit(lp->phy_mode, cfg->supported_interfaces);
+
+	/* The integrated PCS/PMA manages the link in-band and there is no
+	 * phy-handle, so resolve to MLO_AN_INBAND.
+	 */
+	cfg->default_an_inband = true;
+
+	/* Flow control is not wired up for XXV yet; do not advertise pause. */
+	cfg->mac_capabilities &= ~(MAC_SYM_PAUSE | MAC_ASYM_PAUSE);
+}
+
+static bool axienet_xxv_link_up(struct axienet_local *lp)
+{
+	u32 off, mask, val;
+
+	/* Cores older than v3.2 lack the RX status bit, so they report the
+	 * link through PCS block lock.
+	 */
+	if (axienet_xxv_ip_is_v3_2(lp->xxv_ip_version)) {
+		off = XXV_STAT_RX_STATUS_OFFSET;
+		mask = XXV_STAT_RX_STATUS_MASK;
+	} else {
+		off = XXV_STAT_RX_BLOCK_LOCK_OFFSET;
+		mask = XXV_STAT_RX_BLOCK_LOCK_MASK;
+	}
+
+	/* Both bits latch low: the first read after a link drop returns 0 and
+	 * re-arms the latch, so poll for the current state rather than
+	 * trusting a single read.
+	 */
+	return !readl_poll_timeout(lp->regs + off, val, val & mask,
+				   XXV_LINK_POLL_INTERVAL_US,
+				   DELAY_OF_ONE_MILLISEC);
+}
+
+static void axienet_xxv_pcs_get_state(struct phylink_pcs *pcs,
+				      unsigned int neg_mode,
+				      struct phylink_link_state *state)
+{
+	struct axienet_local *lp = pcs_to_axienet_local(pcs);
+
+	state->duplex = DUPLEX_FULL;
+
+	state->link = axienet_xxv_link_up(lp);
+
+	/* The core runs at the single rate phylink was configured for, so
+	 * derive the speed from the interface rather than from STAT_CORE_SPEED,
+	 * which PG210 provides only on the 64-bit AXI4-Stream builds.
+	 */
+	if (state->interface == PHY_INTERFACE_MODE_10GBASER)
+		state->speed = SPEED_10000;
+	else
+		state->speed = SPEED_25000;
+}
+
+static int axienet_xxv_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
+				  phy_interface_t interface,
+				  const unsigned long *advertising,
+				  bool permit_pause_to_mac)
+{
+	return 0;
+}
+
+static const struct phylink_pcs_ops axienet_xxv_pcs_ops = {
+	.pcs_get_state = axienet_xxv_pcs_get_state,
+	.pcs_config = axienet_xxv_pcs_config,
+};
+
+/**
+ * axienet_xxv_get_regs - Dump XXV MAC registers for ethtool
+ * @lp: Pointer to the axienet_local structure
+ * @data: Buffer for register values (zeroed and sized by the caller)
+ */
+static void axienet_xxv_get_regs(struct axienet_local *lp, u32 *data)
+{
+	bool is_v3_2 = axienet_xxv_ip_is_v3_2(lp->xxv_ip_version);
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(axienet_xxv_reg_dump_offsets); i++) {
+		u32 off = axienet_xxv_reg_dump_offsets[i];
+
+		/* STAT_GT only exists from v3.2 on. Leave its slot zero on
+		 * older cores so the dump keeps a fixed layout.
+		 */
+		if (!is_v3_2 && off == XXV_STAT_GT_OFFSET)
+			continue;
+
+		data[i] = axienet_ior(lp, off);
+	}
+}
+
+static int axienet_10g25g_clk_init(struct axienet_local *lp)
+{
+	struct device *dev = lp->dev;
+	struct clk *ref_clk;
+	int ret;
+
+	/* The register, RX and GT DRP clocks are mandatory for MAC+PCS
+	 * operation, so fetch them as required.
+	 */
+	lp->axi_clk = devm_clk_get_enabled(dev, "s_axi");
+	if (IS_ERR(lp->axi_clk))
+		return dev_err_probe(dev, PTR_ERR(lp->axi_clk),
+				     "could not get AXI clock\n");
+
+	lp->misc_clks[0].id = "rx_core";
+	lp->misc_clks[1].id = "drp";
+
+	ret = devm_clk_bulk_get_enable(dev, XXV_NUM_MISC_CLOCKS,
+				       lp->misc_clks);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "could not get/enable XXV clocks\n");
+
+	/* The GT reference clock is usually a fixed oscillator that Linux does
+	 * not model, but enable it for boards that describe it as a gated
+	 * provider. Without it the GT never reports reset-done.
+	 */
+	ref_clk = devm_clk_get_optional_enabled(dev, "ref");
+	if (IS_ERR(ref_clk))
+		return dev_err_probe(dev, PTR_ERR(ref_clk),
+				     "could not get/enable GT reference clock\n");
+
+	return 0;
+}
+
+const struct axienet_config axienet_10g25g_config = {
+	.jumbo = true,
+	.sw_padding = true,
+	.internal_pcs = true,
+	.regs_n = XXV_REGS_N,
+	.options = xxvenet_options,
+	.clk_init = axienet_10g25g_clk_init,
+	.probe_init = axienet_xxv_probe_init,
+	.gt_reset = axienet_xxv_gt_reset,
+	.mac_init = axienet_xxv_mac_init,
+	.get_regs = axienet_xxv_get_regs,
+	.phylink_set_caps = axienet_xxv_phylink_set_capabilities,
+	.pcs_ops = &axienet_xxv_pcs_ops,
+};
diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h b/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h
new file mode 100644
index 000000000000..6206f5870e64
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h
@@ -0,0 +1,60 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * XXV (10G/25G) support
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+
+#ifndef XILINX_AXIENET_XXV_H
+#define XILINX_AXIENET_XXV_H
+
+#include <linux/bits.h>
+
+struct axienet_local;
+struct axienet_config;
+
+#define XXV_REGS_N		15
+
+/* RX core and GT DRP clocks, fetched through lp->misc_clks */
+#define XXV_NUM_MISC_CLOCKS	2
+
+/* XXV MAC Register Definitions */
+#define XXV_GT_RESET_OFFSET		0x00000000
+#define XXV_RESET_OFFSET		0x00000004
+#define XXV_MODE_OFFSET			0x00000008
+#define XXV_TC_OFFSET			0x0000000C
+#define XXV_RCW1_OFFSET			0x00000014
+#define XXV_JUM_OFFSET			0x00000018
+#define XXV_VL_LENGTH_OFFSET		0x0000001C
+#define XXV_TICKREG_OFFSET		0x00000020
+#define XXV_CONFIG_REVISION_OFFSET	0x00000024
+#define XXV_STAT_TX_STATUS_OFFSET	0x00000400
+#define XXV_STAT_RX_STATUS_OFFSET	0x00000404
+#define XXV_STAT_STATUS_OFFSET		0x00000408
+#define XXV_STAT_RX_BLOCK_LOCK_OFFSET	0x0000040C
+#define XXV_STAT_RX_VALID_CTRL_CODE_OFFSET	0x00000494
+#define XXV_STAT_GT_OFFSET		0x000004A0
+
+/* XXV MAC Register Mask Definitions */
+#define XXV_GT_RESET_MASK		BIT(0)
+#define XXV_TC_TX_MASK			BIT(0)
+#define XXV_RCW1_RX_MASK		BIT(0)
+#define XXV_RCW1_FCS_MASK		BIT(1)
+#define XXV_TC_FCS_MASK			BIT(1)
+#define XXV_STAT_RX_BLOCK_LOCK_MASK	BIT(0)
+#define XXV_GT_RESET_DONE		(BIT(0) | BIT(1))
+#define XXV_MAJ_MASK			GENMASK(7, 0)
+#define XXV_MIN_MASK			GENMASK(15, 8)
+#define XXV_IP_VER_3_2_MAJ		3
+#define XXV_IP_VER_3_2_MIN		2
+#define XXV_STAT_RX_STATUS_MASK		BIT(0)
+
+/* CONFIGURATION_RX_MTU (XXV_JUM_OFFSET) field layout (PG210): bits [30:16]
+ * hold ctl_rx_max_packet_len, bits [7:0] hold ctl_rx_min_packet_len.
+ */
+#define XXV_RX_MAX_LEN_MASK		GENMASK(30, 16)
+#define XXV_RX_MIN_LEN_DEFAULT		64
+
+extern const struct axienet_config axienet_10g25g_config;
+
+#endif /* XILINX_AXIENET_XXV_H */
-- 
2.25.1

