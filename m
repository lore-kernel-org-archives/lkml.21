Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796147122;
	b=UcrYXxRA05lmCXYil05DESH+PReqs0CDcfLRb/ssac3mxcUNIDmo+p+xhZJrst1YmQkb
	 8iIlUyH4vWW8mcyLHtwyPZy5Xsojga7GNFfKMKD3Yro2fpxzVHk2lilwuqX3/yfiC5lGB
	 qbV0chD4GzOAnMVY/wE/tn2KTKO/+au1R68CoJKVYIGX9RrjhaQoVOtaEOLlnXDfaYoI7
	 UmzpXHCDnubrl+FzVRyRIVrjXbzoeLoKQQW2yiBuI0wYgXVigI+ZD5LI+XqWXDiHZO7iV
	 iG+xjndzJevVecmpnHeP58ViZbphziz9G5anfl8vjrCX8E0/6o9bThcZvNVtBMDaaEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:In-Reply-To:
	 References:Subject:Message-ID:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-EOPAttributedMessage:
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dDiBSRH/KWnsG504Cwvsjt02p6fnBNU9VxR6R9EtGqk=;
	b=ROTcZvCCclA0OrUlTLaCtZHctQm2cJPsLUfgEKKUxf52OiZSwamhtWmx9dKftjds7Elr
	 BqVULDHoz+Wna4iWkgt+Lc72okjYN01bYxDTvMejNXpG4XtgKkTm1Bms/wMtpqV++xmza
	 Z1/xIC1OJsugBhkXlIiDvxxhW77jfzKlvgUxLSbJpc4SaTLM6Fppca5K1NNsioEAom/W/
	 ZPPfcAUd5+kaNqKJ1BMawK8RNIHsTvjqKo9GLMzND603f0eCW0oKwWD4PU2irRRkY4c94
	 3zvxFJQerCdHcSF8cnQwcvngVsv/GrgNIkuP5Y7QFXc5cFZLe/yRYWhk/q2cRTwkeVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=U2R+Bu5S;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="FSb8T/sy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DB4606A6A1;
	Tue,  1 Dec 2026 17:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DB4606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=U2R+Bu5S;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=FSb8T/sy
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6Wpq666547;
	Tue, 1 Dec 2026 11:45:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=dDiBSRH/KWnsG504Cwvsjt02p6fnBNU9VxR6R9EtG
	qk=; b=U2R+Bu5S2IvXMjSthsnDe0pGgaw2ZBVQdkuZhDttF/YArLF2A1QuVMHPl
	2t2/2xg5dGNW44b/7hBW0nDfNCzJiReOJs1yZfdccq0aBY4WqSJm66VEVDRtQd1Z
	JmTBPtu/SJzEgWn/lKjAosDvF0R4K8lpviJll0pblKzd9qVzbuwEQlVOyljFCz5I
	fAVwqMzQxOhLqQKAt1HacbQDfGf0FtRWe4raTCI+0yvcnQmNG1oaDVsEQ0cNZ0ae
	DT39ub7zbk1mwMnlI6lhEHHzVedOwiLtuZOBsGE+EqvVHTOipZSlBtozKMaBXNyo
	hgBgWRTyk1WDE1oZw9sB9T3586AIQ==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013034.outbound.protection.outlook.com [40.93.196.34])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j9tcvk61j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:44:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KDfIOiWsagr+xEoNC+iUZlxfLyJ4UGECNK0hrDCAXRIdFpeUN34kmvlmdf2JkDaDX8JcAGxVc8lRA4cPEH8bDx1vV3anVyvT3ZZQ3sQ/oCOvMeoii9FgFLHQiEzbcQ+iOa6ZRntseKOApnQLmMK+3bKh+IP3uoAyFYxkPx+oyou3pvk+gDFg5XoBxm7r5ur3GO+oC1OKeTcmD8Ns84x4Fkp5VDlxg2VaaPxI6ia5LnBii1UYRuGdAYTuDhhS4QGmxxEXE0pTP3Xb3U4tsN7XKgzTltc9K3BbGkRYsgiyrW6rtwFjEIPG1peyRpSqawtDGFGj+IchfYWbrMACP8qUTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dDiBSRH/KWnsG504Cwvsjt02p6fnBNU9VxR6R9EtGqk=;
 b=vlMi4ind2uWs+KRC7raExWQdSKOcB6honyN1UyUap3s6L9GEzGeHvO/xbvE/9JWFP834pMn/1f0PywmHd1BVMn6ohgiMmqt1DJf5oy4ZfNnhx7JnJxsiJFAfwhB4tpDQOyMNfgyPaLtu5dy04EO6HJGH16v0owpo2HqlCybuyfVYaFpiOgIaMbozGAhUBNPiGnAnYS2AHJL8IMBhfPHmoqRnpyO6mQDeaY47Iydm5t9hl3mXLXC+0+6nqT8rwQQTS5UkhwmgD/EkMW1CsaaPVNSr0cXc8FCpM2T8n3yIPO2gIZ1Lo/6xUbw7zz+PK6h+Ej7ZJmwC5gM9z3Bsy+cF1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dDiBSRH/KWnsG504Cwvsjt02p6fnBNU9VxR6R9EtGqk=;
 b=FSb8T/syLmtQtAv63PDfi6+Btz3ytCDdl2spbxiQy/+LSxP2ldcrAMVVS+PRCAAgd9oA4ed0xXKXTvR2v/mlF99h3IyctbJ+Wmq9VIWpa06zl4jfP/IHBKX3ZVXUgryvRWXRL14zG2gbxEr0QyTZvovmztIA+PAZpolHjl1bXx8=
