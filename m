Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238906;
	b=VDJU67NriQAE1tMrDRLGqeuPQu1iFqb3DfDeHNtqxTcmwuNCUx5/ECu4idlSqp7RdsHE
	 smQOT5Ss9HcUywtKxfo7EIyEHLeSQiijb5rGQbXZs8ax6oCD6czrJmEIn7r7VmhYTH6rE
	 5yoRRL04bhdVIPvbGoLiwjeuadHRCAMUDXpegAtzUjyoUs27PfY4nsZ6S//n8kE8w5B6g
	 ybSF89QxLqpBh7a6bA8o2kBWf1RYgs2BjkScv5AzX2GLXixI/yeABjLk6S+Ij1sEPaHbK
	 GBziNNx4iJUNw8m6ZDplAqAK0DanN48nHPNBZzt/Z4z1jaBDVWjwzUaqJvbAkZ3k7Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=erTjcFMYDzFGQBWJ7mSqjKfFmmi/FAvPXBl82UiV92E=;
	b=qX5DWtvOVNFCu3/YGpTfGeIjKeCmCCBMZlQclExULFRQfr6kSfK74LiNdiiarQlEeAEl
	 FQAKHGiMyu+101lER35sOo2MP2+++2C2Tk9dT7tarnW2dI1ZpA1W+Diz7sJ+GVH3kBvGL
	 IvrSL0WhJouj2q3KggIQ7oF5pi7CHEoNV7IrDkhVyoU8+DEZeL/mn75KhgOXwsAYm0dnF
	 u8GQRURvRl0HkhMM9Tz5s2oTa7SgrsC1l3vDlab7eHMA12sr2AmEqlV0y1p8BqrdobgDN
	 QQ6aWJ1T0SIjOUuMlwKBhwml1o23x0hOpnd6kmCQ3kVUvSgOk+LRFGDtOZTiKqtV+qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="Duq/rbGt";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gpvvFcuQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5FD606A33D;
	Wed,  2 Dec 2026 19:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5FD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Duq/rbGt;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gpvvFcuQ
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2IuHrF016294;
	Wed, 2 Dec 2026 13:13:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=erTjcFMYDzFGQBWJ7mSqjKfFmmi/FAvPXBl82UiV9
	2E=; b=Duq/rbGtDzbQp/SzI+ojcyFoOK5LOl3ynNN2ThdM9ZA19wFvHfjZaZsb0
	i8M7KBofJst+13F0fQtb3V/F/VWqH/UUhUOASLE3lUlpu0PS+PJhbtJ5iYMt0MN0
	H/1BFo1t3mXThyl8R+py3PbAiQBrway++Jmq034NbKmih8Lzk3E2sx1K1OoK6Ruc
	6PuA6G59CB6eyhtPxmvGrC8noHUAp14VE9/nPlMgCz1LaUvCV+ASNjiVVkbPgoIG
	6B4cCxCpGEVsRrLgS9/Ai1CHQACUGtyayHJ+4Kd5moTLRDk+mVS+9tsC9Yjf1rOe
	kkRbwIETTMLAPRQT2mNqpVp7MT0PA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012025.outbound.protection.outlook.com [40.93.195.25])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jansy1d9m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 13:13:30 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PGxWRKSIz/Or3leNUzTOxsG0H/qqtC08H9srieKVXApn5bgPpv8h2zLBOzukIAqx1iorVRA131/XzYcUJhhkIh4C1mUEohpVPGAzAonTxT0LOwJzY5EGqjWmQ3eUdcMn8qeSINbmMMUkKkbjugs8Wl4EQxjHI7mYMfzinGVq6HUsLJQ5esbyvgcsMPMQEDlsygo4/P7Pa6hAH8JdcSgLIGxwemJqyeHZ+slY5U1kxJvHo/bPGuL+4sOb03GJe1k/JX/aXJ9q2hzLXO5ha8yObNBEYOmSTnywLPWd3qqyPafzqeWwa2iwpq7kxNaaBsxd8rA/b/vjtboEs7pDvBCaWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=erTjcFMYDzFGQBWJ7mSqjKfFmmi/FAvPXBl82UiV92E=;
 b=tHTBz/4/QFuafzHsudg8av1iy03AyxPI8JV9TOAz3N9Ghr+DUl1F/+M3AWfRQ7Fizxg6nx1NnMjq5pEHtUNffoUHmx19ApShjskvXBIIYxj43RJ+WIPFdY/ZgJ3k7eMv7/tdcUbrFTltl9d+Xs+CFbPdDU4c5LdLXH0OlurkEPZ489MBd+DygS+WK630nmPQ31AYlhU7qjKHKWPly7NuoeYSzluKFgS6m78O5y7HpD9Jk1Y/rWJBE3t6GD/n68juKyesndKgECZiI+bnBZRZRzIS88Mn5DWQKR0oBKg412Kr1Ni+r08kRH475ylC53VYMDgdSuNLvv2H3qat/kR4NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=nvidia.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=erTjcFMYDzFGQBWJ7mSqjKfFmmi/FAvPXBl82UiV92E=;
 b=gpvvFcuQVfJyL6fDrg6iIz1uVWjAIogY9mkUCGDBYlge5Bo/QI9f9kbXj2hv5TIIYy4bbK/ulMmwAoPLJkT9eG4pGEtbQyGegpaP9H7P7o8naSh4d+Ph15b+dp07rUU8d52jSIWji84jReFCIqlyTFBuE9uFfB61Ru3ceyxQ1J8=
