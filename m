Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437192;
	b=Q8iJNbd06NhSPpMS9HdvD0gI/mPLduy29iMRttDnvEEKLSwELc9yLih9FTblXIof4zh6
	 cbWpx7oG1rRso0beWCgHrAnhhp2EY29kWbgxIYDxm6+n8wpz602kPyuB5ejBvtCqLkq6W
	 p/5eNJ0a6xOLc1ITqz+FNjVVGreXrhxLLfGTiZvpdtFk482Rb24WC05ktFmHdiyLluRBZ
	 6RU4d15uszg1XQ20CR1z3CQWnyots/KX5XV8psAkE4SSs4Q4bMGw05AkAfLvEyi34gGH/
	 HDmtR3F12tBbmw4w6/kbhdpP9Z+e7f32b+nftfETru+up4+cAexV2izDTsx9Yb//rGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437192;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EBLKleper8/PlFCL/p3oaJalrOkmhvQ71TvI6kHGMy4=;
	b=wUd7IryUu1mJ8+6jRQ+wSq6nEZbRx1vSGYygc4YYvrq2Nl0Glv2c7MtmY7c5300IUlQq
	 ZzuY7rjnra6rf2zLwatTY3lRJDUCmdKx35rolgyApxT/ei6J4yrxROpSEBMAYdbwVmdKk
	 KGN4glmyBeQ6XK+fEgg1w/xD6WviGWy2tXUPq0xUfGSSo8g7SV1KJx4Mll8X3Rf9hHiZW
	 tAZtmd7VRjz8ecSHHVDC1aWFNtUkWjzYbvg0GUVQzHOkUGTjBpO4A+gxXjw4MIQWEhZ1G
	 8Rdw4RLw5lXokspoHN/EeoBy3kRUODs1j1r13XIXKR3BstZXXo6Mx0WW5AYetPhCSEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I3oNsEYz;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GcsRPV5K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE48606A31D;
	Wed, 16 Dec 2026 16:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I3oNsEYz;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=GcsRPV5K
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFoWJ33918003;
	Wed, 16 Dec 2026 10:05:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=EBLKleper8/PlFCL/p3oaJalrOkmhvQ71TvI6kHGM
	y4=; b=I3oNsEYz50rZRStQVv57AF+BfULdQpYocUAFhgILFWP0krii731rfGVPf
	Yzv44pETPbJ5JiN4Bj+K26lcOYmI2fkKt6B2xDxc3/m6X+1aYJW+pkd75cxMLgzG
	zBw6PMnfV1ugUrzlAr5/8tncDAauRIQU/K9s2kiYGsa+4GgEWN1BiqvCS28IgkJS
	7uDVtdJk2gzAtH7FyRh2m03UeV1sQITRIYgHmOrHUC5zkgU9EIXyRZYdCPn6AubL
	HQSC69GTbZN3XAWiFSbjrYvFurGOFOa4WWAoLyBpDZ6kaN8A3K+0sAY+c8/y/cPy
	ouM1KnH+z18fMysbNnQVOrL2KGTcw==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010024.outbound.protection.outlook.com [52.101.85.24])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkqwpj5us-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:05:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jK4xrGJqHFi+n+4y+FJAUUBATW7n7gAudjSo8cHvfTzc3JFfL6fui4ZwJlacYLkSkXg4WPkeNtH6IP9zCvO57tHFcSrUN3+fsb9inWHn481C8OHntSswapKrY1PvuPvPpnrrZLN4C3tTeuqKLKF1i+p0N+qt/hfhWXmZrpFlq0sq0Ztv70AeoDoRddGcXs2ZZUNko/SRJ4LNQ3v+mNECFsQYTOLUrn9U6/MG5rrurVfVRTDbWh0nZcSSlCUfKwa5yAcrlN4Z6feheXz93lDIJbRm14C1S8zayWiXBKvi3CLcz3Va05iS7keYRvR2SUb+Ko4VVQaMsGjkIz5jR4mgWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EBLKleper8/PlFCL/p3oaJalrOkmhvQ71TvI6kHGMy4=;
 b=hT7Lz/+Ar/Kd0U7Uh5Xic6tMHC9dC+I7SGgkA/xQpdxvD09tPbMwLj4oDR+ioeMoGPRsk1+7EjTaI5UbQFVnSydPHsKXazOTEFRs+YyAJvbXKQoe5sOJfDEHzDYyzVhWR4EwAWbFxiISFeUubFajxfv+q3w8SnJiIGYGhhFnffqWsSyF2+YsJJixieghO3j2Dpk+AFMFLR9S3p0VcZOIFtnNTgwZ5kcqa1aqC2dKBi3X9UBXUwHeCUqy4DDGFNeb4Fxp1xZSI7DVXYyqBRH2nECUfM8TrotpqxRJB5RoXaoTo39qDp1ZfQjn1eAYcPM0qbthApx4DqlT+8y2fs51Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=nvidia.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EBLKleper8/PlFCL/p3oaJalrOkmhvQ71TvI6kHGMy4=;
 b=GcsRPV5K/RQSml5VzBaKPUmGsCz6QnHh9z7HQR6aqaAbno20GO3sPrsLpp6PP2pH4HUOZIxDJUwgDZjYrNDotugFeA6Ovnzuz46c8sIeuyMQbn/NBlr/bR6OKvw5POztdkOQrNwC9HNbm0fSng/2XLt/of7pgrH+gMolMOmiOZM=
