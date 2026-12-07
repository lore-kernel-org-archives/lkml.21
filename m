Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796687638;
	b=KEESrzfBZxdB+EfxwZ8esmGh6XH0A1UnxU6xGePeL/bJlcB44tMJuXSuxxQaKGA1jrEc
	 GnVEDhPZhdaUlAtz59QfV6P+96Jpwoj9zeNQBDTl2O4YKQO4LoaEFDk/vP5abG/RlRnp8
	 AbhX1FCKa4cjV7WxjLLhUg3ncM6RDQY9goCg/WSFiTp2y5GUewGsRREsOmsM2gCWztK+b
	 Z31Hrnw/zilBDHn9yqHGdv1Ovhz3kR0bmhaRgMr7GqDOkm8X/4s2oPJT3U8Kn08H/eIt7
	 J7H+am/FkAlvCpp9sM/VR0W5vxlmV8FlQc6+VMYJ5EGB0msJllnkoQUpA5OlQIsfUBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9n6OB4QT/S+69Fe6jq/uqUGC78J3tyLZMq3Xbewnjwo=;
	b=0LOkAR4J/jpR2g4+9OR3vCPZcDmfnNX7d65x8CtPq2qUAZ+lSSCOC2O2UIJNEdikUbcw
	 wGKod+cf/KucXU+Gs6p5QhoyZ4JHak0LY0OvarA1iFxy3RrLbE815hRPtfeOSTvccj7YR
	 GofMRaQzdyR1o2ZWsbuPwHJQ/DzjPMbxAnoFoKf5RhAwWjWxFIMpzeO0urpAj7GpCfRVG
	 28ROiYBpRZZwBXBvN2kKmKcmvAnbtypwxnG+EnjnC0QJ9W+yOoXUpQW4EKjEliaodQsJ4
	 QQA1xvQUjbKF01yucW1La2qLbzbCyPCCg8fPj6uNqnq1XZFsrRwO5sYzNtfYoJW6XbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=XwSBFK3w;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=uMP3Bo72;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.255.51
