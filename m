Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795391;
	b=LRx7sYUC04yXUiHNzPLjjm6sdkYOlcOaXX5bYG3CLHNAvzLlqUrO+tZCL24fjQ8o/aTe
	 SqEfyVMHxyt5Gc5W/MXuH1KhPQF3Sks69fJPPwJ2Zp/E4wcBv1SKdLro3dfo21Auzxo5Y
	 RpAv8dyimA/JFHamfwkGHaAKdJkmJygqY1DWvr054xRZUbkrgE3yH0Mx7gbYHxEKWijtD
	 /YU9vgOVVnovsKNIp7BJXDeUobDTIPaxLBM5iMkyY5J/Gc1MoGX8OOOlzs2x8Kfu/8qav
	 sfgrXL2N2vme9LcJ2AdB4bDshk6RSIJzrp0Z17eAa0O/zG542MsXMsxw41nMtlzzKtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795391;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=cyHNkWpEQ6APyD0OxukKB3jLZyLisyC1mzDNWwDgKeY=;
	b=abuZSknldV3ejpULBK+IGvP2qP7MSZmreNWftjGrK9M+M17zr1ixAMgGr1ApMMI7GY6O
	 h/0Z+LCpWMW/G60GHxg4xJL3DQGh0AghUGLPQTcgMC8m7MF7ao6O2sS8Y3Xq06gMS7cGz
	 cmffm1+B/s6k52MB/bKmktXwxiWwzjhT9H5HVJQIqnA3RYYYc3YAjOm0TqSuJGjnOEIS2
	 pAerc8MsMbhxxvMr/sfBlOO0cMMvidMUeZulSE/wFsJyxKlz6VpC3rumsAO7I/GBOQyhe
	 /oDfsZ+Ym+VkCpix4K6xv3u1TQ9kiawX1rPePHUOclivUOASmKAT3dnfRDPPErv08qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zqtDogvT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.24
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012024.outbound.protection.outlook.com [40.93.195.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42133606A333;
	Wed,  9 Dec 2026 05:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42133606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zqtDogvT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o7km2ULw90ZmcM5V+LOjbN825coNDPlAzZw6LiH2r27I5s/kuI6zYyBXbb1rgZg6dotq528ankLmEkiR7x1xwMrkGK1eid1jpvHhdHMrxpOxSyR7EjAl50No7TkQiRbjgLp1XeQNEwFJVJfEML9jfjvkzDNoQUL/6LSJOP9w4alXLTfqWiKteOCdRsXNV2Q+AhZf01uKbKVIMJpseTCk8x9BWXRXngKUpAEXAjy6HIqnW8/d4/64kE+uE7uFc7hJDEjf/HuqZ8wvd5VLhlXLZI4k0BaZIs+1j9d9Cmd/IASD1OJ8uW2RmRHqcTcZP81iSYEsjIhZVza0nR1a5JIiZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cyHNkWpEQ6APyD0OxukKB3jLZyLisyC1mzDNWwDgKeY=;
 b=mhmJBqFPOmgjIMSsmx7Tx3fOaumSt7/a/BMNF32apyX5lM4mCBLHyywbuoUbg9zogly/IK1JBEbxNAU1UmgSYfTK5tGu8FxBLmqZiqXSDF4bJ+9/lStJJbFn4+hsTPyM4Fkt1rKVTaKkJucsUv77GqsP/MyrQuTp8yLg606abDMci8Q9oCBKvJOojTbLGHx0bxhhYbKFEjsNpUrtquHA1hbWMEuPmcz/eefYRN1nYIpxTpJbnu/oSwwOh3dPFlMQ9l3Z9OAL6V8vWDF1Z0RFenyndG9oKESD4uA+SSKQZi3zHts0me0BPXNgnXoPiyP7QqdWS7ZScZKzmuOZrUeYdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cyHNkWpEQ6APyD0OxukKB3jLZyLisyC1mzDNWwDgKeY=;
 b=zqtDogvTjyoMx/GwdPkNsCSQUCA9+Y944BgS+lJUmcIekn1Lvn3YpE/5VyxeAIqg8cVskVK47hDpdaStNMhNJwITKYbtoh6mZGPxL+DvbCLb5ghT/5iZf+kIFs20dMITNf6Z0Dg/0vMqQtIrP/dn/J+hFX21zKnrBYkiWGMNU0g=
Received: from PH7P221CA0090.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:328::25)
 by IA0PPFD78AA37BB.namprd12.prod.outlook.com (2603:10b6:20f:fc04::be6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 05:49:45 +0000
Received: from PH5PEPF0000002E.namprd04.prod.outlook.com
 (2603:10b6:510:328:cafe::91) by PH7P221CA0090.outlook.office365.com
 (2603:10b6:510:328::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:49:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH5PEPF0000002E.mail.protection.outlook.com (10.167.243.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:49:44 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:49:40 -0600
From: Sarath Babu Naidu Gaddam <SarathBabuNaidu.Gaddam@amd.com>
To: <netdev@vger.kernel.org>
CC: Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, "Eric
 Dumazet" <edumazet@kernel.org>, "David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>,
	<prashanthkumar.k.r@amd.com>, Ajit Kumar <Ajit.Kumar@amd.com>, "Sarath Babu
 Naidu Gaddam" <SarathBabuNaidu.Gaddam@amd.com>
Subject: [PATCH net] net: amd-xgbe: wire up MII ioctl support via phylib
Date: Wed, 9 Dec 2026 11:19:27 +0530
Message-ID: <20261209054927.969649-1-SarathBabuNaidu.Gaddam@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002E:EE_|IA0PPFD78AA37BB:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e387b6a-1086-4201-4c07-08df55b839f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|18002099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	k6iUpZ7uTpe/sZ1sy/sPZyQXYvlrMge/VpW4RcD9IEbft9wJBpVWyhu48OaplITbDluTDwAKFGAsDiP5QUohQYuepHMLpiM8iC9U+c3mk1gsXLHsnd7QufHd7liPaQ3nr6K9KHDmLPbWPpyjZjpUNErdbN/27PDMb0ku6NmGyv1+U/1VsPEP8UB7UOGAMyeWIjVnnMQJsn1g6bzKKPSq6NyAvOi8UshRCv+AFQSce9KHQHxDdZ7yOmogc2Isl0GfWkfjRspcjzLP+AsozegaMpbPP89aaHMfVDUN2+YRhW8Z/8nwboyIRG+tZ6uvzhLvClYe5SMSIDsZXWYNIrQNPz8gQv5S6DXakMmWEJ5rx+3D7kcFzHLsHsixhlzIh3K9DHPD7E9RO0mZkfkN8RBpYivKxMe/DqNZc/mXouHHs1nF8/ydEaPk+/Kb6sUm23ahTHf6pbwSMzWbZC8pCq2pvXd/RMr855nkwDCCA/wSFUiB7KRm5tjHYLvXxINUPsWk2JfQRrqR5dgCSouIJKhHT8x00xuFyp0eVElH0s0M2gQG/+IMsZ16hF5Gu0vJ5YMWeEqC2iEDhvOmrq1AlM3qwU52NrPJdrxIKB3JvFEfcDWkMfBsE5DawQ6Uf1ix6eNhyorqnKdH4gFS/0fDmOiqFBFOhFUVX1/jsaxIZbuMV19LC08RiFdb+5Nx+pcgKUZpc/QPuFoVGfChBTuv83PfiQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B8LpMY2S3g6oorQ88y8IGho2vgGVk56M1u+RmlC2ddK93CzIZmRkCvvSYGN9lHwZMgoCs8lIsy84S5twALYHburmVVh8y77CnOfylpLdLCjkOZhAjQms91RC0PLCr5dzN/nQ8632akdITKGgSZYLSwZm0+eyveCSUq8C22EU0GNwieU8nhgm4RUbSCN+nI+JLCiVRyuZa+t50I7uL/NUIImK+aE4Rr4HN/Ako4DV97Jk0+yLCAqqpvxfD0thvC32WU6/T+SfkJN77glaQi5x85JeCp1stoTIY4+35Z3MfQK8CUz09GfNSHETE17GHM0t0CXawRyD1zYGmaIqBgA14d/X3K6Fpi98FHs+oh7FO+n+OprmA7sn5Xuv7sYKzFFME9ILPHGNZ69vN+wRosf4anvkktEPYlHnlV3or5ealqVKfNQ3f6FrYEjVrpA/K4Vt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:49:44.3399
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e387b6a-1086-4201-4c07-08df55b839f5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFD78AA37BB

From: Ajit Kumar <Ajit.Kumar@amd.com>

amd-xgbe does not implement ndo_eth_ioctl, so userspace tools that use
the standard MII ioctls (SIOCGMIIPHY/SIOCGMIIREG/SIOCSMIIREG), such as
mii-tool and phytool, fail with -EOPNOTSUPP:

  # mii-tool -v enp226s0f3
  SIOCGMIIPHY on 'enp226s0f3' failed: Operation not supported

When an external PHY is used (xgbe-phy-v2.c), it is attached through
phy_attach_direct(), which already sets netdev->phydev. Point
ndo_eth_ioctl at phy_do_ioctl_running() so the MII ioctls are passed to
that PHY through phy_mii_ioctl(). No new driver state is needed.

Interfaces without a phylib-managed PHY, such as those using the
internal PCS/PMA, have no phy_device attached, so the ioctls now fail
with -ENODEV instead of -EOPNOTSUPP.

Tested with mii-tool on an interface with an external PHY:

  # mii-tool -v enp226s0f3
  enp226s0f3: negotiated 100baseTx-FD, link ok
    product info: vendor 00:0a:c2 or 00:50:43, model 29 rev 1
    basic mode:   autonegotiation enabled
    basic status: autonegotiation complete, link ok

Signed-off-by: Ajit Kumar <Ajit.Kumar@amd.com>
Signed-off-by: Sarath Babu Naidu Gaddam <SarathBabuNaidu.Gaddam@amd.com>
---
 drivers/net/ethernet/amd/xgbe/xgbe-drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
index 2d6d00e3689b..281ab5be2c76 100644
--- a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
+++ b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
@@ -2053,6 +2053,7 @@ static const struct net_device_ops xgbe_netdev_ops = {
 	.ndo_fix_features	= xgbe_fix_features,
 	.ndo_set_features	= xgbe_set_features,
 	.ndo_features_check	= xgbe_features_check,
+	.ndo_eth_ioctl		= phy_do_ioctl_running,
 	.ndo_hwtstamp_get	= xgbe_get_hwtstamp_settings,
 	.ndo_hwtstamp_set	= xgbe_set_hwtstamp_settings,
 };
-- 
2.34.1

