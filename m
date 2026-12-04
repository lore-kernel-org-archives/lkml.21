Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796362360;
	b=MPdjxy2ahyc4Abh9N3TZSeku/mIWZjfMrnOYUe/Kd6HBSlCQA2aKYNOEShANFadnhwdI
	 TZCfgU3Jae0zC9nJH+U+5aLVDrlr3jyG8iAsTs5Bi9bzGKePZe0bjCT1XXTJfmkp3PSpF
	 hXfBDimPMup4NrEwIrpZEey//NswAMDO1VeaCig081+RzUYZF4WZzaXCFCZ3TfMIyYiOh
	 8DWWinlhqWc/NUH3ZzAfbLe74kCJXQosJY/RrH9+PcKmmUC85jAQddqFXU2NeJePaLtys
	 PB7OI+dVrK9dLrLI0/2MoIx69I2K/8BHnBkLH+dyHC2iQrCCpG3nPnBJdxOfDkGb2OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362360;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D2r0+3uH0xAwOKnv+vnGdET/AQztvmnQPsHUpRg3P1c=;
	b=jAGfx3JhRUF2VoVDAZXc5fI2huppjBZlpI9+xwEtCG5Q1iaHK0/AzVvaZbP5XUZapGB9
	 ZRvRDin5da4LB8uwi584kA3UCJF89Ln3vMX1sASIkhNxbAeUScKKEc2XaXFQrPWdMDVWu
	 SYVXrkG434Qm20ymRs6MWpqpF1CYdWL9Znc/sS4jTOg1ag3JNSnhB/cOL7LEjvlkrPNIm
	 YO94VxHrueF7MvyCnhoyelCqPisvGpGNn7KyywIRO/2gvaTyxgRSDKklpeakU+otFRAt/
	 52x0Chdx6d94e5GJdIcsNyqHtE+ElXoCBWKcNLQp3iWz9duzIfI5ls5rMYDC9aha+vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Jgb999+q;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ZuxSvBRa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A33606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A33606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Jgb999+q;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ZuxSvBRa
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B45KqZo3704880;
	Thu, 3 Dec 2026 23:32:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=D2r0+3uH0xAwOKnv+vnGdET/AQztvmnQPsHUpRg3P
	1c=; b=Jgb999+q0klWoK79l/Pmh6zAjT0fL2xwPSI5gkzLKxNWoy9n18jDA1umz
	1x9vXv8HpW7PXW2xEW61RUhMv2s4Bg4FvkFHN/2nIUVTuKENSxQfRqtarbD5b8bk
	O01P40Wg19vxY4TI5hIXYP8jItc+L9Kn4cu67e+1Ktuzds3vl7GQe1M4UZR7OFu3
	Ir05Adnp8+wFTdLdSvkTKXsUzuWp4EjXWV3RUflZShy+IfQAXYiS9VSIfYJeYZEZ
	PhwyEOYC7mkuiHkqV83w7dNg1c+OkbDug5sW62/GkP2p+JVwX98QEtUax3MekWqp
	7JXYtgSz2ue1hCIV2iiRLxrna6QqA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010051.outbound.protection.outlook.com [52.101.61.51])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jbq9tr1fs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 23:32:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l4MeKOKiHpHp7KdQ09ReijPxJGKI4HwIfqMs+dQ357b2sQLUmKanp02BQQZCmNXs5YhcF+1d+bekLP5w3KOWntgGQf5mEhmeaa85EBxIJoT20wpaT0+vgUcdJuR3A3PGdjZCoYyiwgk8FQhejhkg4u2d76ozAQROwWWRbbeXakV/0bX0lPTKrwaRL2rNRAkmmnWhcgHBeAmnNpeLNt4wldYNFPYDXYgNA5/hMZWUpuwQvT7AtGLKV0/5L07PzUZ7VFt+IxP12bwFbRfzpMsNMSeulv12MuR3+TyFKd2hfztHvRhfZp+xLJElRqUdYHNkqDEWVBjUK6UaqMRslYei9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D2r0+3uH0xAwOKnv+vnGdET/AQztvmnQPsHUpRg3P1c=;
 b=no5fnfq64cX3QNtCXkFRw1WZLBnrY7/1Lfdy9VksND7G7DSvNLpbfM0p0vl2nGsnP4Ry1ReK3Yg6hQHv9tdfiMMorcTJPhqT/RSBmeQfoJWEOevNPwS8zjGU44XIqXMAx9iTAwxhFQ+he2YpQGcvqQOcGqh6VeBcacIga2kaA3lThKAWoDJfBvH7+dmrefbol30YYu53SlbRgdcPbVcZJ2h5IEzQGiaUsxm3eme7l8s3rm4gUxhQ/K6Rlg9zr1jEkC9qTZkZd7UWxX91DqNJFshktZQ3BB+EGO3f6lusemN4QwZ7huzXGeTDnYUBtkSArbnaPJ0u+fdan4kuzXauvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D2r0+3uH0xAwOKnv+vnGdET/AQztvmnQPsHUpRg3P1c=;
 b=ZuxSvBRaYdmZBmvsOIWruZ8mJeNurEQeKZMFwav79UlTRefS0mosRsVuVK7hzZuEri0FRbwsoaqTkqWra/m2RzfoFPTbgyGK4fBR+NXXo9x7DRgE1oBEeVE1Dylqb0y48DDC7ANJAuCXbjkY+jPwojLd6kfmwb1N6ZzwFzhxetY=