Received: from mx19-00a35602.pphosted.com (mx19-00a35602.pphosted.com [66.159.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08D3606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=XwSBFK3w;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=uMP3Bo72
Received: from pps.filterd (m0510869.ppops.net [127.0.0.1])
	by mx19-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7N1Yah3835100;
	Tue, 8 Dec 2026 03:53:39 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=sel1; bh=9n6OB
	4QT/S+69Fe6jq/uqUGC78J3tyLZMq3Xbewnjwo=; b=XwSBFK3wVTEuZsMqdQbBF
	L2wKMsmRR7mIp1n5VwlhtoZfh0RYZvUJdoS7Po1Hja8nBUI/C+xqJ55gMc4VL86b
	8xw8a1to/2q8WWzWctbqEeKXFptvWvZC+4h9peBR9yOVZeImu8K8IrDpK/AQkqsh
	YvnoJ1/emypllBdg3ZxF7nFvr+9FSLrsADmXw8gfeKN843spd+N5+aoVg2C/6nYp
	FOqKOgGmw/HaPSqQQ5j8sBWDH6TxGN4qk7afVJ8M/eBZjJ5Sg/TRW6fwEjhBEpD5
	p5I9NVb/lxmkABcHQHOwv39RbaGSr4XQ3E1frM5Z0Ha0b7xuG/8C6uEt3wEs/YD2
	g==
Received: from dx1p273cu004.outbound.protection.outlook.com (mail-uaenorthazon11020104.outbound.protection.outlook.com [52.101.224.104])
	by mx19-00a35602.pphosted.com (PPS) with ESMTPS id 4jcv621ch8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 03:53:39 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GNFFWroNJH9+cazZv/U6Tw913aqHTDsLr+aCA1B9WSy8dUQHHYDhB9wYF4ny55dhy1Yji92AKVkTOdkZdmYbsY/J2kxJcb3NYwged6yivDbdweW5GlpsGdjge5RoGK2ZYj8b6XtonB34mOkm+RwNTst+fVZfS/+4+RIdFUb9flhpn6kgvVCNjvDhDE+kFkzuybH2UBdAFcil+IKv/MqRoDxRJERR9asE5eLAJwuzsVMcGP0hN+IC3nJgwVjFtT57aXqM1dmFwyQs0GIsAdUykwhI35gQS5kvLjUQHnYX3n7ljYYyfSphdoNCen41k0ugBUIaLiQal9BWz0+oypaZLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9n6OB4QT/S+69Fe6jq/uqUGC78J3tyLZMq3Xbewnjwo=;
 b=CG+QKyYjkEWJGsgtCtnA7gzVg1Sp5T7jnzadGrS4/hLRf1VCbNfW4AHy/BQj/Y7pDvVTu/4FjblZ5NBYnCxeLwCgW6zJDBpwv7VtAxXb5fmzOxTXPR+PWIGZ85rSxhYIsBomjUumwgconnYwxwUaCE0Ln/4UoZlm13zHlM+R9tQ7stZibMCeMrR0nGXU4aA3zCOYysgZw2rdcCsuiXu3pKTmFzBZ8Qqb3kIL6aJ3VvyIgpeYFMbaVShfmYqtwl7aA2/QjV+0X0sICo4VOBwGH1OR+i+v45Ca2ty9Es/PhYycxOuBOAhZWOPxLns1ZuB01JivlDbioOY0Wo9rpsL0hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9n6OB4QT/S+69Fe6jq/uqUGC78J3tyLZMq3Xbewnjwo=;
 b=uMP3Bo72R2uBuZDcDPx80GQZMl4ZY+LPDDw2OPKnV0Z9FV/eu2cobmtRNPbbi4lUz8tN50mOBqI6lKx9kHb1CJVUtYiUy7UgIxhLOF8S2PuodwMsPE5htR3mGnykr/F6wl7GDh0smgDdi4jPWMsb/8o/4D1Ivqpcz0+Gw9YjeeI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM (2603:1086:300:c1::5) by
 DX1PPFCF1BCDE1C.AREP273.PROD.OUTLOOK.COM (2603:1086:308::1a9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 23:53:37 +0000
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815]) by DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:53:37 +0000
From: Cody Wu <cody.wu@mbzuai.ac.ae>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, Cody Wu <cody.wu@mbzuai.ac.ae>
Subject: [PATCH 1/3] lib/zlib_inflate: use root tables of 10 and 8 bits for dynamic blocks
Date: Mon,  7 Dec 2026 15:52:22 -0800
Message-ID: <20261207235224.1685-2-cody.wu@mbzuai.ac.ae>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
References: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA9PR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:806:20::8) To DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 (2603:1086:300:c1::5)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DX6P273MB2314:EE_|DX1PPFCF1BCDE1C:EE_
X-MS-Office365-Filtering-Correlation-Id: 757021f5-a716-4d23-5850-08df54bd4f6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|786006|366016|376014|52116014|1800799024|11063799006|5023799004|18002099003|22082099003|3023799007|10067099003|56012099006|261026140227099003|261022115727099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	IqW4T+MEO5sRLNFkBacCl/ZWBHD4bRkdupJUVB+T2zmbF9Bt1100lvYXkYVXbFH4j5dquH9JXtGmCbO89USb6U3nNKuyPLYQl6J3/yaPSLYurHNTpp7YRd/7wpmQmHX4B38OitWGXHLAPytPxDzivyePkVhhIhUhDgcKuLrU38/PexxlzHWKZWE8wnbKL3muLD3SuNX5TyxVb0hCMQquVHcN6+h7y/q5rKQlf46mgan8MyohcshWRPMZwBSurqE6kQRJYBiii/u1yk7iXx+UCN53DgnwtNecp40sDSFluA80NzHm0FSnsYVgorOo7jaLZAcceFOFDrF9zDABJ2AXQPn/SZl0I9c2W9HyEyVl0p2CFHHIicbiuzu9Ti6vNQcwrSKps5pZLpRloogOYikFmknMVs3Mn8ma8M38iRbhoK7vyLjp8GILT4HxuUggIy9WzVlCSxm2LLz7gh2twCZey7jVhUpAhi4wBFFPIl3DUFAjBkULsl5+HGYRhh7Qwx3ro/czX1Q3LvbyseCDjE7ZesRAzElKwJC/xfyqeCA8k4HkazoWEF8R02wZLGT76ummG9/ph+0cnGxoJqM3DasBOvYOEatNLXz/cbDvqs6t8nM/1HU09151z9hQKOoAj+2XmCrUT7eG165bD5Ta4uktm4bBPTRcXGP/Im8A3RD//4wgXmKRoXLR4VPGHiCv6hQ4tV7+uelSg2SSV/u8oKCSe75rFydyTBwrqxCPmUOKZZU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX6P273MB2314.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(786006)(366016)(376014)(52116014)(1800799024)(11063799006)(5023799004)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261022115727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?G4mMRKUbC8+bqQoPdanvVmeoaK3G/fNioYcbPhEXhs2G07DekuVLbJw5PZab?=
 =?us-ascii?Q?Y1QpWRrhJWKcflOCoKp5qdYWnN/kEMEhDPHIqiXUdmgkwN7TF/K25z4+Qa5h?=
 =?us-ascii?Q?z+myaagguyibCIPOaWgwN6euC82JNeo/isBVBhISY1fk7sWuoUqxk2nXxMsH?=
 =?us-ascii?Q?cbDsmIamJExI5Z1OOC6PTjUxGfRlKImvhEP43DE0u4fUvK3qPkJDgA/I3NUC?=
 =?us-ascii?Q?9ks2T9pAelQq2vGU1xou9XrQllqGO4Pym23/y5aZIfRIl//QOGdlapcBu/Mc?=
 =?us-ascii?Q?L3Qx3EhQfM1waj6NOt1J0jI+m5XbLyJxDNX2U1kOq83+kMh6Mf+wvb6zXUy7?=
 =?us-ascii?Q?8m/Bml34u7RlwTxJY48mExYzzMi+KsVEUN7CG6Zbm3PT08IAb0v9TjXPxTir?=
 =?us-ascii?Q?R+SSmBhhw7OasT/MOvC4Y5cVt7S7tjC9g2Fg4gE7HGOd/iTMu5dspOYjsbr8?=
 =?us-ascii?Q?XoQEiFUXeeIpRutSgnHQnFLdTtQRBZgNYafsbJmEmm/TJm13pHydl/+QewcB?=
 =?us-ascii?Q?1qlIn7d9YoVc+9iR5a9NW2RoqesdrYKTAXZR0+SHaYJPtx5XDmd+wDk3BHDL?=
 =?us-ascii?Q?rm3hgzYzhPWR0Aq6OSVcGyOrbjaTw+2XXS7+xLMgOq3Q+3oWV76VIi7GPK7C?=
 =?us-ascii?Q?bolq4d0jfpRu0x1TRGq+CehbANS+snJK8WNm4sTn2zzjz92LokD4k/BlZ+Mv?=
 =?us-ascii?Q?oPAptBSPue1I63MWaNqy9VWqM7aWOmDb2AH5uIDUVWkxsO4e8lX9BA8SRdaR?=
 =?us-ascii?Q?eTe3AoLyKY3MJ0PiqOWveFUmBl9+YHhQZqGXKEDEKCQJwPfaKBgJsa92doY9?=
 =?us-ascii?Q?iPGwQNzHPRO569jFqgP0OoTf05lbaqf2YTwTHX0bCOlSdWrnQl1T3PI9QwlT?=
 =?us-ascii?Q?S82K6iauckiIWtWeldAQ355msWoJDfZi/OWHjV13s6FborNqOE4ydl7gc1vF?=
 =?us-ascii?Q?dWWfHlSggPoDVC0yJFeoME/7YYAQXFcYOYcxd2Y1nU+9zYFo5lEr5Q9Ayaze?=
 =?us-ascii?Q?9VQssqn5xxnlB9KAP0OPX3V59k0FORlsinkDmRkRU2oyP/VQaBw6W9UKCiPD?=
 =?us-ascii?Q?RTbnhgNPZ0K1pp3+C70bYiky2r6Rc0Sfj6xX/hJBP/fwK7iTju+2Tn4t8qWd?=
 =?us-ascii?Q?MRF7pyGE8P96Ds5ASE98eEzgiGZjEJborzW3zRHIQmXuGrGpq0ZIBmh/EIJj?=
 =?us-ascii?Q?qu6K/9TZV7RicljzHUoLImYCQu3tX6YiCZ8GQpYI1eZarGmCTUziwzHU4dy/?=
 =?us-ascii?Q?p57U95v9tSOGQP7FY4YgY0855KoE1Su5tiaFm6lrtK+X+basow7rPzHIz3Y4?=
 =?us-ascii?Q?BZKxU/hftBbQgjgFSFqCMtiDBAUCx/sRs7FThMtQCb2e+W3G6cL1kbeRjcUy?=
 =?us-ascii?Q?JG+Kwv432dP3C2vYmVZRQTTYXdKXQbIEsRVPD+Ul5t4hQeErnyUIBFg9WqBl?=
 =?us-ascii?Q?8Tgfv10/NtNlhn4zD8AOqjt7CtG5Hh2QCGzxpTHoGwrUad5irq04N2iY9XDo?=
 =?us-ascii?Q?rCAulRzy72UQeODPNo6VMi5Gn0GNoQ7Ua5skSwqweAXCAVhwtEFCJzodVqsq?=
 =?us-ascii?Q?0/oHWQe+i4+86sONljKtmS094Cruz7YarxmUQ0ME6I2eX6zW9FEy6HhTe4JC?=
 =?us-ascii?Q?vPJIOIbhoi8geqJXE7jqhHgPoTMk+0sxUmzdXYCI3gwOxTuL0dvlPPAB0trY?=
 =?us-ascii?Q?N+gVAxG+Gi5SnfRfUPkUjv7yqK1GidzEcvRJWExwEt1Gx+bc8X7Xy4UceF1W?=
 =?us-ascii?Q?x4nZbNLSrw=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	buekf1cVv9hwkY2OVQqSz+GnOXvdZkEZ9P4svzV/Wcxq2a7Tnyw8BcE9h4UQhu4yi6pmICcmcEIcAoux+4kkLWHQBS/0LvZ5dbL14V9n9lDKWVv6ogpiyLKyO/efBSKkvnwuvqM46oSXdju1vN5daa1pJc4spRS14vbahV8Q0yJksKPEbe2iyGhPb4XEp9B3nVEA0QA3cbWEhp//hIWdh0VQOCGlKEy3LjF6MjB8Y9zKV+jA6WAAubUrx5UkmXWRmidTlkrsCAnqy6y6TNnhTSB7uTzEhG2Pixxv+uJhxae6KfFmRx9/IRSv6ZQEgweGAysN6T9Dsf+Ko4FhgB0glQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	JLngyfc0RfwXKiNnNjQuwZ1ENoxsAdoP9a1dMqIYxv9/ppqWSDz+xFIV0Nn5DYou6j68jj5oWmZdjnwnErj/VbFY/XHYLy8uPA1cusr7PtW+c7oU8+s+PDxSXdpZdKlYtLVUsGlg4KRlTYUgD6iakLO8G4pnFv9aOi6NiZWTjOYMnbvbdPFCXW+o16jPBcKxJUpPHfmEiB3DAIo2Btqsc+lsvnzZikA46/CUGUl5AZo2IdtlL547/R3WDaKjZS6ed/S5cEz8V4Y9ZgCBViKKbtvXSEyERNlpBik7hzOT90p13zgRdQphkcm11TKvKP2xdeKgvXCcrQU0gRyf1AbzIcKQlhHzDRcMN4MXrjUH9ggR/4jZIkNnexpBbxdsAdyCY6tdmV5ceKZT0HJS+nsuS7N18mAok75/bybTXoMnmPDHtzC7nxdBbKNxwcCeLXm4/ShZYg4rjmPVbRvQjjYwdIMhoglQ3rbwIUWP4FNZBWgYpjN0lJVjhVEixbtqWRhnsQ/+UhvWFrlmEuOUGuIF0BJ+aqrGIZORaLO8+OGgeK+lJ45eN1YScw0lWNKO67QoxPHASuHw08LwVLL6aSZNZMoy5OraRH1FjybiDN5JuOebWgiTAATbk/OOFuiueAju
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-Network-Message-Id: 757021f5-a716-4d23-5850-08df54bd4f6e
X-MS-Exchange-CrossTenant-AuthSource: DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:53:37.0685
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 50bwv8KijqTCgEM5S5rzp+YaIrycAQfUAezwtXmwXcvNKI+Nm6iTTjxFgDQ+ubz0jSr8C10KCJPQQzryqyByfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX1PPFCF1BCDE1C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfXzz6oc26R3ala
 BOmTi/Yd68Fkw7Fk4ew/xNpA3TomzaWdEYL6a62P/U10/lvsEhMN/DdVs43vhA3hodOjLjsYobf
 sUmbdPR+NA+pP3EP+vBv1nGG3cmub/k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX6f8hf1Zyzvzw
 TnyYmY2J2HpA8FMGHjhEqjlPqzKk38jb+aUVc4cf/De4ic+2jjJw2WoaC5lFA6ofCnf9I0qNNBb
 li6cGxbmu5ffmX0YLM3KuaxrZM5NGx2Ly7EBigkL1pht/cXwexqmxzJBGGWuMcXEDxwHCrvxd9A
 JQp5LxdddWfH+T0NOTyCgkm3UmFBiAJlJuOUSaNRlhvfCJYCsXDDzPOE8JkmhYM7eGjrlfuNpi1
 ntlrQADkva6ErbO4bj17jqfTq4fb4GXJaY+GubohYJmY/VbBsKmSbsvNceif1jOWDB0hTN1E+0X
 xyU8+eu8A510/CacEMx11aX4tRZfvK5ZofpSbsligmzIZ8inrADiri0O0T8ZxeJ7x730stYpXt8
 zHKkYJIgu7NvVhFKaW2StiHPWEMvzhavQua1Q+KtGvOAihazARMfZAVQV49j2tZZd0JgpBvjNEp
 VSFU1d0lURc9J2hTR8w==