Received: from MW4PR03CA0115.namprd03.prod.outlook.com (2603:10b6:303:b7::30)
 by DM4PR10MB8219.namprd10.prod.outlook.com (2603:10b6:8:1cc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:13:25 +0000
Received: from CO1PEPF00012E61.namprd05.prod.outlook.com
 (2603:10b6:303:b7:cafe::84) by MW4PR03CA0115.outlook.office365.com
 (2603:10b6:303:b7::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 19:13:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CO1PEPF00012E61.mail.protection.outlook.com (10.167.249.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 19:13:24 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 13:12:51 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 13:12:50 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 13:12:50 -0600
Received: from lelv0854.itg.ti.com (lelv0854.itg.ti.com [10.181.64.140])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2JCooA1059590;
	Wed, 2 Dec 2026 13:12:50 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by lelv0854.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6B2JCnlZ024530;
	Wed, 2 Dec 2026 13:12:50 -0600
From: Meghana Malladi <m-malladi@ti.com>
To: <icheng@nvidia.com>, <kees+treewide@kernel.org>,
        <marco.crivellari@suse.com>, <haokexin@gmail.com>,
        <laixiangwu@cmss.chinamobile.com>, <m-malladi@ti.com>, <arnd@arndb.de>,
        <afd@ti.com>, <basharath@couthit.com>, <parvathi@couthit.com>,
        <horms@kernel.org>, <vladimir.oltean@nxp.com>, <rogerq@kernel.org>,
        <danishanwar@ti.com>, <pabeni@redhat.com>, <kuba@kernel.org>,
        <edumazet@kernel.org>, <davem@davemloft.net>, <andrew+netdev@lunn.ch>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <srk@ti.com>,
        Vignesh Raghavendra
	<vigneshr@ti.com>
Subject: [PATCH net-next v10 2/2] net: ti: icssg-prueth: Add ethtool ops for Frame Preemption MAC Merge
Date: Thu, 3 Dec 2026 00:42:37 +0530
Message-ID: <20261202191238.2221903-3-m-malladi@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202191238.2221903-1-m-malladi@ti.com>
References: <20261202191238.2221903-1-m-malladi@ti.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00012E61:EE_|DM4PR10MB8219:EE_
X-MS-Office365-Filtering-Correlation-Id: 2169d8e3-f5f7-495e-6444-08df50a856b5
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261102130727099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	A7ox48y4axeUsmhYgR84rh3Ot42VeUfZG0sPr25n7nfBSiEL27FBE5iJonqh+koK8kX8gc0cMoBFCBhctmJHeOwDxFlvKExaSsYNuJK+ducrtLSjaVS9ea4J98prItQqcLQ1OVrBhwngMshAjwhtdeSZZ4qy7UErjQPBJ8BflguOWv7GWQX/zQ7g1sghBVD+xlBZtBZo3exy3h8ERydAl3sRbP6m4G6n9kGri5zuS+4GWkZFBj4KdWFO0LbTegxEA65Qe4vGq9yzN6ch9ECBVQaFzkXj5skZ8tnBfUjyFNqlcbxPf4UhS4czWuvivOzjBzZdH03vtM0gCg5c42egIIi77A1k3MDhv62/3jOFxhbHWw8S9m2cw/Y86M4KDWzAfbcM3dLzEqur59xZ81mTFCV1tWFHXrZRwbmMEk2q0I/G8NU4u44sFGSwAOp8LVFStYS9ufROYt7ze74FJGHgZz2JRz9P87X1/JriUIStpTb868UoId4om+24PO3yf8t46A1jLFzWSCwroJWqrkH+uLr1PIfmxLbRpgfP6vImAQH8DJSGqsuZ1Ktr3I5BqHbsZ3nILX23PJxm6HfB0ZJVGnAj9+O5Pya1NBRM/gBC8hhH618HJvuSa7bojXprv1eWlU0gpT/80bPXVR+dxPc8o5LXvBXGmQEApXkJxhJrcJ8jchsa1dOhOQP9/WcG9zaXMW5r/pHhd0b1QWv8HI7dWzAIZRFyV3Hrja45BW40ZwLCNO/8h+9uEv2SBjzWOGLJ
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102130727099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lvqDD6eHWl5vxLZcotNCokLCMvr/kyP5Hl9cjJOFU5qlrDWjobuFAlVmEVjbohc9ER5FBvLgkxz2vbU5G3yZzZBR/MCu6HZfvANxpBrTEJ0eDBtXCQISZ7qcaREvVWOJSIkaUYDiqwHfK/5CKkI0ZW2HpfRtqAKpOLg7rDYzb3DRXBu8LrFja9ExH+CAhx3T/JXFmbxci9us+cW48Zcg3w7LOnPIeOLXIBWfaC1aioPDTN0bKtgUZyBKcGPeF7A1iPhYIRiRcj3xcYIpg5AqOkMjv1khhM2xEMcCXIVMJkYlYz9zBXDcPnpnF+BSOXGD/isWKBgKrZCGdX5N9Vd9IQfnWNt24bBT8Cil5wPXYtXvtOzMHVhN0TIsm/nMaZDYtzlbKz94PMQLOpUJnehGherHZHNtw/+KLgOoYsWyYhWCpBpJOqdFaFzT2F/bK2oS
X-Exchange-RoutingPolicyChecked:
	fkmlNL/6ok9XKg0ngjgy8rjWBHsIYybuwGYzE2uNQubhWy2o9i/vfL3h1VwfyM4SJagfZ+kSZeKEumK/KssqdHdGNm53UYSFShU2D5V/V28IDQjThPcVnR2p9NAnVsIrmgWxxrl5T/0P7564e6yR9xf60Nqp3k4+0y7Cl1u8Y2F8F7D0G7m+5wGB/jQ6loQauKQLg1rkwvlx9wSxEtcyrZeJ7qD5R+qb3Voh1Br2yPeZCYFjETFAAT0IcD9JnYKWMeNPVXaeSeylPLHz6Pg4hEEaM8qXPUP95rV0irhWTwHetQpvWadTZlMNcRPd9+GJVdn7g1qOxrkstbm35I7+Zg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:13:24.8038
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2169d8e3-f5f7-495e-6444-08df50a856b5
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00012E61.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB8219
X-Proofpoint-GUID: 6--RE1k_KzPlVyNMyMGpdFtgaBvOGKS1
X-Proofpoint-ORIG-GUID: 6--RE1k_KzPlVyNMyMGpdFtgaBvOGKS1
X-Authority-Analysis: v=2.4 cv=FaqiV5+6 c=1 sm=1 tr=0 ts=6b106dda cx=c_pps
 a=PxHCaJupc5h57NVGAw5anA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=F0Qr9-bn-OPEgFk2ujYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfXyfXkdfaacBeL
 ezMnNeVFU3E5Im/Dn4Pc+r9b0zkcg4zbya+wJtTLJuCJWTZRFGOL7r81BoRg0Ly1gwHDN9k6HCD
 mG3Bk0Xujgbky5+eDYBwRnHr5a6ZIIE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX6wdYryK+aYAX
 pt6OloAEPrOCo+rjk2y3rhltaVErUrUk30c4kCS1Scv/ZGBqA4Xy8XX6ioF6KFCG1zPFmmUvkR4
 qqQv8o+ibpqBT81h1Ki8Ca0MxZFC9pMcsXbhuiKk83HSC63b08f04fBr0m6VaTC0rRCeTo6U8FD
 E9a5yoVf6LvR7pHFb4Hs45b78VCFcqkqTd7DPmFrXhnwXtjqjJf7NJmAowc6QeveUe4AbYFdXuv
 dIW7aRyhGKhjIYkTPeTSi1Q8Zs9g3UYXYUx/9nc44NMcYlT9f+2mPu4ftctqZUiXfcN0H/F++EP
 aRFNMykSULLK5jSX0WYdQSiaOdgmqqE9o3xPVal6jfUDsoPZ9S5EO/RkHFJ5rJTl1db+krMjR62
 1aF8wz3yYLo8KQGznOAclZmnJPSJ12Z785LtdVpHVJ0FdK/TgN0EJ9Hyn5Cwj9SDGeNgvdvIEkq
 GOmoWnLgPvPm+iHYPGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020076

Adds .get_mm(), .set_mm() and .get_mm_stats() to the icssg ethtool ops,
along with new PA stats registers for the preemption counters. Also
moves the stat table sizes to ARRAY_SIZE() so the counts stay in sync
with the tables automatically.

emac_set_mm() assigns the user-supplied configuration to driver state
and then delegates all hardware programming to icssg_config_ietfpe().
fpe_enabled is kept as the administrative state and is not cleared on
failure; fpe_active and verify_status carry the operational result so
that get_mm() reports them accurately per the ethtool MM uAPI contract.

tx_min_frag_size is validated using ethtool_mm_frag_size_min_to_add(),
consistent with other MM drivers, since the firmware requires the
fragment size including FCS to be a multiple of 64 bytes.

emac_get_mm_stats() uses a u64-returning accessor to avoid truncating
the PA stats accumulators through the existing int-returning helper.

verify_status is initialized to ICSSG_IETFPE_STATE_DISABLED in
icssg_qos_init() so that get_mm() reports DISABLED rather than UNKNOWN
on a freshly probed interface.

icssg_stats.h is made self-contained by directly including linux/ethtool.h,
linux/stddef.h, and icssg_switch_map.h, which it uses but previously
relied on icssg_prueth.h to pull in transitively.

Co-developed-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: Meghana Malladi <m-malladi@ti.com>
---

Changelog for v10-v9:
- emac_get_mm_stats(): use emac_get_pa_stat_u64_by_name() (u64) instead of
  emac_get_stat_by_name() (int) to avoid truncating PA stats
- emac_set_mm(): keep fpe_enabled as admin state on failure; fpe_active and
  verify_status carry operational result per ethtool MM uAPI                                 
- Fallback path: preserve ICSSG_IETFPE_STATE_FAILED in verify_status so get_mm()
  can report verify failure                                                             
- emac_set_mm(): acquire phydev->lock before fpe_lock to match lock ordering of
  emac_adjust_link()                                                                     
- Replace icssg_qos_validate_tx_min_frag_size() with ethtool_mm_frag_size_min_to_add()
  from the ethtool core

 drivers/net/ethernet/ti/icssg/icssg_ethtool.c | 129 +++++++++++++++++-
 drivers/net/ethernet/ti/icssg/icssg_prueth.h  |  12 +-
 drivers/net/ethernet/ti/icssg/icssg_qos.h     |   1 +
 drivers/net/ethernet/ti/icssg/icssg_stats.c   |  16 +++
 drivers/net/ethernet/ti/icssg/icssg_stats.h   |  86 +++++++-----
 .../net/ethernet/ti/icssg/icssg_switch_map.h  |   5 +
 6 files changed, 206 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_ethtool.c b/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
index b715af21d23ac..9eb14f4fc0b57 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
@@ -74,7 +74,8 @@ static int emac_get_sset_count(struct net_device *ndev, int stringset)
 		if (emac->prueth->pa_stats)
 			return ICSSG_NUM_ETHTOOL_STATS;
 		else
-			return ICSSG_NUM_ETHTOOL_STATS - ICSSG_NUM_PA_STATS;
+			return ICSSG_NUM_ETHTOOL_STATS -
+			       (ICSSG_NUM_PA_STATS - ICSSG_NUM_PA_STANDARD_STATS);
 	default:
 		return -EOPNOTSUPP;
 	}
@@ -93,7 +94,8 @@ static void emac_get_strings(struct net_device *ndev, u32 stringset, u8 *data)
 				ethtool_puts(&p, icssg_all_miig_stats[i].name);
 		if (emac->prueth->pa_stats)
 			for (i = 0; i < ARRAY_SIZE(icssg_all_pa_stats); i++)
-				ethtool_puts(&p, icssg_all_pa_stats[i].name);
+				if (!icssg_all_pa_stats[i].standard_stats)
+					ethtool_puts(&p, icssg_all_pa_stats[i].name);
 		break;
 	default:
 		break;
@@ -114,7 +116,8 @@ static void emac_get_ethtool_stats(struct net_device *ndev,
 
 	if (emac->prueth->pa_stats)
 		for (i = 0; i < ARRAY_SIZE(icssg_all_pa_stats); i++)
-			*(data++) = emac->pa_stats[i];
+			if (!icssg_all_pa_stats[i].standard_stats)
+				*(data++) = emac->pa_stats[i];
 }
 
 static int emac_get_ts_info(struct net_device *ndev,
@@ -294,6 +297,123 @@ static int emac_set_per_queue_coalesce(struct net_device *ndev, u32 queue,
 	return 0;
 }
 
+static int emac_get_mm(struct net_device *ndev, struct ethtool_mm_state *state)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	enum icssg_ietfpe_verify_states verify_status;
+
+	if (emac->is_sr1)
+		return -EOPNOTSUPP;
+
+	mutex_lock(&iet->fpe_lock);
+	state->tx_enabled = iet->fpe_enabled;
+	state->tx_min_frag_size = iet->tx_min_frag_size;
+	state->verify_enabled = iet->mac_verify_configure;
+	state->verify_time = iet->verify_time_ms;
+	state->tx_active = iet->fpe_active;
+	verify_status = iet->verify_status;
+	mutex_unlock(&iet->fpe_lock);
+
+	state->rx_min_frag_size = ETH_ZLEN;
+	state->pmac_enabled = true;
+
+	switch (verify_status) {
+	case ICSSG_IETFPE_STATE_DISABLED:
+		state->verify_status = ETHTOOL_MM_VERIFY_STATUS_DISABLED;
+		break;
+	case ICSSG_IETFPE_STATE_INITIAL:
+		state->verify_status = ETHTOOL_MM_VERIFY_STATUS_INITIAL;
+		break;
+	case ICSSG_IETFPE_STATE_VERIFYING:
+		state->verify_status = ETHTOOL_MM_VERIFY_STATUS_VERIFYING;
+		break;
+	case ICSSG_IETFPE_STATE_SUCCEEDED:
+		state->verify_status = ETHTOOL_MM_VERIFY_STATUS_SUCCEEDED;
+		break;
+	case ICSSG_IETFPE_STATE_FAILED:
+		state->verify_status = ETHTOOL_MM_VERIFY_STATUS_FAILED;
+		break;
+	default:
+		state->verify_status = ETHTOOL_MM_VERIFY_STATUS_UNKNOWN;
+		break;
+	}
+
+	/* 802.3-2018 clause 30.14.1.6, says that the aMACMergeVerifyTime
+	 * variable has a range between 1 and 128 ms inclusive. Limit to that.
+	 */
+	state->max_verify_time = ETHTOOL_MM_MAX_VERIFY_TIME_MS;
+
+	return 0;
+}
+
+static int emac_set_mm(struct net_device *ndev, struct ethtool_mm_cfg *cfg,
+		       struct netlink_ext_ack *extack)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	u32 add_frag_size;
+	int err;
+
+	if (emac->is_sr1)
+		return -EOPNOTSUPP;
+
+	if (!cfg->pmac_enabled) {
+		NL_SET_ERR_MSG_MOD(extack, "preemptible MAC is always enabled");
+		return -EOPNOTSUPP;
+	}
+
+	err = ethtool_mm_frag_size_min_to_add(cfg->tx_min_frag_size,
+					      &add_frag_size, extack);
+	if (err)
+		return err;
+
+	mutex_lock(&ndev->phydev->lock);
+	mutex_lock(&iet->fpe_lock);
+	iet->verify_time_ms = cfg->verify_time;
+	iet->tx_min_frag_size = cfg->tx_min_frag_size;
+	iet->fpe_enabled = cfg->tx_enabled;
+	iet->mac_verify_configure = cfg->verify_enabled;
+	err = icssg_config_ietfpe(ndev, cfg->tx_enabled);
+	if (err) {
+		/* TX preemption failed. Keep fpe_enabled as admin state;
+		 * fpe_active=false and verify_status report the operational
+		 * result. Link-up will retry if fpe_enabled is true.
+		 */
+	}
+	mutex_unlock(&iet->fpe_lock);
+	mutex_unlock(&ndev->phydev->lock);
+
+	return err;
+}
+
+static void emac_get_mm_stats(struct net_device *ndev,
+			      struct ethtool_mm_stats *s)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+
+	if (emac->is_sr1)
+		return;
+
+	if (!emac->prueth->pa_stats)
+		return;
+
+	emac_update_hardware_stats(emac);
+
+	/* Hold stats_lock to prevent icssg_stats_work_handler from updating
+	 * pa_stats[] between reads, which could yield a torn u64 value on
+	 * 32-bit architectures.
+	 */
+	spin_lock(&emac->prueth->stats_lock);
+	/* MACMergeHoldCount stats is not tracked by the firmware */
+	s->MACMergeFrameAssOkCount    = emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_ASSEMBLY_OK");
+	s->MACMergeFrameAssErrorCount = emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_ASSEMBLY_ERR");
+	s->MACMergeFragCountRx        = emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_FRAG_CNT_RX");
+	s->MACMergeFragCountTx        = emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_FRAG_CNT_TX");
+	s->MACMergeFrameSmdErrorCount = emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_BAD_FRAG");
+	spin_unlock(&emac->prueth->stats_lock);
+}
+
 const struct ethtool_ops icssg_ethtool_ops = {
 	.get_drvinfo = emac_get_drvinfo,
 	.get_msglevel = emac_get_msglevel,
@@ -317,5 +437,8 @@ const struct ethtool_ops icssg_ethtool_ops = {
 	.set_eee = emac_set_eee,
 	.nway_reset = emac_nway_reset,
 	.get_rmon_stats = emac_get_rmon_stats,
+	.get_mm = emac_get_mm,
+	.set_mm = emac_set_mm,
+	.get_mm_stats = emac_get_mm_stats,
 };
 EXPORT_SYMBOL_GPL(icssg_ethtool_ops);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.h b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
index 85f7017d2c8e7..0f5b64ca18741 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
@@ -45,6 +45,7 @@
 #include "icss_iep.h"
 #include "icssg_switch_map.h"
 #include "icssg_qos.h"
+#include "icssg_stats.h"
 
 #define PRUETH_MAX_MTU          (2000 - ETH_HLEN - ETH_FCS_LEN)
 #define PRUETH_MIN_PKT_SIZE     (VLAN_ETH_ZLEN)
@@ -58,12 +59,16 @@
 
 #define ICSSG_MAX_RFLOWS	8	/* per slice */
 
-#define ICSSG_NUM_PA_STATS	32
-#define ICSSG_NUM_MIIG_STATS	60
+#define ICSSG_NUM_PA_STATS	ARRAY_SIZE(icssg_all_pa_stats)
+#define ICSSG_NUM_MIIG_STATS	ARRAY_SIZE(icssg_all_miig_stats)
 /* Number of ICSSG related stats */
 #define ICSSG_NUM_STATS (ICSSG_NUM_MIIG_STATS + ICSSG_NUM_PA_STATS)
+/* MIIG stats with standard uAPI equivalents (excluded from ethtool -S) */
 #define ICSSG_NUM_STANDARD_STATS 31
-#define ICSSG_NUM_ETHTOOL_STATS (ICSSG_NUM_STATS - ICSSG_NUM_STANDARD_STATS)
+/* PA stats with standard uAPI equivalents, exposed via get_mm_stats only */
+#define ICSSG_NUM_PA_STANDARD_STATS 5
+#define ICSSG_NUM_ETHTOOL_STATS (ICSSG_NUM_STATS - ICSSG_NUM_STANDARD_STATS - \
+				 ICSSG_NUM_PA_STANDARD_STATS)
 
 #define IEP_DEFAULT_CYCLE_TIME_NS	1000000	/* 1 ms */
 
