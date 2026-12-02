Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222455;
	b=y3fsP07ThVOuuQslMK1UWLTzPkX/2fqPFzP4+zo1Do7vdsRCNs1how6VLHr1oor1ejzu
	 9Cf4HokXaNPKEalZwiorH0JTv5Xg1VcYmByTaaSN8sOD+pwN4PpEIffeNUWj+PtVnQ+zU
	 j0IbcDfD+llRyshFDbl3j4Naoj93zr2yzN+0evaqqxJvhR+Rokybr21y/FFZJWg6ccPMj
	 BDS27duTLVAGPI9resRKmbRFHhxV2N41wOxt5CZx9M9CkSoOl5Q9P/HSloX9GyJY2Z2vx
	 OOOLBdfezXnGfiZ4KVuAbKN7JRJZjOLanJNPQCDM1GK/rWXMSpSVD9egF9Iwp+M7C/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YtFvZsww3XUzZc4/8r9wCULmE8TksRJw4OqIg5LGhX8=;
	b=BPBmufXvrA2RvFOEH9+Hkef/x0gZ+BTXziXbOnKp7FZKOrPsNmRxRLrySeC5Te39Rnob
	 QYHnxyM1FnvMbuSXaNaj5DpRCdNyeN2Rrgyh4cZ+z28HWCT6rnBHOgled93GInK8lOR9z
	 lPMW1GCNzMzZ+PAOVAFjRwaaZskbYHfM2eRTa1p2CZ8peEkQ9ju6Jh3Bn+itvf70zJfB8
	 XGSKR8AK4GYuuBNyYUcPIi2hcl/OyVmCpEcHS0n3ESJJUq9AKA2er23qwJFlAX2GA64ei
	 7r/8mCiPY0mpulCrHPYI6kLQZVDtHPQiOlbd5bUjfWCeZPkZL79sXTSWu7yidk0bkpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YIS6YudY;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=TEuywZjZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA96A606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA96A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YIS6YudY;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=TEuywZjZ
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERjtc3684269;
	Wed, 2 Dec 2026 08:40:48 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=YtFvZsww3XUzZc4/8r9wCULmE8TksRJw4OqIg5LGh
	X8=; b=YIS6YudY6BvxOHuBArkHhQcCelwtncaaNwjP53EHFdceMllTDJkgrafZI
	sgJd3oe6hilgFgLslcKGrDu8SZAJwErNByXdNH70eaXBweZ/MU5pJfjygYllt8Bl
	0hzCdPp1u9/9kN9agywl8CYS6JJ1fjuaEhKrJm5T/Tk8Z0zvySRQ8NzVwcP2n6t6
	CuA5MGxcExFa4GiNFh2shC2YvB50WDGSZenZFHt0vZKlYnUG1Ar+IaFboItkh4BX
	ML9b2QjFTcvPFQWMI7znr0MHWfiFgXqH99bWxTOlpAExpA+wI071OHW9KXZzI1FI
	VyGUgtGMwTSI4NQ/ekq2REHnY6j1A==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012000.outbound.protection.outlook.com [52.101.53.0])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jagk31k32-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:40:48 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pz1C6DUFLzz9K0/5cptQCY7KbRRRWM8bNpIlXIggmOxVwStwoqOgDBosBiQFTLN1VWliyEdYv3T7U7cv1ChYm/BnKoH/Rt0v6wx1k7Ue/T1SuXsAXh/Cgcwmofi47mpFMycerMBWieVc0YaT1l6gVoMRUjqX9odCYeg8cB58UWNHJdQzLX5E38l6g57shxa7kDlbBBRldJkICLrerOj43PWKLwIohHhSihmuDzm4u5EXz4uB2jdnwYwXFUlundr8YhPX6K5pNg/5pSI0u0fr6uh7nHJL/g8MTA6s3rW0I1Aop1KAf4uL7WLj16cD6qYIPs79PWUnN16KdMpaG2ovVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YtFvZsww3XUzZc4/8r9wCULmE8TksRJw4OqIg5LGhX8=;
 b=ZaL6yVUSdAbz9JiNlttHe3MUiXiMclojmy1Ff3dRk7UzVVlawS+Ooj2Bg3npqhBlS56St23VonzB504WaKbi7tosIe99abvUpud9ElW0gDEaiV6o3QNDl7VMf7bw8ewrW36YCz8eRuhywxmh87HwKwe4g7TCEogNAMp9KFucWg1NcuGZNSn3aAus76C6qFUQD74R/eEUYR/p2+/DW1x2pj0QFve2x2BBiRHma7n9k7FnzApOu4U6om3KlGN9uRjnze/Q6pTb56/zX8DSSXeVraPdoLlxxJma5xrWa7hZ8z94sBJGZwAwcgg8kdefqK4PsbVFv6/DD3jN3hsH9fsPXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YtFvZsww3XUzZc4/8r9wCULmE8TksRJw4OqIg5LGhX8=;
 b=TEuywZjZNMJh4bgHjPayZOZcPHEsrzR9knaS1C/G3ScZAHE0cG3AzkYgymcyN3xndtrD93IwZk5nreevosnZKjtPiRy5zYPud2xl8uH/w3heFQz3TDzXZmQC/IcqLT6yyrwkrAYfghsvAItV2kwYNRgeSz75lp2dP90nmOxeBKQ=
