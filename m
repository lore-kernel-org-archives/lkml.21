Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330726;
	b=YKKKjPt0kfWciYFQXN9uG9cqFQG6daKt2iFacXtK+URLNuYisAzFSemmjGd/EQiQF1Oc
	 z2Wk4yceTUexpeaYm29QOIVnauJ9depxcsZh93fuQ9i2rN5HRvCtkgDHthYUmE3olBjEA
	 d4x4qqpqPkA21AFLnk+q+6ACJ5xjh73k61/jWAvxykWSfOZ+cxZHZOSEeVykEc0KHg9GA
	 3k5WqO7oQD29ajlqL+G5exflvIroNL9WqHzJJrq9PVlBQKRTakDjCPuNUtUnSAGo24+1l
	 N/gQOa6HeOBbkbpFzZuN09NjpWljsTXJlDH8mRxBXG6ks33qipeJQUjsHeyMin8o/dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330726;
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
	bh=3KWaNsp2PAp63443JoJbuJCwm1+nm1cWB1NilHVpzuk=;
	b=3N3Z3AdTXOeFKrTr4PwBVZaxa0UQKGCxCzOCtOX8VQgiB4kVCMVnELTd3iYDHbjqRztk
	 ekjHmzoQwEcN+l6+0qgnhfJJGnpbF0efYOJK9NJBbqNjh0YvOv+Oxb2s8+UoVQn3rEn3W
	 ARW1U5dvxP8EmDKiCBX5MozImi+Yf5mdQ2Soq0jC8ZzTW3qtim5c6YzSI347jCYfKUda/
	 QEyrS11PFaaLR/WfnidlNkGdB8MqTUdzMDYmr+e5mMu+aXZtF3MSzjQNa2rKMthEW8Ln5
	 7YDIgiHhGVGehHa6FuiUQhR6Ka6SAehwyw2I47kbFyHUNMIaOxHqyNs4GHp8TrK+1cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P60bJx61;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.2
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012002.outbound.protection.outlook.com [40.107.200.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF2E606A32E;
	Tue, 15 Dec 2026 10:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF2E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P60bJx61
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GPd4IgdkUEjODP0oZ3pgX7V/ucFPz3ukkoa34GReIfJ98xnLjXSl0Wv4oxUUdmudbdywBAl4j+w22EiGY/xXwkgo5OYmsp7SsgsolIDa0Ks0uW5fyUa2w3KTqhLtIMFc/cKW8n10LtJJeQRMllkypG9Ia3h0gs2CfTUAPLGxUz44vG9S7kyyKfFYntizxa1L26G6XqquEFcDGTCH3RhWREt390iNIkVfhfpfqTOedFqdKEUEiw5TQpY/ft+Cs2lYSU//2GAahme6hLyOMikj3yYrpJ7g8A1CkmbDOpNhh/mJ4R2fvh9CNBf88z1WIITindTjbsISokpQL8FQjggtLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3KWaNsp2PAp63443JoJbuJCwm1+nm1cWB1NilHVpzuk=;
 b=w4D9tUhA//RS93PW3vs8HJ26KAp2be6YFXWb/Q3jPTq1L9NnqiRCermsvBOdpn5qTCAG+DrK9AW+h0r91gsX+1uSLBb9uEV7QlzDLYyGdASXIKtSD+/otY3PnpxnKeB7rsPtPIxXvirBpwaTQTbf0yfgKWH+gmOxOXbuW4I/+ggaWuv3016KEo6bNcax9PkR9pJ4tJMfAS6Da7CVrNz3jJJQa0r/18fTavtZQQ9Ex8LEpgsYDl8ybgzrnXgZfioQ0onUcVdle68hiYTyaRzPK0/vZmN/FuGKI0ZgalxkmNz3DOuoSsaSgquPgLp5jRWe9DKyZNwNjEO4dNo6hBhckQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3KWaNsp2PAp63443JoJbuJCwm1+nm1cWB1NilHVpzuk=;
 b=P60bJx61u0lRIAXZOM5scY1hRK6jv5y83BAidQvUzhkDiFc2zagv1wDGstwp7ZxUcffbwB+KXYCt3NeLM1Yc7FPqibNEtoLDQuk2cEKHCXg+F/nKtI8XOl3VwLAQBHoLGiO+rFyCBghJo071XDHzm5sKgB5Wh2t4k0XplkVPC+U=
Received: from DS1P220CA0027.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:44c::14) by
 DS5PPF7671D5CC0.namprd12.prod.outlook.com (2603:10b6:f:fc00::653) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 15 Dec
 2026 10:32:01 +0000