@@ -461,6 +466,7 @@ int emac_fdb_flow_id_updated(struct prueth_emac *emac);
 void icssg_stats_work_handler(struct work_struct *work);
 void emac_update_hardware_stats(struct prueth_emac *emac);
 int emac_get_stat_by_name(struct prueth_emac *emac, char *stat_name);
+u64 emac_get_pa_stat_u64_by_name(struct prueth_emac *emac, char *stat_name);
 
 /* Common functions */
 void prueth_cleanup_rx_chns(struct prueth_emac *emac,
diff --git a/drivers/net/ethernet/ti/icssg/icssg_qos.h b/drivers/net/ethernet/ti/icssg/icssg_qos.h
index c1e3ef85cc581..96947bcb19668 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_qos.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_qos.h
@@ -61,6 +61,7 @@ struct prueth_qos {
 	struct prueth_qos_mqprio mqprio;
 };
 
+
 void icssg_qos_init(struct net_device *ndev);
 void icssg_qos_exit(struct net_device *ndev);
 void icssg_qos_link_state_update(struct net_device *ndev);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_stats.c b/drivers/net/ethernet/ti/icssg/icssg_stats.c
index 7d6d6692d8192..7c912cd162676 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_stats.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_stats.c
@@ -93,3 +93,19 @@ int emac_get_stat_by_name(struct prueth_emac *emac, char *stat_name)
 	netdev_err(emac->ndev, "Invalid stats %s\n", stat_name);
 	return -EINVAL;
 }