X-Proofpoint-GUID: pd8xOJeQVFcfhqZy_BIQHx3AykV10qk-
X-Authority-Analysis: v=2.4 cv=GYiCDgXL c=1 sm=1 tr=0 ts=6b174703 cx=c_pps
 a=QYunZy4Rqh3Y3sMWMhP7Gw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=1OPiFu0_GU543GzHaBlU:22
 a=NEAV23lmAAAA:8 a=F1PxC3UYpwd_N7wLtakA:9
X-Proofpoint-ORIG-GUID: pd8xOJeQVFcfhqZy_BIQHx3AykV10qk-
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11989
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070085

inflate() decodes the codes of a dynamic block with root tables of 9 bits
for literal/length codes and 6 bits for distance codes, and longer codes
take a second lookup.  Use roots of 10 and 8 bits, as zlib does since its
change 22c0866f265d ("Speed up inflate by increasing its decoding table
root sizes."): fewer codes need a second lookup, at the cost of larger
tables to fill once per block.

With these roots the tables need at most 1332 entries for literal/length
codes and 400 for distance codes ("enough 286 10 15" and "enough 30 8 15"
with zlib's examples/enough.c).  ENOUGH (2048) and MAXD (592) already
cover them, so the workspace size does not change.

Decompression speed in MB/s, before -> after: the kernel's
lib/zlib_inflate built in user space with the kernel's x86-64 flags
(-O2 -mno-sse -mno-red-zone ...), GCC 14.2, one core of an AMD EPYC 9334;
raw deflate made by zlib at level 6:

                       whole stream  16K in/64K out  4K in/4K out
  Silesia               485 -> 512     453 -> 474     403 -> 418
  Canterbury+Calgary    486 -> 498     460 -> 469     404 -> 409
  enwik8                367 -> 373     341 -> 344     299 -> 300

Levels 1 and 9 are alike, and so are clang 20 and 32-bit x86 (GCC 11 or
clang 20): +1% to +6% for whole streams, +1% to +5% in 16K/64K pieces and
0% to +4% in 4K pieces.

Every call returns what it returned before, with the same output, the same
input and output consumed and the same message, for valid and damaged
streams alike: a code needs the same number of bits whatever the root
size.  The unpatched and patched code, built in user space with ASan and
UBSan, decoded 1.28 million streams in lockstep and gave the same results
after every call, both as x86-64 and as 32-bit x86 code (the streams are
described in the next patch).

The patch, the tests and the measurements were made with the help of an
AI coding assistant (Claude Opus 5.5).

Link: https://github.com/madler/zlib/commit/22c0866f265d5a20a4d7a30cf4fbe9a49448afe3
Signed-off-by: Cody Wu <cody.wu@mbzuai.ac.ae>
---
 lib/zlib_inflate/inflate.c  |  4 ++--
 lib/zlib_inflate/inftrees.h | 16 +++++++++++-----
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/lib/zlib_inflate/inflate.c b/lib/zlib_inflate/inflate.c
index d1efad6..9aea8f7 100644
--- a/lib/zlib_inflate/inflate.c
+++ b/lib/zlib_inflate/inflate.c
@@ -557,7 +557,7 @@ int zlib_inflate(z_streamp strm, int flush)
             /* build code tables */
             state->next = state->codes;
             state->lencode = (code const *)(state->next);
-            state->lenbits = 9;
+	    state->lenbits = LENBITS;
             ret = zlib_inflate_table(LENS, state->lens, state->nlen, &(state->next),
                                 &(state->lenbits), state->work);
             if (ret) {
@@ -566,7 +566,7 @@ int zlib_inflate(z_streamp strm, int flush)
                 break;
             }
             state->distcode = (code const *)(state->next);
-            state->distbits = 6;
+	    state->distbits = DISTBITS;
             ret = zlib_inflate_table(DISTS, state->lens + state->nlen, state->ndist,
                             &(state->next), &(state->distbits), state->work);
             if (ret) {
diff --git a/lib/zlib_inflate/inftrees.h b/lib/zlib_inflate/inftrees.h
index b70b473..fe670d5 100644
--- a/lib/zlib_inflate/inftrees.h
+++ b/lib/zlib_inflate/inftrees.h
@@ -38,11 +38,17 @@ typedef struct {
     01000000 - invalid code
  */
 
-/* Maximum size of dynamic tree.  The maximum found in a long but non-
-   exhaustive search was 1444 code structures (852 for length/literals
-   and 592 for distances, the latter actually the result of an
-   exhaustive search).  The true maximum is not known, but the value
-   below is more than safe. */
+/*
+ * Root table sizes, in bits, for the literal/length and distance codes of
+ * dynamic blocks, and the space for their tables.  With these roots, the
+ * largest tables are 1332 entries for literal/length codes and 400 for
+ * distance codes, as found by examples/enough.c in the zlib distribution
+ * ("enough 286 10 15" and "enough 30 8 15").  ENOUGH covers their sum, and
+ * MAXD the distance table, with room to spare.  If LENBITS or DISTBITS is
+ * changed, these maxima must be found again.
+ */
+#define LENBITS 10
+#define DISTBITS 8
 #define ENOUGH 2048
 #define MAXD 592
 
-- 
2.52.0.windows.1

