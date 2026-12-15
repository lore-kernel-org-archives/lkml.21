Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330725;
	b=WXIbwBOYLWtIrsyzczFvnmLdLbcVqXSg0kFSY9yM44NG+jb/OlFCCq/JCnIA4ornrAfO
	 HJogVCD6meyPb6CvR4Y3sMMADgXP6wIwiuk6N54sYrbZq7TzGelUX9jc+iC6+/gg1Wa5p
	 x727PotfZhmH/WghLvreNmxuUI/tzLwhaeyvWwKILzP0MiHSSmfFbYBIdfZr+H2LS+dAy
	 OI13oxiRBXr+Ibr3VKNGtDmcGcRHoGJwe73Tt5H4W5tH57fG7z/oHu1t2foxucGXaM17t
	 CgtxBotLIvnjvk3Kjw9syWYWUlXfdHiiH94R8L+hxUeiZFaKf5mZgxTBXa7ZoaHIeiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330725;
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
	bh=KQrL5Rv91izcRy5koPaZsiAIPTCD6orniSZ0ej2USDo=;
	b=N/qDEd46KxO4nt2XPXHEP8PHG9AmSeEc4iXjgemS6Y6TnyDibgrNpuxc3w4+kqggNrL7
	 vayFLcVQ2uMJoCzKgmd7eLfX3rnfLiam7KJQpiRZeVDI8hOfIyeQexy0iwymErtWG0ata
	 FwMK67E3LEKd68TfnK5G6mc4A+f9Nq/n1osDYi+SjlDEeE7HQbaplYSGQWAJnVYLoHD25
	 QT/SHJKES+M1Ef039Wc364tviMvPW+YHsb1cTHNvjjvU8XZy6RW5IYLjSm0o5256tvLYD
	 FMOZdEE8Br6zuXmBBV+ZtD2n5sENLAD4r15ZcJi+CzSwUZ1GpyECuC7RkVQyo8qP08w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OOHhRog2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.53
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012053.outbound.protection.outlook.com [40.107.209.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9203A606A31D;
	Tue, 15 Dec 2026 10:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9203A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OOHhRog2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J6VondB4G0WgsOiXV/h2jfemzp+zLA18GzSgp73RJ1JVSkkLMgvtLyPfWbKMgzybZT1zx55CiJ0Ffpl6cFHe9AwiUyH2EPN92m542O7EMU0yb0PHwTGNWIyb/B35VaKopY4woK1cWgA2EB8dnoDVpL6ku23E3ELjSECp9a2IxzQ6mUyHjhmfAwcHuhzvqo2juU/kL1YxVN8BeuGE5V9pGCtNOPd/xxwOd5EmUAbH67WCtQjoHWIGutGWNnscxx4WRdtMUiiFeeIClknfuhlezQ6L0KnA9F7XWylx+dI0KSBUFwWYpubjYrQJnztliRoy44CaVHyxyoGb0DE9t3dS+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KQrL5Rv91izcRy5koPaZsiAIPTCD6orniSZ0ej2USDo=;
 b=wYG2DwURao8IZfLVmU2Pbx2qDIqP4SWEFK8X3VZyPRr7pBs8zkQad56nZGUiL0+Z0GYWzldhyu2ZGjfagZ/+9k3AQkycOAgo/99ObZ74/5IhwH6OmBago9vdx1cdKHrAwvjcNo2aq568xnMf3AtNEKpvk3oI14tLYegoC49t8Rrz34es18wQEeAbEJFiALMIEbTzeZTx6WPOnKZ5GcoDv1F3grBmvLeP8urWdgC0Yiagi71hJC0ewiplyepFnx+HAum0bHlwUXh1mwvGvaH29C4sFFw6/7/jRIsVdonTDftLm65/u2vBd6002l3CBMUGp+3IVo+ymOsPZMrEQeHPCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KQrL5Rv91izcRy5koPaZsiAIPTCD6orniSZ0ej2USDo=;
 b=OOHhRog2VEu7KlreFCmMjmST9yjix4w4qyQfFYV2LT8K5UJJWeE1yEa9aad4bnVEcoglmhdj8u1wL7rgB2w5fAB7WnXQfI3ZwDvs5VuOmQZEgRwEM0O5/iACVlga9QMMG9MCcOUy/u8RlJOrDH3GyeyOZe5jS7KEXL1mceOn8xo=
Received: from DS1PR07CA0020.namprd07.prod.outlook.com (2603:10b6:8:44d::18)
 by MN0PR12MB6151.namprd12.prod.outlook.com (2603:10b6:208:3c5::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 10:31:56 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:8:44d:cafe::44) by DS1PR07CA0020.outlook.office365.com
 (2603:10b6:8:44d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:31:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:31:56 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:31:33 -0600
Received: from xhdvineethc40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 04:31:30 -0600
From: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
To: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: Conor Dooley <conor.dooley@microchip.com>, Russell King
	<linux@armlinux.org.uk>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, <vineeth.karumanchi@amd.com>
Subject: [PATCH net-next 0/3] Add IEEE 802.3 pause frame support and ethtool pause control for GEM
Date: Tue, 15 Dec 2026 16:01:12 +0530
Message-ID: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|MN0PR12MB6151:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b5aedd6-ecb0-476e-a017-08df5a96a48c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|82310400026|36860700016|23010399003|56012099006|11063799006|6133799003|3023799007|18002099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	F5GYvypGhY13xtHIYO189+2Ydv7IZuPhkdHU9gRKgCxwifkqoVNcZmXQXG/Lf8zWFfSMJ00p6OWrmEicL2xdlCmPbhu+UltOvmF9HHuC1iErr/eIBbkppJDyU7Pxjdcq7JHLsk2OJO03j/4BH0/VT1KApYLFtWRKbCMT5m9fBxOCRcyPRt0Wn8t7RWotF5H6Gsv+VsmwBV8LU9hLcT3fol0fH6WTE3oCYHsxMZDItYfYedWlvUIg+ydt+onZXeQ9wfQzN4tyVKCzs7JbMsaS+eCe9tlbZcfzMwdmX4lFbfOywdqhelvxtJZkj1mfA3aqgBrq+wIhdOuxgwHvT4ooxMUm0wdo0BnnfDYv3oueqLVQbYRdpjWBuztmoj2xSPCUnB0lPj6jDwMYP+NIYM+2Q/Ww6qmEk6HdjgqIbhaAFaFoP0ziK5hKP3eVIMNyhGY1WOcwG3tC/0J9uSaufB+3aEsrcJtr+BBThXdjkhVhUwdGzwvXU1dvJWKcpDc75q07ZaeTMLieAmrO5ij65Qoy5yYLNs6UBIH4qr1kNbUm6WMjPk0yoJChKrl2lXTPThpJKbKOq/7tKyEN641U4kmH+uXdLkTiRt1HrDOd13vlhZv+xpXuwQr01k3Z3OBm7RsrW2vdIHsT/B+w5DjwtCtkPmgx1z/tEWMmN8Y2ZbMthHsDyQkW5b1R96ldB8K4xafL8McivD3mnQL/O1KkRan4kg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(82310400026)(36860700016)(23010399003)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	n6Sz9tttbTeRzSIDk5eCABjmXzDU2deyGXMJ1KgFYr4PILrh2emhe45kZgSrZfegK/p0GJEKZkC+SgLOd2z3iVUqlXW02tKSM9M0slUVj4Xzn2sXPA5AxkSEBdLsx/eBdYjQ9WCk9HUmYy9SmrAg4jkRqwVotgjo3GOKPMXSkgEuwborgkm2CpZORb0K6/rr6pP/nc9SYIRt5dT56saN2JysnglJCilWs3lc/jXr/tu5N6k/0kMvj9tPMMqDN+NlSCNfHUhg/zE+QkJBpj5Qro0hmueD5A8R1n8HjXxbwXU9kcY2ryklhe9exVR4wsiEy/92DOoTq5sd/SGgAeANnGjOYSdOQXD84sTBxxyQ0BwHvdTOWxS/DYuQTczkU1mQOefhJJwWN3otZsNYKWUNq4x1QlS6XeYId4/Gn5a0KGDq07+A4NuPZqj3bQOZkEvi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:31:56.1381
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b5aedd6-ecb0-476e-a017-08df5a96a48c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6151

This series adds IEEE 802.3 pause frame support for Cadence GEM 
in three parts:

1. Add ethtool pause parameter support via phylink
   - Route ethtool pause parameter operations through phylink.
   - Advertise symmetric pause capability for GEM.
   - Allow pause settings to be configured and queried
     via ethtool.

2. Disable copying received pause frames to memory
   - Configure GEM_DCPF to prevent received pause frames
     from being copied to memory after hardware processing.

3. Add automatic IEEE 802.3 pause frame transmission support for GEM
   - Program GEM_TXPAUSE when TX pause is enabled.
   - Add optional RXWMARK programming for platforms that
     implement rx_water_mark register.
     Introduce MACB_CAPS_GEM_HAS_RXWMARK since RXWMARK support
     cannot be detected from design configuration registers.
   - Add platform-configurable pause quantum and watermark
     thresholds parameters.
   - Derive hardware RX watermark values from RX DPRAM depth
     reported by designcfg_debug2 register.
   - Enable RXWMARK support for Versal.

Together, this series enables end-to-end IEEE 802.3 pause frame
support for GEM, including userspace configuration via ethtool,
disabling copying received pause frames to memory and automatic
transmission of IEEE 802.3 pause frames on supported hardware.
---
Tarun Maddipatla (3):
  net: macb: Add ethtool pause parameter support via phylink
  net: macb: Disable copying received pause frames to memory
  net: macb: Add automatic IEEE 802.3 pause frame transmission support
    for GEM

 drivers/net/ethernet/cadence/macb.h      | 20 ++++++++
 drivers/net/ethernet/cadence/macb_main.c | 62 +++++++++++++++++++++++-
 2 files changed, 81 insertions(+), 1 deletion(-)

-- 
2.44.4