+
+u64 emac_get_pa_stat_u64_by_name(struct prueth_emac *emac, char *stat_name)
+{
+	int i;
+
+	if (!emac->prueth->pa_stats)
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(icssg_all_pa_stats); i++) {
+		if (!strcmp(icssg_all_pa_stats[i].name, stat_name))
+			return emac->pa_stats[i];
+	}
+
+	netdev_err(emac->ndev, "Invalid PA stats %s\n", stat_name);
+	return 0;
+}
diff --git a/drivers/net/ethernet/ti/icssg/icssg_stats.h b/drivers/net/ethernet/ti/icssg/icssg_stats.h
index 5ec0b38e0c67d..4e73ee04cb1cd 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_stats.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_stats.h
@@ -8,7 +8,9 @@
 #ifndef __NET_TI_ICSSG_STATS_H
 #define __NET_TI_ICSSG_STATS_H
 
-#include "icssg_prueth.h"
+#include <linux/ethtool.h>
+#include <linux/stddef.h>
+#include "icssg_switch_map.h"
 
 #define STATS_TIME_LIMIT_1G_MS    25000    /* 25 seconds @ 1G */
 
@@ -155,50 +157,60 @@ static const struct icssg_miig_stats icssg_all_miig_stats[] = {
 	ICSSG_MIIG_STATS(tx_bytes, true),
 };
 
