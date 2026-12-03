Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281812;
	b=JMrSnnNElbn3yJKgEw9Kr+ygY79lmXOGZqW9bidCvMNv78gycnOC6Wib9iGCzjaX8eHi
	 QOdqeVvwl1NLI1StbI7XdntkgO9wZY2QMcLcX2go93X6Bgj0UegULI3AAn2jGDIYhzb4O
	 4PRAz6yp9NnAzvGoebQ25O861iLg8C7G8FkSJwvA+DVmJDPkK5hqCe4rEt7j/1aHzi5BC
	 bZlfvOb0vlVcdNiPQTS9KeaSMddIbTKXz56VfyForvsF7e3umMKkRU2If7uzVP5wCkWKz
	 6MBe6ym2a1/eQ7FvY0wvPEacXBC+m0b+yB55yKqX3YzU5+krJxjW2Qg7/li5Ys7QjTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281812;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iENHKFTYkJTycs6ywwIec3frbhR3FVtccxHhX+AB9dA=;
	b=Ss7KXFa8OUYcTil3KvZBWZr+DYIkhX/J9SlPzFKHtZGSSDIr2h9BUe/aALHjCwK6Z8Az
	 1UM8KX6ZIn3x3oNRhGpY+Y4L0QzMQgqo5z49B9G4JWuQesnmVcqV71zVAmIQjm051zLcD
	 BoAmU74+fmulFskkG0Q/NFegXsi71bYjTFaj09lax5+iwTVJGlETVdBahGZFW5Kr6TMZN
	 eY7FeR+4IWNXdzaFWYzofYuw1ZBTKCUcdwCot2F+PJa11bKOk9hdIdD/iz24zT+9I2JKv
	 xioYSSLThXaLyGOSb8BbokFlv94odi7GSzAc2tg/X7dDHtihIP636TeZxyNODEPBnPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=B8XqhQgs;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sGU4PpaV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C1D606A32D;
	Thu,  3 Dec 2026 07:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=B8XqhQgs;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sGU4PpaV
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kJjJ1413591;
	Thu, 3 Dec 2026 01:10:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=iENHKFTYkJTycs6ywwIec3frbhR3FVtccxHhX+AB9
	dA=; b=B8XqhQgsICnOGfEGoGmx2G47Yy/rqxTMasbxgCzyXAkzBvilCNm8U/07o
	4UMos7cV3md1EULzqgCeiHNDa5mU5F0bKdRBBZv0Hb8EpEGue2/9Dz03Wxur6eSF
	NO1JQS6+LdgrMYoxDsg+HKT5lz4K/2e04UkCqh+NTJ7E5ytZR6vp1luQ445BVjUB
	BaK36xV5lYFYMP1dEIjc3YbD6zXjlMI+JCN5iWqswbxe4d9TtOiChKt8bakCi8Wv
	lMLAnydNKIKc4aIiuwjTsuhtEAB106tnXawBqpbQ5ziDb1uXZadB7TFHQecQMvuh
	GX14nmqTmnZbkx9cAZLGR6QokRfsQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010054.outbound.protection.outlook.com [52.101.201.54])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jansy4gu8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:10:04 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rNQ7dPH65q1hT40VuVxEwZhuWBInGolNN+eBRlEoLqL3G18HS5s9YS4wtmmM0eCg6VyqAnq6iNDW9bGu2Oz7RV6aJqlUiJNtUQYkhuCw1BxJ7xqKtQ/lLtl5hPzOW0W5GqvhejsT+Tt8boMWvQaJBePNQPlxUHo5mtpgZNYku+InTd70noakdyhg2+Z0mN4KEMZ4bQ1rCyUDDYQTENEKf5WbohaRyF0w2ZGksrBk9+eL2BHUFANZ3wikZjyxy1IDtUf4+wYmlJGwBGB9BKLAEBX/cJTalLSpxZ8kk/c4/h695umymtC1EEvT47Z2kFo+W5iPd0hyywFlQby4pznHlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iENHKFTYkJTycs6ywwIec3frbhR3FVtccxHhX+AB9dA=;
 b=UhVtexZbw8B3KOCdyih2VPDaJ/U9kkfHl1fc8HSEMB3wsBG6qZj+RsA7tw1QyHu+2dirUkT2kddNdVhb3BB2Jg5Jiq6CAt32sUvWarLWqya8cQBsD/Q0+tvUilj2tbJ2WZcg5V9vJ2aPX0p99zd+vHNZhb4pyj8rvhZZIfvoZmWFqr4SYHz+k3VOFyGQKy5Y52MnWuG/MJGXKeAlWQJr7nSchv1bFqAko54nzMAAsIy2ryjR409MQz1AYlsVCwSeuE6xbYiIDbUDhhdinNHA2s7kS9/2LIdiXEdOcEx+mzBNo7Ugiv1U6vv9uBON9kzzPB9haoJ/5E0TC1NwtDAh6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iENHKFTYkJTycs6ywwIec3frbhR3FVtccxHhX+AB9dA=;
 b=sGU4PpaV/6KV9ROAYztRB3ZUYMyPZdXqMRvLZCsE674yJ5BOUtiaU2vLemD4sALIEvCpOqDTv9io9KX5OgJFw0uhbD+xxb1rm8kgHgcvd4bAvuMnKkbW1x7YUNwfH7buD3reKMEADgrlMhz58wvKw7cADqUT5Y8g34KqC2d7PZM=
