Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437166;
	b=zNy7DWRQjzvYdAeJ+RcKLb4CYMuk5f61R60d8Kryf/lsDi5gYoQaHNuT45q6FveBqCkG
	 x01hSo46bG+ZL92cFrPgEed4lluxrk6t+tMd7PH8Tejr02uApmucDPkXo6a9VUfV8TxE0
	 3DQiAsjvR91ChCFuy2RSB37K8/L30ZfsAfrjPiamRIe3B9N7PyeupxgX0i9yn8GwpR/QV
	 I9QccC5fGGinSQxDLEDUpSbogDubMDli+n09jr/AgNzLscK2g1n3hFg86HY8xg3pK4OCg
	 7rNi9CaxoAT58YAnw9GRA/HJvBmjj3kYjVOjCuS1dakLWq46Yotmnp9f62RQHrEDfpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sAocjYrzFAJONp+ZuM9Dmnk99z60baa3PY28K2Sm5HU=;
	b=mnEkwGDcBq5qkfILpCxfQ0KebScDaB58JCb6NYwI+Fd8kPx/oC6WANZ43BBVRN97Vn0y
	 UeBmSOinDBLH//NMFXZcAjJfioA9Iz/O784xVeZliPRNmSRnvk/w+1t3JRAd1MjzjNG5J
	 yxjJBR84NHVrzcA/x5u1BDS8ICv4ptBPJkqwuNQFWVRbjiKvGU67mN+Lr5VUZ7Z4yMXMc
	 1VbifRqV11aVcWnQ6AZU44P8le4arfWCS1TzD4n1o+3DXXH/5orYA1xVmOiwv+gs0ozad
	 KKP3X0TA6CNq6Htp3CyoytjPMGCM1kXTXkUOFEDbwe2oiGvQQS+perzxlOSqMynhm0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=VKhrNsYC;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=NomhCay7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB0F606A324;
	Wed, 16 Dec 2026 16:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB0F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=VKhrNsYC;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=NomhCay7
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BGFoYca2723661;
	Wed, 16 Dec 2026 10:04:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=sAocjYrzFAJON
	p+ZuM9Dmnk99z60baa3PY28K2Sm5HU=; b=VKhrNsYCyuMfZsKD6oRHGd/8KN7It
	7g+gHWY8LLnTMssLTL5jU6frm4S9s/BCG2IjUlmOBI1sfrE93d1NgUF0gDQlcZpM
	3UUZ/Xb2SQIiOFIrefoTok9BUReAGF+7K+AHrb0i8u+hlkKychV/sKjRlIocHMzr
	VFSAgsp1n9c1zl5LD7oCWts1hHD4jxF0XhPcZmh9Q8lzzsElUcmpZHmy8+GSdxPM
	lmWGVUV+a8m4x2vLz3dtF3JlW/DAlzuQaza14gp4hOOTJO15aTrufOqD/MXHDybE
	8sbcIUE8JHVwAxFfl+8lS/DjVd1absTyct+jxDxUNyIJAcjwb3SHFLPPQ==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012007.outbound.protection.outlook.com [52.101.43.7])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq3cm5s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:04:33 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d/9PJN/s2Itt2qt1n6CcbGadCw/nrMe46AHdUqx+a8at/1THnOZs//G7/zPTe5x4t2RzO+32iQeOoiFrj8Sk7zlosIVXmI+7Pz3mL7epaqhRrDyVS4HUzfDx9Q/azH/HGCvaYoa3vRkKnD+V0jNo4Ks/P1skqxXY4tICQnm9GIlm/WlbHutynZjaGCLXfaX0+0MqHx+dvUjmweTvYHM29Ixfj2/nWvnSs8t2DzejPI7A0TPpb6w0dXqhiM+s4vTYXvD8JwCFylDIBmT0k+/mYUnH9XqSmDXF/UTkY5QNmjyrwtaCZ5nS9BnaPxvdralLz9cugHpW5EH8hgU3MDyxiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sAocjYrzFAJONp+ZuM9Dmnk99z60baa3PY28K2Sm5HU=;
 b=aCf/NoR6uFnSNcB3aASqYSuzU+LVXjXT/i8VnMYbQb9e9bw4bCTe5kDE7lmmHREgQ6wLEHi/A190210rkdOTUQeBJEfyYnHfnpOMCq1CimVizkPkYG8deHqcjO1CLk9H6561aNjfzaVCSMVY4iZ93PquZjDx3vwcjyn3D0ppf8CxJ6ULNRoItafew4HqXv5iESekU+O36x4ea2hPqbCSBB0UH5e140zz30lnu5j7T42DE6E0FSBNwRQIZujBpKetPgnftiVIypZZtrbbu9dQoYc5NLo8K2s0EaFSrSx6ECW+5tir4k532xuXx/vqffTKS3cIhOhCAB5bP9s2z3BrOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=nvidia.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sAocjYrzFAJONp+ZuM9Dmnk99z60baa3PY28K2Sm5HU=;
 b=NomhCay7Pi/l8sKER9o7nBr3XNsjvQFXf7447V/rY71DVnrYqzvgaW0Gs1ddWaAG+ZsTh0zcQUd1hy9nBv1UVFhvtFFEPKLlWZaE31m6vpETmxmZITJ93To6OAtHvAM9d7J8EKG1VmFRkkb1Kjxd133mlziNliz2U1+vxjamM+Q=