Received: from CYXP220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ee::6) by
 DS0PR10MB998081.namprd10.prod.outlook.com (2603:10b6:8:426::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 16:05:06 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:930:ee:cafe::a2) by CYXP220CA0012.outlook.office365.com
 (2603:10b6:930:ee::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:05:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MWH0EPF000D8952.mail.protection.outlook.com (10.167.249.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:05:04 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 10:03:59 -0600
Received: from DFLE201.ent.ti.com (10.64.6.59) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 10:03:59 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 10:03:59 -0600
Received: from lelv0854.itg.ti.com (lelv0854.itg.ti.com [10.181.64.140])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BGG3xEa584965;
	Wed, 16 Dec 2026 10:03:59 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by lelv0854.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6BGG3wfK007981;
	Wed, 16 Dec 2026 10:03:58 -0600
From: Meghana Malladi <m-malladi@ti.com>
To: <icheng@nvidia.com>, <marco.crivellari@suse.com>,
        <kees+treewide@kernel.org>, <laixiangwu@cmss.chinamobile.com>,
        <arnd@arndb.de>, <horms@kernel.org>, <afd@ti.com>,
        <parvathi@couthit.com>, <haokexin@gmail.com>, <m-malladi@ti.com>,
        <linux@armlinux.org.uk>, <vladimir.oltean@nxp.com>,
        <rogerq@kernel.org>, <danishanwar@ti.com>, <pabeni@redhat.com>,
        <kuba@kernel.org>, <edumazet@kernel.org>, <davem@davemloft.net>,
        <andrew+netdev@lunn.ch>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <srk@ti.com>,
        Vignesh Raghavendra
	<vigneshr@ti.com>
Subject: [PATCH net-next v11 3/3] net: ti: icssg-prueth: Add ethtool ops for Frame Preemption MAC Merge
Date: Wed, 16 Dec 2026 21:33:42 +0530
Message-ID: <20261216160344.166468-4-m-malladi@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216160344.166468-1-m-malladi@ti.com>
References: <20261216160344.166468-1-m-malladi@ti.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|DS0PR10MB998081:EE_
X-MS-Office365-Filtering-Correlation-Id: 58c7f48f-9b2f-4805-ce04-08df5b8e593a
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|23010399003|1800799024|36860700016|376014|18002099003|22082099003|921020|10067099003|261021123027099003|261102130727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261009223027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	eLNcRT/giGAwrbYG3UrBiHfCqQaembPBw3QcL9QAs8acvR0LKfE7YhNmqj+ErzyUTTrRDuLV2lp8J0XnKj4sYQ37o8xiKabr2V2CZ3+V1XQik7IGHVX7dXD9Qccju6+S0NlOJ7qqn0DoPeFbJDkn2/hgfQnTI0ew+4lC8pLcEoxLVyPmZCbFL0LkJFkHbIZ5X/BvZkSDRLCdv+KqIm8ll9Ij6kWzAd/oF4JuCF4uaJr8aQFAoAronz6DHhA7hXJvpYdR7CgCzF4bpO7zkxEYHs7O9kC7kWdMTnHEzWml2m9mh9sLhVmape7CI1icaAzVDjCK7OFWFivqndG7HwRxkMiIN9N6j084ZSWomClJO0O52RNAJZwb49GlGt5l0XNXQQYsGWoES823zOWAB9HckSi+6izPd5ouiWMbBklFqIKu2SKln997q89Q8nqy5FRP7cYXf0DYMGNoMTMLoLBxrA6KwH4WKmhVR024O5kZ+SDo6s589VyHlR81z9bBFX40qZs4IIjMpFa8CrZCUWUe6eBvwi3WUummbBGqUafxfnSKepWULefpwz1ahtxU4e/RfQqrT+fzOMQNLfHDS8shlbVVXYjhLTMYyyBPfFCupDpEngKOLbPkYTjwmdQCDF7SfZSgHr7nm6wJ7heE28Icub8olU9stb1jBEJA/RLqfjEvA7FAyoAiyo8sTKcIm7qqvJuU3ERPFhoxR3JVVuy4c1LcT/LAI3oj9wbBc4Mgqs3vwfsZWRhYsN/jALjqRQJV
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(23010399003)(1800799024)(36860700016)(376014)(18002099003)(22082099003)(921020)(10067099003)(261021123027099003)(261102130727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261009223027099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xYCeWpPNmoOGS6nVF/Qo2K5/Lm3Q9OXQCrA5QlT9LcUOvgjo8oY62PcLKBpQMDMe0aNgd/CC4qHPjC/sO7nOy31Hi0cAZeP6Z2Ct31QmlwdDB9Fm7v0Ify6SgxkgIfgZ32nVWN2sZwnAus0zTIMkHPAD4S+ev69LRVIM917DtBp+uTMpeniMBD66bkrA+GeVTr5TccsufcaThPPcBn6243yaDSbo58LAX2qMatMcOvX1PPK2mceYYtt4gWF9SKiYkw8+7ggY0giP3DORXpKKkA92eFxY25T+JBwhIdSbgzZRogwtn9n24YQtwgEJshYTWF1yrHVw/BOCSyVlWR9cIewcbm0L6SNw/WdEGt9sfhJ+vuBnRhlr/xlmgD5XFr7qpa8/7H5qOYHV/KFnVcF8PcewR97/1AqM73+kDDSAmVmYZrqKX9uiro9BGQY9pabE
X-Exchange-RoutingPolicyChecked:
	b3MhKW0SvMop0k4DkFlfj8aD2y1OmWt8qqoJkkDtPkyXX9n9pC/gSXvXnanPJ0VnqQ4FVQ68nmq3zXX9Y4bgNPgxpB8bRGkY1v3GdfXjR+MTNs+fX8yPiJeU8FW0KrIC8jXuTQYoiF7mk+J4KU3XRbsau/OGUtCzS1jopDwTCLbaNIj5Z1WQg7q2G4lvrqSkUVzNBl32Uj/0VccpZOm1Yu055cIaJNvnk7hNU/ZgG7jICj+tpQQ6KpxcYyoyWn3xyhDHUxw9GXGiw1xFcZSChh0xtVQii+CJkyzpMTqylYgPja6e9A0fREnCUu/E8lkECS1/YhDP9mE0LaxfJRYUrg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:05:04.9024
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 58c7f48f-9b2f-4805-ce04-08df5b8e593a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB998081
X-Proofpoint-GUID: H02pXufCbYKAiDwPMI3RnMNUDww2UYzI
X-Authority-Analysis: v=2.4 cv=aKtlOr9m c=1 sm=1 tr=0 ts=6b22b6b9 cx=c_pps
 a=N6jWaT6qAb3kxWP2Z7atcw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=RMQGRBja2PwdEXXW-34A:9
X-Proofpoint-ORIG-GUID: H02pXufCbYKAiDwPMI3RnMNUDww2UYzI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX6K7nUKvDfW4H
 FUktKLxhUhbHuJIcSKIMFIcHC6fDLYGh5150dpu3f7yI53nRwA6wBZhNPmmO2eOYmyR0d4cv5Sz
 hgws7k2YTWZG2OR1mzsu+fsSg3mME1nPAvscY6o2cGqhc9gnREzdFxVFOjTxawpbIsNAPd4Qqtd
 47mF2coTtVWi7gBG/kcJ8TaJiYNJltud86cKNNpQaNZNlqljcBylx/TtVPUs0PpsDs7PtCazZf7
 8C4GU9uMIJzvDeu/hwXk9B3rz49+KPzuDFHy0coIOxpOSW6ckX2r+aR6fvHgseBL370ViDNqozO
 Ht+4HoEU7wPrbD7Oe5sA1KBUwrtNTMUtcTCw8FNtnm9AeE5vaBubIoMLTwnlRUeVMVcIFdXW/hg
 DxUirhcLG697fHZKiMN//3o0kBCslPqEzQqxHFSQ38/0o0I2MpC1x8EQ7p85RTWQZWdEBKBn2AS
 90pKE/F3WMPUdKGnSAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXycrTdKky/MH+
 4kbmeaRXhc0bs/zboFdFk5jv+Dd/QfnMQyfsAhTfDfZSTQWWHz3ueQn17u97SZaxiHa0238Ha9Q
 P+UgZ+IMJ7yaBi41xCTSKM88PabNICk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1011 phishscore=0 spamscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064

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

icssg_stats.h is made self-contained by directly including linux/ethtool.h,
linux/stddef.h, and icssg_switch_map.h, which it uses but previously
relied on icssg_prueth.h to pull in transitively.

Co-developed-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: Meghana Malladi <m-malladi@ti.com>
---

Changelog from v10 (v11-v10):
- Remove pyddev->lock from emac_set_mm(); prerequisite phylink patch
  (patch 1) makes it unnecessary.                                                                                                                                                    
- Add disable-before-re-enable guard in emac_set_mm(): when FPE is
  already active and tx_enabled, disable first so the firmware                                                                                                                       
  processes a clean enable with the updated settings.                                                                                                                                
- Add comment in emac_set_mm() explaining that add_frag_size from                                                                                                                    
  ethtool_mm_frag_size_min_to_add() is used for input validation only;                                                                                                               
  PRE_EMPTION_ADD_FRAG_SIZE_LOCAL expects a byte count including FCS.                                                                                                                
- Fix emac_get_rmon_stats(): return early for ETHTOOL_MAC_STATS_SRC_PMAC                                                                                                             
  since ICSSG tracks eMAC-side MIIG counters only.                                                                                                                                   
- Remove spurious empty if(err) block.                                                                                                                                               
- Remove stale commit message paragraph describing a change already                                                                                                                  
  made in the parent patch.          
- Fix line lengths and double blank line in icssg_qos.h.

 drivers/net/ethernet/ti/icssg/icssg_ethtool.c | 147 +++++++++++++++++-
 drivers/net/ethernet/ti/icssg/icssg_prueth.h  |  12 +-
 drivers/net/ethernet/ti/icssg/icssg_stats.c   |  16 ++
 drivers/net/ethernet/ti/icssg/icssg_stats.h   |  86 +++++-----
 .../net/ethernet/ti/icssg/icssg_switch_map.h  |   5 +
 5 files changed, 223 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_ethtool.c b/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
index b715af21d23ac..beb5f0e823587 100644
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
@@ -189,6 +192,13 @@ static void emac_get_rmon_stats(struct net_device *ndev,
 {
 	struct prueth_emac *emac = netdev_priv(ndev);
 
+	/* ICSSG has a single set of MIIG counters (eMAC side only).
+	 * pMAC RMON counters are not separately tracked, so leave
+	 * stats at zero for PMAC requests.
+	 */
+	if (rmon_stats->src == ETHTOOL_MAC_STATS_SRC_PMAC)
+		return;
+
 	*ranges = emac_rmon_ranges;
 
 	rmon_stats->undersize_pkts = emac_get_stat_by_name(emac, "rx_bucket1_frames") -
@@ -294,6 +304,134 @@ static int emac_set_per_queue_coalesce(struct net_device *ndev, u32 queue,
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
+	/*
+	 * ethtool_mm_frag_size_min_to_add() validates that tx_min_frag_size
+	 * is one of the four IEEE 802.3 valid values (60, 124, 188, 252 bytes).
+	 * The firmware DRAM register PRE_EMPTION_ADD_FRAG_SIZE_LOCAL expects a
+	 * byte count including FCS, not the 0..3 addFragSize encoding, so
+	 * add_frag_size is used here only for input validation and not stored.
+	 */
+	err = ethtool_mm_frag_size_min_to_add(cfg->tx_min_frag_size,
+					      &add_frag_size, extack);
+	if (err)
+		return err;
+
+	mutex_lock(&iet->fpe_lock);
+	iet->verify_time_ms = cfg->verify_time;
+	iet->tx_min_frag_size = cfg->tx_min_frag_size;
+	iet->fpe_enabled = cfg->tx_enabled;
+	iet->mac_verify_configure = cfg->verify_enabled;
+	/* If FPE is active and being re-enabled, disable first so the firmware
+	 * processes a clean enable with the updated settings. Without this, a
+	 * repeated PREMPT_TX_ENABLE may be ignored and the verify handshake
+	 * would time out, tearing down working FPE.
+	 */
+	if (iet->fpe_active && cfg->tx_enabled)
+		icssg_config_ietfpe(ndev, false);
+	err = icssg_config_ietfpe(ndev, cfg->tx_enabled);
+	mutex_unlock(&iet->fpe_lock);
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
+	s->MACMergeFrameAssOkCount =
+		emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_ASSEMBLY_OK");
+	s->MACMergeFrameAssErrorCount =
+		emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_ASSEMBLY_ERR");
+	s->MACMergeFragCountRx =
+		emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_FRAG_CNT_RX");
+	s->MACMergeFragCountTx =
+		emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_FRAG_CNT_TX");
+	s->MACMergeFrameSmdErrorCount =
+		emac_get_pa_stat_u64_by_name(emac, "FW_PREEMPT_BAD_FRAG");
+	spin_unlock(&emac->prueth->stats_lock);
+}
+
 const struct ethtool_ops icssg_ethtool_ops = {
 	.get_drvinfo = emac_get_drvinfo,
 	.get_msglevel = emac_get_msglevel,
@@ -317,5 +455,8 @@ const struct ethtool_ops icssg_ethtool_ops = {
 	.set_eee = emac_set_eee,
 	.nway_reset = emac_nway_reset,
 	.get_rmon_stats = emac_get_rmon_stats,
+	.get_mm = emac_get_mm,
+	.set_mm = emac_set_mm,
+	.get_mm_stats = emac_get_mm_stats,
 };
 EXPORT_SYMBOL_GPL(icssg_ethtool_ops);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.h b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
index ac9a35c26dfc9..0113f2a18d44d 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
@@ -46,6 +46,7 @@
 #include "icss_iep.h"
 #include "icssg_switch_map.h"
 #include "icssg_qos.h"
+#include "icssg_stats.h"
 
 #define PRUETH_MAX_MTU          (2000 - ETH_HLEN - ETH_FCS_LEN)
 #define PRUETH_MIN_PKT_SIZE     (VLAN_ETH_ZLEN)
@@ -59,12 +60,16 @@
 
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
 
@@ -464,6 +469,7 @@ int emac_fdb_flow_id_updated(struct prueth_emac *emac);
 void icssg_stats_work_handler(struct work_struct *work);
 void emac_update_hardware_stats(struct prueth_emac *emac);
 int emac_get_stat_by_name(struct prueth_emac *emac, char *stat_name);
+u64 emac_get_pa_stat_u64_by_name(struct prueth_emac *emac, char *stat_name);
 
 /* Common functions */
 void prueth_cleanup_rx_chns(struct prueth_emac *emac,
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

