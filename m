Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315706;
	b=Wn+Oa1DsB5tB6BZlptZbNRUlf99/9SSUaEQhxBER929iU8VBy5K8qoJbhan89kZvxp9D
	 Ab3DK95h4zSvJh7WC8YD4RguIykqAGnvf85pelBNHln7QW7HNVhO9f4Z6RMJwMsfZ/TLI
	 xY8aTKpZzcFwdhwtJVfbVP57LWaw50SadcbmFadHkjf5YS6WyaVLFnoMnK7xXtVM5y834
	 M3m6k02sskIJXhMNcGGHvq0lxwl9I1P6iakaHjUMDhEME0xzfpD7u8eDaarqEUwZOYpv8
	 mAP8jCENdw5Jfd7afLdbBQVk6G/H43/HMPofkLN4YonYTseoi9gaODSP+LWeKdtPEWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315706;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=G5498znFhV4GPgB43h1aKZpN/8A6gv2uaO6+uU77GmM=;
	b=c5vQOEZtcYNbHtcyp3QvJSfCb3VliaCGtOs1OMWTH+79ExfJRGpU/spDOmkYbbTYhJZv
	 9xMZlk2CwDPFT/ml4moCyG05P+ZdN5bdOKsILtBOJ453GalXgf4Z8sBzuHoMuWSgVLsGR
	 g8ROIcfnj1lAYUoxZ4vUTkEy79z5LZOzNQQaJmfn2W4EYWg9PZYm605X9Ox7ZaaOFaSzp
	 1wselZoumixJHoFa9sQrUikXdxJS0PB7DCXWn+eE5KAvwL1qwWMRQru4t+E/LLQZ3f18m
	 pzF//Hi62tPet9Hds8/srGTUzIM0+QWvy/BydHXqxT5mBRQ1r1xUDdillsTH3NtuOnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=HGgmwHb2;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QhfmlACK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C022606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C022606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=HGgmwHb2;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QhfmlACK
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B3FoJrx2130357;
	Thu, 3 Dec 2026 10:33:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=G5498znFhV4GPgB43h1aKZpN/8A6gv2uaO6+uU77G
	mM=; b=HGgmwHb2zTFuXWOuFwGMQLQ56e4alMcdWvRqpYX26PwuI269/YUBu5Pir
	ZVTacsjHX4qNXV7bPUiTWBwIuFL+bKrKv1zy30FuXRKRgXLKs1v6rSIDmmTdir7P
	6ZrYrVC55C8AwK+QFp7lQdCFtoAjBBc270k7WvB3saqteVoJ9MPvbvXsO85abzS1
	ys5njxLJZNtmzKf7HK70HK/uT5sBJSzPNTSrOB4Y6SO4OyDWlcygFjwuHYoL4N1e
	T5F8jF5wFUV8P03jHe1aM2xCrmSBb308C9GGJdNZ3EvYGTjUKCL17Llc8AUpeEvX
	oWhinml67KKBhuxEwd1S87otSdyCg==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010034.outbound.protection.outlook.com [52.101.193.34])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jb1nebgt5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:33:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BLAag/IjjP/KTqY8cVnMjfiQWRRkfviktleUnHNj7+nH9w+4lwYKRHICRqFrxuJXlfIc6fNNOXrVv2OuQy9U4Oqa4W9E8Dk/kHEGT92UmUpZffD1GTwmNA3y7HS6Nt5WRSfUvY1y/LvOKNOJG6zsEAN899OuOwhdp7/FNfxbPZPff88AN84QfAHC29Z7UryliZC8jev5Cp22I+0cSS5+XgjNroVwmBGzYJhv/ZKSVBkah2vml9luw1jRPF6LGRkda39AKsNlfuvHt5kzgd9S2uQTw2a3j2mEhaVgNUu+N4PKQ/bjKzP+RDnaT4xvDXGrFyhY8yPC1XCgkbJc3UOyNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G5498znFhV4GPgB43h1aKZpN/8A6gv2uaO6+uU77GmM=;
 b=SSQsybBnRVNZqqc9NJBO4+IQoGRjUjW8jckD+DZFM/h8HMR+BbrSMm3T1Yyr8i6QqSf2Xz65fHomHsVeiUU8DXfNErK27wXT5XarbRzQfd1hmjdFx1eEhWT/O9HiDfK5eV1/m+ftp9d9i9L+4Msy49rdFNa7Gf1UiNQbW+fH8xf4Dvn9vcTr8e/srXPDBhPvSg6ehf6yJhoy+uCGuiABKTv1oZ6ebTEGU4ZSWevYS0iKDqp9yztTiwGH4XRgbYUIFV56d4jyVyfREI9jtcSDNCWD9hMEFOuRDssDd4NtMN6/5sqC7H6JbkMzvzgg5idGfQT/hJaaRJGKeL+mXwl8SA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G5498znFhV4GPgB43h1aKZpN/8A6gv2uaO6+uU77GmM=;
 b=QhfmlACKoYlI7M0UzoIlBBhpeHajJ9LdoJnVpDaVqT68H85DwgYD+rsCHqZl88E6uTkZ7odGNCIpY247MgS2ihJUMgSl5UA4gBJZt+1nAr8Sxor5eLZwWwKaJ4H3r04lTFvUHxh+hDg1L4n3crQwPw9JC/nJBU8h1VkM0ffeJUc=
