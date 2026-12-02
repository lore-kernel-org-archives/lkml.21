Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221101;
	b=tpItCxI/5LSkU105Pq6xto74UsEME0otCq7YXQwiAOK6hZIJ2Lq5EjUygkSCvSALaqP4
	 Yl8dmqYxxhIfC+/BNeYlkYTwv6MQbyRAFxyDqmv6BcfvhD1cq6Nl2OQAYt17dkjEZ91/i
	 ztg8ILmZcee9shyzwK7sPLZcNXVOxFWglajfZ9/obbXnxPov97HV5lITW2/rS4UwFyvej
	 JZhgJY7Q+23Ee4JtOSMXGfSoigLm8+lGdjdH4ItOg/c76/vJ2THY6IHONVHip9AJpZeEb
	 oeGKTxbNLY/3ZnIY/0iNZwUuJtOCcVoWscqLLRr5En90V1tnKUS1VZchvdx1embmYOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221101;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1VYWmiq3Ekj5BNXnkE7ZzWSirApYVK4gnyzCoiVdzU8=;
	b=uiYUuwDslMpYtPmyOQfOrUQU8CN9vX/wNkCIL2IFZazK81Qh2wSp/BSISu/Iiuc3dy6F
	 NKTuNmWUYx55kjDuB9k34uTsOwXXJDBFDeHm3iArkbxO9AN1FawFWYDKdioaSl44BcUlk
	 nKgOk+hIm15ndxExC2yTd8RzdQypRowVvoJImXDhh2B9MsAzwUwvqfnk9+uhVAwwVSUdX
	 vtymK8ZlIH/9DAdd1FwFuGQwy03Yk3bsL7LV67u8eTyrP7mbb8zhhalnbUcBSbu6mJmVD
	 Zzo0mv9wdkfSrHZSUjTc8IZCEoBwWhKaUNWchU5sg866NQhCoJK+YpTyDqf+5yZfB7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UJA94BBT;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ku23Satk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9255E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9255E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UJA94BBT;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ku23Satk
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2DufJG2777054;
	Wed, 2 Dec 2026 08:18:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=1VYWmiq3Ekj5BNXnkE7ZzWSirApYVK4gnyzCoiVdz
	U8=; b=UJA94BBTTiYDKSrkkC3yFizl9bgV+9QFWuonAB8XNYkUsxVp1K6BqUkKh
	VAer4tNfhZCha3Bk+2ofMm8Va5BLBtEU6lgdLwsWyvhWxJQWAbuTx6JxwxMokX4b
	xBfAaG0xrhe+FlLJSzjhdM77VQPm1enr2dk9886US6FWCuFAjiHFdjePucoJZI9W
	rbGPMcCOeiMJxUlVaT03D6pTAyGMh10cfzobDS5mDh4t1WTOG2G8nTWSKztarVQr
	qJyiGj57ATt15wty8Im8e3MzJt6KqjQik3Pn79O+GMTsihx4/I24Qmrk+9KgjyYk
	41lwJ4cb09LY6fmS/YahUQ5H2Gw1Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012023.outbound.protection.outlook.com [52.101.53.23])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jac6gawvv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:18:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CtwHGwbeMlfXa49K9hwwt7KNmpBaBZEyEVSLNQxpP1vuvOl+BlViESzwVrIA4r6OJDkWaAAmpzWAKXNUROqJyb0PlQqT8E9Nj7UNOg/qiRCIPxHST1x8qawLYeEYrbZ+kd9V7w2LicfXQy8k+cyrSv3zOgdbhyeA6EA+zqUsiMerZWrLVC9iCQQ6Dmg3NEUuwZdd7Nh69tE+twL8CpDR/rpcRYHo5rP37HsRX5ZwOFuzHYMdj6LD0/SxS1BRifjEjXp4rzbWVHU3KSHiKDKxP36sK8uuStb28aiKlyVnQJVHrMMOM683eN1/Ly+qZJJ48fbTeiD9ySpBaVssh3XinQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1VYWmiq3Ekj5BNXnkE7ZzWSirApYVK4gnyzCoiVdzU8=;
 b=cipcJ1cYraVeNzm4pIjgVjkjUZj8zBa5sKNJDOpB83vG9L17pW6n8uk3uXKU+xD6SuUB7dAdrSMBcjjkTeLzqza8I5irhg7qFWpmTZNiNygu72YsVOjhU89ViCKWgDTu2FuH/b5v2UdUhVGqlRXYu/c4wbk9tEWy/tIChVw+MG+azQo8XHeOJ7FYJMt9pWw3mVJeMzD7WMPOkRPlHtGyn4OsKY07Nf1S4YJHHMEnMdEOIBVuOQ2DQhAxKKPe6oqGK6Cct+qrUm6EdgwwcooMCI/8HNpp+5sre9Xs08bR4+ha5/d99N1Cqk1DJBpuwHlMlKYiZ1gnCibuxvSHNoMp/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1VYWmiq3Ekj5BNXnkE7ZzWSirApYVK4gnyzCoiVdzU8=;
 b=ku23SatkGXLOGRvRFhafd4VpbX4jEbT3RGg51hyZUw74lF8dm0kNLEHQztWt0Ia80tfvTcgz+EBJcX4D6HZ4HEPKuLFQ28V/xvXN0UBNV3HAOpYTIAMOqIIDHsh1OV7Ptq+zcj8N/xnrYfHQDpAxqjHViAIxuvfxVlqLWmjrIEo=
