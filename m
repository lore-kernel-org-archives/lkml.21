Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796147239;
	b=j/5Yw68UlB0AMkhmVnnyT+6POq2XtZn0b2EtotZJFen4Fjdz7cztCnbKwBhUByJ98OpG
	 qmbJ0ujA+o7VcPkQeHFjOMwri6W5265JTO7Cey+EE/RxBduiWBcJQubHXdPXMPlSv3bDA
	 BBvpYThzwHYZnX3ANye1oE3IqwXeIW6tT3+GFK+JRsgE/g+uuhs9uXn6spvk05Qr2n1vN
	 q1wXu+fPPabj7M4n56apcaLf+W19bq1Xcy7nKg8mTgrCSCZiGkVRu8C5CjhaNbhNM9hmK
	 FY+inDmkZMvazJDkqbKSLLntLu48PiHke5NCNifyYCwxxywQ7m+PQbNwjEA/AiYPTuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147239;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wgbY8m+8kIFQ6VA0O9bZeIPowYo8yf0t7YrpRCGEAMg=;
	b=r6DX2yYGTNza8pdsPKZCjueDPi+MRGGTLmsUt236PA2Y6eMpnHh5niQ70Tj3Izb7UV8N
	 7KVGscbKMsbF5xC6drZ2gTe8J7CTrAtMSRZoBYX7/cbpKj0OygPyc8Lp1scE/6OHksN1g
	 pIUqLKnZfXzHC5HgndrOz1Wl8MNjtjY8/ZlTQceeP3woQm2nW+eih1PtiRyVUHjkxWfQn
	 sCvcRe41z93mHdjcfGCFHF/aJOdDQy5PmZrhcTPDFva0vt8vRjNNeics6Xyhh2xD7GXz1
	 6uAbooeyeOvqPBJFJ45Kl/GuYD/qaCWXxahEEMpcSvD10i00rzQh2C7U3OmLZCrh4fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FVmBSOcE;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lBQQcqi1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA399606A31A;
	Tue,  1 Dec 2026 17:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA399606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FVmBSOcE;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lBQQcqi1
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6ZVu270525;
	Tue, 1 Dec 2026 11:46:59 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=wgbY8m+8kIFQ6VA0O9bZeIPowYo8yf0t7YrpRCGEA
	Mg=; b=FVmBSOcE9v8JrqrF9xv08Sxd9fK7yhlTMeMIqdK1loG74Xo7J7Mj8QMPr
	yuHG4vfPSBXTj4IEefzK6wIAa2QNNugFXap3mJutRXh1gLw6ASF0Ih0tKUAJfWp4
	D0CgIzBjg5h7dAeAYmn88Qa4mF3TMKQwh5jufm/2eZdPg+WXbeqV7DrEftJ1QUJS
	7P/0hzN4lyE2yTtN6E3hbVE56NCOMAYu4yvdNYIvODzKQ/Hs0Xmeq4uSwYPUbG4K
	GJ8kXKFy7kdZ56WUTK70TX7teWVHa/4p0zW8FFPXrZEcBQPIDPNgobfdLF0J8Avi
	wvhW0WqP8ST3truLm6+pY8zMY/Gpw==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010065.outbound.protection.outlook.com [52.101.56.65])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfma9hx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:46:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=czpRKoLs5VS9c5PkTVuwfxMc5rCCfTkzgbRI4pRU1wN6djxMadp4Qs5MHJ24CGvcKODQsXw8Ui5ZkpUgQGNYFhdqfxPnobaclXEH8lKS8NNzE+9ccE0eFVfiXoFJ6wX9b6VY5oRHI0nrFlewE9Oncpv2Ol4BzoJ1JhSNxcnbqTDq63I+bdz7uDqOqwP8VlhoGtkagzmsI6wElQ8n5DCr8syYr6VE1zuHFlGvYE05slS9RR5QNXr8Qnem+4p0Hq2dfHN7QatKICiY6jARs30oT8nh99a/RO/M1VL7Xp7TtPzI6e6R7I1HreeDeTWNeTPi94HZPuFMp5SCWNtcsjB+4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wgbY8m+8kIFQ6VA0O9bZeIPowYo8yf0t7YrpRCGEAMg=;
 b=kETPafiQ7PMCVqkreDsReJ/5DJ7XHIni322NeLtQyB7xgBPUp/zEw0VJdYJVAOaLE8CIsYsRu95OizXLRwv8axySg6I4D8YhzhuB4vkr01Qewq5dPydXvqHWm/trxEQQGY4csh8ZdJ2EtSebkCP6uW5IfDiJrDWFXnXhzqMRG9yoeTRvwtTjbY7t0yWDFxnx1FGK7Ts2CRdqT8J+nLOX9b6uEa0J/jI7fzCJUBfUWbSgwNlsTa6Xkg0TZDIEy/5Moj+sErF3npJBDNdsQchokkD2/JXTA3K0sC8ztNa12xB+nudTYRDIXN6QoBo2yNZwKKFmwVINjeHOSzx6ewlN0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wgbY8m+8kIFQ6VA0O9bZeIPowYo8yf0t7YrpRCGEAMg=;
 b=lBQQcqi1rWmoM/5bzhffd8+O/PZnMM05JmWJkRjOt9GEIYgkM8etA7gRsdFfqaDFLrDVH7e9ICloip2pJRlDwllw7CfjhisXDzPB9kbF4jM4Smnws8EFf4iHC9ctR82J5tff6RFyM5NJb3r5iQdp6OeIaIvIQukVvk13eU8sxMc=
