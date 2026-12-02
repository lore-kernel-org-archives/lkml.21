Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238904;
	b=Y7uvhswpiWUcoyf1Zh9fQT1DryzUbjYZ9zs6GM6cOmofG7SG8iXOl9XTi+PCdFysIp+H
	 BkGtGeXSSi/jzsLUd8CYGKUoHNFbKKhEpCawyDJ1A33gVBRlujqitvKCzd0wPypahT+YF
	 O3DccuStLyIsV1b5N2/GxTFP8Izofdk0miH8dYsbGPQwm2Udh8XBssKjqq5veLNslXBDq
	 LaJLr93Nk3J8w48Zv3vc3Wbpi3IExJFe7D/hlqAYEMePe12oPlVGoQpNCPvdTlxl3B9uy
	 xM8NYJClmlwPTdBI1Teww+02T9iW0nbIa7ygyC8MIEB2A1YgdfHuYa+mU+OzUrKU1Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=nxrKUcuEWTl0GkcO9MR4r/0otA3hPACPe2BzR/IyzAI=;
	b=XvgJy7ofKDW/22nPiMmZJACoktEZ/9nETTyKV1R6Z3s87fPR98VltIX3N29j0mFSVKOE
	 LWFom0mSRo3LQ/oKW6OqyH+JZp18HCT6zUMiN35jC/tffBdzdI1M/+4ppsqqCFwnYsaWE
	 tzXKwXZWXnoFzs0QTVc10mQGP2njIT9/5m3DZ4wv0qaVznT7qUj9WFtBM7GpN0wKKnJbq
	 HYUpI5mgtu2YohbPKhkS/CScLizxlMCe9HXbREKcKia/tWU49wV0IzQH12LmidE5Ka++I
	 Gn2XYbg+UbO0h7qn9CNGjffN1GaWqh/Kq/nHNd6pUABiXS/FuUstxsQvLYvib3GZzZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FHifEQWc;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=chRiJAIb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A277F606A32F;
	Wed,  2 Dec 2026 19:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A277F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FHifEQWc;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=chRiJAIb
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2IuAwK016204;
	Wed, 2 Dec 2026 13:13:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=nxrKUcuEWTl0GkcO9MR4r/0otA3hPACPe2BzR/Iyz
	AI=; b=FHifEQWcvXtBFzEu5+51FTo2zA9tdAZuMYmf3s/Wq/JDfomWOGGiUDEwf
	IYWsPsyk2CYvOJAFPlXpZeyzeQi9I8Brn8mFFT7K6bDO5gnTB3nOvKGGK3G+u3Q/
	XPiPb/Di+Ngfkdvg3M2lj25kowFhtocNZQOESXWXv8gp50vBXIoJcrPCobttSsOn
	ByYaOFt84dYN2v+R1vyDz3csL+9nSdmBhO5rjf7fJhkOhyH9EIBV4/lUO/EokmOa
	SpK1wOkkQcp96ftP9yYg1emTH6fvDjXAJR+ZHXIDORIxIdhKgcld7HUboXDzvf1n
	6bxZa2+9DkJEeGaUtf0ybemZlxJgg==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013063.outbound.protection.outlook.com [40.93.196.63])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jansy1d89-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 13:13:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GLOWUAm4YmF7FTKpNzEsJ+F76hjmdzIQNzW680tHQVKpH8kpRW+66TVfuZ9et10BIVuzwP6dR08HkEb4iRReujfgKI7m42YLIpzDoIJpi6qZmJC3jWSZLQQWnTYFKzl9vIaElinuCsdpL0uG6rKUpiVDqlWcSJxphDC0TfV0IyHjywrUTDj27DZVCl2JZtnrg20Ld62hM/qPqrsBv3SOuP3D+zZVmJQ/B0xDfSc52zITxJfl5S0vHu+qRqH0Ka8/KE+ZKjCDCfIYRtSOVm8V7+L6M3FzRxCgBZfk1w7ABe6yBw+71wjZR0pSWRIJ6kaO6OVbaTfD/xk9bzjvxVqXrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxrKUcuEWTl0GkcO9MR4r/0otA3hPACPe2BzR/IyzAI=;
 b=XYsV6uQwVMlnYH0hPAMv41Sd6xUoltBcFPPFd+93AOASyu5ymMkIGbrOycb6o6V2yAG5FpskDFdiywfxE8ziA4jukR60XHBhtD3aRWnl+Ly8PonBAAv3R2t8P9zCeeMRdF/XyXB5REAFlnegt0OmsYhNpeGhCnNfotaLVXUPzNomEnIiJuVbtqgxnoEQUgfX4FlncpjKh3FUCALUqugqHMTXuiFAQ2F8yEN6tUNFGTv54N3H/5VscT6GJy/9s5q12Ga+se456vsMPZ4ajegSDquKYFA+qrSNRUdQ1DyuSJu9AcitrSkcrkHJVaDX2+gFObuQ+uh2EGtwdCDDzBaRQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=nvidia.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxrKUcuEWTl0GkcO9MR4r/0otA3hPACPe2BzR/IyzAI=;
 b=chRiJAIb4jCAH2jQHezlckbX2sqrkppf2TB4LSgzJ+s+Xqk12G0z+GSddH1K5PeLySx+wLno9hDhjBiSBfw2r5rf7xx0rH1v/gKCkxvt9FOMcxtLPQ1GgBIfc51XsbBwyZ0Y1jDR2to3AJCGwUwmtQJ/+eqGt2Fdr4RE13sS+bg=
