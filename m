Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796706285;
	b=eQE91mnh103cWtrKnv8FxZ/VAdHyXmlOez22QRST/7xFSdmEfSBrIVnUCDF5HqgRRFOu
	 uaBgTrYRtBZA37oBskoW1CsDP2Gzo4ZqJYX481x4CaUZdgjmFfztMvX9paVxFwYgjxvn0
	 rG0xnPpmtMJNbvud0Mv38iuwqFdzrZCuI/6+cx6+VJOIWxOzYSae4+ndlE3p5a1gpAF56
	 K45hGXXiYJqK5E6ALLpoyOh/y/Ox1beMfBYxNBjIi6yeAKsdvroNyH3tgpY1xvssNFYNO
	 OW2dnTjlwZebMrY6YDaToy7fLyYNr2aamWI+YEymE/UHJCmq2qRTDoLXBKkweMzcuxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706285;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZH4qGEGoRp7eH5w0FmvUgjzaNC6knLcY2iiFkW8g1d4=;
	b=EwukuN0zixMiEltaQuXdzmhyy4CFmpaapoGl/+N+myB9qlrfwb7gZFkReMNbnJOqCewl
	 BUAeuluLVh2ZeGhS6uBf11Myd8jkoq7ytqWjFm3edoBdc1a+b31nsJ6tX0qMKPBwLc0RG
	 gSny6sCYan8kBFeCVAOOL2pPoZS4gUbSgEAzOpp7QuA8WbSpxtP8W+M+dEP8/k7EBf5RI
	 Md2C8lDKHA7kzrV9bf1jGL5TYjn78Kb6ooJvlesAw93tROIzjv7QqfR5/QUFqoAYewnf1
	 Oe4VwroGFBwj4iXxRCkfMgG6YNboSAq2LwkG7I0Ll0m3PMtlpCsZG5bwJddf/os3Csw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YDuVFC7y;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bqk1Cy0G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CEA606A31D;
	Tue,  8 Dec 2026 05:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0CEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YDuVFC7y;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bqk1Cy0G
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B81jArf1105765;
	Mon, 7 Dec 2026 23:04:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ZH4qGEGoRp7eH5w0FmvUgjzaNC6knLcY2iiFkW8g1
	d4=; b=YDuVFC7yFJrc3rMlmcSBekeMEa98sM38L+b2kp2c4tuOkQjAmCV+Yogb8
	WYlnYwoVSylN38JWAHxR827k0D1IusxBMI31K/Yc5TWSWh2Eb175kAPKdDf10eIe
	4X88yl64ClSRyU5/nAHk/Lr63tiHYpa4Yj4XW8/d/vUdswFOg81SqdNNK3e886N4
	RKkhZuaDURH0Lq9ySoP5ZazlXUQB1e+f0h0MXiLRd8ovyuY5m7ZxkMnHiJOykq7Q
	tt82uO+j/Fb6k+h0LmI3/80Kb0q3gEnVpimEbmMB2BBIU27n74pmKbwJkao3VsuS
	e1Q7AR0VZCkarvZrSoiCvQsCse0jQ==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011018.outbound.protection.outlook.com [52.101.52.18])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gp8qth-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 23:04:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RsOFAgjUMVhafOG9fuvSsLWAnEqWK3uIjEhLLCmztZErxvg1PYJSpdeZx5V92A1kdhtYSCzjeV7+6EoAqy3iuwOeAoGNJXxEL4NBKyqdRo8I2ntr9/msN1aeh+/rD9/g6g/YKQukvyuafjf1ITdvnw877uwVKIhuoCNIUf4wdfd8tiI71HTTnnpBO28kHBUloTXW2MXSh5jH5MyjGpms7Lvq9O9hlYSRnlq9ugErZ/MuEZ4Ni79MfdIs4abllL62i+byM6x6Mx4dMNE4iqTXP6DqJwcJeGyapnsUZvXXI9uIIfAwEgunrswTuQSjpMS9XpXol2WV9I1St+O/2K79tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZH4qGEGoRp7eH5w0FmvUgjzaNC6knLcY2iiFkW8g1d4=;
 b=gEf9i7KzyNQojRF7gFy1x9aSHyoyDpWJZ5qC/IGyKiBAk58WqIywIuZBUvzQNFLhYuxno1lklsgleRhVDcST8UnD/BVmPgdqlxrf6L1L3Rn14HrDVARGogH7QVT/xnXBemBso+iuHUUcMWZW+rzpjTIbED/+sYZldVFykKv0CsQj/9f42VKj5A54h9Zydusqno3d0aZbvbSAufQK0udhS8gKL4+rQ7G9pqvSXUgs8IQfLhY1p3EiAucQ5kX5hDGmOZs2/Bv/OEIjr01SM3qn9cTtgpOgp0yaf55mgIq5Be9mx4pbgwcQsVAgIpKZYlMY4DCKC8N5g2YkNx0Y5ERNnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZH4qGEGoRp7eH5w0FmvUgjzaNC6knLcY2iiFkW8g1d4=;
 b=bqk1Cy0GTzRsO1NrlnOxVr3lTcUPc0LRkJ0y68bXVYcmi5Y29ig+w0GBF0kPR+oq9qt8OBFGzg6kUbRYoHP8a92EinFCNMHE9oLSsrzn8+OvB/9J9gCxNtCKf4zWGft7ojsevE6QHMyVjQfS6huESyJ9nwF1DCgZT8pLpiQkkt8=
