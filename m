Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414859;
	b=z3YwRrR+Ryr+vbEQgWFmr3+eUhqpnT06yz7WuTe0iw8XIuR5v1k1fREQOjWgN7JYoXoO
	 aAK1neXQRfJ72DvU1pwWioDkcWZzzNmB+ESrvSTR/tHej49nsQ8QdiolN4dQK36cqVc4R
	 btMq7ha1oS5SHQgeNDYv+mDhakKAGMr3EVTyQYLo/0HhLBLJQwdT1GKRowhydhVb26pEp
	 VVHLf6UH+FEtuXf0MtrqVcxlT1rHl8g/RnRrBaIHG3uc8t+QThKqQLryZwJ9Hnd8it5i8
	 c/asUlAgxsG5fkBowZB+JYYj4nxJwaBLVl7A5PCTGtBvMbQKA+Ic1TZha9Uu6ycjHJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414859;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bhlWuGbUXagD3xKybG3H7VPNg0+fo2PHo33GOIM5fgM=;
	b=5SQcCiMqYCdad04+lxK2vXvLRyAKy4/Ws1dBVleCCAIay6/b0v2nFcRq4v9TPZWSWKZf
	 aFNw3Id1WWTKzNRhX+es+y9g9mBK/fUbLF6c5+xCZsf26TZoEzK4zRWTZMxt7viPv6POs
	 IgplABR9uQKZdUw3gFUY9l+/kEJ15tgmVDKo3C7ISNCcpwAaHBcb3IBcfGvLcDCtmeefz
	 td6nJxgwdE/vXfgZa5jbfG+lDtikyn1t8jZsNxhEp/loEF6GhS8dvZ3QE0OAtaS6uhYcg
	 yOhph7dm2u0oMVvYLNtO3s9NZFT7MVmdyG034F00orZqn1QzJhAEv9opcbXS5Z3Pa1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RMCoj+Vb;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=kXQVL7pi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85768606A322;
	Wed, 16 Dec 2026 09:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85768606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RMCoj+Vb;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=kXQVL7pi
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG8ACgW3389909;
	Wed, 16 Dec 2026 03:54:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=bhlWuGbUXagD3xKybG3H7VPNg0+fo2PHo33GOIM5f
	gM=; b=RMCoj+VbntOBGlJ48zep/Edoclq2hCM7e1i8G+UkNBXhjr4KIn8yCG6Tj
	qHPWRt42+ONFhIbgWJDOrGwkcjkQlOhAe5dOi2R6auZk5gbtE0k3GgqZmVcK8vUR
	Y6ds5Bi4V0PLdfVTPHkVmVqi/wlIEC6gal4SHiYNB6U2w8aoHqQMfWXiLsJnwLtu
	baNEx7TMNY2u9nr4c8JLrEyjGymuSPwSAlRpE0p55B+W/CC+Wt5k4GiVLnwLdxvq
	Zi7Z+3BEgPkMUPr5yJOo/Q5Me70HS6sLfqiln//+/V7hyOcNN2zc3W5MIWsCjUKn
	GWj6klgwiroGnsoEp/0yABsFTWouQ==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010011.outbound.protection.outlook.com [52.101.46.11])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jkgq1jh8n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:54:11 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QM9JshXryesYsH+6SwVvp2ydZs7RxiaBz8XQr+ndaOsHL0NCpq4LWKDnC9qgf2YVwPTCXnzh7FTU4+BAg+sbz0iY3F2OetXq8z5jV2C1tM5FSqh+HmYMARbmmfBVCu1ZYdGsVj6bZI6d46QGlE8DmgrjrxbCuW1AIXdYJl9RE26lODawmXExExlPMZ6/Pa1eDaZp65CU1iPcXmsXiMhG6+4wawbCEF3RKys2jBnOtZuipFmYeYqpR1qhL6dQE132Ag7k77yiNKb1lOmoh9gu9a85BvPepn0wEjDFSvESAXli/aTZSX5F+Lxm9tIwlt/lySF5PSczJHfdEAahsMVlkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bhlWuGbUXagD3xKybG3H7VPNg0+fo2PHo33GOIM5fgM=;
 b=WdntK4FRIsbiYjd5cAeoQzx+mPGhAGzK0ATb58Fo+Eafa7GVpcc49kokRyL0U3lz79Q9rsU+BwYy6IXSTTUYbg+Oj4YqXfRNWEFLVUwqzUEwYB1/yKYOaFpTP+MBVyitltGKIMhIA/BezqM/Ez1kwMvRalNlgU5Vj5ufdATy9mlKYiuH9+cQlv0Jq42otTyySdepCOyslFN7hyRPibcTdzPYiv0EEVEYQOmKqXK9Fp+WFpPcdR/fcOOnNZlDZ2HstsdxDODixNDEBpPFmpfp64ZbtM7jHZsRsqtDQjYBfTLZw1OD+ixloT13ajvMtWN2tGurvHKBKWfAv6NjRjYCKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bhlWuGbUXagD3xKybG3H7VPNg0+fo2PHo33GOIM5fgM=;
 b=kXQVL7piH1HWHhRlWN3zQXYcYoS472pCz9wr95ahTG5u6/fupwe6LIynbCqaG1QjyxCtZp2qg1tguXZ40fTHrj39MshZS326FkH6Sg73H64AiOdgSwjiLCKQHQJQzwl9ApIE8Qs0lOyzKr0R91LnfopOgeJRtZXBf7d1GrO6IB4=
