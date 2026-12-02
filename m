Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231424;
	b=bVJFGiPzlh/aTr1NQq/KOqRtHP2MV+cGLX+cZ2iMSjEnU7qbnmQ9O2Rp6p4TCRgPQVaK
	 geP6UZw6K9aZHKzTb+HQ6I0sifSEzm657o99lZujYuu7N1MjwLbKECX4bDPMiV4vQ+P63
	 Z1+u+zOM9kzI3f4jZv0zgp5golVrUSD8VqM+Ky2FroGoWp73SOdT4JKDTwNarf2mcCRt+
	 mhrQY5eZQsp2YGQ2IJw83dM3KdJ0Isj5TDsCM3ckxl5J90UT3SWjnMlGQmAXs4kjTgEKc
	 3SkaOcHIgUB7hFrH5eYpJMiT79OWwTa8E4iBL1hCIpmvlnLM8zNQAYFNayniCt3L0iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231424;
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
	bh=JubGGBe0hjBg/TA43y/r9rMmqQBsXhYQAvGeS9q+viU=;
	b=adSRB4OZrDS2hQ1NUS6vUarQAE4xwMan8byUZF6VTWvrLlEj3niGXV/t2ZcuhsVF+iDy
	 l879YK0pfczH8XaSW8LGekLZiCoSz0RC4RTZwq624vwqUO9DLKJuKoAI0woigJM77d9oZ
	 iHvY+DRDSSXpgt8/0bKqt0pj2K3TmRpYYjFqiiuEgS81HR++Wk0EsL/8NmoRCqRfareqv
	 GG2OmH6eDR6YWGxGc+Bl1rzvOBDEvoC/d1zQhL5zNFKgHlYuIuQdnx7bNSgf5Q1U8c1Iq
	 2rFt+xuu/OWAvv4A/irCrqKL52av5DLoj0qHDg6ZUlUDi9cisyi3Q3pVFVfY8Xviscg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=QAlQdZ6z;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=cB7DCpm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50913606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50913606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=QAlQdZ6z;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=cB7DCpm8
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2H7gr9980553;
	Wed, 2 Dec 2026 11:10:12 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=JubGGBe0hjBg/TA43y
	/r9rMmqQBsXhYQAvGeS9q+viU=; b=QAlQdZ6z3r689LXLbPXN4MHnyO5j4hh4oy
	dFkmv3mo0taISSiDK5DXVxD5+Kz/cp2+yBtVYFLTNv5FcD4PIR2I7RSbLkx/AZrg
	m8JSQvdwHoSIwF74IQVJpYNsulL/srw4CV/hT1eHMjAsGLC7zpsIM/PBpLUC9GE5
	3tOspaLUzAyZCGCF3TShdhkY6x2FVtFMMIvSGhLh3qMgOCd4nl1Ay36l3eyizwRu
	AYndQ4+k5wdZ4L4LDLKQZwefX+KvqOmtjcHT5qu3hGIL9IsKtDbFXG4asG/hVMOk
	uve3+ePZaujLR4PhPp4x0vg7yQsCfHXr5KQbNrVq13ebyu/oyVJA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020107.outbound.protection.outlook.com [52.101.61.107])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fh8jb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:10:11 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KKqqlxeiw71mQ0NkPZRm+5WSgbUeFSG3nbdQYfeNFcTt5lYCyJ29wda+k+JDmRtoYWZO0/htLz/iamav5hlizPsmZ1KXivPxsodNJ1u9R0L7t3As42c/CY1FK+zzaRDxIBJtWgsgP4Y3bG770cCu7J5HHPYYYTSqmpyEWgZv8CC5HWfG/Aqr5zpvi1I3QhYzkI2/55CgF3cek5ZvJdvP2dOoRLxW0G09mKyo1gzjMyLVVpvHZ/cCikhsI6M6KQlskZpzuUcOoPgftbyz6rdBmbRwb7y0/U8+srkPhC27gj5YXXyvdGm3IK2alvtZ8z2rPy5m6z/4hXBjUcb1WQKmsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JubGGBe0hjBg/TA43y/r9rMmqQBsXhYQAvGeS9q+viU=;
 b=Mud+33PEvcaNbTrLVpum9VWApCwa8yjbXZvi+QNwXG4UQDzjGE1g9CabtUJvOA1ocI1gVmNHt0Hx/y1SCw6f7rzTxI+nm9DIfGBHf41K2sFqA9f7zXs7BTfJ+vDqTaVkcvid4k+m4smoR+Qm/7kpRPprNLkXpz4yA8dpVjwn6P702dbqABJiRUBl6qAbzfO5M7OM9zw4IBJumTAswolc8N5vP8TFdG6s39vEDAwrL2eG0xffCWpHsEEyv7Of548IhUM1ftyACJaSrypT+L5L73MWPf4PTq/AH8cIWqNsSRx5eQDqMmMrWKAqW6+JEwoFaozcKhYaFAstfj17Cnf7Nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JubGGBe0hjBg/TA43y/r9rMmqQBsXhYQAvGeS9q+viU=;
 b=cB7DCpm8qbHrkp2+/TUeqoHucM3kWGZSCX0dduzACwsLHUZXt6gcgThPiD+t8Mzc3kuzT8qLgYE4fEYVxPr86p0boydVTRwPwOM7LvPvtW+c/0sse2uZMDrO4TvLSiE+kdn95d6N8FDmr+EtwHTP8iiE/p7ce/k3Z9h5Fe0C2Fk=
