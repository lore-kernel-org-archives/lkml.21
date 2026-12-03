Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281774;
	b=epze5ebT8CuzTRmRXtXDr906pZrCLlYwIMxaujWvYmo/V12bbyGKoV9C5fDqWK7x5vu7
	 9dV1vu5+/tdbCkkfMEekoL3GphGi4ua7c7lD/eBJ5pXcTtFxeoVv5Lkqby6Z59XDsMc4b
	 TZzegxAsyr8XMduF8Hf9MfDuk7d0r0WCwD/IOWYUuOo3eJnOU1jJ+C4Hol8SPxAGMqxRU
	 Ybj8MVclp6etysV1Q1979OnrNCKz1MTnHmhqmF+8YGsr0DpQlwHIqoue/HgLVsHs5iwLq
	 AzCYvPyAQCmN+fV5jOR8Om9PixfYWDJVXgmdJcV65RPu07b0C8JCjtp6zZf1b0+qB8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R3+jPjFiuuHs8PRuMtTNUizAjtFcKXaO8FRKAaT8mgM=;
	b=DoLuU1vxsetLnOCXsO67B0EyTJjwTIGUMsOLUjgTEDalJ0JSQyJdj6bwzDdJjA+/GzOL
	 2jThbr0BXABECfceEypagZJpfH9DHk5Qh/2kbAsMcz/KXiLcVSD4RdCYigUPGVvebglct
	 yc+Aj0jVCQ1QvgaJZQ7Vkh0iQE/6Lw2JYjGMvRAEfGfASFkDzT14d3kPTsQRNq04ROkam
	 LO3B7I+5OQ/JbAs3YdSPg3K89wCGq6rrE5sFTU5Mo9G7s8WuhYdD6CAQog6KOufEnL5XQ
	 FWAqbGFe7SWa8Vse3wNuBBrAaiZLj5TUZ0GuKVXkp99Z4ZWn7I7ydPsxgxQFK9n0YeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OK52rHOA;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="J/Kx8G7K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC15A606A32C;
	Thu,  3 Dec 2026 07:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC15A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OK52rHOA;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=J/Kx8G7K
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B36jNY51043960;
	Thu, 3 Dec 2026 01:09:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=R3+jPjFiuuHs8
	PRuMtTNUizAjtFcKXaO8FRKAaT8mgM=; b=OK52rHOAo86Iwhkpl0S5a9B4WH9nO
	1oTKtAehyaRCbjEj5duQIklcykdYZdA9IOaFJ2a4xvMUEgVtNjh3tXY5vJdC2pzI
	z6Q5ZGLFcNeR5BhgvnrTxkEIc7zuFy5C0jUDKxh+BksBedg3DSTWbToI7h94qWjJ
	12SVCkEAB6mJ0J6snSX73zivG/i4rJItJr/9T65/TtF/z+17gtSYhomIAenTDRn4
	880ohW8keJkL+FHQkJIPP/uvljybX3DOsMAlHusAKKDlliRdPvnqbNrq3qUjzelq
	P/8TlRW910fO+eNL1XZbFXfQMReoUcxV1I1MneWMoFKHaxkgJVggQFxZQ==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010010.outbound.protection.outlook.com [52.101.85.10])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jb1ne8m86-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:09:26 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h37QWR0O57NEfWB1vIdjoWm+yzf3GGacCGy0YD+1IFCQeOv943UH0xq1iHwApPdI83GF6jKSr4nXtNPfUa5ECUDUs8Re01+sP80bTy+eHcWeg6W9lUmE7cxE2PTKMxgy4xTzQpXyEwL1iwKDzdIPg1vYyS/SrUTN5hsASmwN5T0/suxU8i9NkNNn/1v6977JIh3trT2NygazBupROogv4YSPq8XXIiL02VEk9Jar/kVTPtfnE8s+Vv8cw6u/Xksx4STQml1wUDxe6KCrN0le7v6oulGRflX5x9ka8+VbmU6rLZzLx+7c6pUAybACzSJW9oK91ytCauWpnoPL6b67Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R3+jPjFiuuHs8PRuMtTNUizAjtFcKXaO8FRKAaT8mgM=;
 b=AtnRMNsF41t3mnOXadYndEnuCk6vky+ogPukdhWIt6Qrp+kKXYg+dFeuyxdu3PXGjtj45bGLH1N2y0ZmpCBd0kgJwU3ah/d30OPsAdwFWUo6r/905zNeHgJelM4NVTVCrASCYDb1FjL6IfuJe/GTVZSG37WTKKtUuEOBp98x7Ji+M/NuBhzpP/lhI+Fvxko5VI0W4nZOJreV8MyCeu0Yoxn6CfYCT4c1orE09xaVEs8yzZO9Jyx6ll2oK6A6KyQ42r70/547Z/g29fqzAcxybZopp+AJSycyHfEtYUJZydIyaf/S8coeBvz6vuIljx7Gut5KYnLOcbnv5SgXdG37nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R3+jPjFiuuHs8PRuMtTNUizAjtFcKXaO8FRKAaT8mgM=;
 b=J/Kx8G7KjXlRbQEd2zTuQKZC0f5HNSOPfKk1MqxNydgtWRuiIpl+6dERkIpUEmftSwZYJp6uI5NrX7DEOw1XOllPmFOjTF2CNtl0mhhPk/iwq5eRTneXawxxPackAFFqRkhjLfMHLQ/NcfgjAfwxg7ZkzoxB/H+06J1uxxriHOs=