Received: from CH0PR04CA0088.namprd04.prod.outlook.com (2603:10b6:610:74::33)
 by IA3PR10MB8044.namprd10.prod.outlook.com (2603:10b6:208:515::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:45:29 +0000
Received: from BN7PEPF000000A1.namprd04.prod.outlook.com
 (2603:10b6:610:74:cafe::74) by CH0PR04CA0088.outlook.office365.com
 (2603:10b6:610:74::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 17:45:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN7PEPF000000A1.mail.protection.outlook.com (10.167.248.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:45:27 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:44:17 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:44:16 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 11:44:16 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1HiD9e3882928;
	Tue, 1 Dec 2026 11:44:14 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        Francesco Dolcini <francesco@dolcini.it>
CC: Francesco Dolcini <francesco.dolcini@toradex.com>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261112151317.178959-1-francesco@dolcini.it>
References: <20261112151317.178959-1-francesco@dolcini.it>
Subject: Re: [PATCH v1 0/3] arm64: dts: ti: Add SPI aliases to Toradex
 Verdin and Aquila SoMs
Message-ID: <179614703821.894217.16707016350894362128.b4-ty@b4>
Date: Tue, 1 Dec 2026 23:13:58 +0530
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A1:EE_|IA3PR10MB8044:EE_
X-MS-Office365-Filtering-Correlation-Id: 88f9c7b1-28ec-4ffe-5cf7-08df4fd2e2ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|261009223027099003|18002099003|22082099003|13003099007|56012099006|261026121527099003|10067099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	dbMiiOLwVgV8wjox024ecurO6quzXEPtPKr7DEp3/I7gFUtCxSqfbnl3NxCbqO4sqnlZR5BJdwteSonbji5KRw5jvhWwxLV87uzMl/rAV7KwFh0Jp3QsoM8PegC1zuYxs4MKQ/Zb7fkUUexL7clzNsvYA3fen4h0P/rGYX+OBotFCve8Kpz3dF6EZlvYEJLK0caIh7CUi0I2XDrkezD32wj1KmVkFmwWEr8mxUc/6qPUwBlJvHuhtvrM7hHtcKPgEuKehwaIcbIzQGWuutHePas1XFMs82QrO7fFvXNyDkwcYIbywwoZ44CCtxdxp8dCEUuCnjbLQfZNVn6T/H7cvvhOde5PmQBDb41V/zg2h5NI2xu96YcBtgUqiQc5Cb24mZIpgPHbSgjAz7fmVIWOvDcd7aQL/h3KYMN5N93Dz1IIDTniZRdylKxxdLF5IWnoQmhElxOLwEus79t185N9s15Lz1wnK+sUezBX77ux71u6SnQnwbB6qcCUuBdhASx9ZILtrQRy1ZvKyupKjN2BGMgLAgOj6b9beOkvw7LYkbmt0J99BlrH70aUCZs5cfFd7zVxwYq3PpjbtIFiXbyg/QQFFEgMYnB8yRwuagGPOAZthwwC2cQIAaGH4pPpwOZzvPCC8/VMaM+tlc97zIVFyA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(13003099007)(56012099006)(261026121527099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o1PJ33xWpmyg8u0NbKfUzVA0orcZZmGb97DBELahp2DExUhOXDVaGp11Wsbjrr89h3TxBTPv3egB/U8+E0j4nKXylEwT0bbHmV1fmy/CYBli0epWO3DAX1PibLm95sc82n7Mq2sYJjzpiNzGDaIsPEa+jD/NRw83IKER6/pCZkJjz4QiaGIiZzglgm3mGw66zLDBuRbzHv+YxeX9Dq461b2TWrrbjC7CrImBVZ1RpEGfjCCwbyng5QI3Dky7FmRlyVbixmLGhEjnaevq3n+jKvCYSSVAAvKwLiA1hqy7IwjL/xYiDogs3wBdovLbwEKIc4rQzvdw5eInpuKxmunIXKQRLJGuWSKHaZP32OFVeBZhO87bPubwirIOxeBb5o/poaWdTjZbIT62ABGQnyh7YqcwqKvomsq0L6tKZkM2eVE+TPbuY4I86sy6q/wZ9kGn
X-Exchange-RoutingPolicyChecked:
	nEZT+eTp17Pht1tTqaAkD3+u3de47RIeyATeHy0ZXQbonkAZAGMAR2Wy2jlNXQyagj53VVvuCYILncoaUlPu4Eq4D/iw3rVgpqsHpTxKNaW8OGpPP5bdGMUwDA543v0AgmADt5ImxC4KZprSsQ0b3/1p/gFkttDD453zJMbuhU5tfhZq/JCye54sWelnorW06ReFi7BPaC9e4ckiX6lqoTOAVW5y3N4BaB5I0xP/EcEaYonPL7BdKMuSO7mIXDLue3CvTSMx9qOyr7bNeQLWIhmenAAANME2xifIncBStv9C8f43ds/R69eDKN9WfK6kp/LXa8TvbxheGhdviMhEkg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:45:27.7591
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 88f9c7b1-28ec-4ffe-5cf7-08df4fd2e2ec
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8044
X-Proofpoint-ORIG-GUID: kEe2VALVhEE1wezcek5UYl3kj8dm2hUl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX8V1Nx1bNSVsg
 WDlWKctXwgAy+zxU1rAirw+dFoUm+0POWMQWQu5YaPuH03ckgOeK8Sc6xFeYNiVtSYQCR+qVo7X
 w5F0vlVPBef0boQFeyP0muB6T9mOQdI=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0f0813 cx=c_pps
 a=eQn4vQZDn50HuGbH8T6KOA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=m8ToADvmAAAA:8
 a=rKK5nmEsald6e7XP_8oA:9 a=QEXdDO2ut3YA:10 a=kCrBFHLFDAq2jDEeoMj9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX7hRkRPTAN2JJ
 cfhgWo5KXyqnsH197vbrEGdc1beSsNru/GuRarrfBHB2hwkEt5g2gEU3IaKXnFQ3QbWBRtZ4vzl
 iAsnoOAfm65dGfE53PJC1cxtrw4YGb+zgu8Xm28MoN+QxlD/ptX6Eawac6/2jOaiMPlSy/RdLwH
 oBkKrOeNolOGoNZ+leHnkhAqsb8Bp8yDVVwN/fisUUhoiR8kbk7LG7Ie38AUDYcio9Evqli98HG
 /8kXm0/Czwj7J11yhJf/nfJ1uh0DpekjTyPw334l3PFmMKK9otu3LX0ykKssKs7NpKyvdUHeEKE
 oAMq3+HZQZk2L01vFhbrq7MZ7FWALbUvpZKaqkRSfjuhovx/XYZzsaNdqr9EdmjYA76gnWvAHad
 B8RKCWoQ5QVIKTnBFver5nxJkTM2ZW89MMn17ola3CgEKM20k7GTgNULsdOdio6ayoUTmLZYpKt
 PHV1nPGGkE12haBD0vA==
X-Proofpoint-GUID: kEe2VALVhEE1wezcek5UYl3kj8dm2hUl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Hi Francesco Dolcini,

On Thu, 12 Nov 2026 16:13:13 +0100, Francesco Dolcini wrote:
> arm64: dts: ti: Add SPI aliases to Toradex Verdin and Aquila SoMs
> 
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Toradex SoM families (Verdin, Aquila) define the interfaces available
> to the carrier board and their numbering, SPI_1, SPI_2 and so on, as
> part of the family pinout. The Linux SPI bus number is instead assigned
> dynamically, so the bus number in sysfs and the spidev device name
> depend on probe order and on which other SPI controllers a given
> carrier board enables.
> 
> [...]

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/3] arm64: dts: ti: k3-am62-verdin: Add SPI alias
      commit: 6988058ec0b976b471dcc155500789c8101d116a
[2/3] arm64: dts: ti: k3-am62p-verdin: Add SPI alias
      commit: 2c43ac139385659f8c944037b6788fe60eddd4d6
[3/3] arm64: dts: ti: k3-am69-aquila: Add SPI aliases
      commit: f3bec12a5ff337d6cc936bff1090f875cbd8d867

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