Received: from MW4PR04CA0365.namprd04.prod.outlook.com (2603:10b6:303:81::10)
 by SJ0PR10MB4797.namprd10.prod.outlook.com (2603:10b6:a03:2d8::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:13:10 +0000
Received: from MWH0EPF000D8951.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::46) by MW4PR04CA0365.outlook.office365.com
 (2603:10b6:303:81::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 19:13:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 MWH0EPF000D8951.mail.protection.outlook.com (10.167.249.217) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 19:13:10 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 13:12:47 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 13:12:46 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 13:12:46 -0600
Received: from lelv0854.itg.ti.com (lelv0854.itg.ti.com [10.181.64.140])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2JCkJJ1313814;
	Wed, 2 Dec 2026 13:12:46 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by lelv0854.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6B2JCjqu024518;
	Wed, 2 Dec 2026 13:12:46 -0600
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
Subject: [PATCH net-next v10 1/2] net: ti: icssg-prueth: Add Frame Preemption MAC Merge support
Date: Thu, 3 Dec 2026 00:42:36 +0530
Message-ID: <20261202191238.2221903-2-m-malladi@ti.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8951:EE_|SJ0PR10MB4797:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b52c1b7-e119-486c-a656-08df50a84e41
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|22082099003|921020|261102123227099003|10067099003|261026140227099003|56012099006|261022075727099003|261021121427099003|261026135527099003|261022113327099003|261026121527099003|261026130827099003|261022115727099003|261022105027099003|261021123027099003|261021130227099003|261021135927099003|261021133027099003|261102130727099003|261028144727099003|261009223027099003|18002099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	csFE2MpoahpJfMqzoeysRhx7mCz2hjih9X8bTDbFm+ugEQgd+TJCPFmZc8jn3E+G25yEIqtX5PXEMQbdv0EnzQdnnHG8bAYEi2ws/hgnXs8ADZaU6DjY7M0ZPR/e7kh922RMDgq7DIT8NDpusWiWq5QWGa9yQ5nDRmp2qNPD83dz5qZ23BfOQPSWmXqYK6R8z6H0XpGFYfljoHe1tuDjHLGShtSL8SaA/kQ9aLllihVevuFw9vk/WpTbXYzonM5E8wZWWEQXxI8sdhKerpY8uGeEOIHyUzWMdr+txbWuHEO6FiJpyoz0P97vRtGgUzQAj3IuT7bulsjHqlbjHqMMqfBZu4er16jSKzgtVsSRFT20p9LzdZINIWzAv5f6ecebjy0tpps3j7R8S6ivJ30V/oxElowBU7eZciyIWFEUdvNDfhamzRxOiMHDE7oojmULIyO7O857a+3jib4GO8jUpmqH7vyw6TkyoFoyYRQIrdru5jaTk/OUMPrdWbCyZ7xTxAmcoQPoDeSiOWhcesrzKsHiRUFbYiHUORLD0UktmPKRZQT+ktJKT6p5EmRpUjWGN8Zzp2tJ6T6b8pbvAQ5PIQXKh783SEnq8sqfehtycDmsZ0itoQVG/aR5oovdjvSVmgbjccvnhGzYBexvPw4VGgtdDwlFTk3hzy0eU7U4e8RLylfoVAM9G6hyKeJNWHZF
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(22082099003)(921020)(261102123227099003)(10067099003)(261026140227099003)(56012099006)(261022075727099003)(261021121427099003)(261026135527099003)(261022113327099003)(261026121527099003)(261026130827099003)(261022115727099003)(261022105027099003)(261021123027099003)(261021130227099003)(261021135927099003)(261021133027099003)(261102130727099003)(261028144727099003)(261009223027099003)(18002099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GoxY9E89YQVur7qZzuBg6ycZyHWSUPU8zI53DGZVkwUZmpthdQhbrHDlnmUWiyCTRFuvDCc42GaAiyNO9xV+6Xxk/ane97xXjAFnDNqluE4cyrB6d6otvDtm0avuW/W7bSnRAj5/naMHm5jJjwdp4txqc0XmZobFe6NtPeWArKURSLA02ytbBKBjH8klPGbiYhVQkObwmctDhSTBiIzbxxwo8KWV6RN0qahS7pny/paRxUSSum58pz0czdUiTzS5Byf/tWtd8ILd97yV3c6tRnQmgbm0cG3prVyJ1hrAmp+uZbez2MpVYyUBWcm/S6TKNkLfG+6TCdB7PzxGHP5Ldhg7lRdjvuo/zWj5pi0bawWBIRPPjR3NtO5g1cx4sSIlBsf8MWnZ2XQTfIFA9BZophbn8oe8UjAUA1dX7LR5NqGQ1NqxItaTn9iWOEv1+rFC
X-Exchange-RoutingPolicyChecked:
	XTw6yY4Gei3h9qp94RMatvXPlz8Mw7UM2Y7E8+qf3NmZr1aKsfc0vH0tjaO+llOdDUEB/rXgSTCBjQmT24zj0NLt9YDUPQwPerxq38aK+XCDOiJUYyiWiL3+RuHRxerqy/U7qZ6DUYFW1tHwYAA/I8sjEujyn4xiuQWWoLEVMmcDU4drtxhmfQ4vFjD3Hre0mEbkdsIbokxuB+g4ulOF0G5UaCcHWH2UKouDNMoNuvPxkVgZDcHDvYdTve7AHRdLkUUZnFmxE3+QMATP0rNvD7fiX3thzIFsN/BeozpaKpIhywmtSiukeqsaAHav/HAxkUH/8Y8vFA5hJBS9+IZccQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:13:10.6192
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b52c1b7-e119-486c-a656-08df50a84e41
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D8951.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4797
X-Proofpoint-GUID: lw0XQH-k6JjqNybdnERxnSyQhUD-cjV_
X-Proofpoint-ORIG-GUID: lw0XQH-k6JjqNybdnERxnSyQhUD-cjV_
X-Authority-Analysis: v=2.4 cv=FaqiV5+6 c=1 sm=1 tr=0 ts=6b106dcc cx=c_pps
 a=VUNJaWZlx74G+l0QYBOIDQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8
 a=vzzwmmJpZnPNO565-vgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX2yn8cb3SnWpz
 PUoVURFhAHniaVYimEvRm63hOrEmzgZQsZ5+5n5o/kEGrqcBVuFwgrV7IcgTcKHDXzOcsIMoPkA
 BLtHz1OPfwZ1jE6wmG/Al890bmxcrUs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX0z+DBWUqwcxL
 sL+xrXLOC9pz5/1rS/k4hmcfMlM6dEhW16mzAtKfswlLP/h+lql74h+prNVmB2S2f+D8Znbbg+1
 piSuOAMq9c9NSpOmqkNLskoRXsNXTgeryfOKZGl5sAelKRhi8QEpNtRWNlggzdufjabPGEgq+hk
 db5vg8TvZPVv55nrnId/2RWsHh0Qutf5yo2CCByUeZJ9BQ4UNvT/pBWnmi/Vsk/K7/j24RYDZLf
 OAyooMCKw+dVroFFQagI1IixfJlCdVvoC+ddlTiCaHEEyk+gRydRimXI/FKIKPCZD2pGq2/J3hP
 P4sMAfRTM0Rb01h+GIvq9/UQZXmIWiM5mQtpE8rc2Fekx1xEskmjyBzo/zDY+nC1Lk7mUQo1TL3
 W4GTN28wipNPUGjnsfus3Lr81mGEAgmXxZnOEMtSxYC2p5abK7RO6PsX8V7/xp2DKKD7mUAYKBv
 howlTx23+pjJKzlhoPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020076

Introduce QoS infrastructure for Frame Preemption (FPE) support in
the ICSSG Ethernet driver.

prueth_qos_iet tracks FPE enable/active state and verify state
machine status via firmware-reported enum icssg_ietfpe_verify_states.
icssg_config_ietfpe() configures IET FPE in firmware, triggers
verify state machine based on ethtool MAC Merge parameters.
Polls firmware verify status up to 3 times with verify_time_ms
intervals and driver handles timeout by logging error and returning.
In case of any failure during configuration for enable/disable,
IET FPE falls back to disabled state. FAILED verify status is
preserved through the fallback so get_mm() can report it accurately.

For MQPRIO qdisc support all queues are express by default later
gets override by user-provided preemptible_tcs bitmask via tc
qdisc mask. Preempt mask configuration: Maps traffic classes to
queue express/preemptible state and applied only when FPE is
active (Tx enabled).

Verify state machine re-triggers on link up/down events based on
fpe_enabled and fpe_active flags, and for memory protection,
fpe_lock serializes all FPE state mutations, preventing races
between ethtool config, qdisc setup, and link events. Callers that
do not already hold phydev->lock take it before fpe_lock to maintain
the phydev->lock -> fpe_lock ordering established by emac_adjust_link().

Default values for verify_time_ms and tx_min_frag_size are set
during init to ensure get_mm() returns valid state before the
MAC Merge ethtool uAPI (.get_mm()/.set_mm()) is wired up in the
following patch.

Move enum icssg_ietfpe_verify_states from icssg_config.h to icssg_qos.h
where it belongs alongside the QoS state tracking structures.

Co-developed-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: Meghana Malladi <m-malladi@ti.com>
---

Changelog for v10-v9:
- prueth_emac_restart(): re-apply FPE after firmware boot via icssg_qos_link_state_update()
  for ports whose link is up                                                 
- icssg_iet_change_preemptible_tcs(): skip full enable/verify handshake when
  fpe_active; update queue mask only                                                        
- icssg_config_ietfpe(): reset PRE_EMPTION_VERIFY_STATUS to ICSSG_IETFPE_STATE_UNKNOWN and
  PRE_EMPTION_ACTIVE_TX to 0 before arming verify to avoid stale firmware state                                                                                                                                                                  
- emac_tc_setup_mqprio(): acquire phydev->lock before fpe_lock and hold across entire
  publish→apply→rollback; fixes lock ordering and rollback race with emac_adjust_link()                                                                                                                                                     
- emac_tc_setup_mqprio(): replace netdev_err() with NL_SET_ERR_MSG_MOD() for user-facing config errors
- icssg_switch_map.h: update EXPRESS_PRE_EMPTIVE_Q_MAP comment; add ICSSG_PREEMPTIBLE_Q_MARK named
  constant for BIT(4)                                                 
- icssg_qos_link_state_update(): drop iet->fpe_enabled read outside fpe_lock in debug message 

 drivers/net/ethernet/ti/Makefile              |   3 +-
 drivers/net/ethernet/ti/icssg/icssg_config.c  |   2 +
 drivers/net/ethernet/ti/icssg/icssg_config.h  |   9 -
 drivers/net/ethernet/ti/icssg/icssg_prueth.c  |  26 +-
 drivers/net/ethernet/ti/icssg/icssg_prueth.h  |   2 +
 drivers/net/ethernet/ti/icssg/icssg_qos.c     | 346 ++++++++++++++++++
 drivers/net/ethernet/ti/icssg/icssg_qos.h     |  70 ++++
 .../net/ethernet/ti/icssg/icssg_switch_map.h  |   4 +-
 8 files changed, 447 insertions(+), 15 deletions(-)
 create mode 100644 drivers/net/ethernet/ti/icssg/icssg_qos.c
 create mode 100644 drivers/net/ethernet/ti/icssg/icssg_qos.h

diff --git a/drivers/net/ethernet/ti/Makefile b/drivers/net/ethernet/ti/Makefile
index f4276c9a77620..d19bcd25c9d07 100644
--- a/drivers/net/ethernet/ti/Makefile
+++ b/drivers/net/ethernet/ti/Makefile
@@ -46,6 +46,7 @@ icssg-y := icssg/icssg_common.o \
 	   icssg/icssg_config.o \
 	   icssg/icssg_mii_cfg.o \
 	   icssg/icssg_stats.o \
-	   icssg/icssg_ethtool.o
+	   icssg/icssg_ethtool.o \
+	   icssg/icssg_qos.o
 
 obj-$(CONFIG_TI_ICSS_IEP) += icssg/icss_iep.o
diff --git a/drivers/net/ethernet/ti/icssg/icssg_config.c b/drivers/net/ethernet/ti/icssg/icssg_config.c
index 3f8237c17d099..6202355b5a3d6 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_config.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_config.c
@@ -11,6 +11,7 @@
 #include "icssg_prueth.h"
 #include "icssg_switch_map.h"
 #include "icssg_mii_rt.h"
+#include "icssg_qos.h"
 
 /* TX IPG Values to be set for 100M link speed. These values are
  * in ocp_clk cycles. So need change if ocp_clk is changed for a specific
@@ -513,6 +514,7 @@ int icssg_config(struct prueth *prueth, struct prueth_emac *emac, int slice)
 	int ret;
 
 	memset_io(config, 0, TAS_GATE_MASK_LIST0);
+	writeb(ICSSG_EXPRESS_Q_MASK_ALL, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
 	icssg_miig_queues_init(prueth, slice);
 
 	emac->speed = SPEED_1000;
diff --git a/drivers/net/ethernet/ti/icssg/icssg_config.h b/drivers/net/ethernet/ti/icssg/icssg_config.h
index 60d69744ffae2..1ac202f855ed4 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_config.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_config.h
@@ -323,13 +323,4 @@ struct prueth_fdb_slot {
 	u8 fid;
 	u8 fid_c2;
 } __packed;
-
-enum icssg_ietfpe_verify_states {
-	ICSSG_IETFPE_STATE_UNKNOWN = 0,
-	ICSSG_IETFPE_STATE_INITIAL,
-	ICSSG_IETFPE_STATE_VERIFYING,
-	ICSSG_IETFPE_STATE_SUCCEEDED,
-	ICSSG_IETFPE_STATE_FAILED,
-	ICSSG_IETFPE_STATE_DISABLED
-};
 #endif /* __NET_TI_ICSSG_CONFIG_H */
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
index 9bb67e185a3ea..7a18e3650399c 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
@@ -285,7 +285,7 @@ static int prueth_emac_common_start(struct prueth *prueth)
 		 * change and will skip critical configuration like writing
 		 * speed to firmware.
 		 */
-		emac->link = 0;
+		WRITE_ONCE(emac->link, 0);
 
 		mutex_lock(&emac->ndev->phydev->lock);
 		emac_adjust_link(emac->ndev);
@@ -357,11 +357,11 @@ static void emac_adjust_link(struct net_device *ndev)
 		}
 		if (!emac->link) {
 			new_state = true;
-			emac->link = 1;
+			WRITE_ONCE(emac->link, 1);
 		}
 	} else if (emac->link) {
 		new_state = true;
-		emac->link = 0;
+		WRITE_ONCE(emac->link, 0);
 
 		/* f/w should support 100 & 1000 */
 		emac->speed = SPEED_1000;
@@ -392,6 +392,8 @@ static void emac_adjust_link(struct net_device *ndev)
 		} else {
 			icssg_set_port_state(emac, ICSSG_EMAC_PORT_DISABLE);
 		}