Received: from SJ2P221CA0009.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::13)
 by CH2PR10MB4295.namprd10.prod.outlook.com (2603:10b6:610:a6::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:09:22 +0000
Received: from PH4PEPF0000B610.namprd21.prod.outlook.com
 (2603:10b6:a03:5db:cafe::1c) by SJ2P221CA0009.outlook.office365.com
 (2603:10b6:a03:5db::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 07:09:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH4PEPF0000B610.mail.protection.outlook.com (10.167.243.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Thu, 3 Dec 2026 07:09:22 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:10 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:10 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:10 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797WX3069243;
	Thu, 3 Dec 2026 01:09:08 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 00/17] wifi: cc33xx: Add driver for new TI CC33xx wireless device family
Date: Thu, 3 Dec 2026 12:38:49 +0530
Message-ID: <20261203070906.1294171-1-r-ramalingam@ti.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B610:EE_|CH2PR10MB4295:EE_
X-MS-Office365-Filtering-Correlation-Id: 106cfdfa-4ea7-454e-c002-08df510c5b72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|6133799003|261009223027099003|18002099003|3023799007|13003099007|10067099003|56012099006|261022115727099003|261028144727099003|261102123227099003|261026130827099003|261021133027099003|261021121427099003|261026135527099003|261026140227099003|261026121527099003|261021130227099003|261021135927099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	t03PNC2n8Zg5TLeNL+C45AYWFhuT7OmAWzx5ilgyNw6i/iq87PrQHlazGG0o3uRcZnFe6iYXaTqzQyyNwbiFUkYLhMVvrPiELO+AL7hzBugwq5jedrxzMlhrxb9yrLWmdXCYgsKdC8v1eXlUhvA/+v/gTKaZavkZ6XntKuH1LPjmTmILng+ei96iAdAGXnh+zPgXWC465eKnyyheNBKzyOahaDaYb7THu85lRu1Jv3pVRZiXoSkFRSXUA4fC98DkDnh0IQhiQNh4+GZmbACBggUWTrkmYWrlhW1iJFCQnmR69hPX5v9ahdi4dHSphUU11FcWmQclTV6wgTdXpGXd22dNW5pZLoTKEI0s2gGbcT6kq85VHPQS+1X7l2d2vhTjC8Jpb0rysoiW7e2anr5TDJlYqVPJOGVmDcIN+UgOkMckUqRZJFnYQbQ4pZkv/v4s1YtgviQoPIIbIEFLlRnI1RvYIa8MJNrLndZgLmsyGOcRHOdI0y6Suf2d+bBd+ralRJ6+fmOVOGo3+5qAdtwV7SkuX7oa4OR2pxOwbpnIIvlapdQ36kcy1aVPLor1ZFgWRrAHilROgTFieVZPc9xG6FtpgSViIf3ugTZAZipJibu7fAb9qxD1YfAfIA5xyYyiucJZQ17jQmDVx6nRWI1jHV9IMmRVXmeBAEuwomGB6uY=
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(6133799003)(261009223027099003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261022115727099003)(261028144727099003)(261102123227099003)(261026130827099003)(261021133027099003)(261021121427099003)(261026135527099003)(261026140227099003)(261026121527099003)(261021130227099003)(261021135927099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AhLTlgR/qfVML4QcYq2vbvyKKtmBeGZe1SwphcuhhMoLVF7COI8Qodhwb4OCX5Av3oj9DK1Dx2ToR5KesP1g91+taFtgfoC3f0X23K6T4vrFZGX8I+7IDCVzHym4Yyka5vIELcdSlGCx9IA35U9AIM0ECIfAq7l6tbY0TuxhZ/7La340zetxzmIlvL7F9Q8dCw56pFkhx65sWQZzrq4HKwpf3QJYNKJxLh44NQu5G4HudyJ1/MlkxNlUsVjN0GlPqjH8QPHmL62cg7RaHntGD/bqLowMuL1TOPvbmlwKSe4J2M1pdJz922cLMMQXIroVydicoSqcR95mjQDH8voDEuYcl77mbOxMf/Z/ORxJenxDqhQMw8mxXDKw2uG301FVPsup2Pc9iUk/krNzb/APURuGEmYsXaj5CUueypXZEQo2ScBvJmkNomxYofLtOjVI
X-Exchange-RoutingPolicyChecked:
	glxnNqXrkIC0fUAycA1D25WpwosuWXm9RZ3dEO+rzZhnZy1xgairaKziAk+lA5vVJkXx47muEc+OF1Vzia/aD8zKzWNq/IXb92naoy5r7X2+tnHrnEgKVnQrog0ZE3zd03gfVy97yuK5A09IBlGIrZYbIZaKQAtqsYXwtS3I7YFQT+nqjF69j7zQBHNETu1tnfItP82w2tQprLA78Umsm3FaM7csSWzq6WY3yZUW6vv9oCBMJCXafu/qVPy9e/rRxQCjUH2ZOSAB5O87SprFtmzsvUnk9eiCB95Rs1kXRSX1wKRnJqmlMIay9JC0YBrZoZErrNz9vtcLOIRpVQEgYA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:09:22.4577
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 106cfdfa-4ea7-454e-c002-08df510c5b72
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B610.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4295
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX1wCXSNI+Zz/e
 pqzgrGZ9eu2p+/Y2p5QnnYHZjW3pON4vaYDjn6pjPyjIhwSmsTQCOXvJ2ATUtFws0z5tIJS3VVL
 EE28mvRpw2hzEmKa5DKV4+aVbqzY3+W7E/HaBfS2Cps00UaW814xTgrKjLTuaJtE6s3KVOFlF+L
 rloJ/ROqKlneCrvUF6vKkI+mlH0azkY1jCadqb48naJw7iiRwhU4E6+xUPwpvlA5YWVSUywRQN1
 YRiKtsJziFfYtzoP6m3Q/CZpZBFDLr7uXkHqbgs5HLXNo0QdH15FohNDg1iOKIMrIlExfmQZgd3
 wk8m3XsZwVIB35IT2P1TNmEvUb2MDcQoDLO1+NCEyBzJKQmJUuBoqfYIJgQJg8stuqsXOQ5Xf7l
 N7YgquYNaqrn9ftbp1HMTj7nncF6/8DNK41Sp50m++d4qq/27m7eRpI/bUWXFsuyCjbWKyYp3i4
 9L9P7WK1V70kphT4TQg==
X-Proofpoint-ORIG-GUID: Td0V5tQL9GXJ1yCh77QvbEBy_BxC4g78
X-Proofpoint-GUID: Td0V5tQL9GXJ1yCh77QvbEBy_BxC4g78
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX+1ArDBvZoBYp
 szv8v+r68m9L6wy32MqCUvQq+ew4JkvZv/kakwL2Z5ds8un5xmxG8mnSOfTMyB3LcWtgGNXh+3T
 OdRzwsGE81ax8BRodSViKDh2GgfUTMs=
X-Authority-Analysis: v=2.4 cv=UYXE26SN c=1 sm=1 tr=0 ts=6b1115a6 cx=c_pps
 a=wodMs23R9wL6gmOfRTd43Q==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=VwQbUJbxAAAA:8 a=NEAV23lmAAAA:8
 a=yjSb5R7KGcdKmboqgloA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028

Hello everyone,

This series adds support for CC33xx which is a new family of WLAN IEEE802.11 a/b/g/n/ax
and BLE 5.4 transceivers by Texas Instruments. These devices are 20MHz single spatial stream
enabling STA (IEEE802.11ax) and AP (IEEE802.11n only) roles as well as both roles simultaneously.
Communication to the CC33xx is done via 4-bit SDIO with two extra GPIOs: Enable and Interrupt.

This driver's architecture is a soft-MAC and derivative of existing wl18xx + wlcore code [1].
It has been tested with the AM335x and AM625x evaluation kits.

Data sheet: https://www.ti.com/lit/gpn/cc3301

All code passes sparse, smatch, coccicheck and checkpatch with very few pragmatic exceptions.

Driver is split on file boundary as required by Linux-wireless wiki:
https://wireless.wiki.kernel.org/en/developers/documentation/submittingpatches#new_driver

Note that I am taking over the upstream effort that was previously carried by Michael Nemanov.
https://lore.kernel.org/linux-wireless/20241107125209.1736277-1-michael.nemanov@ti.com/

Test log:
https://gist.github.com/ramesh-ramalingam/48ae3c7a2c7af45ec529ef2ee1536e36

Change log:
v6:
Majorly addresses v5 comments along with cleanups and other minor improvements.
* Use wiphy lock/work wherever possible, reduce driver mutex usage.
* tx path rework to use mac80211 iTXQs instead of driver specific queues.
* Adapt kernel friendly apis for log,alloc,free,locks
* Many cleanup related to unused code.
* Minor improvements code style fixes and improvements

v5:
* Moved all internal definitions from scan.h to scan.c
* DT bindings now describe CC3300 as the base variant. Other variants are compatible.
* Moved MODULE_DEVICE_TABLE next to device list in sdio.c
* Minor warning fixes
Link: https://lore.kernel.org/linux-wireless/20241107125209.1736277-1-michael.nemanov@ti.com/

v4:
* Fixed DT compatibility for all CC33xx variants. Improved general formatting
* Refactored sdio.c to better align with other SDIO drivers
* Removed multiple debug traces
Link: https://lore.kernel.org/linux-wireless/20241029172354.4027886-1-michael.nemanov@ti.com/

v3:
* Added missing sign-offs
* Fixed multiple warnings for memcpy overflow
* Fixed commit message and description of device-tree bindings
Link: https://lore.kernel.org/linux-wireless/20240806170018.638585-1-michael.nemanov@ti.com/

v2:
* Fixed build bug on non-ARM architectures
* Removed driver version
* Removed trivial debug traces
* Removed debug parameters for cc33xx module
* Fixed multiple type compatibility warnings
* Minor fixes
Link: https://lore.kernel.org/linux-wireless/20240609182102.2950457-1-michael.nemanov@ti.com/

v1:
* Added dt-bindings
* Removed debugfs to ease review
* Fix build issue with CONFIG_CFG80211_CERTIFICATION_ONUS
* Fix multiple build warnings found with Clang 18 and W=12
Link: https://lore.kernel.org/linux-wireless/20240521171841.884576-1-michael.nemanov@ti.com/


[1] It was considered implementing CC33xx as another user of wlcore but The
differences in HW, host interface, IRQ functionality, Rx/Tx behavior and supported features
were too significant so this was abandoned.

Michael Nemanov (17):
  dt-bindings: net: wireless: cc33xx: Add ti,cc33xx.yaml
  wifi: cc33xx: Add cc33xx.h, cc33xx_i.h
  wifi: cc33xx: Add debug.h
  wifi: cc33xx: Add sdio.c, io.c, io.h
  wifi: cc33xx: Add cmd.c, cmd.h
  wifi: cc33xx: Add acx.c, acx.h
  wifi: cc33xx: Add event.c, event.h
  wifi: cc33xx: Add boot.c, boot.h
  wifi: cc33xx: Add main.c
  wifi: cc33xx: Add rx.c, rx.h
  wifi: cc33xx: Add tx.c, tx.h
  wifi: cc33xx: Add init.c, init.h
  wifi: cc33xx: Add scan.c, scan.h
  wifi: cc33xx: Add conf.h
  wifi: cc33xx: Add ps.c, ps.h
  wifi: cc33xx: Add testmode.c, testmode.h
  wifi: cc33xx: Add Kconfig, Makefile

 .../bindings/net/wireless/ti,cc33xx.yaml      |   56 +
 drivers/net/wireless/ti/Kconfig               |    1 +
 drivers/net/wireless/ti/Makefile              |    1 +
 drivers/net/wireless/ti/cc33xx/Kconfig        |   24 +
 drivers/net/wireless/ti/cc33xx/Makefile       |   19 +
 drivers/net/wireless/ti/cc33xx/acx.c          |  767 +++
 drivers/net/wireless/ti/cc33xx/acx.h          |  827 +++
 drivers/net/wireless/ti/cc33xx/boot.c         |  341 ++
 drivers/net/wireless/ti/cc33xx/boot.h         |   24 +
 drivers/net/wireless/ti/cc33xx/cc33xx.h       |  445 ++
 drivers/net/wireless/ti/cc33xx/cc33xx_i.h     |  415 ++
 drivers/net/wireless/ti/cc33xx/cmd.c          | 1427 +++++
 drivers/net/wireless/ti/cc33xx/cmd.h          |  632 +++
 drivers/net/wireless/ti/cc33xx/conf.h         | 1241 +++++
 drivers/net/wireless/ti/cc33xx/debug.h        |   70 +
 drivers/net/wireless/ti/cc33xx/event.c        |  313 ++
 drivers/net/wireless/ti/cc33xx/event.h        |   62 +
 drivers/net/wireless/ti/cc33xx/init.c         |  225 +
 drivers/net/wireless/ti/cc33xx/init.h         |   15 +
 drivers/net/wireless/ti/cc33xx/io.c           |  122 +
 drivers/net/wireless/ti/cc33xx/io.h           |   25 +
 drivers/net/wireless/ti/cc33xx/main.c         | 4820 +++++++++++++++++
 drivers/net/wireless/ti/cc33xx/ps.c           |   39 +
 drivers/net/wireless/ti/cc33xx/ps.h           |   14 +
 drivers/net/wireless/ti/cc33xx/rx.c           |  385 ++
 drivers/net/wireless/ti/cc33xx/rx.h           |   86 +
 drivers/net/wireless/ti/cc33xx/scan.c         |  842 +++
 drivers/net/wireless/ti/cc33xx/scan.h         |   35 +
 drivers/net/wireless/ti/cc33xx/sdio.c         |  515 ++
 drivers/net/wireless/ti/cc33xx/testmode.c     |  303 ++
 drivers/net/wireless/ti/cc33xx/testmode.h     |   12 +
 drivers/net/wireless/ti/cc33xx/tx.c           | 1133 ++++
 drivers/net/wireless/ti/cc33xx/tx.h           |  157 +
 33 files changed, 15393 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml
 create mode 100644 drivers/net/wireless/ti/cc33xx/Kconfig
 create mode 100644 drivers/net/wireless/ti/cc33xx/Makefile
 create mode 100644 drivers/net/wireless/ti/cc33xx/acx.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/acx.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/boot.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/boot.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/cc33xx.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/cc33xx_i.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/cmd.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/cmd.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/conf.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/debug.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/event.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/event.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/init.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/init.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/io.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/io.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/main.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/ps.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/ps.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/rx.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/rx.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/scan.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/scan.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/sdio.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/testmode.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/testmode.h
 create mode 100644 drivers/net/wireless/ti/cc33xx/tx.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/tx.h

-- 
2.34.1

