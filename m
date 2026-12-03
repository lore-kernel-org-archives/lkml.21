Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281828;
	b=ojsyjWntM9e1rbIm/IWNXph7rB2sAUVgyyaEmxQ0lIQ1+t2fe+i/nZsAMXI9eCenUFLV
	 +QQeLEIAgUunvMD//PLadZJ4rBfmilxSeSzxn7jZoVOXpeZkavYwVlclnGyjYSkjcIa0w
	 oA+8AlewdKqHh3b31r9IKlfGbqqClOJsDIHRUeMR+AJI1HtSkwA34qHdxJZl3KeJYiWUw
	 7uZfK960iSOAI+rO1rTi5K+u0i3PeN2YqwqWg3fniU1XMB+hdxN7bPH/yXyZT1EidrWM2
	 bP2N2UaaX9R1l/VdcBoOM7wk9YHVeyO5vEM0fZMdwRhlpgurz3ZXJrPMp44UaeAAINg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281828;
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
	bh=ddOQAOfonE7wBP8R7OEPgmb0lZT9GuA6f05jQQTnANQ=;
	b=xLuycv0zB7KxmiF0bTp3Qc+dV1/HCPrsC1/giZlKfbXVCiQmH63CkctSCS2VQiQXJet+
	 +DmRouz5TOTPYd9ocjxyWJv+lyyxo0w8+nyIevBnIrvD9Azruvw2EjuvwP9WfUkyeEM6q
	 3JFMVvcpA93LRFDtvKGi7+E6Nnl77II3zs8v1FE6JlT3G9ctE/FvDVhAC0OLGjRG7U9NG
	 QyXnFmkNqsr8q2jK7VEOGO7hAtL8lExLVpd5AB9PCWmxPXZvvSwd2oiTrEMJpkggGOmFr
	 YMKahhh2REfpgLIKn90qE42fgXfW7WUBHn0HczEHOf5kN46mX0tJABGgclI/0ubacEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="gs1e/PRv";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=goEBtI7K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F210606A330;
	Thu,  3 Dec 2026 07:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F210606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=gs1e/PRv;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=goEBtI7K
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kHls1413514;
	Thu, 3 Dec 2026 01:10:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ddOQAOfonE7wBP8R7OEPgmb0lZT9GuA6f05jQQTnA
	NQ=; b=gs1e/PRvE10h3dwl3sPqAq5hwD2bvzm38ZxBTujn94w/fvIn9bcyhpN4E
	c6JmOn2/FbKWsbb+HOg8yy5IKOd4c/jISmF+sRNYMFl47YW4AuaMf/+cD+TDBD19
	hIGTEBh1evHe97sauwDwGGmeiDeDZGI+BpGpNJ8/VMAZuOXilz2r8iHSm8edj7/o
	grcJE03n6B0Nfcg0CnLClBfcY8SKNIu83PyD5DelinbAcYZ25B1ivYTJQOouogy/
	yP82ynUY9hd1H4SgPJG1FDHC/nL3eFBaI9yss3CPOlrlZVprgEp91wsb5Ist5iUI
	fjB2fTYptJupHfswhdO3OK09dWN3A==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010017.outbound.protection.outlook.com [52.101.61.17])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jansy4gv8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:10:18 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZwnHZEk9Rofkmp0RN2a+r5oNLQNVuvV0v/6XpY8ovkVlKOXMwZaxOgjJlqssl7YjL5WxlndqDOa3RdbnbufY+qSoBifV28qTQ8heGdUj9Wbs5hYNX/IKe7ILbA0d/To/f77BLm2op0QZOkgy0OebSUr05Fo6YYXhQzWIWhHYSAARsaq0wOzbDMHCRy6kCcEli6ry2jHCzF4zS67fzzpXv8oJXXAfBkzYc1jn1uxFcwkC/RE44SK1Lg/+bYgjEQhDyuOuuVcbJZ+nqLcZnCRd/FfKCM6UxYWCzRFNZkCoclHdqN9Yhr3KOtcXIsporBZNq0mG6FMtDwTx9smnzq8LbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ddOQAOfonE7wBP8R7OEPgmb0lZT9GuA6f05jQQTnANQ=;
 b=ep9JSCK+hmS3yUOlI7/fxuO1X373MIm0BCseySDnFCITVP3h/AR7XZA5cGvMBXZ9CUR47Gx2NxtwbyHV5Fak3oUyU6cQCd58MgGZLxtH4ktIOBUw9omHjRGtD282grMcMdCZaa2xE7YMn7yVl0Urvb0+6MsDUPi2K9Nx4E4bqOIQD0zdELQGbY5u+RNNS3Ii3TFT1cOdwDEpKj5fNIaEC9IWN/AU2t745OPtRS4SQ51X1Lxp33zSb2TCNKq2pDpSwt7uGWE6JodnRWBqpPFiZgSB+9ZgFd9qckrj4lpx+kYzjq3j3pL5NyEfOJXeOW0dMnOccbGDDENJq1NOYW2ELA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ddOQAOfonE7wBP8R7OEPgmb0lZT9GuA6f05jQQTnANQ=;
 b=goEBtI7Kx764e52fol5V50VbGr6DA/CZrYzmPOhOzzTsrhb3A218vztGn5B9WptRu7ZsFaEVJkoQNzyv2xGCyeETzfggO6IYOfescrRNo4Qbpq6yGR+0oKeY25Qr5LUD4xCXx7RjRAunrRMcuYAcTa1SCQ43WrcVWV0JDHWoevg=