Received: from PH8P220CA0028.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::6)
 by MW4PR10MB5775.namprd10.prod.outlook.com (2603:10b6:303:18f::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 09:54:08 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:510:348:cafe::4d) by PH8P220CA0028.outlook.office365.com
 (2603:10b6:510:348::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 09:54:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 09:54:07 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 03:53:46 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 03:53:46 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 03:53:46 -0600
Received: from [10.24.50.20] (moteen-ubuntu-desk.dhcp.ti.com [10.24.50.20])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG9rf6J3329182;
	Wed, 16 Dec 2026 03:53:41 -0600
Message-ID: <8fdcd9a7-a0b7-4389-9901-8eba54673eaf@ti.com>
Date: Wed, 16 Dec 2026 15:23:40 +0530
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
Subject: Re: [PATCH v5 1/4] dt-bindings: soc: ti: Document the
 ti,tda54-mcu-scm-conf
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: <conor+dt@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <nm@ti.com>, <ssantosh@kernel.org>, <u-kumar1@ti.com>,
        <gehariprasath@ti.com>, <vigneshr@ti.com>, <afd@ti.com>,
        <a-limaye@ti.com>, <y-abhilashchandra@ti.com>, <johan@kernel.org>,
        <kees@kernel.org>, <jm@ti.com>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-2-m-shah@ti.com>
 <20261216-comical-enigmatic-frog-e4bafe@quoll>
Content-Language: en-US
From: Moteen <m-shah@ti.com>
In-Reply-To: <20261216-comical-enigmatic-frog-e4bafe@quoll>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|MW4PR10MB5775:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c0a56d2-a876-449d-5c05-08df5b5a86d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|7416014|22082099003|18002099003|261022105027099003|10067099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|4143699003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	94O2PxKnyuQ5I4fXGI1q7OdeI/fEIiiYjXlAlQitjfMSqORpXNKA33LTV/P7SOaIHXPQm8mxdyF3We/QwWU1PMzh+KNURI/ijKpaK85EWgXIJ2f6dc9yIjn7Y/RGbNHewsHg7pIzfuTkebdnAmEelSBJ7J167EewFlzxIdaruthlJfyK9C46imW7CYwzwKZiWD2yW7NTuxnyXUlhhWs/1yYnEgnH+vCBn3f/HCcVcLpUHmw+VgVbJe5awMGkxwF+MR0exxP+bW2+Q2vogEPEzWOoMUr+6P21ggR2tAvDX7eWkIoepEqXX1gYfo/zlZ2hvG3oiuIq769jr8oMyFMvn1BpRRx3PHVi8NgXfS2GLHgWIjm5AgNm/vengpjexERGKCFfjYqLZ7OhJLVR1I4rSWsbxJ9ULBADrD65/vYeUgQgTXKDyTx90/FXGNz/2E7D3x++K017cQwYZlHVVaDjmi4luUKsAhDEmVeCDyzi4hjr5wlxef/FS4QUPCRUcxB0ppCfEaseg7IlK3KX6xFgtKKGeReZQyTY6CzNC153nZkNiN1FlUxoP4dPPC6LOoFN3hx2WIvAHxxnDg2ajLGdoIYmSwJwtYX6oVVyDVfuZdQuOIFtATwJRFRu5VX6FXuvpwuClmh5obOdFlurpZw/ow==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(7416014)(22082099003)(18002099003)(261022105027099003)(10067099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	URLH4/SxynAIKofgiKALLAGCNVeXTeYyOsvW4nh39dRk1D4VZBYm4j7CrEDslgh6wEg+I6AaMrAYY4yBYfYWQK3c1BmFYEiJZWBeRvC8nGwaUJE6lMauy9yc4wIkbU6sP2Tli9Br2xd7vatr4aJ1qItdQIZr9cfJoIzJQ2kYBLaIkq5YDK3SW/WjQkEpBUTwQrz0X+lt1FJHO8vK4C3hULV1Z9gwba+TowUyQneNswvgRmykeXTHfLp8Nl6fgQroJ/1OC4m7c+NyX2PDpt6woIoqrHIQZ6JM6XOKcYFlFUqgl30VIxzUaQERQ3eSkP3x4keRRuUOACqA2OxAy3X2r9ATp49Yf4WHO8hOfIBUyx3RsYgxNLPbyYQ/+4WAA1oviHKtuyGNac0oezJNEDqhdDtDP1v1vDV6bnhkiQho3B4W47ofzQfYV6NvPDX5N3pu
X-Exchange-RoutingPolicyChecked:
	Gp5Wd69p9jcQZ3fqQCFt5x69DYyVecCijYGZjpDNx987kvS+W01bcw+GxMF9Nwb+muH7RqsI7wUOV+qZ2SkHjPnh3Xce0+KG/ticLP0EcAdOqrPIsxDC6AsfEo50yrku0pTE2LGDcsZZ0pEvllo/xkcV6EoZ5Hm0pF84Ll1KN8CL4Cb+6TMZHMQTSSFvnb/SLHAPdqSUEp66PaonrBHDIjosPoOdEuw+o4skZP5ftglj9uO7YoULNC+NGUiAg2dm/bzUiK8OHVeiT0Ij5CKrLR/ARJJte8yIWZKjoQlsDSh028cTmDgsKAodI8j9wYi5PEMEr6mB3LL3Zh6jy7Tlyw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:54:07.6262
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c0a56d2-a876-449d-5c05-08df5b5a86d4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB5775
X-Proofpoint-ORIG-GUID: ARJXApMcgyVyWB7UHCzGRd6MqWLrP555
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX1cqANFAmIqR2
 qWgKz/AIICLHeVpiQgBZbdmmmYvnjjVVriuiv5DWm0qXSPypthAFixBoCj8skvRhOS1i6ByKxQn
 3mAyez3HkQf6WR1ZTWTf11uaH29d2k4=
X-Authority-Analysis: v=2.4 cv=W5GtxhWk c=1 sm=1 tr=0 ts=6b225fc3 cx=c_pps
 a=kVQeibrV0jayZGAE3rze0w==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=gEfo2CItAAAA:8
 a=sozttTNsAAAA:8 a=U7sZOhU3xd7YGZy-9_EA:9 a=QEXdDO2ut3YA:10
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX1kx7wTO0owcO
 MtQuTWkuG1PEeeQTvB9YnFCIS5L2U4/2NTCOM2qqfSoLfBVyC8M7MJkV0SjfOmr21rkF21Coshw
 3RNXUsVFgOR76CuC2lQ4cElPV9TK/OjeNcFEFpOYg5gZ3rfDth79KPLCGZvBpI+BgrE9aFFJMUp
 jT34M9QoDINX+ThNRNeQHA0DZbKbrizWF2jqEp/yYur4jpVSt9yNjseEHIfOnIKgw52FxNu2fCM
 Fgs5c90MvxXXjterBmXeyruaP2hBhd2Jn18nDMfzSsrvqytn/idEhJJSIiZsrMPan0DDRDI4J1P
 DWtxkJUFAe5nS8PJEZ6WH4BDWcM7OJSqSuvlMhiEl5hNXYMAIMAcEIPv/0/8k6Eewnpy57iVZmn
 kipXfCZWJvV1ZIfqtsMeGi7MGwp1mmYz+YEa/grXJ1C2u/eW1QN3xmv9lMVmjfhbTgzKhgjkFG0
 vM/i8yoi+rNzpA14/UQ==
X-Proofpoint-GUID: ARJXApMcgyVyWB7UHCzGRd6MqWLrP555
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 adultscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160039


On 16/12/26 14:46, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:21:44PM +0530, Moteen Shah wrote:
>> TDA54's MCU domain exposes a shared scm_conf syscon region that other
>> peripherals, including chipid, access into rather than owning a
>> dedicated register window. Rather than a bare fallback entry in the
>> generic syscon compatible list, give it a dedicated binding
>> describing the region and the proxy/claim/lock arbitration scheme
>> that gates write access to a subset of its registers.
>>
>> Some of the claimable registers are gate clock controls, so also
>> document the required "#clock-cells" property that lets the node be
>> referenced directly as a clock provider for those gates. The clock
>> specifier selects the ePWM time-base gate by instance number.
>>
>> Co-developed-by: Aniket Limaye <a-limaye@ti.com>
>> Signed-off-by: Aniket Limaye <a-limaye@ti.com>
>> Signed-off-by: Moteen Shah <m-shah@ti.com>
>> ---
>> Changes since v4:
>> - Drop ti,proxy-id and the 0x20000 byte reg. The node now describes only the
>>    0x4000 byte proxy window visible to the host (or VM), as suggested by
>>    Krzysztof.
>> - Add ti,unclaimed-write-access to mark the proxy-0 window, whose claim bits
>>    are tied low, so that it can only write registers no other proxy claimed.
>> - Describe the proxy windows in the binding description.
>> - Add an example for a non-zero proxy window and drop the unused scm_conf1
>>    label from the examples.
>>
>> Changes since v2:
>> - Drop the additional "binding" from the commit subject
>>
>>   .../soc/ti/ti,tda54-mcu-scm-conf.yaml         | 93 +++++++++++++++++++
>>   1 file changed, 93 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
>>
>> diff --git a/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml b/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
>> new file mode 100644
>> index 0000000000000..8e6c5de90eb53
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
>> @@ -0,0 +1,93 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/soc/ti/ti,tda54-mcu-scm-conf.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Texas Instruments TDA54 SoC MCU Domain System Control Module Configuration registers
>> +
>> +maintainers:
>> +  - Aniket Limaye <a-limaye@ti.com>
>> +  - Moteen Shah <m-shah@ti.com>
>> +
>> +description: |
>> +  The TDA54 SoC's MCU domain exposes a System Control Module configuration
>> +  register region (scm_conf) containing miscellaneous control and status
>> +  registers for MCU domain peripherals, including the JTAGID/device
>> +  identification registers, boot configuration and status registers, and
>> +  device feature registers.
> This says you have ONE register region...
>> +
>> +  A subset of these registers is write-protected by a proxy/claim scheme:
>> +  the register space is mirrored across 8 proxy windows of 0x4000 bytes each,
>> +  and a host must unlock via LOCK_KICK. Any proxy other than proxy-0 must also
>> +  claim a register through its CLAIM register before writing through that
>> +  proxy. Proxy-0 is the default access proxy: its claim bits are tied low, so
>> +  it cannot claim anything, but it can write any register that is not claimed
>> +  by another proxy. For example: Proxy0's CLAIM0 register sits at offset
>> +  0x3100, while the same register mirrored at ProxyN sits at
>> +  N * 0x4000 + 0x3100.
>> +
>> +  The node describes only the proxy window that is visible to the host
>> +  (or VM) it belongs to, so that each host accesses the registers through its
>> +  own window.
>> +
>> +  Each of the 8 proxy windows also has its own fault status and
>> +  interrupt registers, but a fault can only be handled through proxy-0.
>> +  Hence, interrupt/fault handling is not described by this binding.
>> +
>> +  Some of the claimable registers are gate clock controls (e.g. the
>> +  ehrpwm_tbclk gates). This node is the clock provider for those gates;
>> +  writes to them are still routed through the proxy claim scheme described
>> +  above.
>> +
>> +properties:
>> +  compatible:
>> +    const: ti,tda54-mcu-scm-conf
>> +
>> +  reg:
>> +    maxItems: 1
>> +    description:
>> +      The 0x4000 byte proxy window of the register space used by this host.
>> +      Window N starts at N * 0x4000 from the start of the register space.
>> +
>> +  ti,unclaimed-write-access:
>> +    type: boolean
>> +    description:
>> +      Set when reg is the proxy-0 window. The claim bits of proxy-0 are tied
>> +      low, so it cannot claim registers, and a register can only be written
>> +      through it while no other proxy has claimed that register. The other
>> +      proxy windows have working claim bits and claim a register through
>> +      their own CLAIM registers.
> But this and example suggest you have more. Why this is not implied by
> the compatible? You have multiple EXACTLY the same devices with same
> registers, but some devices have this proxy access scheme?


It is one register space, mirrored as 8 proxy windows of 0x4000 bytes.
Each host or VM sees one window, and the node describes that window, as
you suggested in v4. The registers are the same in every window, hence
the same compatible. Proxy-0 differs only in that its claim bits are tied
low, so it cannot claim a register and has to check first whether another
proxy has claimed it. That is the dedicated property you said was fine in
v4.

I'll reword the description if that's what needed so it doesn't read as 
two regions?

>
>> +
>> +  "#clock-cells":
>> +    const: 1
>> +    description:
>> +      The cell selects the ePWM time-base clock gate. Values 0 to 12 select
>> +      ehrpwm_tbclk0 to ehrpwm_tbclk12, i.e. the gate for ePWM instance N is
>> +      specifier N.
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - "#clock-cells"
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +
> Drop blank line

Noted.

>
>> +  - |
>> +    syscon@5e800000 {
>> +        compatible = "ti,tda54-mcu-scm-conf";
>> +        reg = <0x5e800000 0x4000>;
>> +        #clock-cells = <1>;
>> +        ti,unclaimed-write-access;
>> +    };
>> +
>> +  - |
>> +    syscon@5e804000 {
>> +        compatible = "ti,tda54-mcu-scm-conf";
> Drop second example, it's the same except one property.

Noted, will drop in next revision

Regards,
Moteen

>
>> +        reg = <0x5e804000 0x4000>;
>> +        #clock-cells = <1>;
>> +    };
>> +
>> +...
>> -- 
>> 2.34.1
>>
