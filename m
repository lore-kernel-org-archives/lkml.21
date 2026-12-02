Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231864;
	b=q9759hVWN8gA3M1VujN9Tw15KV9ymDgpvKYYV4lAr2csSjGJGhQahbEdl233h+vD4L6S
	 JoAjI6Vk9mN8nF4izXmQYsdUKP/i7pfVG72f7GclgjZyCteqcJhOlb2lNcHKnzouo50ZZ
	 6n/ayypszIpD+4+vx1fSHDNIucgJDojf6gFDbN6SDdMkplbVnUnUQvVV34bJZk7j34CHY
	 u46P9DBwqXMllsRtWwNGobqPCpSXdCFyBAW9RwN5MgYC0cV2Pwv1XWtWHYYjeHWVsTYao
	 xllbaXn3M6oW69ySV7ka+vGHou366Tmf/WRJ2AEzxeBEFaoEa1OPjK5/pKZC1rMVv5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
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
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=rqBFNf7//6yp5RiqIgLIxx+XnM6Rkyh6roTydTMPHyw=;
	b=Ih48Rv66aMrGGkUIb7p3F/TexvcjRFTIe0aNsdaQxB/euKLXHQki39X3XSA6uQnu+2zb
	 yP1rkSRX+a5YVvQ0QsPd5yPQgUsuYXu4f8hgEGDrOhY3mCymNRz3SFWWsAYO1JnLxF4sT
	 jbrIwS7qArl6mH9yB+o2f3Vf+ZCvcAKkcH2Evhzu66lIEEcneLDofWKp4TjjeAGZdWZca
	 jbseS9B6d7v52TmjgLdoQCNAQQB/QZ4kpo2IbnL2KMkxthxKE6AcFUm1gPecT+DVe9P8Q
	 U0G2FaSAl5pfXCNr2R8OSj34lbesi4xLYBG20kf5Yi9S8yb3OWBxnMQa7Y5E79AeS7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=k6+AR5wy;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=hhoTJcc9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A00B606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A00B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=k6+AR5wy;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=hhoTJcc9
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FdTrC824426;
	Wed, 2 Dec 2026 11:17:41 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=rqBFNf7//6yp5RiqIg
	LIxx+XnM6Rkyh6roTydTMPHyw=; b=k6+AR5wygF3k8GGw8xd+4RcJvbaV/mqmmh
	hGrAKS6JiYK3L2ZGOBUjlWHKf0sDDMCrtWaDLx6XnEimgPrJv8f8qi4DVcnAt06k
	KTENssD5dEQ6UfBBCDd9wUi7vRL8cRqe9G1Uo3PLiwyIVe6IZU89iay/X8TwzdKa
	05SfrQtDGfyfAeqWVTYAgYHSkKkm84qmUATrQFWhZ5pGz+Q4MRqNO+fcud039lCe
	BTmBBun/WUoZPpNtjkB3sgfrPKe5OyShN9e+uAc6INamGNjTCOLJz6/2FoPu1+e0
	MR8i/1/beNaoIK6IcV0ji79Q8T0kXLdnMiVTTI/saX/zx2Y835xg==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021084.outbound.protection.outlook.com [52.101.52.84])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fh91v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:17:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H8gR4IetAsPETBalQU2PhKkHqq7N2PBYAoCvnXYIPI3QNb/n3Ziu8YQLd1vuWPj25u6+GDzeBkQMLETNvLCq4B6pUoRlvBcOuQoG1FHWBhvuQWbcfjwypGcqAE6ZwOSJUpjKGZCGAHXWK9dRpKLdB8Eio0xJXgvQAcIx4MKKXK3acFo2PqZgl3B8uur4MuimQu2K459ChmsZR44vzMb8OCuSo0UF0G7LVEP5+lV7I9d4URBJstuB2yrU6DI2c+SMInuAIpupI6SNWUQpEud3CIcnDG048KSRhLYlYWuxAYwuRGYZht9QUX2ht5Y2SdHt76lHPLD0jGTdahtoAbH8rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rqBFNf7//6yp5RiqIgLIxx+XnM6Rkyh6roTydTMPHyw=;
 b=gePyRUgZ+4ENum3ztv2vUAVlxn2xCF3YrguYertWMoDNYReD3Cma8F5fzxJw6xtxLtwB4UmDj/l1xD3GleL+yn6BORaESnFA6DszFI35CDjENJj1iS3jwZcmBzFhJVV03BftTv0TzzIPaTcwBwpbmElnFyekrQP9dEiKSqnhlWUwj7oDqBuMvvFZcQJx0lp0cUlqzi6vU8aKREIfucHi560gbUaPN3mVLnih1MQh0knuvBN3qECPrb4rGb7P5EdSBddsv2BFxx+A6Nr7OSaZ/xJ8cLCpqwBVz+E7Wz0IY11i6whksm2Efw7KLmYXqcf1uqJ1bfqkVXWAn57Z8Lfqcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rqBFNf7//6yp5RiqIgLIxx+XnM6Rkyh6roTydTMPHyw=;
 b=hhoTJcc90CJkERUtIvMJk9/GJ78BunFRJmyy1Nh346WjG4XFHrQG1HUW6udAme8UXp8XeIXQLLQCt5rGiIdHI7TB0ggMg73UY2lJU4E5Iz5eUPo+FsEmp8glPzNdvQWmgAYVpLyEo6MQnwa1/65SU1zUwnDb1Oo+f9vCFuxckHU=
