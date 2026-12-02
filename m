Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229790;
	b=VRf7UR/d38v9XD7am22QzufERiERh6RaYNOmM9zuZG7fcAzrVysce5spaR09SxJONaBR
	 iTlAaZQpXAsytl7OpfgUhkXVMkDeZCjE7f7PuPqagBVk5nBpFDfxScf6OsIv8R5IDi8bV
	 js5tE+pKuvYwcFm6Iuo/qZm8q9XYrXoF0N86pxhv1/Zn5KekNU8zDI3UInCdINrJdMDGG
	 syATCmCJOgoY8OK6EoLwGcEaBN98b6/8WMNvxvWNkwOLTyo5AIdOk1dmeTqbdz6xc5BsC
	 YSgCB7Uxh5TbMSHK09/bXrnMaWRayhLqEB6EIOMxYiXRFbqYHByWUO8bYH67TcBg4nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229790;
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
	bh=H4tdzRa6KxzoM83A681/wr8sj8kFEic4uUWypkqXslU=;
	b=WioCiWTgrTrGSxyQ5zyUYwaSQdazywFyOoiU1bfCIb+gLGQ3x3lBlupukP0dAtXZo+zz
	 YaIsPfaSDoP9tUpUIAxsKRY/2IAKOZDetlUKFaXKcqj+OM0NbtRYFTnJNjhaMaRAkK3as
	 of1/t0Cm1/Hxlcay4sRNMTedCkEj+5emEDFFV04r7Kq9hkTjEwHU4O6SiRkIJIho8QQJ5
	 tNOaX58BJnezi7vHptgly3jt5rQGA/jreQTOYi+NeiZNSX1IARH1vfP81HX2L7tzBzEzU
	 Z6Tc0BnDuBSDPFDrcGib6QknQslrftiR/ICvg6MODgMJ/Bj2yZF0fpxqAt3zi4x7MdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=czwZDlTq;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=oJipYwjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC8D606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC8D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=czwZDlTq;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=oJipYwjM
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FdTjL824426;
	Wed, 2 Dec 2026 10:42:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=H4tdzRa6KxzoM83A68
	1/wr8sj8kFEic4uUWypkqXslU=; b=czwZDlTqpwjrZwSDoYCkSWP3fOAeKqZabR
	7IkzpBRQGdcSexwSdJVMqXf7P0xC2CITwlvAsOxqVJGfTftAsyR/9NpNAb8+QJeC
	UTOSjV7dziHTJ5UOkuAHdCVtDKEz2kjdhZ2KvI5CLMpLLThbRrbRse3MGzGl/BnH
	gOXGiqCvnocfF1EZOCm+CQWmI8P4ke2SdguWVp+lEkPypzQUiRjbk4LaKhbUfLHR
	bkml9T+dbsTvyTN+xBG4rozg+6pFyG1VNUPRp6PIm+mGkPop3atO3j72gL6wGqvR
	Q0aCXvPx87BaE4PvBkrN0P+W/17xJ41ZlHi2J7gMc4P/91FAcrKg==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020083.outbound.protection.outlook.com [52.101.46.83])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fh6kx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:42:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TZ4WjjYZpVbJcObj191NBe2tM8J6qVaXqI0ArObS1c6mx1g29aKkifXYnZUhWD8OIREsLmFhVBqUQrbIVg4Ii8g16911+so7wE2zttjR1CiajUVQLLWUQBU8ihVm97T8jgov8QIXfaizcdfNJqy2I1hZo1aKx16PMG27tfDGURJkv/BoeSzWNI44BAUhc6kpvQKX9lqgB7nibD43jhaKn73VHG7uZPROhyp/lbG3xhtuEbBEOWK38aO2Gg5myPKwscesC+LY8/jIw03qRLokRkSPHf+myrUkUN7Zn1GXGEhz6T2l6zQe/cq8X4FKDnsPBza813Fa4VdLDLUMfhTNVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H4tdzRa6KxzoM83A681/wr8sj8kFEic4uUWypkqXslU=;
 b=dUp84xHZ+MO6qX0puTA4zfq+zDBRXwgFDJfHUblbxoa/TjXmkLTotrjyJHvjM4CCbKrKmg/Getaph6vZ7+SfXgfTkbbExGX5AJt4oJSVoQYfdtN27sM+nNP6U0gL8+9pOKSsPQsKzcUYBo6Oe5kCIJ+bpfQrs/HCz+7DebCyAjNW5j1b5kUu1Ceq7454dTvZLDDrMr65jfRoaaUuWcgU4OFnvAmJgBUWKt94sfqQh08GoPxJhUeAEIy1YEDSJwDrZuXClPtGJovlvoZKvyVASYULQT8Acm+CFwYhjStMNNtxcVXBADGm3si381pdAwJtOKtj5wa6SKTEv0d4IUruxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H4tdzRa6KxzoM83A681/wr8sj8kFEic4uUWypkqXslU=;
 b=oJipYwjMOCCYyx0p+3AaVlXBTSzTF3G7QJYG7s559uZXkmosX3JLSH4f2BuQEkMs+cYtmQUn1KpKX18Ihnby2NmdmaVqAH3CpQO4tAyqLViVrAf4NKJUUjcrdRMIhV/fHE46rZPS1sRdhUkHNqSLGX4M1+zlSPUf/oA9slPGX6Q=