Received: from MN0PR02CA0015.namprd02.prod.outlook.com (2603:10b6:208:530::16)
 by DS4PR10MB285239.namprd10.prod.outlook.com (2603:10b6:8:4f1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:44:56 +0000
Received: from BN7PEPF000000A3.namprd04.prod.outlook.com
 (2603:10b6:208:530:cafe::7a) by MN0PR02CA0015.outlook.office365.com
 (2603:10b6:208:530::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 17:44:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN7PEPF000000A3.mail.protection.outlook.com (10.167.248.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:44:43 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:43:49 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:43:49 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 11:43:49 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1Hhitd3882382;
	Tue, 1 Dec 2026 11:43:45 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: <linux-arm-kernel@lists.infradead.org>,
        Thorsten Lannynd
	<t-lannynd@ti.com>
CC: <b-brnich@ti.com>, <praneeth@ti.com>, <r-donadkar@ti.com>,
        <devarsht@ti.com>, <kieran.bingham@ideasonboard.com>,
        <jai.luthra@ideasonboard.com>, Nishanth Menon <nm@ti.com>,
        Tero Kristo
	<kristo@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski
	<krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261109180859.4139929-1-t-lannynd@ti.com>
References: <20261109180859.4139929-1-t-lannynd@ti.com>
Subject: Re: [PATCH 1/3] arm64: dts: ti: k3-am67a-beagley-ai: Add
 orientation to IMX219 sensors
Message-ID: <179614700683.894217.14403453350392195106.b4-ty@b4>
Date: Tue, 1 Dec 2026 23:13:26 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16-dev
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A3:EE_|DS4PR10MB285239:EE_
X-MS-Office365-Filtering-Correlation-Id: 1af05de1-87f1-4530-66f8-08df4fd2c886
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	8EkJK8zqRz/TYK/Zq6CHy8UwIB2EYdxjUgABdNN+Fp4husvc6BuyABUEI5UTgmnTLSmR4/GirNbT206CwyYLOe7L6g7tsVopm0nLreoohAlezNDVgnoJcbrsFhnsQnbY5V5adxNq27Ei5NaVVaDxGvUaG0Fb1OERO46rrU7/G/Ea739LfoXh/3E1Me42U4IbHtUTAmKp2Ebtz4FaZb7U/tNKAdaXoZqSp4x+k70osCFpCILxrENyY2RaF2VpuEFACYQeHDe04nrneaueHPaoPOhtPOXch4UDUXQIiWy9twKgdrL1XAeC0AKuKvBWyb1KkK9WRuFtA7rV8/LwzCrXWYEn2BJLbo/ryRtGgCN9ySa0wTg5JhgIo1bU36dL18AbSwKrTo/j18VkIx1uh0Hp9mlFDQ6iv938ZVhtM6LV+P5HCWymKNeQ+J2lPHdfm9CO0GSGGo4LqcaNhdVVINIPV262eaJiWQl9mEBfWzKOzmiNDc1FBWNUHKk5EuYdgAfnVMIUXMYcsgoh9FABvUGVL/7BVLjICOjIWGlkBivs7EXqgC+QXKzltfryJU/ofNLrqiLhMrmOzdaCRP6XK/vji9itvJP8et1bjt8+d+YaGOg8E5WzXJ33DoN6PArTGJYbJuphbRjlJqlC4rlmQjjHVA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S3h7n+UV2L2meFay75B570inomtg1eGArpghZJDp4h1L1HTE6Kd3+UZ7tYbLtB8sxu1FkxSvG66q4zX8Sq2PPeuxKSb+vj6VROz5q6fc7jf8R6eYrZv/5Qq7FzhfEa2/aLbjAqcl4aN/rgw8JRHwXYu2VlTeq6ARQ3eD3vN4a8ghswcQ1HJZMFzCXd7Kb/TcmlvUnrBzfI7ZsZISEUK+jnjQq5Zj3aHLvgmuX6zdC9I1bcMHzOpvnHrzyeVfedzLxNnhkm2RPO7P6/uf4W7ybax+uVBcqDynobqIUizHGkW3mSKA56lsGXjbXBt8fnr/5WM+zT9oYyY9b37NTOKv3Ay++2NHMMCrdyvNemIIDbtStfHnVz3ZmGXzefjMqnxxEkxQWtSqYLAPOxzmUtOPJCtzXo1TKY2xjCdrnkDz+tsOUJ7c0tu1s+Fow9v3iXSf
X-Exchange-RoutingPolicyChecked:
	j5/aUI+YqvkU1e5B2Wx/aSW3ALMnRBf7t1aHsEILzSYgHnhtoNJRfpCXfUjTHOyjLQNrAhvsVUQe5qemm1Gk00e2Hva0uJSR+Cv0CXbU6b0xjujksEYqmVhddJqRj63HgMTQstTf4REiAT8uHwryBrxI+ndJ12wxyoLl9Fl7Te2xlj+ZA9+qcxakJoFN8TBMpOGCoI0FcnIF23SgN1UqEh4oI2f7Hxj6PnP2D+WB8sPayvMJMvUH56F1IVIF7yG4iJlhP8qV/3IyDP6ObWL3FpchZzYuYqPD4lIYl0QRjm4hqI7xTEj0xuDV3fP78MZudD+loKqP5BVXwfZ1B31ILw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:44:43.4720
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1af05de1-87f1-4530-66f8-08df4fd2c886
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR10MB285239
X-Authority-Analysis: v=2.4 cv=BJAmP1QG c=1 sm=1 tr=0 ts=6b0f079b cx=c_pps
 a=SpR4UuZ//oCsNj7RudjQzw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8 a=_tpUQw9H7d7zjvVkKfQA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXxqwrygheQl0H
 +Ig1vI62O7ofDt0nCN5mp8U0wKcg41UNcFgTtbkJSaFEnWD5GKx7JXsb7jaYQXkBeucWaMDt08N
 3SXINNF9WVoyuNrPfloSXy44qazyjp0=
X-Proofpoint-ORIG-GUID: LwwpGEVt_zWsOTYTY_R7Qv3TJSSZbR8j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX7tPulZSAKdEE
 5EnGnapLKhxRdzYYR/yKhH18ALB7sD6xihy2q4pkFl7OC2irUuA+XSMd3puN5MwmKNbnbWrEV5x
 iUTn3p4c3rknZprjSvWrPEs7pVVxARAx30/P7hScWgnH120PefxWpXbVzXfOuTlBGCtWEpPGoJC
 xahcqZNcrhmXgGhr99pNdBfbbFcu7M7vIt9Z0Y38bHJFzBv/jc6PXSteduohtM0Hu6j7IeiLn5L
 7HmYSAWiwuhgqaGx6OjA9TfDYYAacv/vSbjBgKaHLMbn0jbXKw+sFHuYu/0l9YgL+x++pU2pxUa
 6uzyxaNH5ZP0R0Spt7HFUmV4W+AuEZwFmOyZMBva/+/ugiKLMs2mIE6HkQQ7sBWqjGopBRkD4WU
 u4sne/qQWL9eYroA8pnJWbmzvfa/TDnzMzfLjY8VgKzSr0ERMr/4LjJHI5pBX6YXPLxBuBObI7M
 kK2eZyzJUkbrY+VFbmg==
X-Proofpoint-GUID: LwwpGEVt_zWsOTYTY_R7Qv3TJSSZbR8j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 clxscore=1011 spamscore=0 adultscore=0
 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Hi Thorsten Lannynd,

On Mon, 09 Nov 2026 12:08:57 -0600, Thorsten Lannynd wrote:
> arm64: dts: ti: k3-am67a-beagley-ai: Add orientation to IMX219 sensors

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/3] arm64: dts: ti: k3-am67a-beagley-ai: Add orientation to IMX219 sensors
      commit: 283ce5700aa291993e957d8b6f514c67554c29b5
[2/3] arm64: dts: ti: k3-j721e-sk: Add orientation to IMX219 sensors
      commit: d6ac1d3271036c548f47dde763811d75d92e7a5e
[3/3] arm64: dts: ti: k3-j722s-evm: Add orientation to IMX219 sensors
      commit: 36fc92e63d265533c14116fcad0ec27828a02fe3

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