Received: from DS7PR03CA0187.namprd03.prod.outlook.com (2603:10b6:5:3b6::12)
 by CH9PR19MB9321.namprd19.prod.outlook.com (2603:10b6:610:2db::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:17:34 +0000
Received: from CH01EPF000BE94C.namprd02.prod.outlook.com
 (2603:10b6:5:3b6:cafe::5c) by DS7PR03CA0187.outlook.office365.com
 (2603:10b6:5:3b6::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 17:17:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH01EPF000BE94C.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 17:17:34 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 1A731406542;
	Wed,  2 Dec 2026 17:17:33 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 03BBE822552;
	Wed,  2 Dec 2026 17:17:33 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:17:31 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] regulator: arizona: simplify Device Tree property
 parsing
Message-ID: <axBSq3N9F8ciw+VR@opensource.cirrus.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
 <20261130-arizona-regulator-v1-4-727bc83b897c@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-arizona-regulator-v1-4-727bc83b897c@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94C:EE_|CH9PR19MB9321:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d7faeb5-a7fb-43d6-ba4a-08df509827ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|61400799027|4143699003|11063799006|18002099003|261009223027099003|16102099003|22082099003|56012099006|10067099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Euh4MX7TrZANSMjrorM3LSaBrV2MNK5jqnrjTv1qoYMgj0nlBKja3czr+zLbmdQTUnPFVQzEuEedv+xYh0oZqyVICyTcUebSgUVYxriDobLD6puEvZeDr69SgnshOpciWbaRM5ZcdCEUHGamWTpmOLp2yM27ywKkOmXo1mEXlPMOCPHzFnKMCxhH4aF95/0A+C8tm/Xq+DbEBOVE5/X14j6dNsqHFClsV7NWMKwDPUBtJvFpvtgX8WW9JwHHLToIUDWd1/S+oPJlMakX9RRQrNVSIviW0Fgh1n23Q5v+M18wkOiMlIK6cHC46dacFwDmxQpOuZjHRpIScrTqh9i9mQ4U5XKOaLVB4QShfeALoLl1IL+E2ZP3mbEtS5er3cKLMSRiy5CneXXOj/H0Vene5UnA8x7+8UXwDTSM50i7jx3MBoLFDhDgybMi/HEjWllTghAcQtMFp8ohwaVTQd/1IM1KEM8yaaxgT9xvSlDyVRiCOrqQRU+qcpcsM8J9+dM9YNRE0P+nDiNNY19eWV4+189VCga8krQEpUi+2o0YzIgD5V6D2/OX9JUjmhfCdgo0S0lv6funp+oHckh92vSWcyPEva54/gesPkpYM8HMh9DNS47gJgpYdMuyQpdO5rZp2Zo2MKllXo3GqHHRlNrxt/GfAkiV/Tq41juhacVSAf/JeqJhqpcoWddD5gOOdHB3mWZPXsXq23/SiJw+Vtl2Tg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(61400799027)(4143699003)(11063799006)(18002099003)(261009223027099003)(16102099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	y3zgTWeNSOPCzIqDySaZkTb5vbnJ1qyfKI9VdK9TCrrIblvxDwjKG+uowjFJClk7qIQB4rGb3ONwcLtXJzpekYqpCxzVyCN+3vm3rNI7GGN2eaxZf3C6fV8JC9HtZVvZU9R1haO6Zpwdu+8EbvPaG/3tBoOs/qe1pWXuem/l5V1fqKRMV3OwPlR+suSTQr589GVBN7k0AA8kGZDfMwt+8J6sjgKqlN1W3UAsmtyefw+oKF6wlezHDideGwtmKlos0RAu30f72ZqqBwi5PvEFaEJjSt7w3PeGFiAEmMHrSZj28AvxWq+k2XrQ+GHm0i/PVxcIdGPrSLXSAppkHj24kVU9kTT8Kj0Fr8lhT6KdnL0K/7mfUu/JNxJpYnlgoqwMKDB/hIOyca0zb9zoMurdr8GYS4RgBt4IoX27E6F3Hplypa7GK0YXHE7LWIJmsDXv
X-Exchange-RoutingPolicyChecked:
	ZFMz0fgeVyvqCglZkHxpUbyDO6vq5dAHlR1Vc0VhhkqVqBxdm41q0IhNgstH1IwZjDidLRWszWYjn2enIcKj8xIwVt8APp+q0xP8ta4ZC3bYjD+cay/fusLOnypVnl2m5Jy9zK9rXcIOjBvY+cyGRZDvxXL54DhnXSReZnMQoKL3xvECLKpaE18ah6ugY1UWebt5aAMngzDuAEoF46AwKS/vnblMmiAPtXyUc2kZjwabN6KXBs98dEe2NnpFQCY5sq3vUOmgzNTskmK68QmoOcrXz9k3sC5dwybzEoOe9drTNG6kcUJNOUL6EJWfbM3reO54nKU2fAKeNT6pk+NIlQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:17:34.0359
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d7faeb5-a7fb-43d6-ba4a-08df509827ca
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH01EPF000BE94C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR19MB9321
X-Proofpoint-GUID: vlP6MxrQTQqJaW5luPrBc9CHYItf_Vtz
X-Proofpoint-ORIG-GUID: vlP6MxrQTQqJaW5luPrBc9CHYItf_Vtz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXxtBFNBW0g6yC
 Xn5fsYifhqmPwu9tM8jZnqeruEBmDc2tTqT6jwv4zuKcnF00ybAnXSFrbsZNi3VGVuosB+oe565
 O95FMyOXgUi9/B+bUFkJm+1ZEuJkdgU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX2+7ptBl4g7rN
 yorfb4vFrRfIs7frxYZ3khc0SNJdV17djs5qZT+gef6bf7PrzweD1hPVLFlGm/c0AcgrsR6dG5l
 6Z/axsJ+RIjqBf5JGi+Xx9FfC2WdJNyNAlxfPD75mNbwz58R76Sl0K/mv1KERyAEDmjIT6hTifV
 dFLLnaIkIlmPcxae720RwOwjOY2pIXEl9xuSTlxKy+q0anM1L+YpYe6cXotI/Gp9P5u6vHgYrED
 AmFveh+r7+XnRXM4BAaUtQosqd6XYujHgjvSd0pcObEXawhIv9Sh7wbqTjBvNIeaM6p2nnMiNI5
 StkJrmb8vfj3eLLlwZBk09D/AKncr/3YJ+5WApUBCVLXxVSr0owWeGLqVIupR/TNpD7YITxEq68
 2WTBOIDXW9LfOyB+RlNdf0zMhcFfgF1HFSwUixQh2nExNhsfGXgAELhOMpuLmFBsKgqUWgO/s5b
 JKWP2vD1AnsPVuVG3LQ==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b1052b5 cx=c_pps
 a=0I/lWAHw6mYlwhxI0+EZog==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=3GqXqYtNorze9NQcf1IA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 09:58:38PM -0800, Dmitry Torokhov wrote:
> External DCVDD detection in arizona_ldo1_of_get_pdata() was split across
> two branches depending on whether the child ldo1 node existed and
> whether of_get_regulator_init_data() returned non-NULL init_data. If
> DCVDD-supply referenced an external regulator while
> of_get_regulator_init_data() returned NULL, external_dcvdd was
> erroneously left false. Both regulator Device Tree helpers also wrapped
> regulator init data parsing inside nested child-node checks.
> 
> Consolidate external DCVDD detection into a single comparison against the
> ldo1 child node (setting external DCVDD accurately even when
> of_get_regulator_init_data() returns NULL) and drop the DCVDD-supply
> phandle reference immediately afterward. Flatten both
> arizona_ldo1_of_get_pdata() and arizona_micsupp_of_get_pdata() by
> assigning the child node directly and relying on
> of_get_regulator_init_data() returning NULL when the child node is
> absent.
> 
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
