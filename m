Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281828;
	b=K24bm9H/IPpUVwu1TkpXWfEFTy/xLOvHkUrj79hEI26/+DWsOA37WWrb3kQSz861xtsn
	 Oa7P6I50aua0xqPbkQTeiP3m+kf2gcHwEP6qpeH8SNSsGUtXGqxz+sFeI2elwKbXz4rHw
	 LzKrwzHUecbecrIMT3vmM3k5r/MI8Shh3nZXn5i6dkb5y8eTlgls1fpe1STB/G8zcKLzP
	 IWe50XrSV/F+XH5m1gUVYdsA8s4IQ8M4UOYX+6JOcWW/tEcrqDgJzrAAOVDRth6twWj9W
	 v0Hh/EslVJ5oFc/o5XsNw8QFxdkQFyeswsIO6X3BMPjOgj/RDf7IRwBwnVHlr6g62Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yUCrUsKwuaMKATlIKaV9u5Wm0vLhhNFsavmwiHh8Xy8=;
	b=NzLZidWqrpZwMrHhNBBeuGQPKfBO3B/Kn83hleO6BRxa7Zi7bx0eDaC+jdebpy/txpT9
	 nomulx2WKq4ZH4SEcIYvCGIIb78zRhRTT6oN0/f/0wWPTYOwFmzTaiBZhRW3h3MTMXomC
	 Gm0zYgZZn8NfbaSPEEmJv7QpTywtZmCKGuf1qvQ7vEHp/8+SsL5zG3n0qMNE94RPCs5b8
	 e/Aw/Msid2CHhEznnZz0X7zKFqKhI3AHQsIrce4sGnHvKI654YvhGCuC/cJyYWD69VNO/
	 XpAXcrtDrgHKEkqWSO9oaZG2vZ1zZ5I3n+Ll9/TNs8E8hfsHoOImEARXbKSvEyv7RVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="EFidu1Y/";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=e73WlQSq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F130606A32C;
	Thu,  3 Dec 2026 07:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F130606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EFidu1Y/;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=e73WlQSq
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jrdr639310;
	Thu, 3 Dec 2026 01:10:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=yUCrUsKwuaMKATlIKaV9u5Wm0vLhhNFsavmwiHh8X
	y8=; b=EFidu1Y/Uk1lOJTAi66u8WgK8E24SYFjgegSOBaQLq/za9FUVX/w+7ctp
	ougSoGTxjfemBqjCfU2JPGJs1PE6BYLlGLf6Tp11xcBZwEtzwEROMB4i2Dx+OdPJ
	knnGyNF1t3ysAHlj1Q6cnLPiwxU74doN4G4lcEUOYEU1vdF8hSBcAFN6Zc4j7yaO
	oloMdfRLZZ2e/lxFNxUcPZasLxvDWublAys/64QpfSt2/tpj/F67H1OEeav3W9G2
	rhcFazqZrxkMXr7BW9aes4ogQWzyjLUg2Y5B8ceR7Wz9CN7/caFTji+gXMOBGv2g
	LcY9G0Sva4/2H2V+s4o2JCQKdqWcw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012038.outbound.protection.outlook.com [52.101.53.38])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jay941a4j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:10:15 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JqvDmwxMDsN1QWp5IDUMMrgjBvOW5xdcAQLB5oFwXIdLd/LqI0viW3l2fAEZJjQn6Yu3ho3Hx38dDmGwZ7EBoHtCO2v+7XNnW1SBr+Kkumpy2x1xLe7vPLL0J6eqyyNFbaYpyO+nNwJ9yL59RC/YxCrf3KIUjXkeO7SiX5Bu2Uyp1g/zujNuC9eJRnpQu+CmPKDlfjA5d5nsSq2lsmhPQEYwjNcq1p/Q+6gvNQTo6z9bdFR5fOGjiMj3P+kzsHNpS0v4Ue8bVf4M0Gw2y4ctiVdrjVduWezLLYlwVd9uzIMcWd/MTFEAgtLHRkq1u8DSYhDfni/d/wrHoq9bPuKETg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yUCrUsKwuaMKATlIKaV9u5Wm0vLhhNFsavmwiHh8Xy8=;
 b=VWa0iXnOZi6tYhjVF3BOLvHVLji4SaeL7rQtBaQhf/AbaiUeUxwpSTIf0N4kdDihXavfAjjmuIERxD+2cGSqstwCac2f7lf1d9Zz+HXFXR5r364J9EVlBlJh1QVf3jQ8uNhLR9jrfkd/Pvj6uM3RRhqNuzCM0vYCDr6wTelK4E3nUlrbywvA1Br+KsArQOGOVbqkGb0Fll/LLiUrFzUxWITEgAWgV8oEi4mpF78Pdc9krpnQCfYkyuCsaDAIJap5/iK1IjH2H6pv9c9hxyr+U66PT4RRB/QE3GDsJLYYCrN2vDB3z0GO/MkDaNyhOCVHDrinJckRbFag4TrIOkGtuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yUCrUsKwuaMKATlIKaV9u5Wm0vLhhNFsavmwiHh8Xy8=;
 b=e73WlQSqq8O0C+N+b5vl9aGBVO3hj3lnvtuJ/MIAByKbIwPP8mtZjfN6CNxlFzcgg/rkvL/1pzOlw9AU/kFVqWhWgzXngDBwBmwLcIVU9VMfqdHXN4/6OybmMd7XHJ/F7dpfkSuTuQCJygqZxmi5+oMlc/5gpzk2+oKpvXXkmao=