Received: from PH8PR22CA0004.namprd22.prod.outlook.com (2603:10b6:510:2d1::19)
 by EAYPR19MB558077.namprd19.prod.outlook.com (2603:10b6:303:2db::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:10:08 +0000
Received: from PH3PEPF00059619.namprd05.prod.outlook.com
 (2603:10b6:510:2d1:cafe::3d) by PH8PR22CA0004.outlook.office365.com
 (2603:10b6:510:2d1::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 17:10:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH3PEPF00059619.mail.protection.outlook.com (10.167.243.23) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 17:10:07 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 079C5406540;
	Wed,  2 Dec 2026 17:10:06 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E42DE822552;
	Wed,  2 Dec 2026 17:10:05 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:10:04 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] regulator: arizona: stop using platform data for
 init_data
Message-ID: <axBQ7K9bMWksMJzw@opensource.cirrus.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
 <20261130-arizona-regulator-v1-3-727bc83b897c@gmail.com>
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
In-Reply-To: <20261130-arizona-regulator-v1-3-727bc83b897c@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF00059619:EE_|EAYPR19MB558077:EE_
X-MS-Office365-Filtering-Correlation-Id: c4f4d286-1870-4641-9a13-08df50971d86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|61400799027|23010399003|4143699003|11063799006|6133799003|261009223027099003|3023799007|16102099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	tNB2MjQcwDJ8IIHFzfnJ40XV4rTiVa2jYi5LBj1tKm+RFrQyEBb/xaGSJWN2D1jgsbj7o4+FvD9WOiymDblMHVLK/3w5DUbuFv/z5xQw7LOY21i36Uks8oUh4vDZZfvOksBO5f0nuRqr5lUe7s9v1rj1wEYzFiV5TyuxzYjRoH31HrQ/lHBZb3VgMddUV6pWbAcGjK4ArNW+P5stPzqydJDmOWY9/OK5fUfOsPcFdDnGx4TWm4+YNiyCNGz7CuJtKmFGKW0xxkiabMM+fW2mBceJpN61PCBtmDMVLpMNsi6szsVtPaX+Qdm9ozu8QYhMJgUseOoNNSwU71So2FCm8bgncTmzqWMb5SqlPwCVB16gXupBHHtQvc3UFeeIQMSDhq2e9BMhL9NyETYgXccNOuHUR++AVeDXXDADSNIH5ggm9y3HgOMzJJuvLrqaWcFBWm4oToXIm91wPrr7XBdF3gpvOOREhwmlnkvgCDe7cVcLbsQC8xNVW2+StvGahN8RtoRFNPZ/cK9NjbeIdPOWtTkpB8y6GtR2J8YgzwqQydSlWCugh81ddfEGSR+i0EO/gGtNCDgkH+wgHRMjF0gfmUbH0T5OS0Jts0OEVIEdgfMXwR2W2JNOZ6wn3tuIVmw7fAE4+//GlZUb52O8gCslS+fm+d/rRTiQ6tP9xGYFg5LdcnATXwOVWIhhiGWFpCvSiapil+wTT0MMM/AkCez+Pw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(61400799027)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(16102099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	azTVt/cS41s0T8PM97Vx0m/CZQYZUEZ1tUxeF9ZaCf8dCqiud04SyD2REjBU07sYrCuTLgOtNdAa4Tf/ybjRU5FZiZdsajPCdMrRqJwWnS5V3tq/24T21jiCLEB7OGhxoVjNIH9Kkj27uBBJQULVoo+uuY7UwdSduXsDQCOdQ8brOkmjOrPjj2gjFmUoyli5i+tphR/s2/TTl5sLYZKxHe/V/oFayAGcgIf6CLA1ccV98xYyOi37lEVioBkgSK51sRf46jJrd6VzRWc4jwpyO7FbcmrT4NSIba5HrMOwGKrCWvk7L0sDDr4PQElwjGMrkIybU50lAKjpH6vcUyggFi0xlQ9VUHUN19Panjz8I40K0NW2RhqdET2O6j6vZ2gzXA+JEC3jjrXARZkrnRnwwxblnAmna+kjIN9iWDGijER76U+OUles9tnGRaS38KMy
X-Exchange-RoutingPolicyChecked:
	dxHCG6ALWzYLaDvlQq3AwsrmeGfSHDbEXdFMew8pELJNcYYLpBVg0RlVGXyL0wIPZVnG83pdOpdeBsc9NyOTNCeIbU75boC6IOi0TJRuSw1dhExHpryi0mVM+uVdrrj14Ss5jtX/KZbwEa4I/BTptLSM+OBO1x8WIcRV6xKOcZ00qqT6rGSHiDpfnRD8rjz4OuoxHsV2K6tAvLEwV3ZTTpGSEF0jF/JjojA6ft26cgSo+l4LjNg5S9KnRlsYCOcj8VI4AMC2wETOXtWY9kP/ZAiHpzjuRN4snn+fSJd8gBATlV8KFGxrMFktlkqmvrdhIuzsCrRzLok6wW0EWCrzCQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:10:07.2420
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c4f4d286-1870-4641-9a13-08df50971d86
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH3PEPF00059619.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR19MB558077
X-Proofpoint-GUID: XK0szkHoiyb8icBYNYDIi_V8h8yEDPC-
X-Proofpoint-ORIG-GUID: XK0szkHoiyb8icBYNYDIi_V8h8yEDPC-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfXxFLVJizkM3ai
 kZ3Ig7RBfV0sSG9XybpgGOcCjCO/2Ykxt/uJDDBjeIkfYdh8PbWg+RTfe9CIMB2KG1PfO7eXqhx
 KUbkIhKD59oBfZwjRHqZNEKo/lCXCv8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2OCBTYWx0ZWRfX5hAavp6sA7Mu
 qydQzwwEQJroAIEV9SOQn38JU7xMBVoSOxEtDbGYBZj7iAT20+1Q9H/bQK/YXd/6un4yx5wUr2D
 MX4ob/9dLlBz150mkZdml+owbGG4gkPTTFc8qS/aXjfgJc0xPQZIfG9lrYVLmDU/ZlIQmJHw5eu
 q1vhA2+naMmGxh8ct7ZgsvL6ms16Nt7Qdxbz9dWkaWgT+lvTv7BS1AW3teCANsXB6wDZ2Lrtj45
 Q15kbPLxQ0+mE+tKhn/jjmYQxU/VWg6iJyug08RTlK9r+P9G0FEV4rYiSDkSmrNOVldsgE+Cxyw
 +IF8mVWrEdi8g8e6dOzfnuu5I8j+PHu1dO92BZQFZD30hM5GDLK0X1ejlxjuGlH56lBoAV4OQE1
 QOOeLaVaNZ0hmW3fqQ6GSfRYaQFp5qdpXoDPfyldDRYyJeK8UfzSFIVBS/Iu+fJcfiGk5DA5AF4
 qBOwyD7QE7/WSrDjSuQ==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b1050f4 cx=c_pps
 a=5R/USArCWZnskgXodYG4KA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=wX0Lnedv_koOindO3woA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 09:58:37PM -0800, Dmitry Torokhov wrote:
> Neither Arizona nor Madera board code populates regulator init_data in
> platform data. Both drivers only used the platform data field as
> temporary storage between Device Tree parsing and regulator
> registration.
> 
> Assign the default init_data directly to the regulator configuration and
> let Device Tree parsing override it when present, dropping the unused
> platform data parameters and headers from both regulator drivers. Also
> remove the now-unreachable zero consumer supply check in
> arizona_ldo1_common_init(), as all default templates and Device Tree
> init_data unconditionally specify one consumer supply.
> 
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

> -	/*
> -	 * LDO1 can only be used to supply DCVDD so if it has no
> -	 * consumers then DCVDD is supplied externally.
> -	 */
> -	if (config.init_data->num_consumer_supplies == 0)
> -		*external_dcvdd = true;

This does make me a little nervous as I think it changes the
behaviour if no DT is supplied, but it's definitely more normal
for the part to use internal DCVDD so probably fine.

Thanks,
Charles