Received: from DM3PEPF000265BF.namprd03.prod.outlook.com
 (2603:10b6:8:44c:cafe::31) by DS1P220CA0027.outlook.office365.com
 (2603:10b6:8:44c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:32:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BF.mail.protection.outlook.com (10.167.23.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:32:00 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:31:40 -0600
Received: from xhdvineethc40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 04:31:37 -0600
From: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
To: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: Conor Dooley <conor.dooley@microchip.com>, Russell King
	<linux@armlinux.org.uk>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, <vineeth.karumanchi@amd.com>
Subject: [PATCH net-next 1/3] net: macb: Add ethtool pause parameter support via phylink
Date: Tue, 15 Dec 2026 16:01:13 +0530
Message-ID: <20261215103115.3694808-2-tarun.maddipatlavenkatasaikrishna@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BF:EE_|DS5PPF7671D5CC0:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ebace29-2ab8-4424-f058-08df5a96a73f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|36860700016|7416014|1800799024|11063799006|6133799003|261009221227099003|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|261102123227099003|261026140227099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	spwGlpOLB3S1sVafAP+WCtHKm6oiJuEGti2/DbwicC2LP2ffvFvGqeVdjUp5a29NPZ0s1JDoxli7lEawKhM9owAvQmn2v1ud+NUTlh24Lr5oTOGhKB7rWZBkivNhRaoR2SIxE+XtpCHKS5jTxGoNUoBshPypaoPNi/6fbBRic26NInD0W/zMQu9wTg5BvhKAj8fKvItb9lvB4xAzmbPAxM6EkRvPPcJoN7Zg3QaCifF7LDa2SOQFqsHhzWWteC/1sNq4ApWDmmQ7Npxqz2UrdXlo9kg5vX1y0CMfh1BLjAr/3ZJ6asyPSSurl6TiMInymKSvDKKfhP/IIARAy753gD9rdm24v0OPQEdSvunJtGbBJAReHmAVbKHYFIhaapjZxr632+CVaG7/QYeLwhZ4mpcxGtZawougWzaXDTP39cNmtK6mL8sSHfzCVczE3K18sFdSzh00bfT7O3yxfPR1dF9YZlpF3CVJHZ0KlVAgWZcNbHQE639D+VZEsqI0CDG14IIPw8UG0NZ55eJBu2UqT2687luG3Us2orUAoH8W2wTuABs43UvyYyNglR0NAAu0dzlFZl8VYvCylbouoWT23o2ileTnVvthLcWX0negtXbVVLK0P0iWtElF7hEXd0kU/GWp5oG0jot+eOGy9pWt9ni/ZzsWX6mzEOQxKXWKovZyUjJiz4WQJ/7Z3PdrZ20EO5clZUfisV2GY7rOHDeB8A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(7416014)(1800799024)(11063799006)(6133799003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/h3BJ/KL4L131GEHjmYhHszHx8A4YojtmUgSorzg6Lk71P8CAYIt3nBmANuuDu7UWvs7RbI6AugFx9eF4r++YstnUT8DVqrIMgr2bOgnvDFjaIh5ELiBLgtsOdpZ/nK+afIxkcGxOuGjWa+ZgBOX+FKDVY4DQ5oOtjQPHJMsJSsAx0fvmL5mD+cJatW5Uhj5el+WZ9JWEyIkOV2oxtMkjW4zQ+BmYwg4kwco1fy4bBDUDVJns3FR37z4Utgp46099z7O6fWGef1UnDUAloj0TLNUvHu9zQExz8do/kSI96cb729geMqs+9iw9RvJLR3PsrMNAKJE31i/PYQVAz6IN9ycU9oyN+oZ4zAHfiFhZPNwXt6daY/OeemqAZrUJV4Lw10RoY3luXGQQ2/jR9MO4QtvB7IY31x6+uYjFfvpoxMb9TC6bcSWyYXjt6PyA3O8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:32:00.6737
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ebace29-2ab8-4424-f058-08df5a96a73f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF7671D5CC0

Route pause parameter ethtool operations macb_get_pauseparam()
and macb_set_pauseparam() via phylink, allowing users to
configure pause settings using
"ethtool -A <if> tx <off|on> rx <off|on> autoneg <off|on>"
and query the user-configured and negotiated pause state using
"ethtool -a <if>" from userspace.

Register the get_pauseparam and set_pauseparam ethtool callbacks
for GEM and advertise symmetric pause support in the MAC capabilities,
as GEM supports both transmission and reception of IEEE 802.3 pause frames.

Signed-off-by: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
---
 drivers/net/ethernet/cadence/macb_main.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 9f6111661b40..d6615cda4117 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -1124,6 +1124,8 @@ static int macb_mii_probe(struct net_device *netdev)
 
 	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE |
 		MAC_10 | MAC_100;
+	if (macb_is_gem(&bp->info))
+		bp->phylink_config.mac_capabilities |= MAC_SYM_PAUSE;
 
 	__set_bit(PHY_INTERFACE_MODE_MII,
 		  bp->phylink_config.supported_interfaces);
@@ -4182,6 +4184,20 @@ static int macb_set_ringparam(struct net_device *netdev,
 	return 0;
 }
 
+static void macb_get_pauseparam(struct net_device *netdev, struct ethtool_pauseparam *pause)
+{
+	struct macb *bp = netdev_priv(netdev);
+
+	phylink_ethtool_get_pauseparam(bp->phylink, pause);
+}
+
+static int macb_set_pauseparam(struct net_device *netdev, struct ethtool_pauseparam *pause)
+{
+	struct macb *bp = netdev_priv(netdev);
+
+	return phylink_ethtool_set_pauseparam(bp->phylink, pause);
+}
+
 #ifdef CONFIG_MACB_USE_HWSTAMP
 static unsigned int gem_get_tsu_rate(struct macb *bp)
 {
@@ -4625,6 +4641,8 @@ static const struct ethtool_ops gem_ethtool_ops = {
 	.nway_reset			= phy_ethtool_nway_reset,
 	.get_eee		= macb_get_eee,
 	.set_eee		= macb_set_eee,
+	.get_pauseparam		= macb_get_pauseparam,
+	.set_pauseparam		= macb_set_pauseparam,
 };
 
 static int macb_ioctl(struct net_device *netdev, struct ifreq *rq, int cmd)
-- 
2.44.4