Received: from PH8P220CA0006.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::7)
 by CY5PR10MB6011.namprd10.prod.outlook.com (2603:10b6:930:28::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 16:33:03 +0000
Received: from PH1PEPF00062F23.namprd02.prod.outlook.com
 (2603:10b6:510:345:cafe::90) by PH8P220CA0006.outlook.office365.com
 (2603:10b6:510:345::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 16:33:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH1PEPF00062F23.mail.protection.outlook.com (10.167.243.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 16:33:01 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 10:32:11 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 10:32:11 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 10:32:11 -0600
Received: from [10.249.32.128] ([10.249.32.128])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3GWA3P2959438;
	Thu, 3 Dec 2026 10:32:10 -0600
Message-ID: <48cd4ebb-ed92-4c67-9c1c-65a38ffe34e4@ti.com>
Date: Thu, 3 Dec 2026 10:32:09 -0600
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
Subject: Re: [PATCH 2/3] irqchip/ti-sci-intr: Remove the interrupt domain on
 unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, <tglx@kernel.org>, <nm@ti.com>,
        <kristo@kernel.org>, <ssantosh@kernel.org>,
        <hayashi.kunihiko@socionext.com>, <mhiramat@kernel.org>,
        <ioana.ciornei@nxp.com>, <alexander.stein@ew.tq-group.com>,
        <maz@kernel.org>, <lokeshvutla@ti.com>,
        <yamada.masahiro@socionext.com>, <robh@kernel.org>
CC: <radu@rendec.net>, <linux-kernel@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>
References: <20261128-f81b700d6c-u38-0@mail.sdu.edu.cn>
 <20261128-f81b700d6c-u38-2@mail.sdu.edu.cn>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261128-f81b700d6c-u38-2@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F23:EE_|CY5PR10MB6011:EE_
X-MS-Office365-Filtering-Correlation-Id: 17827028-4544-46a6-ec6d-08df515b1923
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|23010399003|1800799024|4143699003|261009223027099003|921020|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	DMr22szJGeyqyuaZ7yK6fb8AnpCJOmcWmymfVpAjD4MiUh53hwb4MXRBOCYGkSylmCRJWnoLSAX11ZwBrZcvXkF8E1+zgK4l/Pjzz6NiORn0D0jBxOCwD46NAycsxJrUahZI2JmKFWz+a7JZrKrxt5aF4kO4GA3G21VQxj6ND1tae4qGsH3NAR8PTQJyOAryoSMCFsl/THEeag7BpxHvJxAyUSBBpeIdtK5EvzuCjoAjdQ/WonYeXJCLR2V/7sxrnzyKrGTVL8tvaH57As2Ekv08EpaA7AVHpV1iO6CQsSifZ9+kcv1ueyBBK+jkVQ5Bs+etBFDFrHoDX9PDDPUxAVDBDfJALGEz7UQgiTYqwgD/hSzVb6t72/3vmwy+tR0WOgBdqHeuNodz1uz8JVbdOIeFAt6f50h1AT4CBioduH8bkYVc7PssncIa6uOq3jA8Q8Q8iKOPNdwHnmYm2ZEHicP7Jrl84p4XKqmc0KKR9tYoCSVhP92MlozMSXNAXcDi5Y+gKzf7FcCVS2E35iSzs3j5tWFXh+rfCsGWg2otf8KyqJGzCQqPmAD63cG+19TtbJzXAucFCUd5Dpuc6gdhM32X1R0/opCcmPxLaR+JFCwYp1yi8d3gqBTcm5yH8MdVp7yAH+NF7jrkSSuRyf6rrmKOvWqPiQDYvOhQt1nhsqcjUqcybUm+ICgDe+QM0mHiAJxSVt3W13+mTwcMbw2CadiZbccYly+p+kqfr1coq5ZUzoFFuuCGJf6ZxI5BIHFu
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(23010399003)(1800799024)(4143699003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cw8MLxOaqEij5GmByrNLR6cDWq86zy2jbfU9SvY2LYcG8oJkae2mls3Fo5x+V0d3Lt7kfj41rRAYBF5VhpMTjNk+iIm3Q9437UFv7uHNKyHcv9h/wF15DJqK3ypRk0tRdes2yj/evf8UaHOB21y+61MoPL55nohJWhaunNHW5VImVMT0n+PF1XohUj5BJnRUxJo0TH1TXDgb8O8GBIoknlAA7Mx5mufDvfD4zDc5QyxZwWZYoKah8WU3osr9NmxLbuXKFQasknzEcnEn/g9ZjpRfQSUV4RKk8zKXsgZcnXIzGxoIue7AjzC9Es4IjegcspSSzGTs2ugOxJy4ObFpfJHs6wyDtdx+O4cP/KxDKUbCwHyO2evGxZpEDF6h5OhHoYB5Qvk+1wXY6+cumAq6/VKVmahiGqC5rxV23xHYlTb7Khtd7SeeLLY3OTm2vDbh
X-Exchange-RoutingPolicyChecked:
	Z8FegzVx6LUQ2DFmt3MiyGPTozdWJCCDHchSn4flAlrfXJ2KoP7DBu3KmkRPjEydP1xwAAG84kOVZm9ITwwiNpVwdzyyNSMMqnMvEuLp95iHlHoONVRPjYZLn3jzAC4wm06eVRDNhumEEpEuU+zOWexPwWKCJ6oxbOQCYbJwrygbvhs8mHhrSqZLQQRLnuroyTj4SN0Y2Ui72w6NKzDTw0tfuyGBZZrUUoekcFY/KyvW3Ep0TxUCgsJrDY3ZXywlW4f/y+e0iMuPpO9xozJlUjpS/+rspmQM22sXbbpavVRnMWdbbL0fhAHVUejNEMRNioAUTRiH6zCPB1pnvp8YuQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:33:01.4505
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17827028-4544-46a6-ec6d-08df515b1923
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F23.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6011
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXx1cTfMLLWVow
 lQU/7d0+h93qwJ6kvYQpRyARkVDNKM5v4e6wd8zxlAuxKd9ZcAUO+dQNBtlKg2aMeaW37pJOtrj
 gsEJ7F8dXUCU5IO9vpG7yuZmWTXDVMKRRY5BSHUrHWNPTc/UM3lEdRy9S1zdUfx0ZNgnfUg5kaw
 d21PhLgmzCgp3amrPd8IwVgRsvlEjWdtBbpBYIhrEVT5r9BcpoHKshiycCGXLPe0j8hgdArOS8H
 eu9HADODD0I4B6Ms29/6o4f9XRRu+wdQ7HRfw08g4n+mjVgXkNSNYv6HalCzg+Iz/vpdDIJtky5
 DclB3HLdQp7rYtyKrh61elwO/AYN6XR5L2AoUn/cFGkEkhyIlzKBn0o6S5joK1IHW2P4e5F1tkU
 6aKol9flEKhSrjAS+OojEPbrbxszE713NAB9Njs0Sd00yXyp2n/8kJcdQaPU9sp5UV4wV1Fg7TC
 IAx+25QEbjFM/8RahtQ==
X-Proofpoint-ORIG-GUID: ZO5XxPCyXYHa5GBskQDshrrzFpOYg_qM
X-Proofpoint-GUID: ZO5XxPCyXYHa5GBskQDshrrzFpOYg_qM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX4B+Vy6IOhFdV
 H6rgmACe9PJ2ImNCfIc+P2um7+fe5nhlHQe3OhrXwKeK90J/Qjs/0FdFOuK5iEjqXB9MluN8hCq
 F34IDu419PlnVXOMTy3HA0jJYxRok+s=
X-Authority-Analysis: v=2.4 cv=UYXE26SN c=1 sm=1 tr=0 ts=6b1199c4 cx=c_pps
 a=KwaHDfl+Bay0OUlNjUYd7g==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=PU7xK4aXVHfTm99LL8IA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030065

On 11/28/26 3:41 AM, Guangshuo Li wrote:
> The IRQ domain remains registered when the platform device releases
> the controller data used by its domain operations. Remove the
> domain as part of device teardown.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: cd844b0715ce ("irqchip/ti-sci-intr: Add support for Interrupt Router driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>   drivers/irqchip/irq-ti-sci-intr.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/irqchip/irq-ti-sci-intr.c b/drivers/irqchip/irq-ti-sci-intr.c
> index 1d2e5af3ac4f..d504bb8865b3 100644
> --- a/drivers/irqchip/irq-ti-sci-intr.c
> +++ b/drivers/irqchip/irq-ti-sci-intr.c
> @@ -242,6 +242,11 @@ static const struct irq_domain_ops ti_sci_intr_irq_domain_ops = {
>   	.translate	= ti_sci_intr_irq_domain_translate,
>   };
>   
> +static void ti_sci_intr_remove_domain(void *data)
> +{
> +	irq_domain_remove(data);
> +}
> +
>   static int ti_sci_intr_irq_domain_probe(struct platform_device *pdev)
>   {
>   	struct irq_domain *parent_domain, *domain;
> @@ -301,7 +306,7 @@ static int ti_sci_intr_irq_domain_probe(struct platform_device *pdev)
>   
>   	dev_info(dev, "Interrupt Router %d domain created\n", intr->ti_sci_id);
>   
> -	return 0;
> +	return devm_add_action_or_reset(dev, ti_sci_intr_remove_domain, domain);

The domain is setup with `irq_domain_create_hierarchy()`, which is just a wrapper
around `irq_domain_instantiate()` which already has a devm_ version, maybe we
could use a devm_ version of the create hierarchy wrapper too.

Although `devm_irq_domain_instantiate()` probably causes the same issue that Radu
pointed out that it leads to most users not properly iterating through the mappings
to remove them first.

Andrew

>   }
>   
>   static const struct of_device_id ti_sci_intr_irq_domain_of_match[] = {
> 