Received: from PH8P221CA0025.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::21)
 by PH7PR10MB5853.namprd10.prod.outlook.com (2603:10b6:510:126::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:10:11 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:510:2d8:cafe::6a) by PH8P221CA0025.outlook.office365.com
 (2603:10b6:510:2d8::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:10:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:10:10 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:33 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:33 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:33 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797Wf3069243;
	Thu, 3 Dec 2026 01:09:31 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 08/17] wifi: cc33xx: Add boot.c, boot.h
Date: Thu, 3 Dec 2026 12:38:57 +0530
Message-ID: <20261203070906.1294171-9-r-ramalingam@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203070906.1294171-1-r-ramalingam@ti.com>
References: <20261203070906.1294171-1-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|PH7PR10MB5853:EE_
X-MS-Office365-Filtering-Correlation-Id: 65b361dc-6cd8-4c03-9cc7-08df510c7820
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261022115727099003|261022105027099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022113327099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026130827099003|261026121527099003|261026135527099003|261026140227099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	MjYf8jWCHFNhBxz4/zhJzruPFc4olfftBUcTGtTifMkOfGPHWfeNFxBl9/MIv2KYpKHBRG72s8bUTo6lEdGZVZtjDbzDMBOTwlKyPddUx/5g0/vaV+cXHzVt+y+q7t4DSbDQyteapUBfiGF5RiEEau0ygOQQY6cUhBw/Kk9lWuHDoxv7e/1NkkMw1oNze5s75DbNafV7PuHZUcB3r5vkhsu1G+N9HbWboSHmufFj0gCP8IeCFGnxMDOOqx+6uLJfI18liDSe/FvJn0M3j5mZABoIeKgCu5EZxUbvzRIWM6HBVyalMPYNrRu0vjxa9nCCAGac2+ZYWP9sA9eEgMbqrOCMiOhQqbFvMq11TG3WO1fBXJ6EZj4J/AWj3KxBndZJ3dVdQMt+fFHKWoRPFY2BjfW63xQtCiw5Rv5zjhIE/Qrk57Vv4TEkv9SB03h0Yk3NQzD0c277bBmzpssJ8+7NKUX1j7ayvnRWSi5M1HAANI9EBjn8NWmuLSxdzYOaBl8p5Eo0P2ICqa6gBZ5/ZYFQBfaz8EZLxq+zeePM7bKf/0VRKkApSkswh9BtN1FNPVlZ4W+gMzOUzPoZ7eTgAGqftlbStUIfnUMWvxXrN2fyGXRnPdibj5EzuU9Dt3lolOiE0xYBubDIwZPNbkZq9oDiUg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261022115727099003)(261022105027099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026130827099003)(261026121527099003)(261026135527099003)(261026140227099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IP3WIszPFQwHRUpTQUviciE7ilkWB60Z9/VOYEyICM3lTHk3QeUErjOKQR9qN1YZJVl/+KoRsXSWbumyCsEA3VfXE8eCuFAAW4HmJlOunG1EqdYh0DyDA/TmpbiEvwCpTkVTYXruMjUHQ3C+B1Pw3nlySEqemUVjevqEvtn1M7MIONHiQhdzenCCD6vAzzpOMfw4RSIY0EJo/+0MkaRsX1snsa5oBK8QIay2B5GfDJKgA8XQhcHNunzQYcwbYoMpqK7pOTPI9922bN4dunzF18jSJdJ0ICrqZLj9IFbw5d834+QU0aydmjIQJ3REWWXMjIVJnpS/IOv3LMT/U10NlvL+LVZd1ZqB3jRbiFLoITtwH9g1WUTcMlj4JxOuSsNluc+vIf/f5zy/65bw8gQHQ95sqXAFxST2mbT4kkHXwIc/7mb4EKzxriufy0RAaD4+
X-Exchange-RoutingPolicyChecked:
	gjchjBjZ8gW06TKza92qX0V9QPca04nQl5Rx9izSxEcqNTDecgHAW+2aPUTSNFIMK53ZYJrlWbgwRYMAYAE4XiyGopsqvKnEoCsm1N3sMeew+TmRSEvRXT/lNJT3ZuoIhu+tIaVZjfNUPREp+BXSWrMq6lSSQVwHh+NwYzc73xwYqndLtq+GHW+HcSYiFhXBSJM/cq2HbUKxJ9DQpmEDRjbpJd4eQG/vGeyklLlB46fYlMzaB2lEeb/atBcME21nOJCrtLT+vjLmIjVJnTuSWtumIgrHmzBuKNV8BoZUlr7/3zcSI8QBwksdurCBIUpK0CVb4E4TcObd9aXFhC8c2Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:10:10.5930
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65b361dc-6cd8-4c03-9cc7-08df510c7820
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB5853
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX2RsNfahTJR27
 kb1gKYbYeAQqnOT85/Gcdm0REuK01iSxKsQdtkizv5ZhMmdhVjF6ZUckiyrd50OjKTKGTZUTMO4
 CaHkvtGOvHETwrF9OwEScPa+g6+2r8A=
X-Proofpoint-ORIG-GUID: dCZUhBUetjrXcHslGzy95ScF5OPLXFZA
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b1115d7 cx=c_pps
 a=EbvyHBp0GqBzY/XWR/wUiw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=r3tLNu-QaUI6DZWxNlQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX8+yNrwKjihTw
 TbKofWbL5CIKdDVH/mev42f0cr4ZgNF8zUcLyU6naLMLpMSn8fz+0qTTWzqmRlTT5ITcEOnEcDb
 F7SvdXMLXCebEZDwiBbvxlc5fGGkoLgBlzkAyNElgsxwMyTKNFJWEYRhaFrTfAdc0urHL1agzc/
 anh6yUDtBVBJ1JtuER2qj3ZCu3MSp10j10Uep5cjd4yN9tAtS2Ae+B+zLelmPeHh7bVF7mblhoE
 K/HQm7O1ri8FtJbUIvxBUZPqrvmGlllFWAWMRZdVtOw9LVtNj2f/8ZrNugQ7b9ecLm73JnGdHg3
 eC0dQYVZske1bCixO6UNgCxjk3UKZx8/w3CgAk50LzT1OUCkSijpojpc2J4V1BTvvW82GUcIv6Y
 W3HTvW2sYLrN42mOs2DgTNKo9S92kJQhdM9AVBKcfyYLZP6h3FVQsNNhKwHfYaKrPdnMtwiG3rL
 gA9FVXgzlUgRG0tyraA==
X-Proofpoint-GUID: dCZUhBUetjrXcHslGzy95ScF5OPLXFZA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 adultscore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

Implements FW download for CC33xx. The FW comes in 2 parts - a 2nd stage
bootloader (cc33xx_2nd_loader.bin) and the actual FW (cc33xx_fw.bin).
Each file is requested from user space, and transferred to device
chunk by chunk. A dedicated IRQ is excepted after each stage
(Device power-on -> 2nd stage loader -> FW). This logic is implemented in
cc33xx_init_fw.

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 drivers/net/wireless/ti/cc33xx/boot.c | 341 ++++++++++++++++++++++++++
 drivers/net/wireless/ti/cc33xx/boot.h |  24 ++
 2 files changed, 365 insertions(+)
 create mode 100644 drivers/net/wireless/ti/cc33xx/boot.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/boot.h

diff --git a/drivers/net/wireless/ti/cc33xx/boot.c b/drivers/net/wireless/ti/cc33xx/boot.c
new file mode 100644
index 000000000000..4ec7c315be77
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/boot.c
@@ -0,0 +1,341 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#include <linux/firmware.h>
+#include <linux/vmalloc.h>
+
+#include "boot.h"
+#include "cmd.h"
+#include "debug.h"
+#include "init.h"
+#include "io.h"
+
+#define CC33XX_BOOT_TIMEOUT 2000
+
+struct hwinfo_bitmap {
+	u32 disable_5g			: 1u;
+	u32 disable_6g			: 1u;
+	u32 disable_ble			: 1u;
+	u32 disable_ble_m0plus		: 1u;
+	u32 disable_m33			: 1u;
+	u64 udi				: 64u;
+	u32 pg_version			: 4u;
+	u32 metal_version		: 4u;
+	u32 boot_rom_version		: 4u;
+	u32 m3_rom_version		: 4u;
+	u32 fuse_rom_structure_version	: 4u;
+	u64 mac_address			: 48u;
+	u32 device_part_number		: 6u;
+	u32 package_type		: 4u;
+	u32 fw_rollback_protection_1	: 32u;
+	u32 fw_rollback_protection_2	: 32u;
+	u32 fw_rollback_protection_3	: 32u;
+	u32 reserved			: 13u;
+} /* Aligned with boot code, must not be __packed */;
+
+union hw_info {
+	struct hwinfo_bitmap	bitmap;
+	u8			bytes[sizeof(struct hwinfo_bitmap)];
+};
+
+/* Called from threaded irq context */
+void cc33xx_handle_boot_irqs(struct cc33xx *cc, u32 pending_interrupts)
+{
+	if (WARN_ON(!cc->fw_download))
+		return;
+
+	atomic_or(pending_interrupts, &cc->fw_download->pending_irqs);
+	complete(&cc->fw_download->wait_on_irq);
+}
+
+static u8 *fetch_container(struct cc33xx *cc, const char *container_name,
+			   size_t *container_len)
+{
+	u8 *container_data = NULL;
+	const struct firmware *container;
+	int ret;
+
+	ret = request_firmware(&container, container_name, cc->dev);
+
+	if (ret < 0) {
+		dev_err(cc->dev, "could not get container %s: (%d)\n",
+			container_name, ret);
+		return NULL;
+	}
+
+	if (container->size % 4) {
+		dev_err(cc->dev, "container size is not word-aligned: %zu\n",
+			container->size);
+		goto out;
+	}
+
+	*container_len = container->size;
+	container_data = vmalloc(container->size);
+
+	if (!container_data)
+		goto out;
+
+	memcpy(container_data, container->data, container->size);
+
+out:
+	release_firmware(container);
+	return container_data;
+}
+
+static int cc33xx_set_power_on(struct cc33xx *cc)
+{
+	int ret;
+
+	msleep(CC33XX_PRE_POWER_ON_SLEEP);
+	ret = cc33xx_power_on(cc);
+	if (ret < 0)
+		return ret;
+
+	msleep(CC33XX_POWER_ON_SLEEP);
+	cc33xx_io_reset(cc);
+	cc33xx_io_init(cc);
+
+	return 0;
+}
+
+static int cc33xx_chip_wakeup(struct cc33xx *cc)
+{
+	int ret;
+
+	ret = cc33xx_set_power_on(cc);
+	if (ret < 0)
+		return ret;
+
+	if (!cc33xx_set_block_size(cc))
+		cc->quirks &= ~CC33XX_QUIRK_TX_BLOCKSIZE_ALIGN;
+
+	return 0;
+}
+
+static int wait_for_boot_irq(struct cc33xx *cc, u32 boot_irq_mask,
+			     unsigned long timeout)
+{
+	int ret;
+	u32 pending_irqs;
+	struct cc33xx_fw_download *fw_download;
+
+	fw_download = cc->fw_download;
+
+	ret = wait_for_completion_interruptible_timeout(&fw_download->wait_on_irq,
+							msecs_to_jiffies(timeout));
+
+	/* Fetch pending IRQs while clearing them in fw_download */
+	pending_irqs = atomic_fetch_and(0, &fw_download->pending_irqs);
+	pending_irqs &= ~HINT_COMMAND_COMPLETE;
+
+	reinit_completion(&fw_download->wait_on_irq);
+
+	if (ret == 0) {
+		dev_err(cc->dev, "boot IRQ timeout\n");
+		return -1;
+	} else if (ret < 0) {
+		dev_err(cc->dev, "boot IRQ completion error %d\n", ret);
+		return -2;
+	}
+
+	if (boot_irq_mask != pending_irqs) {
+		dev_err(cc->dev, "Unexpected IRQ received @ boot: 0x%x\n",
+			pending_irqs);
+		return -3;
+	}
+
+	return 0;
+}
+
+static int download_container(struct cc33xx *cc, u8 *container, size_t len)
+{
+	int ret = 0;
+	u8 *current_transfer;
+	size_t current_transfer_size;
+	u8 *const container_end = container + len;
+	size_t max_transfer_size = cc->fw_download->max_transfer_size;
+	bool is_last_transfer;
+
+	current_transfer = container;
+
+	while (current_transfer < container_end) {
+		current_transfer_size = container_end - current_transfer;
+		current_transfer_size =
+			min(current_transfer_size, max_transfer_size);
+
+		is_last_transfer = (current_transfer + current_transfer_size >= container_end);
+
+		ret = cc33xx_cmd_download_container_chunk(cc,
+							  current_transfer,
+							  current_transfer_size,
+							  is_last_transfer);
+
+		current_transfer += current_transfer_size;
+
+		if (ret < 0) {
+			dev_err(cc->dev, "Chunk transfer failed\n");
+			break;
+		}
+	}
+
+	return ret;
+}
+
+static int container_download_and_wait(struct cc33xx *cc,
+				       const char *container_name,
+				       const u32 irq_wait_mask)
+{
+	int ret =  -1;
+	u8 *container_data;
+	size_t container_len;
+
+	container_data = fetch_container(cc, container_name, &container_len);
+	if (!container_data)
+		return ret;
+
+	ret = download_container(cc, container_data, container_len);
+	if (ret < 0) {
+		dev_err(cc->dev, "Transfer error while downloading %s\n",
+			container_name);
+		goto out;
+	}
+
+	ret = wait_for_boot_irq(cc, irq_wait_mask, CC33XX_BOOT_TIMEOUT);
+
+	if (ret < 0) {
+		dev_err(cc->dev, "%s boot signal timeout\n", container_name);
+		goto out;
+	}
+
+	ret = 0;
+
+out:
+	vfree(container_data);
+	return ret;
+}
+
+static int fw_download_alloc(struct cc33xx *cc)
+{
+	if (WARN_ON(cc->fw_download))
+		return -EFAULT;
+
+	cc->fw_download = kzalloc_obj(*cc->fw_download);
+	if (!cc->fw_download)
+		return -ENOMEM;
+
+	init_completion(&cc->fw_download->wait_on_irq);
+
+	return 0;
+}
+
+static void fw_download_free(struct cc33xx *cc)
+{
+	if (WARN_ON(!cc->fw_download))
+		return;
+
+	kfree(cc->fw_download);
+	cc->fw_download = NULL;
+}
+
+static int get_device_info(struct cc33xx *cc)
+{
+	int ret;
+	union hw_info hw_info;
+	u64 mac_address;
+
+	ret = cc33xx_cmd_get_device_info(cc, hw_info.bytes, sizeof(hw_info.bytes));
+	if (ret < 0)
+		return ret;
+
+	cc->fw_download->max_transfer_size = 640;
+
+	mac_address = hw_info.bitmap.mac_address;
+
+	cc->fuse_rom_structure_version = hw_info.bitmap.fuse_rom_structure_version;
+	cc->pg_version = hw_info.bitmap.pg_version;
+	cc->device_part_number = hw_info.bitmap.device_part_number;
+	cc->disable_5g = hw_info.bitmap.disable_5g;
+	cc->disable_6g = hw_info.bitmap.disable_6g;
+
+	cc->efuse_mac_address[5] = (u8)(mac_address);
+	cc->efuse_mac_address[4] = (u8)(mac_address >> 8);
+	cc->efuse_mac_address[3] = (u8)(mac_address >> 16);
+	cc->efuse_mac_address[2] = (u8)(mac_address >> 24);
+	cc->efuse_mac_address[1] = (u8)(mac_address >> 32);
+	cc->efuse_mac_address[0] = (u8)(mac_address >> 40);
+
+	return 0;
+}
+
+int cc33xx_init_fw(struct cc33xx *cc)
+{
+	int ret;
+
+	cc->max_cmd_size = CC33XX_CMD_MAX_SIZE;
+
+	ret = fw_download_alloc(cc);
+	if (ret < 0)
+		return ret;
+
+	reinit_completion(&cc->fw_download->wait_on_irq);
+
+	ret = cc33xx_chip_wakeup(cc);
+	if (ret < 0)
+		goto power_off;
+
+	cc33xx_enable_interrupts(cc);
+
+	ret = wait_for_boot_irq(cc, HINT_ROM_LOADER_INIT_COMPLETE,
+				CC33XX_BOOT_TIMEOUT);
+	if (ret < 0)
+		goto disable_irq;
+
+	ret = get_device_info(cc);
+	if (ret < 0)
+		goto disable_irq;
+
+	ret = container_download_and_wait(cc, SECOND_LOADER_NAME,
+					  HINT_SECOND_LOADER_INIT_COMPLETE);
+	if (ret < 0)
+		goto disable_irq;
+
+	ret = container_download_and_wait(cc,  FW_NAME,
+					  HINT_FW_WAKEUP_COMPLETE);
+	if (ret < 0)
+		goto disable_irq;
+
+	ret = cc33xx_download_ini_params_and_wait(cc);
+
+	if (ret < 0)
+		goto disable_irq;
+
+	ret = wait_for_boot_irq(cc, HINT_FW_INIT_COMPLETE, CC33XX_BOOT_TIMEOUT);
+
+	if (ret < 0)
+		goto disable_irq;
+
+	ret = cc33xx_hw_init(cc);
+	if (ret < 0)
+		goto disable_irq;
+
+	/* Now we know if 11a is supported (info from the INI File), so disable
+	 * 11a channels if not supported
+	 */
+	cc->enable_11a = cc->conf.core.enable_5ghz;
+
+	cc->state = CC33XX_STATE_ON;
+	ret = 0;
+	goto out;
+
+disable_irq:
+	cc33xx_disable_interrupts_nosync(cc);
+
+power_off:
+	cc33xx_power_off(cc);
+
+out:
+	fw_download_free(cc);
+	return ret;
+}
diff --git a/drivers/net/wireless/ti/cc33xx/boot.h b/drivers/net/wireless/ti/cc33xx/boot.h
new file mode 100644
index 000000000000..ca37f8b948bd
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/boot.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#ifndef __BOOT_H__
+#define __BOOT_H__
+
+#include "cc33xx.h"
+
+int cc33xx_init_fw(struct cc33xx *cc);
+
+void cc33xx_handle_boot_irqs(struct cc33xx *cc, u32 pending_interrupts);
+
+#define SECOND_LOADER_NAME "ti-connectivity/cc33xx_2nd_loader.bin"
+#define FW_NAME "ti-connectivity/cc33xx_fw.bin"
+
+struct cc33xx_fw_download {
+	atomic_t pending_irqs;
+	struct completion wait_on_irq;
+	size_t max_transfer_size;
+};
+
+#endif /* __BOOT_H__ */
-- 
2.34.1