Received: from MW4PR04CA0232.namprd04.prod.outlook.com (2603:10b6:303:87::27)
 by CH9PR19MB9683.namprd19.prod.outlook.com (2603:10b6:610:2dc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:42:46 +0000
Received: from CO1PEPF00018869.namprd03.prod.outlook.com
 (2603:10b6:303:87:cafe::36) by MW4PR04CA0232.outlook.office365.com
 (2603:10b6:303:87::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 16:42:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CO1PEPF00018869.mail.protection.outlook.com (10.167.249.154) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 16:42:45 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 9680A406540;
	Wed,  2 Dec 2026 16:42:43 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 7C9B8822552;
	Wed,  2 Dec 2026 16:42:43 +0000 (UTC)
Date: Wed, 2 Dec 2026 16:42:42 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] regulator: arizona: always parse device tree
 properties
Message-ID: <axBKgkWFdftP2j28@opensource.cirrus.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
 <20261130-arizona-regulator-v1-2-727bc83b897c@gmail.com>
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
In-Reply-To: <20261130-arizona-regulator-v1-2-727bc83b897c@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018869:EE_|CH9PR19MB9683:EE_
X-MS-Office365-Filtering-Correlation-Id: 55e12681-700f-4790-39dc-08df50934ab6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|61400799027|4143699003|11063799006|5023799004|18002099003|6133799003|16102099003|22082099003|56012099006|10067099003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	4dUAA+pfmkwYn8Wedn3lFJTS5xygu2O9xvobhtM6TabJDSH1WEyg3GWbnEnb/LcHypTimpV71tWxkzs92S2b3DczKPgGr83JaPNizdDyU0KH7TzLxgQanEkrMFjxiFKHEEdEfjptsOS0hdH32QvBr4SO12st03p7QjCfjnI0lwJw3yoHsSFOMbHPYgHcAOy099N4/gvT/J+RDSK0ak9xWtPmtJMAE7VaPCaGjpaU94PIYYe8EJi9Eje68YxgqYH4QNrxgdKSf2xs7NugWBmYPQ3XAStkvCYTcmxQg3k9zOn9blQBRFq/5M8qa7tm/rzcYl0VoFe5GTzzVIWB62VDcslWtf/AMv1m8ZJx0kMxqH8eP53+AtQWG4NNfvSgQxlPjz+e6klIE9BHkrZ3qxsD/p8V8offb1uV9XQHuAD9XThIc1SSbb3yIYHY26x9rkoAx7VU3hF1Kj13OzujBTGTr0u9UioSO6sZLtIGwFMba1oG9hXiXAM2srWL8Xdtksy6Ny5TaJTy/b6+dOH+/IMqRCbNlltz8fyuMznT47mIImbeE8Jg2jILaRcvBXGKVCqM0tixYSVlrUCgj63rca78/ues9XvJcPWglTKEI1hzeDROu70EGlMUQ9LJq2ZgLN39onlZN03/xqyCDUasZiFhRDZlHMuAR5z9wi0XFRrkTdTwkCXOOlmyoqEsSGIjR7CjgfTZ01jDV/wdZW0KG1KOcQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(61400799027)(4143699003)(11063799006)(5023799004)(18002099003)(6133799003)(16102099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uIzOjho5BnnokjbiyVthCd0EajLMGNSQl7TZ+XNGm85YHvSNHj9YFzqI5q68Qin0iiwen2vdEPZNpbz8P/GWH1ThOajk1Xgnk8Gi7Gl5CFhRntGRCPl0XLTDwE92JsTUqUH/O1rQQzSFPB48dv/CdVBJA7gJcmIh1/Escl8Qolfsa9+xZ2oW3Vpq0vFioTEQK0o5dVKsZ/pg2SYHkSkq8/iUYIqSv+sx07UYzcW2TPYHPh8hPQcsnDjIaHBU41TfaMEjYJdoaaiwL5fWHOlp75zwXRAy5WhuwpAfMQiRyA0jD6amUluFKO9+1IbPZQ5NkJK6DotaCF6gKriy+MKUMgdyJ4zA19gymCgBSli5DshH0CVtBP8nK+uo/rtmoA9AnQ03bYW+Opmvhnkj6hkmLXs6c/J4sgxGMx+052R74k2eZipHbayRtvKJl9WGS4uU
X-Exchange-RoutingPolicyChecked:
	SsTc5ifDz5+93KI1oWNpnNgyMTo2B7iXzGDP+16PkFz/HzfvTxqOgRAsaDLYsSjw6S6TBLToTAtR7O0Et7rnIdpe59+jpwnccROCxOFojyjgNhagD6XO101AgtF/nvjEYmOczCPOQhVOu/E3NOcRvSAJ6rwso5W9aejO28QPoNURmAqlzZAIkI60gSqYy99izkQcplPs5eygrghDWYMf8HXSddmPF+8gLJADXZrA6lrXOvkHmvTdiiXr17qFvRQJax9zObDruG+k/OWzYK8+cJykq67aMCaJomVNT83bcRUy4D2+RknyHx4v586DZ3lryc3moaUFTWUYLDMzA4upHg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:42:45.0504
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 55e12681-700f-4790-39dc-08df50934ab6
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CO1PEPF00018869.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR19MB9683
X-Proofpoint-GUID: L_ua0Zl36Wnv6qog32_qi0mKdfU5bY7A
X-Proofpoint-ORIG-GUID: L_ua0Zl36Wnv6qog32_qi0mKdfU5bY7A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfX2aUsZEhJyPp8
 MaMoHndojPw40KuTYlPzgeib8BrKO/baTtsTBdlcmdz+sRJJ3oZ1RCG3hMtgJE7vEJvFtcvejhs
 S0vhm3mU59hSC2KMzSiH8EhQ1Oq0JNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfXzvjnYXYzfW7y
 wX4I4cbqNcAw5QZdlNaHGWtko6cpj3BSGkWZ+sxoL/gGtLol31hWMwa37ko/aNTieiMcG5kZeBv
 jIuIks5JSbZafvyS3jCr/Q8MzxJrhONAHC0Spb2zuVjMkYr3g38j8w8lyrJT3zI5NgegGmtJX3Z
 HrNb/Koul05fcYU4m58mldA+RcE459lsQngQTJMEb87evUgjDe85bq2eKYzcdtfOZsmq+gaggLt
 7ybcQdnu1iu78cipMiyhR8RkWfwmqevwlnPmi6Lst4jmuf00jnJ14xlNXJhAhcNE63Kox31EvY6
 IBxl/SzAXgTBctKnhuyXCSn0A31si+HqQgoLKS2DzL0G3RQ1umEmYhjXmZUweOfaKRbOGyJmAPD
 KEIoFYrEKh3XC8SvPqdWSdY5Amvn0n6C0fSEn8E5U8aJK59W0qWW6x8+D/YBA8vcj3q2wpR7jzM
 hsln/yVvWl/Civq/0dA==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b104a8c cx=c_pps
 a=pfgRl+3joWazjPSajX+lRg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=WIS8EY5oYiRakEtH5YQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 09:58:36PM -0800, Dmitry Torokhov wrote:
> Always invoke Device Tree parsing for Arizona LDO1 and MICVDD
> regulators even when parent platform data is present, allowing DT
> properties to configure regulators without requiring platform data to be
> absent.
> 
> Short-circuit early inside the OF parsing helpers when the parent
> device has no OF node so non-DT platforms skip OF lookups while still
> registering the regulators with default init_data, and CONFIG_OF=n
> builds fold the helpers away cleanly without an explicit CONFIG_OF guard
> at the call sites.
> 
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