Received: from BL1P223CA0010.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:2c4::15)
 by DM4PR10MB6694.namprd10.prod.outlook.com (2603:10b6:8:112::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:18:02 +0000
Received: from BN3PEPF00022BBA.namprd04.prod.outlook.com
 (2603:10b6:208:2c4:cafe::6b) by BL1P223CA0010.outlook.office365.com
 (2603:10b6:208:2c4::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:18:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN3PEPF00022BBA.mail.protection.outlook.com (10.167.248.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:18:01 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 08:17:35 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 08:17:34 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 08:17:34 -0600
Received: from [10.24.50.209] (uda0490799.dhcp.ti.com [10.24.50.209])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2EHVeY614609;
	Wed, 2 Dec 2026 08:17:32 -0600
Message-ID: <7d3e9a7b-125f-493e-89ad-1c9142de5576@ti.com>
Date: Wed, 2 Dec 2026 19:47:31 +0530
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
Subject: Re: [PATCH v3 08/22] firmware: ti_sci: Combine xfer allocation and
 transfer functions
To: Beleswar Padhi <b-padhi@ti.com>, <nm@ti.com>, <kristo@kernel.org>,
        <ssantosh@kernel.org>, <afd@ti.com>, <vigneshr@ti.com>,
        <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        Praneeth Bajjuri <praneeth@ti.com>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-9-b-padhi@ti.com>
Content-Language: en-US
From: Sebin Francis <sebin.francis@ti.com>
In-Reply-To: <20261029181147.266771-9-b-padhi@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBA:EE_|DM4PR10MB6694:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c8fd4f7-15be-437d-4786-08df507f12da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|4143699003|6133799003|261009223027099003|13003099007|18002099003|22082099003|56012099006|10067099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	ELt6Ho08mwankfQiAKNx/iKB77LeiFXj36j27V6XvFA4W5BOc9e0OhtDKEeF5PTcvi7AfsvSRfePEnKegyktMfb6Pi3PQL+hZAuiIsx1O3r0GwdCRnSREwuTynTAs9S69/7+MazseAXKjPfnu68BrhV/zId7hux2FmDRLOrw/z4KBGHsOZBIhagRfy05UrHEAAvMxTLbkoU4lOH1hB7yjSr5cDZuVi4IAgyhX63oCoY8cnLAFLYSv8s1Dq9jeEIPursQmV1lQDiUualajX+Joivc3aESFVmLiszKhD+8XlNvNMbRPF5Ln3maYkBPevOb7AvCFxWEjHW+kNw+HJ2ClhmVXzbZpt6P38Ig7uPggqEqXWMmzd+dUjH6XoF5c/69ucBZWY00+1zdprqDUZCdbzeDElXKfZq1dFhXQyVFEhfZELXy7343345WIWOwKZNhncZbrqWlPNpL3wWk17HI0/SHUM2bo43VJXIIg9c9Yyfn0uKxh3yUwvkUchgDLhvIf2Db3mJm2OvP683khAVVSGtgJEiDdzdPeIlpyS6NZ2aOUSjHVR/ytscJ1cW2fXWSoHRkhSQhwN/4ogoGY9Aq3/EnhxQ3qSPajs/rMY5E99LcCDCsp4NIZRZykkrYYkXUqG1/Voj3ZsdxpyTkvLUxrW29S4m2Cp2WWM/Xx4DN/MQ=
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(4143699003)(6133799003)(261009223027099003)(13003099007)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VF/QgH/r54xG52w7vCQUGBjUkkF0vfDFSJSCZWFnSweHgbRPfKBxhXQ3Fr3Oqb2Ia1tegFPulQr/o4ZCLCRretJmJ1hWiP4FT4F2tOUvYYN0wgWuQ3HdsJXA2FLkjIpWEOdSn98DgO/8Gg885zLScEOqhUIZw0lStY0hXIo9sKod9Xf8aBGX187hB0X2jRo//eeObTBxwfcclSdvJrHkbgDc++qSBCYhNtlL5ejVBBQAoC8f7YAkigOP3P5Ia7giY1vk+z1TzPwsEWZrcKSAAmm88KE/9m26baEVVeZ+QkuCrMrdPAeI0YgqP/e4450tz4mZNmxl6lTpif6Ae6PnTbhSLM8QdErc6ks85R4Zp1cpMhk7R08Vtty1a6J2T2e8/O0GYt+8nKFGg9gB+NeeLmnsD6o4xlHje+MVVPeVwVzeq3SvJFj2uox/OBGq5sQA
X-Exchange-RoutingPolicyChecked:
	cIsKEWzVRtJpIyxMnQ9M3spd4LEtrP2sDHmlcE4cU5hBvUt+5OJlQO9hqxjk1kBXpVSeTCsOFEsBbDYZDhRJNO/Q5OfpvhuptLcHLdDwkDHqGrslbJu0X7XDtZzIuN7+hVT2Ci0BfnLlilk9CbhtpEN9727nL04UjHtjlfQtP8HfpKVt+rvkZygs19wA2TZnO01rgQw9WoVQHR0DCQtiQuORQkdF5H1Jzo/OH6DBUVDV+t5rYjLnH/lQqaz6zvPOy74ijBVkA9fnIJMCzECvHysSuRTWvePOYamW3i+JGibeDoWMPSK0cA10qFEmd5asfl/cH7k+4ABBLnGCk+8D4Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:18:01.6018
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c8fd4f7-15be-437d-4786-08df507f12da
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6694
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXyDzw3g3rsQwC
 kt/jprrtTAx9zxfvD6xjmJHbpIxpk0DAFExe/QZVuHnpXyAJ2Rw82JIfFUDcvey9+36mSdXdW48
 1IbFy2tXsdztD7imCaoD7J4FD9nsXxs=
X-Authority-Analysis: v=2.4 cv=OvzaWC/t c=1 sm=1 tr=0 ts=6b1028a2 cx=c_pps
 a=ubW7OWQb4uJshPNbXurJQw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=-Q4clZVGKXIphY9-Hj4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 5Dego379vUpEmYtromTvv7K8R3hkJShQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX1WxA2VYQA42K
 JKxIdKWykbO9v0hXwab37VyTIiYr4Lu/wkiNevjX0K9xDP7A7/gFB9sfjGv5z9WB7CfRcRo/Xng
 FBNhvZJBySUFcXuQ1b7yBRDD2rCu6GOzGwuZueAsypNRAbbd991HWnwoh017FUC6R891UeW62b2
 tYmqWUOSGfJhBUnmfk+G2/AxTaAFsfLAZ4Jp65F5YVkAHLibZxPvYH0JVkESO7GzGFNeTmJztm1
 /oOjaTOMZcY/GvUEgDW8/ia8wRtX1+G53JIqPHrIzNwYX0RUyd93qGq8nyjOMJBNHNf5v03yepR
 sPs9xnXgJ+kOuB8FNpecUOpMDOOiLcTFy6WRpTKQ8as5xV6427Z2Sd6h3XrozIzsFkJTSqBDW/O
 FkMw8zclCgTdtNBAgrH6e9fkqgWXGH0VaJo65bVvY4dlazxByBSLLytqHGM4OkrDxXRInstZP3O
 wnDzO2bv7PDOLcSMVwA==
X-Proofpoint-ORIG-GUID: 5Dego379vUpEmYtromTvv7K8R3hkJShQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

Hi Beleswar,

On 29/10/26 23:41, Beleswar Padhi wrote:
> From: Andrew Davis <afd@ti.com>
> 
> In each TI-SCI message function we allocate a xfer struct and use
> it to perform a message transfer. There is now no reason to do these
> in two steps. Instead make the ti_sci_do_xfer() function do the
> allocation internally. That function already does the xfer free so
> it make sense to have it also do the allocation. This reduces the
> complexity of all the individual message functions.
>

The error check that you are removing `if (IS_ERR(handle))` is not done 
for all ti_sci* functions, is it intentional?

Functions like ti_sci_msg_cmd_lpm_wake_reason, ti_sci_msg_cmd_query_fw_caps

Sebin

> Signed-off-by: Andrew Davis <afd@ti.com>
> Co-developed-by: Beleswar Padhi <b-padhi@ti.com>
> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
> ---
> v3: Changelog:
> 1. None to this patch.
> 
> Link to v2:
> https://lore.kernel.org/all/20260930160607.2674980-9-b-padhi@ti.com/
> 
> v2: Changelog:
> 1. None to this patch.
> 
> Link to v1:
> https://lore.kernel.org/all/20260929201746.4078803-9-b-padhi@ti.com/
> 
>   drivers/firmware/ti_sci.c | 487 +++++++++++++-------------------------
>   1 file changed, 170 insertions(+), 317 deletions(-)
> 

---