Received: from CH5P221CA0022.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::23)
 by CY5PR10MB6047.namprd10.prod.outlook.com (2603:10b6:930:3c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:09:59 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::60) by CH5P221CA0022.outlook.office365.com
 (2603:10b6:610:1f2::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:09:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:09:58 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:45 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:45 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:45 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797Wj3069243;
	Thu, 3 Dec 2026 01:09:42 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 12/17] wifi: cc33xx: Add init.c, init.h
Date: Thu, 3 Dec 2026 12:39:01 +0530
Message-ID: <20261203070906.1294171-13-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|CY5PR10MB6047:EE_
X-MS-Office365-Filtering-Correlation-Id: dce80b6d-49a8-48b7-d893-08df510c7137
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261022105027099003|261022075727099003|261022113327099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026135527099003|261026121527099003|261026130827099003|261026140227099003|261028144727099003|18002099003|22082099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	BvvT/dEdXD2fsD5hg/SScapqBK1DDbvTax94ZVm9k9/jtfa0Z8eeridCnwBFpW/H+K1P3Euh9Z6r3ZJYkccNryKqAbH16ut7y1vEZ0CvTFwT54lBBmUTZ6exfO7IpLbIvYoikcdik1p9+cnj/Nl95oGyRi32voywf89AIuC4JGAxI8cmAB1vInYUw/C4OxV5Ek/0BVS7ugx7EQfBWjtri4gDS04TrVk0TWkTC4ZIZ9xr4Pb3wOaVI7boNQRSFX0SYjiUsFITekQRokBRtcSlQQC25XEOSNQaZhNDpEc0qtJzs15X4QIDRa36/4nvK49cU3UU57q9hR4hT7hu9rigbqIQwCi1tuzt8pcY+L8Uxzbq83vAXPvfCD2mCYBxwcqazUjt/TdhAFN/PLrkcIUktKWJFR+TtFQWsmB0NS+kvEkHrEqhSo9MchmprCeUZYvzri59OVd8H3UI/AMb5cfN8oR317mBrC4fpEhlCUluDxMhVVClkGalzUFnFhyuPKo6dJ9ZePH3j7m4BNW9OgNhEMzV/AQcKySPxjTi3kHdHyZEVwe/Q7YT+KhEjG0Zl5ChsgDOBqmRxJW9ktmGqncW6y+UYqmBSkV0QK5PP4Ftd+3BvoZLWfipPDm/GCkvhrLqOcL0uvuOsGjLwywot2uHpg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261022113327099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026135527099003)(261026121527099003)(261026130827099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Dj6Z1BCRsqetn6AVd5UyqmvEi1kVlo7KgAkvRHxky9XmoLeRqDaxMTqH7e6puiF4WWP3D90t9t6CYu6UhK73K7eP1dRfgBsndk2wIkwj0atYdMDEgSpg8DVdSJ1wSKBHN0nPFrTsKEDYjy4Gj++WbuhfiPrT0JSnb6PKLIj4XQgxuhuaBk8Aj3F05iXG1ObFpKP03P+Rvz2U6PPqtHNqK2YFVygdO0zbeaK/rIXy/ggbdQoFVHDGoSUBXZyuRblbuJoHoeH3hbAkAwkh+PZUJxIk4zBa1ZmRHGMGBxzYvAc6WzK+z4/bmpoaPNJG6P0zdvTGCTl1Ta7TC3bSs7vZpn3iMv/EsKwfU07vodFa/h9A8SvleP8BmGO9zAvjWH0gLf2BPSRPyCmgLi4rOMFRaR+znf9gkJCQCK/GzyzAQlWO6axnZeKSIM+3noru8zHm
X-Exchange-RoutingPolicyChecked:
	Huz0ywG/C3AgksDf7w33gHCCPPJxhB8pexTALQcHL3FuFmy9tixuJUCXHztRYhP4jTyoR9+RKPel07CoBmcdbaNQagX9oAmeiWps8EgeBspMHOgeDt7WY0z5AASwycFE9YqgMoxL73+wSOpcZg+6skv/GpJYsO50uVyFVEzVUNX7qG5uhal8X/sUALykK0cmL4VlJpXC5q23ZnyMcEsj5S2hM4l5MFk8MpJ+iOVe2H7YdbnSrTXTT/rvO0lTQWqBnx1KvrNu267E3Qrh/etezU3OfADs+qkLCnSF6mT4yqpHxa9S6gVkj+F7rBUyE/SaxjbKTXNWZ3JuLqiRe0XSaQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:09:58.9903
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dce80b6d-49a8-48b7-d893-08df510c7137
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6047
X-Proofpoint-GUID: F2RLRDU5J-K9A2CnXTBfSOp4X2lM0-TE
X-Proofpoint-ORIG-GUID: F2RLRDU5J-K9A2CnXTBfSOp4X2lM0-TE
X-Authority-Analysis: v=2.4 cv=FaqiV5+6 c=1 sm=1 tr=0 ts=6b1115cc cx=c_pps
 a=LPqnct3xGwQwGN9n+XDEZg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=pERqkTfqJvC7dXimQQsA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfXwDIlpTVyOmSB
 ODWYVdMR8Lv8Z09Ind4/Tgy+9bFwZu0DHr6Ti4OxeedY95eb044ak9jJzMX9RrBCjctSvP9hWSU
 tTw7P0+lJN0AH7t45XjAuhWyl39zALA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX+H1sKHp5nyeA
 tsC9VOV4e6IenSpr47cyldDbyZJo84Dn0j1I05XG6TV1qXGznTnsYyGRtqAqGRUSxsPzSlVJbha
 xApQ1uuTiwId893v2CR8xYYxIYIq1XIftTprbm4OiMc5fFzQTQ8Ks81bpbrlNvXJm4ORnFZ5rQh
 cE/Fb7DatGOD9pHlLf3sRvPPsNfelvHymI5lPG7G66Wlae3OYFmLycPjY5ISc8mNU+UYNkmr/aa
 de8fAUDQS/BV3bfm8ElIz4Nu5Q3Ppb+PPI35KlTukW+six5C+K4oqVLqhqFSJwyPk63APiQnKFM
 JweUZcV4vt0+iBMgTqefF9iyWMDxFOY0vSQugxoa4oSztVoiUYfwr/5frB0FkuWWoOKoFSag/vf
 OxOPU2mY+lSdFjDhRfoYjIDh5nrSwW9QvLc0TaWoaNAIHJXN1wzoHEnPaZnas+zCagM7CajA3aC
 FBlwfERCviMZkRzJRvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

High-level init code for new vifs

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 drivers/net/wireless/ti/cc33xx/init.c | 225 ++++++++++++++++++++++++++
 drivers/net/wireless/ti/cc33xx/init.h |  15 ++
 2 files changed, 240 insertions(+)
 create mode 100644 drivers/net/wireless/ti/cc33xx/init.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/init.h

diff --git a/drivers/net/wireless/ti/cc33xx/init.c b/drivers/net/wireless/ti/cc33xx/init.c
new file mode 100644
index 000000000000..b0d3f927ebe8
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/init.c
@@ -0,0 +1,225 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#include <linux/firmware.h>
+#include "acx.h"
+#include "cmd.h"
+#include "conf.h"
+#include "event.h"
+#include "tx.h"
+#include "init.h"
+
+static int cc33xx_init_phy_vif_config(struct cc33xx *cc,
+				      struct cc33xx_vif *wlvif)
+{
+	int ret;
+
+	ret = cc33xx_acx_slot(cc, wlvif, DEFAULT_SLOT_TIME);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int cc33xx_init_sta_beacon_filter(struct cc33xx *cc,
+					 struct cc33xx_vif *wlvif)
+{
+	int ret;
+
+	ret = cc33xx_acx_beacon_filter_table(cc, wlvif);
+	if (ret < 0)
+		return ret;
+
+	/* disable beacon filtering until we get the first beacon */
+	ret = cc33xx_acx_beacon_filter_opt(cc, wlvif, false);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int cc33xx_ap_init_templates(struct cc33xx *cc,
+				    struct ieee80211_vif *vif)
+{
+	struct cc33xx_vif *wlvif = cc33xx_vif_to_data(vif);
+	int ret;
+
+	/* when operating as AP we want to receive external beacons for
+	 * configuring ERP protection.
+	 */
+	ret = cc33xx_acx_beacon_filter_opt(cc, wlvif, false);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static void cc33xx_set_ba_policies(struct cc33xx_vif *wlvif)
+{
+	/* Reset the BA RX indicators */
+	wlvif->ba_allowed = true;
+
+	/* BA is supported in STA/AP modes */
+	wlvif->ba_support = (wlvif->bss_type == BSS_TYPE_AP_BSS ||
+				wlvif->bss_type == BSS_TYPE_STA_BSS);
+}
+
+/* vif-specific initialization */
+static int cc33xx_init_sta_role(struct cc33xx *cc, struct cc33xx_vif *wlvif)
+{
+	int ret = cc33xx_acx_group_address_tbl(cc, true, NULL, 0);
+
+	if (ret < 0)
+		return ret;
+
+	/* Beacon filtering */
+	ret = cc33xx_init_sta_beacon_filter(cc, wlvif);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+/* vif-specific initialization */
+static int cc33xx_init_ap_role(struct cc33xx *cc, struct cc33xx_vif *wlvif)
+{
+	int ret;
+
+	/* initialize Tx power */
+	ret = cc33xx_acx_tx_power(cc, wlvif, wlvif->power_level);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+int cc33xx_init_vif_specific(struct cc33xx *cc, struct ieee80211_vif *vif)
+{
+	struct cc33xx_vif *wlvif = cc33xx_vif_to_data(vif);
+	struct conf_tx_settings *tx_settings = &cc->conf.host_conf.tx;
+	struct conf_tx_ac_category *conf_ac = &tx_settings->ac_conf0;
+	bool is_ap = (wlvif->bss_type == BSS_TYPE_AP_BSS);
+	u8 ps_scheme = cc->conf.mac.ps_scheme;
+	int ret, i;
+
+	/* consider all existing roles before configuring psm. */
+
+	if (cc->ap_count == 0 && is_ap) { /* first AP */
+		ret = cc33xx_acx_sleep_auth(cc, CC33XX_PSM_ELP);
+		if (ret < 0)
+			return ret;
+
+		/* unmask ap events */
+		cc->event_mask |= cc->ap_event_mask;
+
+	/* first STA, no APs */
+	} else if (cc->sta_count == 0 && cc->ap_count == 0 && !is_ap) {
+		u8 sta_auth = cc->conf.host_conf.conn.sta_sleep_auth;
+		/* Configure for power according to debugfs */
+		if (sta_auth != CC33XX_PSM_ILLEGAL)
+			ret = cc33xx_acx_sleep_auth(cc, sta_auth);
+		/* Configure for ELP power saving */
+		else
+			ret = cc33xx_acx_sleep_auth(cc, CC33XX_PSM_ELP);
+
+		if (ret < 0)
+			return ret;
+	}
+
+	/* Mode specific init */
+	if (is_ap) {
+		ret = cc33xx_init_ap_role(cc, wlvif);
+		if (ret < 0)
+			return ret;
+	} else {
+		ret = cc33xx_init_sta_role(cc, wlvif);
+		if (ret < 0)
+			return ret;
+	}
+
+	cc33xx_init_phy_vif_config(cc, wlvif);
+
+	/* Default TID/AC configuration */
+	if (WARN_ON(tx_settings->ac_conf_count != tx_settings->tid_conf_count) ||
+	    WARN_ON(tx_settings->ac_conf_count != CONF_TX_MAX_AC_COUNT))
+		return -EINVAL;
+
+	for (i = 0; i < tx_settings->tid_conf_count; i++) {
+		/* If no ps poll is used, send legacy ps scheme in cmd */
+		if (ps_scheme == PS_SCHEME_NOPSPOLL)
+			ps_scheme = PS_SCHEME_LEGACY;
+
+		ret = cc33xx_tx_param_cfg(cc, wlvif, conf_ac->ac,
+					  conf_ac->cw_min, conf_ac->cw_max,
+					  conf_ac->aifsn, conf_ac->tx_op_limit,
+					  false, ps_scheme, conf_ac->is_mu_edca,
+					  conf_ac->mu_edca_aifs,
+					  conf_ac->mu_edca_ecw_min_max,
+					  conf_ac->mu_edca_timer);
+
+		if (ret < 0)
+			return ret;
+
+		conf_ac++;
+	}
+
+	/* Mode specific init - post mem init */
+	if (is_ap)
+		ret = cc33xx_ap_init_templates(cc, vif);
+
+	if (ret < 0)
+		return ret;
+
+	/* Configure BA sessions policies */
+	cc33xx_set_ba_policies(wlvif);
+
+	return 0;
+}
+
+int cc33xx_hw_init(struct cc33xx *cc)
+{
+	int ret;
+
+	cc->last_fw_rls_idx = 0;
+	cc->partial_rx.status = CURR_RX_START;
+
+	ret = cc33xx_acx_init_mem_config(cc);
+
+	return ret;
+}
+
+int cc33xx_download_ini_params_and_wait(struct cc33xx *cc)
+{
+	struct cc33xx_cmd_ini_params_download *cmd __free(kfree) = NULL;
+	size_t command_size = ALIGN((sizeof(*cmd) + sizeof(cc->conf)), 4);
+	int ret;
+
+	cc33xx_debug(cc->dev, DEBUG_ACX,
+		     "Downloading INI configurations to FW, payload Length: %zu\n",
+		     sizeof(cc->conf));
+
+	cmd = kzalloc(command_size, GFP_KERNEL);
+	if (!cmd)
+		return -ENOMEM;
+
+	cc33xx_set_max_buffer_size(cc, INI_MAX_BUFFER_SIZE);
+
+	cmd->length = cpu_to_le32(sizeof(cc->conf));
+
+	/* copy INI file params payload */
+	memcpy((cmd->payload), &cc->conf, sizeof(cc->conf));
+
+	ret = cc33xx_cmd_send(cc, CMD_DOWNLOAD_INI_PARAMS,
+			      cmd, command_size, 0);
+	if (ret < 0) {
+		dev_warn(cc->dev, "download INI params to FW command sending failed: %d\n",
+			 ret);
+	} else {
+		cc33xx_debug(cc->dev, DEBUG_BOOT, "INI Params downloaded successfully\n");
+	}
+
+	cc33xx_set_max_buffer_size(cc, CMD_MAX_BUFFER_SIZE);
+	return ret;
+}
diff --git a/drivers/net/wireless/ti/cc33xx/init.h b/drivers/net/wireless/ti/cc33xx/init.h
new file mode 100644
index 000000000000..5f5daebab138
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/init.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#ifndef __INIT_H__
+#define __INIT_H__
+
+#include "cc33xx.h"
+
+int cc33xx_hw_init(struct cc33xx *cc);
+int cc33xx_download_ini_params_and_wait(struct cc33xx *cc);
+int cc33xx_init_vif_specific(struct cc33xx *cc, struct ieee80211_vif *vif);
+
+#endif /* __INIT_H__ */
-- 
2.34.1