Received: from BN0PR02CA0053.namprd02.prod.outlook.com (2603:10b6:408:e5::28)
 by DS7PR10MB5136.namprd10.prod.outlook.com (2603:10b6:5:38d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:40:44 +0000
Received: from BN2PEPF0000A990.namprd04.prod.outlook.com
 (2603:10b6:408:e5:cafe::66) by BN0PR02CA0053.outlook.office365.com
 (2603:10b6:408:e5::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:40:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A990.mail.protection.outlook.com (10.167.248.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:40:43 +0000
Received: from DLEE200.ent.ti.com (157.170.170.75) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 08:40:11 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 08:40:10 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 08:40:10 -0600
Received: from [10.24.50.209] (uda0490799.dhcp.ti.com [10.24.50.209])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2Ee7qA1597424;
	Wed, 2 Dec 2026 08:40:08 -0600
Message-ID: <1befc3bf-352c-4ef9-bb35-ef7087760297@ti.com>
Date: Wed, 2 Dec 2026 20:10:07 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 19/22] firmware: ti: ti_sci_clock: Move clock ops into
 its own file
To: Beleswar Padhi <b-padhi@ti.com>, <nm@ti.com>, <kristo@kernel.org>,
        <ssantosh@kernel.org>, <afd@ti.com>, <vigneshr@ti.com>,
        <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-20-b-padhi@ti.com>
Content-Language: en-US
From: Sebin Francis <sebin.francis@ti.com>
In-Reply-To: <20261029181147.266771-20-b-padhi@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A990:EE_|DS7PR10MB5136:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b01e101-b6d7-4dbe-1cd9-08df50823e57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026121527099003|261026140227099003|261022113327099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|4143699003|22082099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	aaAf6JCOC/29o614577ZxxkSvKuHvEA2shq+RR6wbT2eoZU/gDawOT0sz5/z5N/FNBhxG6ydaATwP8FIiVoqiuHC+FHZpCgOtJ30kbVUN/XJdzIRrFl2oBUmvJ0i93bM1LA2+K8lWsIVFNjMC+WN8jXc0QVkFDBJM1GPTO4Apkw0jLZVQFbX3oC9IiP5w2POLCaHUJhSk8kLTWY7XWffEK3NFTu3/NCPrCJiRRiegk7H+8YF0X/jnHdLbm5AM46g1iJrNPt3aYyG89kEQRwmm2d6k8BaAmcZcC2biZppnLY4A6Z++phDOtCUSzz4zcUjcae/s64xbG26iQw0Cif+hnn5/XAvASulhIlfAHRMTvXPTBxWq3FxN2h9GHKTk6a+HlD0HSYYOdciZPMj0Od60mRNA1+jBhSshVuwl5PRYFyGHJoRobDAyNAURLzb4g/dIGc5pikZCEvF7rbSX3WYLLHLCTL3u/SeB/Ub3XwfFtocjOJ7e/8vHJG+jrAXLBL48TF+RVNStE+RnAfW/LyIEVUhVbvOoyLJKTU9W45SzdcnCzz3Adc/0lQL9TQBqRSGvBAZBCtFdKOcoUNBWhxdjiGPjD29mWDR3Q+dxWhJ7KQUgrhMUmD3EfitPj3NYn3LRm1ybOV5xyj/eKFfBU5niA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022113327099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(4143699003)(22082099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	h8oZpKhOx3UrZRha2F5Cl9TN0MNUoKB6VA/ZNeepBSWide+xyheBAfTb+51D7F1Figo6As4e5eHr+uJaFqIy/v5/DUWBCJHQTWLpOCmd1rTDuk+u72pih8utw9OjsV34+Ad44+wJF/Ytd0rWUexBBzUEjnOBzZd591fkrgZEPEN5hh3NyjtMELiUIIMB3XTwcOWhT916cPVNTcH1hM5Ls4ECKRWQwOt6ItoW3Sn0nfgIDzAmyMHNE3ZNQf/LDtavc23VrW5n3f+T+gFbwBDr1HG8Q3qCrJxkViA/ALJ/2N+1FMpObEPU8M+wgoIf9FWrtPBb0OjYBmZVl7cxdNOarm2xzsEppRvaFBcmb7cae65fBrQvj4ebZJhHi2XjDAhwvyiFA7PXU3KKIcCuFBTSUlZaonhyfTYba52XWwt6RZ77mEXymHlJkcy2YoV/3Jpv
X-Exchange-RoutingPolicyChecked:
	D7XCu+wM2FaqVQCTzASHD0c610FS5jicsm3U3kYFO8wtxhIDIEvTxW2ax949WMoBHgt/4Usv9OFH+nMGnk3C9w8bJcMH+OAVKE5mR8tORWvWmloJcafM7CVFPkXJHV8Rg5g2e3yRBTMW/EAwgO45Sx+pqHWwcLprzhfiCWwS3YPLmQevE9LHqIoHgI4nqE+P4PM87avx3dmmoxtN2GtH390ubl3/FMTsZk8kYwgNkl78Ua3kuU1/SBAgWn5WiB3wSKNGVH/uukR6bzTX0MiFd1o5nfvMyhieebrJPeG5YDSADvlgNMTPlfxohg5gwKMi7zLJPtOB4E5aAfNWAiFWKw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:40:43.0594
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b01e101-b6d7-4dbe-1cd9-08df50823e57
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A990.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5136
X-Proofpoint-ORIG-GUID: zHEhZYl-oEl-a2-tz75jTuYwv-tXwbvZ
X-Proofpoint-GUID: zHEhZYl-oEl-a2-tz75jTuYwv-tXwbvZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX8B9UMp2snfUe
 GukPU0R571iaz+RRtCrPLRkHS+UmywwK9EpEYaaI+nPl0rWecX4y3XL803h/Dtdw52TeN+wRQyL
 CmO723AqL1pxnjU+g8ospyb1emJ3/D47WORbaS3Bh1KisZ7cSe/EKScCiq+ksVk+Gn0alkihFli
 lIth4AokTdGIIllcpQE2kVxTFWeMFM04wgLzwMltWevznuEK5EBu5ZDLL52+pu3k5cmg+s2kIkb
 wHCGHpKiqP/JUGrxGKO5vH8s0s6ELaznP3fqGu64Mk+ryqbwfuUJJcuoZr9gAnjnouPH3vpkFbm
 U4YVFRXrs865vXZ4f75mzteWbToDHhBgCChlrHFjY6Cc/qdL2cL0jgOR9yacBq7RyZiTdf52dPN
 1aSjc/u6ygNfXdYgPC3DP04euCtTz9ka6ahVyEju87QaEjCWxLQh/LsizTS5HEEJSlAf7YNgA2o
 IAbHlO7CUj/IzKQHVZg==
X-Authority-Analysis: v=2.4 cv=SugFe/O0 c=1 sm=1 tr=0 ts=6b102df0 cx=c_pps
 a=0Za+SRInewOPUeHoNPGlYA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=_GXXOyFNdzDQC74iQTQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX5puPZIG1Isf8
 2IAgSDtVrj5rlL/pwoXDBC/X3Iww5VZ1DLl/J05W4lHpdBPLZcn4EJ1AQ3CbyH8fQifqb4sG/bg
 cgsUmoUbPa0yBJQU7rF885FjT9h8kQY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 suspectscore=0 clxscore=1015 phishscore=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

Hi Beleswar

On 29/10/26 23:41, Beleswar Padhi wrote:
> From: Andrew Davis <afd@ti.com>
> 
> Extract the clock operations related functions and services from
> ti_sci_core.c into its own file. This breaks down the single large
> file into smaller logical files for better readability and maintenance.
> 
> Signed-off-by: Andrew Davis <afd@ti.com>
> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
> ---
> v3: Changelog:
> 1. None to this patch.
> 
> Link to v2:
> https://lore.kernel.org/all/20260930160607.2674980-20-b-padhi@ti.com/
> 
> v2: Changelog:
> 1. None to this patch.
> 
> Link to v1:
> https://lore.kernel.org/all/20260929201746.4078803-20-b-padhi@ti.com/
> 
>   drivers/firmware/ti/Makefile       |   1 +
>   drivers/firmware/ti/ti_sci.h       |   1 +
>   drivers/firmware/ti/ti_sci_clock.c | 553 +++++++++++++++++++++++++++++
>   drivers/firmware/ti/ti_sci_core.c  | 535 +---------------------------
>   4 files changed, 556 insertions(+), 534 deletions(-)
>   create mode 100644 drivers/firmware/ti/ti_sci_clock.c
> 
> diff --git a/drivers/firmware/ti/Makefile b/drivers/firmware/ti/Makefile
> index a3a056eedd9a5..c4233542ad57d 100644
> --- a/drivers/firmware/ti/Makefile
> +++ b/drivers/firmware/ti/Makefile
> @@ -1,5 +1,6 @@
>   # SPDX-License-Identifier: GPL-2.0-only
>   
>   ti_sci-y			:= ti_sci_core.o
> +ti_sci-y			+= ti_sci_clock.o
>   ti_sci-y			+= ti_sci_device.o
>   obj-$(CONFIG_TI_SCI_PROTOCOL)	+= ti_sci.o
> diff --git a/drivers/firmware/ti/ti_sci.h b/drivers/firmware/ti/ti_sci.h
> index 79f56699faf29..cce59cac35ed6 100644
> --- a/drivers/firmware/ti/ti_sci.h
> +++ b/drivers/firmware/ti/ti_sci.h
> @@ -1566,5 +1566,6 @@ int ti_sci_do_xfer(const struct ti_sci_handle *handle,
>   		   void *rx_message, size_t rx_message_size);
>   
>   void ti_sci_setup_device_ops(struct ti_sci_dev_ops *dops);
> +void ti_sci_setup_clock_ops(struct ti_sci_clk_ops *cops);
>   
>   #endif /* __TI_SCI_H */
> diff --git a/drivers/firmware/ti/ti_sci_clock.c b/drivers/firmware/ti/ti_sci_clock.c
> new file mode 100644
> index 0000000000000..f266522fb7d08
> --- /dev/null
> +++ b/drivers/firmware/ti/ti_sci_clock.c
> @@ -0,0 +1,553 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Texas Instruments System Control Interface Protocol Driver
> + *
> + * Copyright (C) 2015-2026 Texas Instruments Incorporated - https://www.ti.com/
> + *	Nishanth Menon
> + */
> +
> +#include <linux/errno.h>

is this required as the ti_sci_protocol.h includes linux/err.h?
> +#include <linux/soc/ti/ti_sci_protocol.h>

Also is this required? because ti_sci.h includes this

Sebin

> +
> +#include "ti_sci.h"
> +
> +/**