-#define ICSSG_PA_STATS(field)	\
-{				\
-	#field,			\
-	field,			\
+#define ICSSG_PA_STATS(field, std)	\
+{					\
+	#field,				\
+	field,				\
+	std,				\
 }
 
 struct icssg_pa_stats {
 	char name[ETH_GSTRING_LEN];
 	u32 offset;
+	bool standard_stats;
 };
 
 static const struct icssg_pa_stats icssg_all_pa_stats[] = {
-	ICSSG_PA_STATS(FW_RTU_PKT_DROP),
-	ICSSG_PA_STATS(FW_Q0_OVERFLOW),
-	ICSSG_PA_STATS(FW_Q1_OVERFLOW),
-	ICSSG_PA_STATS(FW_Q2_OVERFLOW),
-	ICSSG_PA_STATS(FW_Q3_OVERFLOW),
-	ICSSG_PA_STATS(FW_Q4_OVERFLOW),
-	ICSSG_PA_STATS(FW_Q5_OVERFLOW),
-	ICSSG_PA_STATS(FW_Q6_OVERFLOW),
-	ICSSG_PA_STATS(FW_Q7_OVERFLOW),
-	ICSSG_PA_STATS(FW_DROPPED_PKT),
-	ICSSG_PA_STATS(FW_RX_ERROR),
-	ICSSG_PA_STATS(FW_RX_DS_INVALID),
-	ICSSG_PA_STATS(FW_TX_DROPPED_PACKET),
-	ICSSG_PA_STATS(FW_TX_TS_DROPPED_PACKET),
-	ICSSG_PA_STATS(FW_INF_PORT_DISABLED),
-	ICSSG_PA_STATS(FW_INF_SAV),
-	ICSSG_PA_STATS(FW_INF_SA_DL),
-	ICSSG_PA_STATS(FW_INF_PORT_BLOCKED),
-	ICSSG_PA_STATS(FW_INF_DROP_TAGGED),
-	ICSSG_PA_STATS(FW_INF_DROP_PRIOTAGGED),
-	ICSSG_PA_STATS(FW_INF_DROP_NOTAG),
-	ICSSG_PA_STATS(FW_INF_DROP_NOTMEMBER),
-	ICSSG_PA_STATS(FW_RX_EOF_SHORT_FRMERR),
-	ICSSG_PA_STATS(FW_RX_B0_DROP_EARLY_EOF),
-	ICSSG_PA_STATS(FW_TX_JUMBO_FRM_CUTOFF),
-	ICSSG_PA_STATS(FW_RX_EXP_FRAG_Q_DROP),
-	ICSSG_PA_STATS(FW_RX_FIFO_OVERRUN),
-	ICSSG_PA_STATS(FW_CUT_THR_PKT),
-	ICSSG_PA_STATS(FW_HOST_RX_PKT_CNT),
-	ICSSG_PA_STATS(FW_HOST_TX_PKT_CNT),
-	ICSSG_PA_STATS(FW_HOST_EGRESS_Q_PRE_OVERFLOW),
-	ICSSG_PA_STATS(FW_HOST_EGRESS_Q_EXP_OVERFLOW),
+	ICSSG_PA_STATS(FW_RTU_PKT_DROP, false),
+	ICSSG_PA_STATS(FW_Q0_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_Q1_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_Q2_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_Q3_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_Q4_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_Q5_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_Q6_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_Q7_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_DROPPED_PKT, false),
+	ICSSG_PA_STATS(FW_RX_ERROR, false),
+	ICSSG_PA_STATS(FW_RX_DS_INVALID, false),
+	ICSSG_PA_STATS(FW_TX_DROPPED_PACKET, false),
+	ICSSG_PA_STATS(FW_TX_TS_DROPPED_PACKET, false),
+	ICSSG_PA_STATS(FW_INF_PORT_DISABLED, false),
+	ICSSG_PA_STATS(FW_INF_SAV, false),
+	ICSSG_PA_STATS(FW_INF_SA_DL, false),
+	ICSSG_PA_STATS(FW_INF_PORT_BLOCKED, false),
+	ICSSG_PA_STATS(FW_INF_DROP_TAGGED, false),
+	ICSSG_PA_STATS(FW_INF_DROP_PRIOTAGGED, false),
+	ICSSG_PA_STATS(FW_INF_DROP_NOTAG, false),
+	ICSSG_PA_STATS(FW_INF_DROP_NOTMEMBER, false),
+	/* MAC Merge counters: exposed via .get_mm_stats standard uAPI,
+	 * not duplicated in the private ethtool -S table.
+	 */
+	ICSSG_PA_STATS(FW_PREEMPT_BAD_FRAG, true),
+	ICSSG_PA_STATS(FW_PREEMPT_ASSEMBLY_ERR, true),
+	ICSSG_PA_STATS(FW_PREEMPT_FRAG_CNT_TX, true),
+	ICSSG_PA_STATS(FW_PREEMPT_ASSEMBLY_OK, true),
+	ICSSG_PA_STATS(FW_PREEMPT_FRAG_CNT_RX, true),
+	ICSSG_PA_STATS(FW_RX_EOF_SHORT_FRMERR, false),
+	ICSSG_PA_STATS(FW_RX_B0_DROP_EARLY_EOF, false),
+	ICSSG_PA_STATS(FW_TX_JUMBO_FRM_CUTOFF, false),
+	ICSSG_PA_STATS(FW_RX_EXP_FRAG_Q_DROP, false),
+	ICSSG_PA_STATS(FW_RX_FIFO_OVERRUN, false),
+	ICSSG_PA_STATS(FW_CUT_THR_PKT, false),
+	ICSSG_PA_STATS(FW_HOST_RX_PKT_CNT, false),
+	ICSSG_PA_STATS(FW_HOST_TX_PKT_CNT, false),
+	ICSSG_PA_STATS(FW_HOST_EGRESS_Q_PRE_OVERFLOW, false),
+	ICSSG_PA_STATS(FW_HOST_EGRESS_Q_EXP_OVERFLOW, false),
 };
 
 #endif /* __NET_TI_ICSSG_STATS_H */
diff --git a/drivers/net/ethernet/ti/icssg/icssg_switch_map.h b/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
index cd78142783149..6b43ee36ff573 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
@@ -256,6 +256,11 @@
 #define FW_INF_DROP_PRIOTAGGED		0x0148
 #define FW_INF_DROP_NOTAG		0x0150
 #define FW_INF_DROP_NOTMEMBER		0x0158
+#define FW_PREEMPT_BAD_FRAG		0x0160
+#define FW_PREEMPT_ASSEMBLY_ERR		0x0168
+#define FW_PREEMPT_FRAG_CNT_TX		0x0170
+#define FW_PREEMPT_ASSEMBLY_OK		0x0178
+#define FW_PREEMPT_FRAG_CNT_RX		0x0180
 #define FW_RX_EOF_SHORT_FRMERR		0x0188
 #define FW_RX_B0_DROP_EARLY_EOF		0x0190
 #define FW_TX_JUMBO_FRM_CUTOFF		0x0198
-- 
2.43.0