Received: from CYZPR10CA0003.namprd10.prod.outlook.com (2603:10b6:930:8a::15)
 by DM4PR10MB6789.namprd10.prod.outlook.com (2603:10b6:8:10b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:10:15 +0000
Received: from CY4PEPF000392D8.namprd03.prod.outlook.com
 (2603:10b6:930:8a:cafe::17) by CYZPR10CA0003.outlook.office365.com
 (2603:10b6:930:8a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:10:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CY4PEPF000392D8.mail.protection.outlook.com (10.167.247.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:10:13 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:39 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:39 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:39 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797Wh3069243;
	Thu, 3 Dec 2026 01:09:37 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 10/17] wifi: cc33xx: Add rx.c, rx.h
Date: Thu, 3 Dec 2026 12:38:59 +0530
Message-ID: <20261203070906.1294171-11-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D8:EE_|DM4PR10MB6789:EE_
X-MS-Office365-Filtering-Correlation-Id: 7183ec31-7bff-4979-7ab5-08df510c79fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|56012099006|261026140227099003|261021123027099003|261102123227099003|261021133027099003|261021121427099003|261021135927099003|261022105027099003|261022075727099003|261026130827099003|261022115727099003|261026135527099003|261022113327099003|261021130227099003|261026121527099003|10067099003|261028144727099003|261009223027099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	E1WQzMck+Rwe9tpZNhqbBIkHVlFQfRtW1/w787gEDdXxJPeeFo+IJN4Si5wdFuGralDyw+HhLIevvQWg1R0eGXKq3x8OsryKJ4qye1IQPRwGN4RXb8vLKlcba5bzd/1pVq527f9212fSGPV3aZF2qxdgCNDI2Ck8KbfqZiQYEqVUfRN38Fy3Xg3W+y25C5XJhF6Z6eiTXTenQ+52NIw5Xi7dB2fAEwXa9OCzjlMfeTRc1r46LsDi4SJXphCXqKOZpYe/NyepqoTZ5tLDg9k2S5hu7qRvAoWpErYOttgzbS3saLjPZiFvRmaGnmQsTJSMqwp6XgnCbRB0z7cbu+2GEuImsF4Aqc7K/km/1nf3bcV3ZYtwd5E5PAaQwKzxmB8Y2hrDzAp1xr/E3YdMa+vp0KFKeDB1BFrLuOoA4gu5ticsX0Uz/En501GJ/cpYmttn3C6KmanTimFbKAxOcCjfvUdnHAvc7EdF/hOGUV4qbu8AtgSR43S0gFvgsxphQQs3jPug2KmX/rpdM2lIDrK54rIqdOxwmCeE7a7CqL3QBQkSIm7rS+VaFDfhhqK2bCMrJnb87WroiVOxEJJIsaXPksQOXXGRai5sB3/1vwLH2xSe30edg+NBdwY7svKlcB8Rr1qjMbsvsLmflVOginHOCg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021123027099003)(261102123227099003)(261021133027099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022075727099003)(261026130827099003)(261022115727099003)(261026135527099003)(261022113327099003)(261021130227099003)(261026121527099003)(10067099003)(261028144727099003)(261009223027099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Be2PwjLMoQUAKv+kVCNqijI46dDsLx8Bf/lY2p+6HDqcgOWZ23FHKiNN12hTTJEiqLrWGI0ZhLKY/2Fdcx8NLL0h2fgRV5yAeuTmlRXdS7kAu9pri+1HIBq1PTDoT+cHk0bg54kPVByBQ/u2qkGx47SN005lzHnIj92yJEr6pYofSR8bz4TB6SwwIKwjaHc/E7YJdvakXbi+J1DKwCpHlNueyhChltjibHrnWeqg/QvE4YZRtVnN5uP7kT5PkmAjLvqyatpiEQERcd9VCbymuLs3hL4JwMlxswzWgw0oLG3dN2agMdyJvCm4bJbIZJlk2cRfRLBd64c3SUXJlOYbot+ReGgDmIubyPpYPjhBsUV1y+s8WpNBfEVobrSvep2WpE9wNtSrbQthOTdpR0lyQyjNmCdVU3wy/uaH4ZxYncqw48nhG2y3Ms7cL0ukxNDM
X-Exchange-RoutingPolicyChecked:
	GRadtI+XssNndwVobEVPEYhs5LtUASAiKs+r71gBYySe9pwHEiTWxOTH2iSmBMcWYIlAqLP+poHkInRvYFdGnWGtOFznb8cbJRkP3NN8veu6FE9gxsOeS8xhGYQ+rHngiLWAFJK0QJZ86LxAr3hKA4bl5SWYkQ65z5Ips84zftVYjDla2xiY9by9h2gSBrFvDKCnDcy19vaEuw57JVxY+EBtZsxCYpMSstP3TDtqzTmuEE0Xz24lUg0Ex6NgfKIVlu1E7MSbzsreay4bgHDBfnmejxJqvqvEJ//IAzKNwvMSV9skUqWosPomopEiXPG4S5/KRD9sK+bz8LyIXIxZbg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:10:13.7182
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7183ec31-7bff-4979-7ab5-08df510c79fe
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6789
X-Proofpoint-GUID: jUc0B_Bu_XjVp8RVezk6_QdtvH-IAImY
X-Proofpoint-ORIG-GUID: jUc0B_Bu_XjVp8RVezk6_QdtvH-IAImY
X-Authority-Analysis: v=2.4 cv=FaqiV5+6 c=1 sm=1 tr=0 ts=6b1115db cx=c_pps
 a=j0s4GuvBXASr6P23UuHsgA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=TeCJeCadpPN0lNeFJ_IA:9 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX5DhoKBn9lIAc
 U1ozKUOUn+VELJE8qJbM8yWHajdkev3qeNTrqrN4d/zJ748h0GYmtGK1PZRC9T6ag6rayu5VNCT
 U2QBwSbtED1CqRyofkJU++bUrLz5Kw8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX67UPbKOg2rp5
 4mXIim7BWwcu1ejoFRcOkKEspJKI6wQhA95X3KOygPDJEHkjJL28T0AQfHDPhf/NE18X5/gRolY
 aH44v4Bel6qi2XajmMJxmit+pT9TclU7Sy34flFHWpBk/Un4XsBFe4p9UrNcmiEBWRlpaZZhhOC
 YrfpRMPNcx35BnL03G/1dhI3ImLtk5iM4vPDtBEXkrb5PB0l4NyRklixkyh2WgwqUcWpNQdkc+C
 9B6yeo0TqZKBg/270OPmlc+2pxaEvejvy2bfJv92Po8Sf3HF4ieJ3ODLZWxGC4z4XLDSetiL9mB
 AuxGWrEthM5J/I8j3dqffji8HlMh/25eCIG1FqMlDPv7FXAarzbkubaF5tPmemTg9XNFfuptns7
 8j+lc0DLcRZV/YEZVSQAkRnxZ0eknBKGRsCJUBHNZjiAHuDq8Eko36+joLGsIQ3qVuLrSZ3mFg/
 r9UHPVBWteT14uqSUOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

Code that handles parsing raw Rx data buffer from HW and, splitting
it in to SKBs and handing them to MAC80211.

Rx handling starts at cc33xx_rx. Full SKBs are stored at
cc->deferred_rx_queue from where they are handed to MAC80211 by calling
cc->netstack_work (cc33xx_netstack_work @ main.c). This allows
calling ieee80211_rx_ni while new data is being read from HW.

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 drivers/net/wireless/ti/cc33xx/rx.c | 385 ++++++++++++++++++++++++++++
 drivers/net/wireless/ti/cc33xx/rx.h |  86 +++++++
 2 files changed, 471 insertions(+)
 create mode 100644 drivers/net/wireless/ti/cc33xx/rx.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/rx.h

diff --git a/drivers/net/wireless/ti/cc33xx/rx.c b/drivers/net/wireless/ti/cc33xx/rx.c
new file mode 100644
index 000000000000..81e16749ed0b
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/rx.c
@@ -0,0 +1,385 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#include "acx.h"
+#include "rx.h"
+#include "tx.h"
+#include "io.h"
+
+#define RSSI_LEVEL_BITMASK	0x7F
+#define ANT_DIVERSITY_BITMASK	BIT(7)
+#define ANT_DIVERSITY_SHIFT		7
+
+/* Construct the rx status structure for upper layers */
+static void cc33xx_rx_status(struct cc33xx *cc,
+			     struct cc33xx_rx_descriptor *desc,
+			     struct ieee80211_rx_status *status,
+			     u8 beacon, u8 probe_rsp)
+{
+	u8 rate_idx;
+
+	memset(status, 0, sizeof(struct ieee80211_rx_status));
+
+	if ((desc->flags & CC33XX_RX_DESC_BAND_MASK) == CC33XX_RX_DESC_BAND_BG)
+		status->band = NL80211_BAND_2GHZ;
+	else if ((desc->flags & CC33XX_RX_DESC_BAND_MASK) == CC33XX_RX_DESC_BAND_J)
+		status->band = NL80211_BAND_2GHZ;
+	else
+		status->band = NL80211_BAND_5GHZ;
+
+	rate_idx = cc33xx_rate_to_idx(desc->rate, status->band);
+	if (rate_idx == CONF_HW_RXTX_RATE_UNSUPPORTED)
+		dev_err(cc->dev,  "Invalid RX rate from HW: %d\n", desc->rate);
+
+	status->rate_idx =  rate_idx;
+
+	if (desc->frame_format == CC33XX_VHT)
+		status->encoding = RX_ENC_VHT;
+	else if ((desc->frame_format == CC33XX_HT_MF) ||
+		 (desc->frame_format == CC33XX_HT_GF))
+		status->encoding = RX_ENC_HT;
+	else if ((desc->frame_format == CC33XX_B_SHORT) ||
+		 (desc->frame_format == CC33XX_B_LONG) ||
+		(desc->frame_format == CC33XX_LEGACY_OFDM))
+		status->encoding = RX_ENC_LEGACY;
+	else
+		status->encoding = RX_ENC_HE;
+
+	/* Read the signal level and antenna diversity indication.
+	 * The msb in the signal level is always set as it is a
+	 * negative number.
+	 * The antenna indication is the msb of the rssi.
+	 */
+	status->signal = ((desc->rssi & RSSI_LEVEL_BITMASK) | BIT(7));
+	status->antenna = ((desc->rssi & ANT_DIVERSITY_BITMASK) >> ANT_DIVERSITY_SHIFT);
+	status->freq = ieee80211_channel_to_frequency(desc->channel,
+						      status->band);
+
+	if (desc->flags & CC33XX_RX_DESC_ENCRYPT_MASK) {
+		u8 desc_err_code = desc->status & CC33XX_RX_DESC_STATUS_MASK;
+
+		/* Frame is sent to driver with the IV (for PN replay check)
+		 * but without the MIC
+		 */
+		status->flag |=  RX_FLAG_MMIC_STRIPPED |
+				 RX_FLAG_DECRYPTED | RX_FLAG_MIC_STRIPPED;
+
+		if (unlikely(desc_err_code & CC33XX_RX_DESC_MIC_FAIL)) {
+			status->flag |= RX_FLAG_MMIC_ERROR;
+			dev_warn(cc->dev, "Michael MIC error. Desc: 0x%x\n",
+				 desc_err_code);
+		}
+	}
+
+	if (beacon || probe_rsp)
+		status->boottime_ns = ktime_get_boottime_ns();
+
+	status->nss = 1;
+}
+
+/* Copy part\ all of the descriptor. Allocate skb, or drop corrupted packet
+ */
+static int cc33xx_rx_get_packet_descriptor(struct cc33xx *cc, u8 *raw_buffer_ptr,
+					   u16 *raw_buffer_len)
+{
+	u16 missing_desc_bytes;
+	u16 available_desc_bytes;
+	u16 pkt_data_len;
+	struct sk_buff *skb;
+	u16 prev_buffer_len = *raw_buffer_len;
+
+	missing_desc_bytes = sizeof(struct cc33xx_rx_descriptor);
+	missing_desc_bytes -= cc->partial_rx.handled_bytes;
+	available_desc_bytes = min(*raw_buffer_len, missing_desc_bytes);
+	memcpy(((u8 *)(&cc->partial_rx.desc)) + cc->partial_rx.handled_bytes,
+	       raw_buffer_ptr, available_desc_bytes);
+
+	/* If descriptor was not completed */
+	if (available_desc_bytes != missing_desc_bytes) {
+		cc->partial_rx.handled_bytes += *raw_buffer_len;
+		cc->partial_rx.status = CURR_RX_DESC;
+		*raw_buffer_len = 0;
+		goto out;
+	} else {
+		cc->partial_rx.handled_bytes += available_desc_bytes;
+		*raw_buffer_len -= available_desc_bytes;
+	}
+
+	/* Descriptor was fully copied */
+	pkt_data_len = cc->partial_rx.original_bytes;
+	pkt_data_len -=	sizeof(struct cc33xx_rx_descriptor);
+
+	if (unlikely(cc->partial_rx.desc.status & CC33XX_RX_DESC_DECRYPT_FAIL)) {
+		dev_warn(cc->dev, "corrupted packet in RX: status: 0x%x len: %d\n",
+			 cc->partial_rx.desc.status & CC33XX_RX_DESC_STATUS_MASK,
+			pkt_data_len);
+
+		/* If frame can be fully dropped */
+		if (pkt_data_len <= *raw_buffer_len) {
+			*raw_buffer_len -=  pkt_data_len;
+			cc->partial_rx.status = CURR_RX_START;
+		} else {
+			cc->partial_rx.handled_bytes += *raw_buffer_len;
+			cc->partial_rx.status = CURR_RX_DROP;
+			*raw_buffer_len = 0;
+		}
+		goto out;
+	}
+
+	skb = __dev_alloc_skb(pkt_data_len, GFP_KERNEL);
+	if (!skb) {
+		/* If frame can be fully dropped */
+		if (pkt_data_len <= *raw_buffer_len) {
+			*raw_buffer_len -=  pkt_data_len;
+			cc->partial_rx.status = CURR_RX_START;
+		} else {
+		/* Dropped partial frame */
+			cc->partial_rx.handled_bytes += *raw_buffer_len;
+			cc->partial_rx.status = CURR_RX_DROP;
+			*raw_buffer_len = 0;
+		}
+		goto out;
+	}
+
+	cc->partial_rx.skb = skb;
+	cc->partial_rx.status = CURR_RX_DATA;
+
+out:
+	/* Function return the amount of consumed bytes */
+	return (prev_buffer_len - *raw_buffer_len);
+}
+
+/* Copy part or all of the packet's data. push skb to queue if possible */
+static int cc33xx_rx_get_packet_data(struct cc33xx *cc, u8 *raw_buffer_ptr,
+				     u16 *raw_buffer_len)
+{
+	u16 missing_data_bytes;
+	u16 available_data_bytes;
+	u32 defer_count;
+	enum cc33xx_rx_buf_align rx_align;
+	u16 extra_bytes;
+	struct ieee80211_hdr *hdr;
+	u8 beacon = 0;
+	u8 is_probe_resp = 0;
+	u16 seq_num;
+	u16 prev_buffer_len = *raw_buffer_len;
+
+	missing_data_bytes = cc->partial_rx.original_bytes;
+	missing_data_bytes -= cc->partial_rx.handled_bytes;
+	available_data_bytes = min(missing_data_bytes, *raw_buffer_len);
+
+	skb_put_data(cc->partial_rx.skb, raw_buffer_ptr, available_data_bytes);
+
+	/* Check if we didn't manage to copy the entire packet - got out,
+	 * continue next time
+	 */
+	if (available_data_bytes != missing_data_bytes) {
+		cc->partial_rx.handled_bytes += *raw_buffer_len;
+		cc->partial_rx.status = CURR_RX_DATA;
+		*raw_buffer_len = 0;
+		goto out;
+	} else {
+		*raw_buffer_len -=  available_data_bytes;
+	}
+
+	/* Data fully copied */
+
+	rx_align = cc->partial_rx.desc.header_alignment;
+	if (rx_align == CC33XX_RX_BUF_PADDED)
+		skb_pull(cc->partial_rx.skb, RX_BUF_ALIGN);
+
+	extra_bytes = cc->partial_rx.desc.pad_len;
+	if (extra_bytes != 0)
+		skb_trim(cc->partial_rx.skb,
+			 cc->partial_rx.skb->len - extra_bytes);
+
+	hdr = (struct ieee80211_hdr *)cc->partial_rx.skb->data;
+
+	if (ieee80211_is_beacon(hdr->frame_control))
+		beacon = 1;
+	if (ieee80211_is_probe_resp(hdr->frame_control))
+		is_probe_resp = 1;
+
+	cc33xx_rx_status(cc, &cc->partial_rx.desc,
+			 IEEE80211_SKB_RXCB(cc->partial_rx.skb),
+			 beacon, is_probe_resp);
+
+	seq_num = le16_get_bits(hdr->seq_ctrl, IEEE80211_SCTL_SEQ);
+	cc33xx_debug(cc->dev, DEBUG_RX, "rx skb 0x%p: %d B %s seq %d link id %d\n",
+		     cc->partial_rx.skb,
+		     cc->partial_rx.skb->len - cc->partial_rx.desc.pad_len,
+		     beacon ? "beacon" : "", seq_num, cc->partial_rx.desc.hlid);
+
+	cc33xx_debug(cc->dev, DEBUG_RX, "rx frame. frame type 0x%x, frame length 0x%x, frame address %p\n",
+		     hdr->frame_control, cc->partial_rx.skb->len,
+		     cc->partial_rx.skb->data);
+
+	/* Adding frame to queue */
+	skb_queue_tail(&cc->deferred_rx_queue, cc->partial_rx.skb);
+	cc->rx_counter++;
+	cc->partial_rx.status = CURR_RX_START;
+
+	/* Make sure the deferred queues don't get too long */
+	defer_count = skb_queue_len(&cc->deferred_tx_queue);
+	defer_count += skb_queue_len(&cc->deferred_rx_queue);
+	if (defer_count >= CC33XX_RX_QUEUE_MAX_LEN)
+		cc33xx_flush_deferred_work(cc);
+	else
+		queue_work(cc->freezable_netstack_wq, &cc->netstack_work);
+
+out:
+	return (prev_buffer_len - *raw_buffer_len);
+}
+
+static int cc33xx_rx_drop_packet_data(struct cc33xx *cc, u16 *raw_buffer_len)
+{
+	u16 prev_buffer_len = *raw_buffer_len;
+
+	/* Can we drop the entire frame ? */
+	if (*raw_buffer_len >=
+		(cc->partial_rx.original_bytes - cc->partial_rx.handled_bytes)) {
+		*raw_buffer_len -= cc->partial_rx.original_bytes -
+				cc->partial_rx.handled_bytes;
+		cc->partial_rx.handled_bytes = 0;
+		cc->partial_rx.status = CURR_RX_START;
+	} else {
+		cc->partial_rx.handled_bytes += *raw_buffer_len;
+		*raw_buffer_len = 0;
+	}
+
+	return (prev_buffer_len - *raw_buffer_len);
+}
+
+/* Handle single packet from the RX buffer. We don't have to be aligned to
+ * packet boundary (buffer may start \ end in the middle of packet)
+ */
+static void cc33xx_rx_handle_packet(struct cc33xx *cc, u8 *raw_buffer_ptr,
+				    u16 *raw_buffer_len)
+{
+	struct cc33xx_rx_descriptor *desc;
+	u16 consumed_bytes;
+
+	if (cc->partial_rx.status == CURR_RX_START) {
+		WARN_ON(*raw_buffer_len < 2);
+		desc = (struct cc33xx_rx_descriptor *)raw_buffer_ptr;
+		cc->partial_rx.original_bytes = le16_to_cpu(desc->length);
+		cc->partial_rx.handled_bytes = 0;
+		cc->partial_rx.status = CURR_RX_DESC;
+
+		cc33xx_debug(cc->dev, DEBUG_RX, "rx frame. desc length 0x%x, alignment 0x%x, padding 0x%x\n",
+			     desc->length, desc->header_alignment, desc->pad_len);
+	}
+
+	/* start \ continue copy descriptor */
+	if (cc->partial_rx.status == CURR_RX_DESC) {
+		consumed_bytes = cc33xx_rx_get_packet_descriptor(cc,
+								 raw_buffer_ptr,
+								 raw_buffer_len);
+		raw_buffer_ptr += consumed_bytes;
+	}
+
+	/* Check if we are in the middle of dropped packet */
+	if (unlikely(cc->partial_rx.status == CURR_RX_DROP)) {
+		consumed_bytes = cc33xx_rx_drop_packet_data(cc, raw_buffer_len);
+		raw_buffer_ptr += consumed_bytes;
+	}
+
+	/* start \ continue copy descriptor */
+	if (cc->partial_rx.status == CURR_RX_DATA) {
+		consumed_bytes = cc33xx_rx_get_packet_data(cc, raw_buffer_ptr,
+							   raw_buffer_len);
+		raw_buffer_ptr += consumed_bytes;
+	}
+}
+
+/* It is assumed that SDIO buffer was read prior to this function (data buffer
+ * is read along with the status). The RX function gets pointer to the RX data
+ * and its length. This buffer may contain unknown number of packets, separated
+ * by hif descriptor and 0-3 bytes padding if required.
+ * The last packet may be truncated in the middle, and should be saved for next
+ * iteration.
+ */
+int cc33xx_rx(struct cc33xx *cc, u8 *rx_buf_ptr, u16 rx_buf_len)
+{
+	u16 local_rx_buffer_len = rx_buf_len;
+	u16 pkt_offset = 0;
+	u16 consumed_bytes;
+	u16 prev_rx_buf_len;
+
+	/* Split data into separate packets */
+	while (local_rx_buffer_len > 0) {
+		cc33xx_debug(cc->dev, DEBUG_RX, "start loop. buffer length %d\n",
+			     local_rx_buffer_len);
+
+		/* the handle data call can only fail in memory-outage
+		 * conditions, in that case the received frame will just
+		 * be dropped.
+		 */
+		prev_rx_buf_len = local_rx_buffer_len;
+		cc33xx_rx_handle_packet(cc, rx_buf_ptr + pkt_offset,
+					&local_rx_buffer_len);
+		consumed_bytes = prev_rx_buf_len - local_rx_buffer_len;
+
+		pkt_offset +=  consumed_bytes;
+
+		cc33xx_debug(cc->dev, DEBUG_RX, "end rx loop. buffer length %d, packet counter %d, current packet status %d\n",
+			     local_rx_buffer_len, cc->rx_counter,
+			     cc->partial_rx.status);
+	}
+
+	return 0;
+}
+
+#ifdef CONFIG_PM
+int cc33xx_rx_filter_enable(struct cc33xx *cc, int index, bool enable,
+			    struct cc33xx_rx_filter *filter)
+{
+	int ret;
+
+	if (!!test_bit(index, cc->rx_filter_enabled) == enable) {
+		dev_warn(cc->dev, "Request to enable an already enabled rx filter %d\n",
+			 index);
+		return 0;
+	}
+
+	ret = cc33xx_acx_set_rx_filter(cc, index, enable, filter);
+
+	if (ret) {
+		dev_err(cc->dev, "Failed to %s rx data filter %d (err=%d)\n",
+			str_enable_disable(enable), index, ret);
+		return ret;
+	}
+
+	if (enable)
+		__set_bit(index, cc->rx_filter_enabled);
+	else
+		__clear_bit(index, cc->rx_filter_enabled);
+
+	return 0;
+}
+
+int cc33xx_rx_filter_clear_all(struct cc33xx *cc)
+{
+	int i, ret = 0;
+
+	for (i = 0; i < CC33XX_MAX_RX_FILTERS; i++) {
+		if (!test_bit(i, cc->rx_filter_enabled))
+			continue;
+		ret = cc33xx_rx_filter_enable(cc, i, 0, NULL);
+		if (ret)
+			return ret;
+	}
+
+	return ret;
+}
+#else
+int cc33xx_rx_filter_enable(struct cc33xx *cc, int index, bool enable,
+			    struct cc33xx_rx_filter *filter)
+{
+	return 0;
+}
+
+int cc33xx_rx_filter_clear_all(struct cc33xx *cc) { return 0; }
+#endif /* CONFIG_PM */
diff --git a/drivers/net/wireless/ti/cc33xx/rx.h b/drivers/net/wireless/ti/cc33xx/rx.h
new file mode 100644
index 000000000000..d77f99fd25aa
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/rx.h
@@ -0,0 +1,86 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#ifndef __RX_H__
+#define __RX_H__
+
+/* RX Descriptor flags:
+ *
+ * Bits 0-1 - band
+ * Bit  2   - STBC
+ * Bit  3   - A-MPDU
+ * Bit  4   - HT
+ * Bits 5-7 - encryption
+ */
+#define CC33XX_RX_DESC_BAND_MASK    0x03
+#define CC33XX_RX_DESC_ENCRYPT_MASK 0xE0
+
+#define CC33XX_RX_DESC_BAND_BG      0x00
+#define CC33XX_RX_DESC_BAND_J       0x01
+#define CC33XX_RX_DESC_BAND_A       0x02
+
+/* RX Descriptor status
+ *
+ * Bits 0-2 - error code
+ * Bits 3-5 - process_id tag (AP mode FW)
+ * Bits 6-7 - reserved
+ */
+enum {
+	CC33XX_RX_DESC_SUCCESS		= 0x00,
+	CC33XX_RX_DESC_DECRYPT_FAIL	= 0x01,
+	CC33XX_RX_DESC_MIC_FAIL		= 0x02,
+	CC33XX_RX_DESC_STATUS_MASK	= 0x07
+};
+
+/* Account for the padding inserted by the FW in case of RX_ALIGNMENT
+ * or for fixing alignment in case the packet wasn't aligned.
+ */
+#define RX_BUF_ALIGN                 2
+
+/* Describes the alignment state of a Rx buffer */
+enum cc33xx_rx_buf_align {
+	CC33XX_RX_BUF_ALIGNED,
+	CC33XX_RX_BUF_UNALIGNED,
+	CC33XX_RX_BUF_PADDED,
+};
+
+enum cc33xx_rx_curr_status {
+	CURR_RX_START,
+	CURR_RX_DROP,
+	CURR_RX_DESC,
+	CURR_RX_DATA
+};
+
+struct cc33xx_rx_descriptor {
+	__le16 length;
+	u8  header_alignment;
+	u8  status;
+	__le32 timestamp;
+
+	u8  flags;
+	u8  rate;
+	u8  channel;
+	s8  rssi;
+	u8  snr;
+
+	u8  hlid;
+	u8  pad_len;
+	u8  frame_format;
+} __packed;
+
+struct partial_rx_frame {
+	struct sk_buff *skb;
+	struct cc33xx_rx_descriptor desc;
+	u16 handled_bytes;
+	u16 original_bytes; /* including descriptor */
+	enum cc33xx_rx_curr_status status;
+};
+
+int cc33xx_rx(struct cc33xx *cc, u8 *rx_buf_ptr, u16 rx_buf_len);
+int cc33xx_rx_filter_enable(struct cc33xx *cc, int index, bool enable,
+			    struct cc33xx_rx_filter *filter);
+int cc33xx_rx_filter_clear_all(struct cc33xx *cc);
+
+#endif /* __RX_H__ */
-- 
2.34.1