Received: from MW4PR04CA0266.namprd04.prod.outlook.com (2603:10b6:303:88::31)
 by MW4PR10MB6534.namprd10.prod.outlook.com (2603:10b6:303:224::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Fri, 4 Dec
 2026 05:32:25 +0000
Received: from SJ5PEPF000001CC.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::9) by MW4PR04CA0266.outlook.office365.com
 (2603:10b6:303:88::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 05:32:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 SJ5PEPF000001CC.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 05:32:25 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 23:32:04 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 23:32:04 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 23:32:04 -0600
Received: from [10.24.50.243] (uda0543015.dhcp.ti.com [10.24.50.243])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B45W1P14098808;
	Thu, 3 Dec 2026 23:32:02 -0600
Message-ID: <3f4617f7-dc21-41d1-8fb5-66c62ea34304@ti.com>
Date: Fri, 4 Dec 2026 11:02:00 +0530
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
Subject: Re: [PATCH v3 15/22] firmware: ti_sci: Use pmops fxn pointers in
 suspend/resume hooks
To: Andrew Davis <afd@ti.com>, Sebin Francis <sebin.francis@ti.com>,
        "Beleswar
 Padhi" <b-padhi@ti.com>, <nm@ti.com>, <kristo@kernel.org>,
        <ssantosh@kernel.org>, <vigneshr@ti.com>, <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-16-b-padhi@ti.com>
 <7191a26a-71b6-4617-8e53-f698a6b46d72@ti.com>
 <3ff6b4c4-f1d6-4661-bff6-bafa5c09fe95@ti.com>
Content-Language: en-US
From: abhash <a-kumar2@ti.com>
In-Reply-To: <3ff6b4c4-f1d6-4661-bff6-bafa5c09fe95@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CC:EE_|MW4PR10MB6534:EE_
X-MS-Office365-Filtering-Correlation-Id: c5955edf-c302-4a4e-5364-08df51c7fab3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|4143699003|5023799004|6133799003|261009223027099003|22082099003|18002099003|261009221227099003|13003099007|261026140227099003|10067099003|261022113327099003|56012099006|261026121527099003|261021121427099003|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|43062017;
X-Microsoft-Antispam-Message-Info:
	p/Z+qie8rv7aqN+l71DYBKkILppPm28r4m02f2tia57F9tbECPiA1jQwNxSy3tulDW0gDsNVMidAYfWnsaziksLdpE2/xuLOs7Lws2rhZioRtBG9pjSHysxTCtl5klQhYT/SXUW1xF36omm8M9jxe3VKmyeEPFsXZynVFlvxCcQ2SPu5i/6ILItuUhNunZuwxLZKqEdlsi1NhnM/6Ma3v4i9GjjsccxrLwWgPx/4Hu0vYfdUpTbwNzKQof4D0hC0hEmglNpPcDFiZgt6Rr9y8CujwHnbDxWW4W5ZcGvHaQIoHHJfU88KaWBv8zdmuXdAyKLgd8N9O33Qq3k3HDngz+O6RsoPWc5cZSU+hSsywmUJmpcF2jjYGShfNGoupN2jEM4u04Z03RYlF+kQY+so/CESzguKT42HTrZ7HZBs8spVJqIODIY32jvOVNyGpVdwNYnIrGFoa1HLSW8HIOxgtoklQzlHw+uYN0PtzHkyE0tkmSKA0Arq9/my1ze25JMHv4vRfWqxuoii5LW+8PCoh70L1iQ2Gh6MdFi6wMbBx3+tXThNwLoND1I3MWg4F8h3U56EhP303Relm8NWekpi8sj0eX96ZMtTWEEAENBbrRDObuWqj8xFJtrVHb+jxZS8N14cgU4MywiKuoYbwn1YAeaPQN8ZG01mBOk6DmjA23tHtwQRmolzW37V9oJmENn/MM4hLAgu9Fe3CbnjzV6VRA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(4143699003)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(261009221227099003)(13003099007)(261026140227099003)(10067099003)(261022113327099003)(56012099006)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(43062017);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KAaswnA+6woyZZ+nLt+Sz1VQ3RHHUZLNX4W5g0q00dDz0n5k8489fLIVC1+3OuOEF+DGnZnEZuzCp6Dyaod6IQZEpYU0unWQ384tk41OVdbed5sxq2PqwYKHvM/NsYA+rX6LObNBQVT/nNUN6uC7mScmKbv2yg4VyEJzswtrDoB3spXXA/AMaZfs5unqbDr8g7PtEFrgdZzEPby8R8GBxvIIaOfilq4YH8Sn2BuNwes2FSSXzAyeGl//MhC8u0JgMJIJnecjTSmTxSmFNTAbAN7QSXUQIEDcmyRBB/xDQyBUmbZNsjqjFkuCyq6od/b7SYFUKOPuJW4K/erb+mRzIp+u55S/FAeOZk3sjwmpaU82K3QK7QQZVP4xlkW/DtGnIJlnq0DbJqbO19loVfHpYE8zv+6h0t2atcaAdnKaSEa0WXZ/0PZ/lnbiHil6XLMt
X-Exchange-RoutingPolicyChecked:
	dYAT4weLy0qKCF0a8glbgE4qMBBNdvuvfAVzwuLN2KEAdukM0TDCNpkuLJvR9U5fJNGcGeHt8rGYiJhKqbXpoafWig4oqr37n6jq21jlcANIKHB3iPwOiNXCVytPD8KwjQS8U/nIgHBNt5ITGJaKh97woslgG0BFLWSJKRsicpf693gotnAm06/WJrqyHVw4DZLSBk8O8mWCyBadDs63IGSoGKLYeCvinBfL6cOFiza3hx6GIRpWbSWWh/gu5VnFtgozcj/kuAUG0gYG43xjfON2VKBFnu0kd1dZmwHD3mnf8l3f2x42eSzx2XS0oEF0l6USzkKyUBlWCX8pjNadzA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 05:32:25.4999
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5955edf-c302-4a4e-5364-08df51c7fab3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6534
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMSBTYWx0ZWRfX+rukYh2jqnTF
 +JAzcZg4B0VqXm+K+VLWzlchOS/Zx9h7fciZunIxl5T1nu7muPBMatpL05xqEBttCSROIsEm+HO
 oM7IgeRnPEIOKbxaLd2fZojdN006HVQ=
X-Proofpoint-ORIG-GUID: pS-BwuEyWWGo6bbctm9NX-k3zDtH7orS
X-Proofpoint-GUID: pS-BwuEyWWGo6bbctm9NX-k3zDtH7orS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMSBTYWx0ZWRfX2Fn6FsiVrH9M
 4juxKiO2cSrZnBaYaaGi0ipXCm5fOrI1KcaivDJOsZ3rlM6/JuJsWavaoHC83IRzZZ6jivdG25D
 AeMXfXc4QNwy+6Jfp+XqvfJIxZDWVar0qXcXe2QavMRRJhvAtNAegmra9aIhdZpz0ql4eJ3DLKJ
 BF0DfEyulIWjMKRQftK3fzDpZ4lnkWS1yMCeWx2Z3f4ogsrV9JYy565QsKXH8JRNx9uGH88SNHw
 B2I0odFNP/PxBJUsML/dnFWp/wgienCxrZrJUOffyxZkd3nlrk89/qDrdx/2NCGCctksI2v6Zdm
 7ubYaXlyHOP5wJrRUfOAUv4osuPq3GffSmRrDeACzJWL+p+jqCtbYenqSiJvoOzEIHxz4hsxZ/l
 nl4M2fpMkjbCmMZ2NLbLfsSZhJyiyVgHv0S/57FAexPNZMI73vBquhg4nVm80GnGnf3XxgsERSW
 xK1vBrFHVDv2fuoJ9Pg==
X-Authority-Analysis: v=2.4 cv=OqraWC/t c=1 sm=1 tr=0 ts=6b12506c cx=c_pps
 a=U2ki1QFzN2iGT7kcnsve6g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=wNYeY_o6my77zllRLEsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 clxscore=1015 spamscore=0 phishscore=0 impostorscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040021


On 02/12/26 20:59, Andrew Davis wrote:
> On 12/2/26 6:55 AM, Sebin Francis wrote:
>> Hi Beleswar,
>>
>> On 29/10/26 23:41, Beleswar Padhi wrote:
>>> The suspend/resume hooks invoke ti_sci_cmd_set_latency_constraint() and
>>> ti_sci_msg_cmd_lpm_wake_reason() functions directly. These functions 
>>> are
>>> already exposed via pmops function pointers and pmops is available by
>>> the time suspend/resume hooks are executed. Therefore, switch to using
>>> the pmops function pointers instead of directly invoking the functions.
>>> This also helps in a cleanup later.
>>>
>>> Since commit 60357991f6b9 ("firmware: ti_sci: Introduce Power 
>>> Management
>>> Ops"), pmops->lpm_wake_reason is only populated when the firmware
>>> reports MSG_FLAG_CAPS_LPM_DM_MANAGED, but the resume hook bypassed that
>>> by calling ti_sci_msg_cmd_lpm_wake_reason() unconditionally. Guard the
>>> call with the same fw_caps check which should be the correct behaviour.
>>
>> This assumption is wrong, ti_sci_msg_cmd_lpm_wake_reason message is used
>> even both ̌MSG_FLAG_CAPS_LPM_DM_MANAGED and 
>> MSG_FLAG_CAPS_LPM_BOARDCFG_MANAGED, I think that's why its kept 
>> without guard
>>
>
>
> Are you saying the TI_SCI_MSG_LPM_WAKE_REASON API is also available
> when MSG_FLAG_CAPS_LPM_BOARDCFG_MANAGED is set? In that case then
> we should fix the pmops->lpm_wake_reason setup as currently it is
> conditional only on MSG_FLAG_CAPS_LPM_DM_MANAGED. Then in this
> patch we could just check if `pmops->lpm_wake_reason` is not NULL
> before calling it.
>
> Andrew
>
Yes that is correct, TI_SCI_MSG_LPM_WAKE_REASON is available when 
MSG_FLAG_CAPS_LPM_BOARDCFG_MANAGED is set.

Thanks,

Abhash

>
>> Sebin
>>
>>>
>>> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
>>> Reviewed-by: Kendall Willis <k-willis@ti.com>
>>> ---
>>> v3: Changelog:
>>> 1. Carried R/B tag from Kendall.
>>>
>>> Link to v2:
>>> https://lore.kernel.org/all/20260930160607.2674980-16-b-padhi@ti.com/
>>>
>>> v2: Changelog:
>>> 1. None to this patch.
>>>
>>> Link to v1:
>>> https://lore.kernel.org/all/20260929201746.4078803-16-b-padhi@ti.com/
>>>
>>>   drivers/firmware/ti_sci.c | 21 +++++++++++++--------
>>>   1 file changed, 13 insertions(+), 8 deletions(-)
>>>
>>> diff --git a/drivers/firmware/ti_sci.c b/drivers/firmware/ti_sci.c
>>> index d22686f9346ea..5d3151571ac33 100644
>>> --- a/drivers/firmware/ti_sci.c
>>> +++ b/drivers/firmware/ti_sci.c
>>> @@ -3154,6 +3154,7 @@ static int ti_sci_suspend(struct device *dev)
>>>   {
>>>       struct ti_sci_info *info = dev_get_drvdata(dev);
>>>       struct device *cpu_dev, *cpu_dev_max = NULL;
>>> +    struct ti_sci_pm_ops *pmops = &info->handle.ops.pm_ops;
>>>       s32 val, cpu_lat = 0;
>>>       u16 cpu_lat_ms;
>>>       int i, ret;
>>> @@ -3175,9 +3176,9 @@ static int ti_sci_suspend(struct device *dev)
>>>               cpu_lat_ms = cpu_lat / USEC_PER_MSEC;
>>>               dev_dbg(cpu_dev_max, "%s: sending max CPU latency=%u 
>>> ms\n", __func__,
>>>                   cpu_lat_ms);
>>> -            ret = ti_sci_cmd_set_latency_constraint(&info->handle,
>>> -                                cpu_lat_ms,
>>> -                                TISCI_MSG_CONSTRAINT_SET);
>>> +            ret = pmops->set_latency_constraint(&info->handle,
>>> +                                cpu_lat_ms,
>>> +                                TISCI_MSG_CONSTRAINT_SET);
>>>               if (ret)
>>>                   return ret;
>>>           }
>>> @@ -3209,6 +3210,7 @@ static int ti_sci_resume_noirq(struct device 
>>> *dev)
>>>       struct ti_sci_info *info = dev_get_drvdata(dev);
>>>       struct ti_sci_msg_req_manage_irq *irq_desc;
>>>       struct ti_sci_irq *irq;
>>> +    struct ti_sci_pm_ops *pmops = &info->handle.ops.pm_ops;
>>>       struct hlist_node *tmp_node;
>>>       int ret = 0, err = 0, i;
>>>       u32 source;
>>> @@ -3262,11 +3264,14 @@ static int ti_sci_resume_noirq(struct device 
>>> *dev)
>>>           break;
>>>       }
>>> -    ret = ti_sci_msg_cmd_lpm_wake_reason(&info->handle, &source, 
>>> &time, &pin, &mode);
>>> -    /* Do not fail to resume on error as the wake reason is not 
>>> critical */
>>> -    if (!ret)
>>> -        dev_info(dev, "ti_sci: wakeup source:0x%x, pin:0x%x, 
>>> mode:0x%x\n",
>>> -             source, pin, mode);
>>> +    if (info->fw_caps & MSG_FLAG_CAPS_LPM_DM_MANAGED) {
>>> +        ret = pmops->lpm_wake_reason(&info->handle, &source, &time, 
>>> &pin,
>>> +                         &mode);
>>> +        /* Do not fail to resume on error as the wake reason is not 
>>> critical */
>>> +        if (!ret)
>>> +            dev_info(dev, "ti_sci: wakeup source:0x%x, pin:0x%x, 
>>> mode:0x%x\n",
>>> +                 source, pin, mode);
>>> +    }
>>>       return err;
>>>   }
>