Received: from BYAPR05CA0094.namprd05.prod.outlook.com (2603:10b6:a03:e0::40)
 by CO6PR10MB5588.namprd10.prod.outlook.com (2603:10b6:303:147::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 05:04:37 +0000
Received: from PH5PEPF0000002D.namprd04.prod.outlook.com
 (2603:10b6:a03:e0:cafe::15) by BYAPR05CA0094.outlook.office365.com
 (2603:10b6:a03:e0::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 05:04:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH5PEPF0000002D.mail.protection.outlook.com (10.167.243.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:04:35 +0000
Received: from DLEE211.ent.ti.com (157.170.170.113) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:04:16 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:04:16 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 23:04:16 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B854DIq421431;
	Mon, 7 Dec 2026 23:04:13 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>, Swamil Jain <s-jain1@ti.com>
CC: <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261104-v1_beagley-ai-lincolntech-lcd185-v1-1-f5daddbbd0a8@ti.com>
References: <20261104-v1_beagley-ai-lincolntech-lcd185-v1-1-f5daddbbd0a8@ti.com>
Subject: Re: [PATCH] arm64: dts: ti: Add LincolnTech OLDI LCD-185 Overlay
 for AM67A-BeagleY-AI
Message-ID: <179670625172.717138.1137604335041188034.b4-ty@b4>
Date: Tue, 8 Dec 2026 10:34:11 +0530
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
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002D:EE_|CO6PR10MB5588:EE_
X-MS-Office365-Filtering-Correlation-Id: c0e1dc1e-6568-4151-bb79-08df54e8c11e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	JCTQ9gbU0r5uPtJwNEZlO5rQxytW02fjeY4BCJCIdJ/IjhmTrZcXjO8HoF57Jc7jIegYOFuNR0uNnzzq7dbr6zfsZiy/u8Xtc3WEu/15ZdR6P0C31nhAgNcdHZwOgcmJd1YhfGvm2xWpjeMQN4NOX3N0D8Vv+bL/UjjfG5PWK84hIRWFoUBt6q90kukgnTn4XYwoLeJdW48wsiJX4myLsVpNVTkWOzxgxQxXkFKrFSupGTRGPeVcmhBelWevs5YFSlx5jUooSbha0eDMEssbu8BpkrRBlI5I6G97TaRCXkDriArDMbWNC5JZuwQQkdfByKWN/rkDDIAq0Dou9ZzZf2JiGiaGp32KFnkpYQyB5ZomsihzSdM05e2btzoBTLxw2oNRNdx4ceXVz0E/RIn/RKZ8J4GE2HI86rX83MeU9ftgLgZ6MKNiEmoZ8HXIHyUxwt923AVZudjK37kd2fO6aUtpDF32Ky3J0+p2S7LajvcWCSOKxMrfQyxvTMq/WP6bXCpJMEJq3yplVBAwd6XT8V7G2RzBlNvXxktE3LXLQx8IGKYL1klMxKgoHWipFoJbEhNuqL6lLcm79paaIIFi+v4ZVqaRlIDHIl2EDAL3fumn8KGkPINIRzwvNgtj+JhEY7vANQS3vFGat24cYLQpKAYfSoX3VQn/TA2hYHhkan0=
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	U7IHLxwZuQpXQS7YPMCjdDeVgMKeRBzUscGG2BC7fJrx7qn4Rz7ZixL2w0aZhMi/55qj+bThvr3TBzdS81T29Lt6DunYhxBcNxbisR5DnnLTpSBE8Z4uKa1tFmO4TwBkwJRVKoEczQRzzR/CRnvLxUKcYEMxR8bIwf6jO4PSxt8YQ/yIbboMnXOW6t5LPZFc0xvR4KtqhfFFJv6JBxWKDJArSM24nE0XnVnHhJCmCSOizyL7SlYqKdADA8RQyyIKYYME48/eDqIo65InNIF/N77drcHYp7dfaH1260Ju4NlwsH+FlKbZDsm6Ib2Vn0cyAxM3fjZztz6/WgJUj0QVl4Xb7+S0ZqQJ9WExEauqCXNg49+Y1ycCms+SeR3GX66d9/2L6mPg9OBLhZ16ubTmqfMrAT/AyL2IMTO/lU1Jfo/UkAU+cM8aiSQ5YMB227VT
X-Exchange-RoutingPolicyChecked:
	ng4l/mV5ugj6SxP0hioh4oJd2DrW2bNDYSfJBNjkqQbKV+pVOBAlkdiLFOy2PhzHGH4JMxkk62+jj5G8mI3xM5FRcBalqdK5JW07+8w4OrF6U+k8tTyos6Zhqg51HX2CH5h4r4eqN74GA54wND5LinWNQc/WhcW2O0w44AFvjl3BMoEM8Cj7Qhb1hsVlLptLeJCQciXDENvIQ5lDuiSyI76YEs9IG2A+xKeoAr7Zovwl+nt6in+RqK9NhrlGiO01CVeoQ88Yemb933w6zHL6rpjyDDyFNmr6n8g7wrPc8AmMdxG3WZCB13nPN/QHy/52MQQTndZhsAF6o4NH/mE7Qg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:04:35.8010
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c0e1dc1e-6568-4151-bb79-08df54e8c11e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR10MB5588
X-Proofpoint-ORIG-GUID: NQVAXNtC7y10U1UF2WKaQxFDQeCjcDQ5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX8V0q/MaMBWUw
 Lj75DEyQ44Bk6/KO6PJ7OKlJIcPApf7U2dmT1glFZ42DoU46z1ED6w997NReZee3gy+rTeoq9/l
 SLWA7koA8vHoOUoMSzExOp104wSMHG5tLIEoHa+XQBUXsLdGmg1omFqiM25CaK/gY770/Rg6vwK
 pzrJjpYTR83RkgAMk3OijwRrmYgmNKYU8PkxW9pAnHMLPTO+tciVtEiFrU83qjM0Ri/S49Q2JF4
 wYwawGnjONfw8FfTrL2rt1y2UcVqELzGKkvXa3GepKAWMptM2/23aD8t/fn1sBrCGiel5Oh9HeB
 SvmLTW/extcDeBBAVyOblxaXSqJt+qjUIu2SZOyllWOL1VsIYUsdEzBK9rhscE7JPllOo3DHM+s
 S1ADA1jEbQ/udMJseXYX0gcXP+tquKYKzBxS6okab9iT14c8xdZrWCDAqvFi8ByS5Blc6bZ+aSm
 rY6rxYKfIlG02/4wdlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX/DdUsaVWZbwL
 HqEYKNz8MW21Z87DvwkRsn4+GmzvKlPGUPkxjkbhEDR/fOYuB/+5oaym5yH4latLpm3978LO8/J
 WPSCLU6Ch2gn0+myGHqtbdvHcSQKH1o=
X-Proofpoint-GUID: NQVAXNtC7y10U1UF2WKaQxFDQeCjcDQ5
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b178fe8 cx=c_pps
 a=gE6CMw9pMCRGQsgsFAL45Q==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=o1kACPpZKAZCWsj7fAYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080019

Hi Swamil Jain,

On Wed, 04 Nov 2026 20:54:59 +0530, Swamil Jain wrote:
> arm64: dts: ti: Add LincolnTech OLDI LCD-185 Overlay for AM67A-BeagleY-AI

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: Add LincolnTech OLDI LCD-185 Overlay for AM67A-BeagleY-AI
      commit: 8d60c5026160c57c163cf1201b42afcea488014c

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent up the chain during
the next merge window (or sooner if it is a relevant bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