+
+		icssg_qos_link_state_update(ndev);
 	}
 
 	if (emac->link) {
@@ -1652,6 +1654,7 @@ static const struct net_device_ops emac_netdev_ops = {
 	.ndo_hwtstamp_get = icssg_ndo_get_ts_config,
 	.ndo_hwtstamp_set = icssg_ndo_set_ts_config,
 	.ndo_xsk_wakeup = prueth_xsk_wakeup,
+	.ndo_setup_tc = icssg_qos_ndo_setup_tc,
 };
 
 static int prueth_netdev_init(struct prueth *prueth,
@@ -1686,6 +1689,8 @@ static int prueth_netdev_init(struct prueth *prueth,
 
 	INIT_DELAYED_WORK(&emac->stats_work, icssg_stats_work_handler);
 
+	icssg_qos_init(ndev);
+
 	ret = pruss_request_mem_region(prueth->pruss,
 				       port == PRUETH_PORT_MII0 ?
 				       PRUSS_MEM_DRAM0 : PRUSS_MEM_DRAM1,
@@ -1793,6 +1798,7 @@ static int prueth_netdev_init(struct prueth *prueth,
 free:
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
 free_ndev:
+	icssg_qos_exit(ndev);
 	emac->ndev = NULL;
 	prueth->emac[mac] = NULL;
 	free_netdev(ndev);
@@ -1867,6 +1873,16 @@ static int prueth_emac_restart(struct prueth *prueth)
 	ret = icssg_set_port_state(emac0, ICSSG_EMAC_PORT_FORWARD);
 	ret |= icssg_set_port_state(emac1, ICSSG_EMAC_PORT_FORWARD);
 
+	/* Re-apply FPE state after firmware restart. prueth_emac_common_start()
+	 * fires emac_adjust_link() before the firmware is booted, so the R30
+	 * command times out and fpe_active is cleared. The link state does not
+	 * change again after boot, so re-apply here for any port that is up.
+	 */
+	if (READ_ONCE(emac0->link))
+		icssg_qos_link_state_update(emac0->ndev);
+	if (READ_ONCE(emac1->link))
+		icssg_qos_link_state_update(emac1->ndev);
+
 	/* Attache net_device for both PRUeth ports */
 	netif_device_attach(emac0->ndev);
 	netif_device_attach(emac1->ndev);
@@ -2475,6 +2491,8 @@ static int prueth_probe(struct platform_device *pdev)
 		if (!eth_node)
 			continue;
 
+		if (prueth->emac[i])
+			icssg_qos_exit(prueth->emac[i]->ndev);
 		prueth_netdev_exit(prueth, eth_node);
 	}
 
@@ -2534,6 +2552,8 @@ static void prueth_remove(struct platform_device *pdev)
 		if (!eth_node)
 			continue;
 
+		if (prueth->emac[i])
+			icssg_qos_exit(prueth->emac[i]->ndev);
 		prueth_netdev_exit(prueth, eth_node);
 	}
 
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.h b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
index df93d15c5b786..85f7017d2c8e7 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
@@ -44,6 +44,7 @@
 #include "icssg_config.h"
 #include "icss_iep.h"
 #include "icssg_switch_map.h"
+#include "icssg_qos.h"
 
 #define PRUETH_MAX_MTU          (2000 - ETH_HLEN - ETH_FCS_LEN)
 #define PRUETH_MIN_PKT_SIZE     (VLAN_ETH_ZLEN)
@@ -254,6 +255,7 @@ struct prueth_emac {
 	struct bpf_prog *xdp_prog;
 	struct xdp_attachment_info xdpi;
 	int xsk_qid;
+	struct prueth_qos qos;
 };
 
 /* The buf includes headroom compatible with both skb and xdpf */
diff --git a/drivers/net/ethernet/ti/icssg/icssg_qos.c b/drivers/net/ethernet/ti/icssg/icssg_qos.c
new file mode 100644
index 0000000000000..f20a03111a1cb
--- /dev/null
+++ b/drivers/net/ethernet/ti/icssg/icssg_qos.c
@@ -0,0 +1,346 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Texas Instruments ICSSG PRUETH QoS submodule
+ * Copyright (C) 2023 Texas Instruments Incorporated - http://www.ti.com/
+ */
+
+#include "icssg_prueth.h"
+#include "icssg_switch_map.h"
+
+static void icssg_iet_set_preempt_mask(struct prueth_emac *emac)
+{
+	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
+	struct prueth_qos_mqprio *p_mqprio = &emac->qos.mqprio;
+	struct tc_mqprio_qopt *qopt = &p_mqprio->qopt;
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	int prempt_mask = 0, i;
+	u8 tc, num_tc;
+
+	if (!iet->preemptible_tcs)
+		goto reset_hw;
+
+	if (iet->fpe_active) {
+		/* Reset all Q_MAP entries first to clear any stale preemptible
+		 * entries from a prior wider TC mapping.
+		 */
+		for (i = 0; i < ICSSG_MAX_TC_QUEUES; i++)
+			writeb(0, config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
+
+		/* Start with all queues express. Only clear bits for queues
+		 * that are explicitly mapped to a preemptible TC. Queues not
+		 * covered by any TC (untagged, XDP, special priority) remain
+		 * express by default.
+		 */
+		prempt_mask = ICSSG_EXPRESS_Q_MASK_ALL;
+		num_tc = p_mqprio->qopt.num_tc;
+		for (tc = 0; tc < num_tc; tc++) {
+			if (iet->preemptible_tcs & BIT(tc)) {
+				for (i = qopt->offset[tc]; i < qopt->offset[tc] + qopt->count[tc]; i++) {
+					writeb(ICSSG_PREEMPTIBLE_Q_MARK,
+					       config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
+					prempt_mask &= ~BIT(i);
+				}
+			}
+		}
+		writeb(prempt_mask, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
+		return;
+	}
+
+reset_hw:
+	/* Reset to default: all queues as express */
+	for (i = 0; i < ICSSG_MAX_TC_QUEUES; i++)
+		writeb(0, config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
+	writeb(ICSSG_EXPRESS_Q_MASK_ALL, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
+}
+
+static int icssg_iet_verify_wait(struct prueth_emac *emac)
+{
+	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	unsigned long delay_us, timeout_us;
+	u32 status;
+	int ret;
+
+	delay_us = iet->verify_time_ms * 1000;
+	timeout_us = delay_us * ICSSG_IET_VERIFY_ATTEMPTS;
+
+	ret = readb_poll_timeout(config + PRE_EMPTION_VERIFY_STATUS,
+				 status,
+				 status == ICSSG_IETFPE_STATE_SUCCEEDED ||
+				 status == ICSSG_IETFPE_STATE_FAILED,
+				 delay_us,
+				 timeout_us);
+
+	iet->verify_status = status;
+	if (!ret && status == ICSSG_IETFPE_STATE_FAILED)
+		return -EIO;
+	return ret;
+}
+
+/* Direct synchronous configuration of IET FPE.
+ * Caller must hold iet->fpe_lock.
+ */
+int icssg_config_ietfpe(struct net_device *ndev, bool enable)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	int ret;
+	u8 val;
+
+	lockdep_assert_held(&iet->fpe_lock);
+
+	if (!READ_ONCE(emac->link)) {
+		netdev_dbg(ndev, "cannot change IET/FPE state when interface is down\n");
+		return 0;
+	}
+
+	/* Update FPE Tx enable bit (PRE_EMPTION_ENABLE_TX) if
+	 * fpe_enabled is set to enable MM in Tx direction
+	 */
+	writeb(enable ? 1 : 0, config + PRE_EMPTION_ENABLE_TX);
+	writew(iet->tx_min_frag_size + ETH_FCS_LEN,
+	       config + PRE_EMPTION_ADD_FRAG_SIZE_LOCAL);
+
+	/* If FPE is to be enabled, first configure MAC Verify state
+	 * machine in firmware as firmware kicks the Verify process
+	 * as soon as ICSSG_EMAC_PORT_PREMPT_TX_ENABLE command is
+	 * received.
+	 */
+	if (enable && iet->mac_verify_configure) {
+		writeb(0, config + PRE_EMPTION_ACTIVE_TX);
+		writeb(ICSSG_IETFPE_STATE_UNKNOWN, config + PRE_EMPTION_VERIFY_STATUS);
+		writeb(1, config + PRE_EMPTION_ENABLE_VERIFY);
+		writel(iet->verify_time_ms, config + PRE_EMPTION_VERIFY_TIME);
+	} else {
+		writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
+		iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
+	}
+
+	/* Send command to enable FPE Tx side. Rx is always enabled */
+	ret = icssg_set_port_state(emac,
+				   enable ? ICSSG_EMAC_PORT_PREMPT_TX_ENABLE :
+					    ICSSG_EMAC_PORT_PREMPT_TX_DISABLE);
+	if (ret) {
+		netdev_err(ndev, "TX preempt %s command failed\n",
+			   str_enable_disable(enable));
+		goto fallback;
+	}
+
+	if (enable && iet->mac_verify_configure) {
+		ret = icssg_iet_verify_wait(emac);
+		if (ret) {
+			netdev_err(ndev, "MAC Merge verification failed: %s\n",
+				   iet->verify_status == ICSSG_IETFPE_STATE_FAILED ?
+				   "link partner rejected" : "timeout");
+			goto disable_tx;
+		}
+	} else if (enable) {
+		/* Give firmware some time to update
+		 * PRE_EMPTION_ACTIVE_TX state
+		 */
+		usleep_range(100, 200);
+	}
+
+	if (enable) {
+		val = readb(config + PRE_EMPTION_ACTIVE_TX);
+		if (val != 1) {
+			netdev_err(ndev,
+				   "Firmware fails to activate IET/FPE\n");
+			ret = -EIO;
+			goto disable_tx;
+		}
+		iet->fpe_active = true;
+	} else {
+		iet->fpe_active = false;
+	}
+
+	icssg_iet_set_preempt_mask(emac);
+	netdev_dbg(ndev, "IET FPE %s successfully\n",
+		   str_enable_disable(enable));
+	return 0;
+
+disable_tx:
+	icssg_set_port_state(emac, ICSSG_EMAC_PORT_PREMPT_TX_DISABLE);
+fallback:
+	writeb(0, config + PRE_EMPTION_ENABLE_TX);
+	writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
+	if (iet->verify_status != ICSSG_IETFPE_STATE_FAILED)
+		iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
+	iet->fpe_active = false;
+	icssg_iet_set_preempt_mask(emac);
+	return ret;
+}
+
+void icssg_qos_init(struct net_device *ndev)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+
+	mutex_init(&iet->fpe_lock);
+	/* Set default values to prevent garbage values during .get_mm() */
+	iet->verify_time_ms = ICSSG_IET_MAX_VERIFY_TIME;
+	iet->tx_min_frag_size = ETH_ZLEN;
+	iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
+}
+EXPORT_SYMBOL_GPL(icssg_qos_init);
+
+void icssg_qos_exit(struct net_device *ndev)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+
+	mutex_destroy(&emac->qos.iet.fpe_lock);
+}
+EXPORT_SYMBOL_GPL(icssg_qos_exit);
+
+static int icssg_iet_change_preemptible_tcs(struct prueth_emac *emac)
+{
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	int ret;
+
+	mutex_lock(&iet->fpe_lock);
+	if (!iet->fpe_enabled && !iet->preemptible_tcs) {
+		ret = icssg_config_ietfpe(emac->ndev, false);
+		mutex_unlock(&iet->fpe_lock);
+		return ret;
+	}
+
+	/* If FPE is already active, only the queue mask needs updating.
+	 * Skip the full enable/verify handshake to avoid unnecessary
+	 * verify cycles and to prevent mqprio from failing on a partner
+	 * that rejects verify.
+	 */
+	if (iet->fpe_active) {
+		icssg_iet_set_preempt_mask(emac);
+		mutex_unlock(&iet->fpe_lock);
+		return 0;
+	}
+
+	ret = icssg_config_ietfpe(emac->ndev, iet->fpe_enabled);
+	mutex_unlock(&iet->fpe_lock);
+	return ret;
+}
+
+static int emac_tc_query_caps(struct net_device *ndev, void *type_data)
+{
+	struct tc_query_caps_base *base = type_data;
+
+	switch (base->type) {
+	case TC_SETUP_QDISC_MQPRIO: {
+		struct tc_mqprio_caps *caps = base->caps;
+
+		caps->validate_queue_counts = true;
+		return 0;
+	}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int emac_tc_setup_mqprio(struct net_device *ndev, void *type_data)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	struct prueth_qos_mqprio *p_mqprio = &emac->qos.mqprio;
+	struct tc_mqprio_qopt_offload *mqprio = type_data;
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	struct tc_mqprio_qopt *qopt = &mqprio->qopt;
+	int tc, offset, count, ret;
+
+	/* Validate parameters */
+	if (qopt->num_tc > ICSSG_MAX_TC_QUEUES) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack,
+				   "number of traffic classes exceeds hardware limit");
+		return -EOPNOTSUPP;
+	}
+
+	if (mqprio->flags & TC_MQPRIO_F_SHAPER) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack, "traffic shaping is not supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (mqprio->flags & (TC_MQPRIO_F_MIN_RATE | TC_MQPRIO_F_MAX_RATE)) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack, "per-queue rate limiting is not supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (!qopt->num_tc) {
+		netdev_reset_tc(ndev);
+	} else {
+		netdev_set_num_tc(ndev, qopt->num_tc);
+
+		for (tc = 0; tc < qopt->num_tc; tc++) {
+			count = qopt->count[tc];
+			offset = qopt->offset[tc];
+			netdev_set_tc_queue(ndev, tc, count, offset);
+		}
+	}
+
+	netdev_dbg(ndev, "dev->num_tc %u dev->real_num_tx_queues %u\n",
+		   ndev->num_tc, ndev->real_num_tx_queues);
+
+	mutex_lock(&ndev->phydev->lock);
+
+	mutex_lock(&iet->fpe_lock);
+	if (!qopt->num_tc) {
+		iet->preemptible_tcs = 0;
+	} else {
+		memcpy(&p_mqprio->qopt, qopt, sizeof(*qopt));
+		iet->preemptible_tcs = mqprio->preemptible_tcs;
+	}
+	mutex_unlock(&iet->fpe_lock);
+
+	ret = icssg_iet_change_preemptible_tcs(emac);
+	if (ret) {
+		mutex_lock(&iet->fpe_lock);
+		iet->preemptible_tcs = 0;
+		memset(&p_mqprio->qopt, 0, sizeof(p_mqprio->qopt));
+		mutex_unlock(&iet->fpe_lock);
+		netdev_reset_tc(ndev);
+	}
+
+	mutex_unlock(&ndev->phydev->lock);
+	return ret;
+}
+
+int icssg_qos_ndo_setup_tc(struct net_device *ndev, enum tc_setup_type type,
+			   void *type_data)
+{
+	switch (type) {
+	case TC_QUERY_CAPS:
+		return emac_tc_query_caps(ndev, type_data);
+	case TC_SETUP_QDISC_MQPRIO:
+		return emac_tc_setup_mqprio(ndev, type_data);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+EXPORT_SYMBOL_GPL(icssg_qos_ndo_setup_tc);
+
+void icssg_qos_link_state_update(struct net_device *ndev)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	int ret;
+
+	if (!READ_ONCE(emac->link)) {
+		void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
+
+		/* Clear FPE active state on link-down so get_mm() reports
+		 * accurate tx_active and verify_status while link is down.
+		 * Also zero the FW preemption registers to prevent divergence
+		 * if a concurrent enable was interrupted by link-down.
+		 */
+		mutex_lock(&iet->fpe_lock);
+		writeb(0, config + PRE_EMPTION_ENABLE_TX);
+		writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
+		iet->fpe_active = false;
+		iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
+		icssg_iet_set_preempt_mask(emac);
+		mutex_unlock(&iet->fpe_lock);
+		return;
+	}
+
+	ret = icssg_iet_change_preemptible_tcs(emac);
+	if (ret)
+		netdev_dbg(ndev, "IET FPE configuration failed\n");
+}
+EXPORT_SYMBOL_GPL(icssg_qos_link_state_update);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_qos.h b/drivers/net/ethernet/ti/icssg/icssg_qos.h
new file mode 100644
index 0000000000000..c1e3ef85cc581
--- /dev/null
+++ b/drivers/net/ethernet/ti/icssg/icssg_qos.h
@@ -0,0 +1,70 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Copyright (C) 2023 Texas Instruments Incorporated - http://www.ti.com/
+ */
+
+#ifndef __NET_TI_ICSSG_QOS_H
+#define __NET_TI_ICSSG_QOS_H
+
+#include <linux/atomic.h>
+#include <linux/netdevice.h>
+#include <net/pkt_sched.h>
+
+#define ICSSG_MAX_TC_QUEUES			8
+#define ICSSG_EXPRESS_Q_MASK_ALL		0xFF
+#define ICSSG_PREEMPTIBLE_Q_MARK		BIT(4)
+#define ICSSG_IET_MAX_VERIFY_TIME		128
+#define ICSSG_IET_MIN_VERIFY_TIME		1
+#define ICSSG_IET_VERIFY_ATTEMPTS		3
+
+/**
+ * enum icssg_ietfpe_verify_states - status of MM Verify returned by firmware
+ * @ICSSG_IETFPE_STATE_UNKNOWN:
+ *	verification status is unknown
+ * @ICSSG_IETFPE_STATE_INITIAL:
+ *	Firmware returns this if verify state diagram is idle
+ * @ICSSG_IETFPE_STATE_VERIFYING:
+ *	Firmware returns this if verification is ongoing
+ * @ICSSG_IETFPE_STATE_SUCCEEDED:
+ *	Firmware returns this if verify state diagram completes verification
+ * @ICSSG_IETFPE_STATE_FAILED:
+ *	Firmware returns this if verify state diagram fails during verification
+ * @ICSSG_IETFPE_STATE_DISABLED:
+ *	verification is disabled by the driver
+ */
+enum icssg_ietfpe_verify_states {
+	ICSSG_IETFPE_STATE_UNKNOWN = 0,
+	ICSSG_IETFPE_STATE_INITIAL,
+	ICSSG_IETFPE_STATE_VERIFYING,
+	ICSSG_IETFPE_STATE_SUCCEEDED,
+	ICSSG_IETFPE_STATE_FAILED,
+	ICSSG_IETFPE_STATE_DISABLED
+};
+
+struct prueth_qos_mqprio {
+	struct tc_mqprio_qopt qopt;
+};
+
+struct prueth_qos_iet {
+	bool fpe_enabled;
+	bool mac_verify_configure;
+	u32 tx_min_frag_size;
+	u32 verify_time_ms;
+	bool fpe_active;
+	enum icssg_ietfpe_verify_states verify_status;
+	/* fpe mutex protects all FPE operations for synchronization */
+	struct mutex fpe_lock;
+	u8 preemptible_tcs;
+};
+
+struct prueth_qos {
+	struct prueth_qos_iet iet;
+	struct prueth_qos_mqprio mqprio;
+};
+
+void icssg_qos_init(struct net_device *ndev);
+void icssg_qos_exit(struct net_device *ndev);
+void icssg_qos_link_state_update(struct net_device *ndev);
+int icssg_qos_ndo_setup_tc(struct net_device *ndev, enum tc_setup_type type,
+			   void *type_data);
+int icssg_config_ietfpe(struct net_device *ndev, bool enable);
+#endif /* __NET_TI_ICSSG_QOS_H */
diff --git a/drivers/net/ethernet/ti/icssg/icssg_switch_map.h b/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
index 7e053b8af3ece..cd78142783149 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
@@ -169,8 +169,8 @@
 /* Stores the table used for priority regeneration. 1B per PCP/Queue */
 #define PORT_Q_PRIORITY_REGEN_OFFSET                       0x002C
 
-/* For marking Packet as priority/express (this feature is disabled) or
- * cut-through/S&F.
+/* Per-queue preemption map. One byte per queue; set ICSSG_PREEMPTIBLE_Q_MARK
+ * to mark a queue as preemptible, 0 for express.
  */
 #define EXPRESS_PRE_EMPTIVE_Q_MAP                          0x0034
 
-- 
2.43.0