Received: from CH5PR05CA0009.namprd05.prod.outlook.com (2603:10b6:610:1f0::15)
 by CO1PR10MB4563.namprd10.prod.outlook.com (2603:10b6:303:92::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 16:04:31 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:610:1f0:cafe::9e) by CH5PR05CA0009.outlook.office365.com
 (2603:10b6:610:1f0::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 16:04:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS2PEPF0000710A.mail.protection.outlook.com (10.167.23.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:04:30 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 10:03:48 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 10:03:48 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 10:03:48 -0600
Received: from fllv0122.itg.ti.com (fllv0122.itg.ti.com [10.247.120.72])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BGG3mGs3865278;
	Wed, 16 Dec 2026 10:03:48 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by fllv0122.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6BGG3lnK010509;
	Wed, 16 Dec 2026 10:03:47 -0600
From: Meghana Malladi <m-malladi@ti.com>
To: <icheng@nvidia.com>, <marco.crivellari@suse.com>,
        <kees+treewide@kernel.org>, <laixiangwu@cmss.chinamobile.com>,
        <arnd@arndb.de>, <horms@kernel.org>, <afd@ti.com>,
        <parvathi@couthit.com>, <haokexin@gmail.com>, <m-malladi@ti.com>,
        <linux@armlinux.org.uk>, <vladimir.oltean@nxp.com>,
        <rogerq@kernel.org>, <danishanwar@ti.com>, <pabeni@redhat.com>,
        <kuba@kernel.org>, <edumazet@kernel.org>, <davem@davemloft.net>,
        <andrew+netdev@lunn.ch>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <srk@ti.com>,
        Vignesh Raghavendra
	<vigneshr@ti.com>
Subject: [PATCH net-next v11 0/3] Add Frame Preemption MAC Merge support for ICSSG
Date: Wed, 16 Dec 2026 21:33:39 +0530
Message-ID: <20261216160344.166468-1-m-malladi@ti.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|CO1PR10MB4563:EE_
X-MS-Office365-Filtering-Correlation-Id: 780e07a5-5272-45ec-0fb2-08df5b8e44ee
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|7416014|82310400026|36860700016|1800799024|56012099006|6133799003|921020|18002099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TuhDHallewWQr6ntFK2xJhh5ZzkbXgHyhZ6Au1st/5M6SbJvP36VVmbGq+2iVgu8Z8zyRAvNNOfHGYIZGG3CloYlTm43UpshMm+5Bv/6P6qT3qJknNnBhxhAcm03FEFnIZKByLAknCihJv2piqoRUZO25pU0GIXwwgh4D5IXQPNLexXH4EoYet1AG5VI0ZNqD5q5x093tTmno5Uu6CPe6OekfzL08N0wRmA3hhNlK1VazTVLMevjr8Z67I4EDrzrWaLTLnv6Y5LxHiv6e6Ek4K57K0Cp616ZwpliF/0axFD4afWlqAwfbhsqg90pQrigLhT+uUNzKn22maBHGwFDDxgbEDwifcIwucmrkN36ICSDU2SA617uiw3cc+/N8XH6BfivyAy/NvsHlQMNfnQykApztg0YWzTwVQHPhPF5cIb4iV5PjNtrfaJvziPpScaWVuaMeVynrtpaBeT6xT78Hmdm0vYZ5E82631rS0yFUDfhim524m4+ADZ4aag/idza/gSyAPP+NhKrLDSqpCsptVUN5uTSOcflTqefqtGZIJdokqSJ5bnX2VPrHfRhl4Rs9DtGrhRfCvRMUSU26buPAHmqngqxeRmfkTI0Ic10ZEXL2QyGZVq1UAviS77ZsTpGi1NBWGq+TpX9iY1YHItZ1sd4hFArmej2ED7RfzjN7i/CQBwLz5FtP7OQH5WAbUbFJZjM18BbI794LOIVKwQMBQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(7416014)(82310400026)(36860700016)(1800799024)(56012099006)(6133799003)(921020)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	I5fLZ2Pg5gCJNWpacYYgP0ycscuWnpX51GCmJ/vtDDjr564wDtf/UQC2J5KxyI9bbVJ/TSIPkekN05tSjbbqiH1yUOujSOpzHRw8/O0YMgnHBbyYEn/EJARYEL50jP826pn2c6x32Q+lJYCn4gvfc5NMCJHe23iahY5MR1Z7+xB90ysXDe0wDhEr32Z6E8LCy8DK+voP5KXgKRoabJL9DC/YQpDyG2gEqPLl50KoG6pLMWrJbUuYtdOCFRePny1uzcsyBfeZNaZQ7HYRAybejbomwg93RtR/YngiZ0DxknO+mbcnOxDpFcjPwEIuJuH+ypotD11h0ZO4thH6zTQG5+ttYJWWlHxOp+gLU6vTJR2keO2eLw6vDGx8Gv59PzpeO3K7oWyVI4/jly8bQ1KywQZi+lTTl04XCf9qZP/QIANk9sk8gu0G3UzYBKn/xCI4
X-Exchange-RoutingPolicyChecked:
	PVj3/itDDGrieHE1Z8PY3Su8slOCS/kkpOtD/3OCFVCnJV47GecuU4makY3fyHmQo+psVYpqD8Vla54CtHHItiyMiDRh93a00tfizkviEVXTw0xWL1MFvE2kBK1U7yJ4oj5e0E0ztZYcMB8xpo8WN2Vsn6G2QbpqXNe+D+CND+zdengEKF2o/WWXMiw5HMqDMJA5Ybdt18IuUuvn5opUMrHkultRo7gwLfVBBs8pri+cOhRKLU52chgygaPo7WH5ue68a9gsLQ4GiY2DL9KBs7x31/ubAAgDUki4BIqON6az1UfR76xbyEvO/m4zrZlQvoytxKBFPvs0h3ceugTLkA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:04:30.8803
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 780e07a5-5272-45ec-0fb2-08df5b8e44ee
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4563
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfXybwl1fkVKJs3
 b6XUnHkvRe8JLW1ccc6qqwejt1x0RuZaMYDXog0nwqei/V5yQPTUGeXGtRLfjABwaSrnBTkdT88
 nxtJu28MABRo3gouZzpdYG4zF2o4MP6RCd9/uPXfUC9C/QZqklPpT+wBLDGSWJ8IWdUeAXMuQvK
 8rL5k3UOXhzrD/YQckkWJ60pqc1pu6TDQwZh8hInifdXr/dz5MK5zMSzYACC8rdkJ5IUrjMkQ9m
 ir40OzZvEndBvBAq61E0qG6oQqMQsbSDWptkV+u+pqacfss0N40gXyRJwc/FsXw9heI3nElroOj
 jHmxoB/KdcFHXTqg106/TWVdxLq4oAzP/d4KPn3btqfoG3o2Q3bApLD74PEfDzJqGY8E7xzE4pN
 c4m3ph4o1WTIM4I6aABNVtfw0GdGj+cMW5y1SzrA/jjQRms7Ayvx9OJsus6o610aq97SgC2IGTP
 P3wTi7a6AFqEJrTMziw==
X-Proofpoint-ORIG-GUID: eN1bVkKubXZTMJWArLIebp5ni7MW06tB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX+shIeThEQPzA
 j/P3IfcMQetsTrtghHVrHi9+GCsrt/lZB4oL+gMw78eBvj6qqeVgzMsYvfXJjPmd1dOd0DAP3jA
 b0zcQZzuoRVv1tvBw1jBiT4EkPY+2Nk=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b22b691 cx=c_pps
 a=Qv0FdJiMAyQkWbHkl99ofg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=9nC8oKGwbi5CdhWvbosA:9
X-Proofpoint-GUID: eN1bVkKubXZTMJWArLIebp5ni7MW06tB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1011
 impostorscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160063

This series adds IEEE 802.3br Frame Preemption (FPE) / MAC Merge support                                                                                                               
to the ICSSG Ethernet driver, including firmware configuration, ethtool
get/set_mm and get_mm_stats ops, and MQPRIO preemptible traffic class                                                                                                                  
offload.

v11 adds a preparatory phylink migration patch (patch 1) and
addresses all v10 review comments from the sashiko automated review.
                                                                                                                                                                                         
Changes in v11:                        
- New patch 1: migrate SR2 from phylib to phylink. This removes                                                                                                                      
  phydev->lock from all FPE code paths, which was the root cause of                                                                                                                  
  the NULL-pointer hazard in ndo_setup_tc/set_mm teardown, the lock                                                                                                                  
  ordering violation in the firmware restart path, and the concern                                                                                                                   
  about holding phydev->lock during the 384 ms verify handshake.                                                                                                                     
- [Patch 2] Fix fpe_active not cleared before firmware restart;                                                                                                                      
  rebooted firmware now correctly receives PREMPT_TX_ENABLE.                                                                                                                         
- [Patch 2] Eliminate spurious PREMPT_TX_DISABLE on every link-up for                                                                                                                
  non-FPE users.                                                                                                                                                                     
- [Patch 2] Initialize fpe_lock in SR1 driver via icssg_qos_init/exit.                                                                                                               
- [Patch 3] Guard against re-arming when FPE already active to prevent                                                                                                               
  verify timeout tearing down working FPE.                                                                                                                                           
- [Patch 3] Clear PRE_EMPTION_ACTIVE_TX before non-verify enable arm                                                                                                                 
  to prevent false-positive activation from a stale register.                                                                                                                        
- [Patch 3] Fix verify_status: timeout reports FAILED; link-down with                                                                                                                
  verify configured reports INITIAL; status reset to VERIFYING at arm.                                                                                                               
- [Patch 3] Fix emac_get_rmon_stats() to return early for PMAC src                                                                                                                   
  (ICSSG has eMAC-only MIIG counters).                                                                                                                                               
- [Patch 3] Remove phydev->lock from emac_set_mm().                                                                                                                                  
- [Patch 3] Various style/hygiene fixes flagged by checkpatch.

v10: https://lore.kernel.org/all/20261202191238.2221903-1-m-malladi@ti.com/#t

Meghana Malladi (3):
  net: ti: icssg-prueth: Migrate from phylib to phylink
  net: ti: icssg-prueth: Add Frame Preemption MAC Merge support
  net: ti: icssg-prueth: Add ethtool ops for Frame Preemption MAC Merge

 drivers/net/ethernet/ti/Kconfig               |   2 +-
 drivers/net/ethernet/ti/Makefile              |   3 +-
 drivers/net/ethernet/ti/icssg/icssg_config.c  |   2 +
 drivers/net/ethernet/ti/icssg/icssg_config.h  |   9 -
 drivers/net/ethernet/ti/icssg/icssg_ethtool.c | 147 ++++++-
 drivers/net/ethernet/ti/icssg/icssg_prueth.c  | 277 ++++++++------
 drivers/net/ethernet/ti/icssg/icssg_prueth.h  |  17 +-
 .../net/ethernet/ti/icssg/icssg_prueth_sr1.c  |   4 +
 drivers/net/ethernet/ti/icssg/icssg_qos.c     | 360 ++++++++++++++++++
 drivers/net/ethernet/ti/icssg/icssg_qos.h     |  70 ++++
 drivers/net/ethernet/ti/icssg/icssg_stats.c   |  16 +
 drivers/net/ethernet/ti/icssg/icssg_stats.h   |  86 +++--
 .../net/ethernet/ti/icssg/icssg_switch_map.h  |   9 +-
 13 files changed, 831 insertions(+), 171 deletions(-)
 create mode 100644 drivers/net/ethernet/ti/icssg/icssg_qos.c
 create mode 100644 drivers/net/ethernet/ti/icssg/icssg_qos.h


base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
-- 
2.43.0

