Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796028850;
	b=UgZVE6oof5AUApz0i4mMJyHqEpHOT67MuKGdYP6/LGV9boyhKrk2XEFkcSll8EeLuIkY
	 M0OINDPDuIbahRcPpxTskZxJ2ciOU/k1PadO9IVhzcUFJp9PbgN5VxBWO2OMXOtPcLSaF
	 001xxYWQLwSYgCKveW+joPUehLWRIggyAGNLhgSejWSYkQmh2izGOpIOALCvNCpNrAtGu
	 UzSGszagAl0ANIc4uKUhoDOEL6jf1iCQkm6Wzv8PhZRjTahUaEDzBmDnKWasohiw9aFqo
	 k23oOoQZjU60e/rwjW9FeH49YTsflEWOoW6sZKv1iga5Z1D2Txa2apz7qz6fYPAi7xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028850;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A0r4vuIbT+zLCpr7tBbeKOpZFbNm2GjISmJ+RJyAi4w=;
	b=XjCvOJgrMWZr+sjBwKFe3QSPYX+4z5M5HffNXIf9adpcy2kSWSk1n3ckln40aIh7x9rA
	 /ikVNRucVTzZsfT/BefOoJuHSf2PdGmYJay2ksLj67TcURzNpT1ss+T4KnQKAJvyktSOb
	 Cy4VCu+9VSSsht14f81qu6CIobl3pTVb7p4Q4C6tR4L8m9YR3bq1ofFGWSer9l+m5BArD
	 SY0ATBJxGA0ebEACfYCN/igGRgy9qz4gnotrWuNb+GNxdOLLCukPwEherJJgCeN//8DDH
	 RS6XQ6wdhe6mEYgTxWtnq5v1rBrCU4OWUtn0blaVYLQ8PnaobR4o2NbPm94FUtlbRjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=CmQyNl+b;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QiJX6tB2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CB7606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CB7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=CmQyNl+b;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QiJX6tB2
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5vgaa551225;
	Mon, 30 Nov 2026 02:53:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=A0r4vuIbT+zLCpr7tBbeKOpZFbNm2GjISmJ+RJyAi
	4w=; b=CmQyNl+bi5fgKJnX8QZg5RWvRT0GUtely27MORMd8tq4OANzyaCFmvWwp
	Jbpl1Uvn+aI/Bm8AW7focamjvbkUHjW/0I6w78EaRswFEm5lt4yKaYr24cwMB/an
	WcVKki3vEjBAnFmSFK9u8oKk8uOcZh0QwHxjlyGH8gqumxo+k++4qEn8FMOZ9VS+
	FL0g1IIlFnxMsiRLCgFA8ykCr3ObCMAdv0OUwUPZaq2Z+nDMZ5pdbAQGT3OdkVJM
	D1sblbbPCqxDmopPmRwfbAofMyf/pvP1DmRfARBSa/9VM5bLIf2+pGRIE5fTt22u
	o0+MhJvJWa8/r7toOJ450SGikh0jA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012034.outbound.protection.outlook.com [52.101.48.34])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exgus9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 02:53:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eawr0EaSfJUq0/D4+P7/R0hTA7VpfYqKgh8UZsFWcie8A8N9Jjja5VFvgyQDfcitv+fn0gyQ7zZsCgCAwjKAaKg/T0/TEDVCP1dm1JOj7LrT95J40VOFTJQ2881P/pF7B2sZMBu/be9do/fI4ZmFdKWxeArmRJK2Vkh58D8EpJyC9AUqCgXAVVa2k8pk/ZWk9bnbOMDrVcV+aBfOkHY+UsYQd4bOqdUaabLk2bf88492SZU/kTPBR9ENFFKJrVHQtC/LDBp2+Gmq8CBEmCjaqIcCt4VZxgW6foQCHPgiKjiU61rr4EA89zxemZE97LK7gbe49msbYvpKSJ1cf6CobA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A0r4vuIbT+zLCpr7tBbeKOpZFbNm2GjISmJ+RJyAi4w=;
 b=QK3MszeOUx000tvYTuK9TEPUIP+3hbXV8mfHmZRncHFx3zx/bmM96XDrUxqByEkZrngZj1tVpFn+3UdQ4FGNCcqlJhWUzr8+v50qrl+r1tXV8Hc0Pr1gPC7k6sxdOXBtBGbmiZLMh6E5ErC/p120EHhaMQ2CaMqZApPz1B6W9GiyinT2DwsZSq8qjL9EjbB0gpARpmaRVHzD4ZRALcCssuWobAQGRISBKZLt1YRDdDDAJKQUyaP1kFNP8PQRPl7fBKM3AJ5tI83kJQq3FG7sArHIBmNhkZ3K+WW1Pgis74wY5j6YeVFCPzxZba9vCqvEuncW9AFkJYQZ37jqOBus9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A0r4vuIbT+zLCpr7tBbeKOpZFbNm2GjISmJ+RJyAi4w=;
 b=QiJX6tB2cbonFMrJQC8P5kotTUYQB/E2BwLsAWZbsiz0l14ixMjN8Nv9lqAV8VaPGFjem8RpVQKV2fR4N5rH+ZBluMfXYq3ET7GHKBS9qpqAi0mMZEQsnNibi6fsxQV/ICSQpoyaN5MxeAqA8JXZ8lWw5ltqEwuwxOBsUZX/Eow=
Received: from BL0PR01CA0023.prod.exchangelabs.com (2603:10b6:208:71::43) by
 BLAPR10MB4931.namprd10.prod.outlook.com (2603:10b6:208:331::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 08:53:52 +0000
Received: from BL4PEPF000003EF.namprd04.prod.outlook.com
 (2603:10b6:208:71:cafe::33) by BL0PR01CA0023.outlook.office365.com
 (2603:10b6:208:71::43) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 08:53:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL4PEPF000003EF.mail.protection.outlook.com (10.167.249.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:53:49 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 02:53:38 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 02:53:37 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 02:53:37 -0600
Received: from [10.24.50.243] (uda0543015.dhcp.ti.com [10.24.50.243])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU8rY6I770598;
	Mon, 30 Nov 2026 02:53:35 -0600
Message-ID: <20510d02-e381-44e4-a9f0-4b1841067bfe@ti.com>
Date: Mon, 30 Nov 2026 14:23:33 +0530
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
Subject: Re: [PATCH v3 00/22] Cleanup and Refactor TI-SCI driver
To: Beleswar Padhi <b-padhi@ti.com>, <nm@ti.com>, <kristo@kernel.org>,
        <ssantosh@kernel.org>, <afd@ti.com>, <vigneshr@ti.com>,
        <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261029181147.266771-1-b-padhi@ti.com>
Content-Language: en-US
From: abhash <a-kumar2@ti.com>
In-Reply-To: <20261029181147.266771-1-b-padhi@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EF:EE_|BLAPR10MB4931:EE_
X-MS-Office365-Filtering-Correlation-Id: bcc17f27-59a0-4968-32b9-08df4ebf73b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022113327099003|261022105027099003|261102123227099003|261102130727099003|261009223027099003|22082099003|18002099003|6133799003|13003099007|3023799007|43062017;
X-Microsoft-Antispam-Message-Info:
	wpM2QeaUPjvIJ0RZ5ljd8xUZxPnso/Ec0tQyvOjRh1vByHQDNl5fTPMMCX+6micyx2g2fU+PJDD6S87IciM6l/cDZZe9URpnDj+hNteG9szVsCM1SC4hrS4pWuQY38YrwuMxGNNwAJF2BeMclDDb+XW6uVVDtTmYSqqwDAK5TyqjwzRrnyRS/oteluRhewMTsCu88EpA5H34Q3jIJ4amZKvNEJrxcbte/F9hM1LSRLdo91zbPC5NaOVunUeKEtkagnHz552K9V1PE0VAkz9c5Z7QmS0yxwl+YyMUUEbN1G838YYBjafNO41MXRhLu60FEth5nor9bhw3/INmn2GgCTkoWh/c2bj6P7wuPFT8ueFEOT890cTxmJG5o3rdojRrxCxZxwYcgt6Qm8L+IHs3HBKZCkPt4IHokWnbOBs7SnRm9VlnJsOmXcepamtkLWMM8NQyyJas0Zp488lPipR3tRdb3y25PfqQTP3OP1lXxJPMocWYBlTiC5eTIqQr+Gl8LFfV5ISzJjp/kHrpmdIrUHbMXXYNGPHTBBzEYW/BNG/QeHrbks16Q1syDwDiyN2hMC9wWrpnqy4cl1GBNGb/Y2erS3vo5NqI8JPfunUR41zztJMK/myBHTzKiqdpeeLOQzkJX1ld2mqJwYaw5I6PBVTG6gr7/VgJUXpnwaDbL2vQuBvg2mDXjgLNLRT8uc/2giUR/MflQbztnlh2Bdi4zA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022113327099003)(261022105027099003)(261102123227099003)(261102130727099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(13003099007)(3023799007)(43062017);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7aA6bTpQoFM++vaQcPOc+dU4qMCL8TWahDJVGr0A5FVhnyhSk+qvonrADl2g3iDwQJpBHqRqYZoMeBhD1KZzfEgjJNXUJxaGQkoRy05ajmZiMdoU2VBCmeHgM8j4bIIxtPBxbb5L2YvR/3zL7tB6PlRGpos3Xcg4aqIy6NO8c2cuUqrDOzCCgTq2j5k36cRC9hjLuHblklgWlNArLxAcFKZA70yvlfGTLb+H7DEqqW/AYsvvjuaz2VwTHgoFzIls8FFU2lyFLBV5JH3r65p/4mV8KzXlOMrVHqC8FndEstQZIUL3gSdMCfZZxo1sp83ZZuE2EvY9kYMkafSWqVYd1qPBf70zY7GrEkTB7oXGO7AufH18+0UvzQRJaUbVUo86m46PaXgT/amNrh9zqOZSpMm8Us9gk3ANOPWDZRMN60Wz+2CQZ745Xd8TaOTXeQKv
X-Exchange-RoutingPolicyChecked:
	R+TKS28Wa3SLqYoOxAY7pqguxXNLajxN7O3F9/Dyk9im6jymrMH+J0x6zJ/0ajiHoCHLqZ+iqaq3Pf0X8R9L44iEVRZiJB/EJW4YynKmnpulClmJlUEW8oKn4bzHQm2yaJ1IV7iBcwcSz9uYRyRxnHOUDLHCfVaG/LFDH7Dgm00LcQP/3gMO3RBM/mFtAnY8SelnZl2HMmC3ZkE8eX9Y9+SamnqEbA5a7704WMLSFNA4qqgPuY3jvy/qHc/3hjukkVaylsz+hh/gw3NepjbP9bRYMDoCWpopHT/LWeR/1zUAadaPQ136sFwrGAqX+pv/cK18OE29C7vEJ0h9RM5w3w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:53:49.5575
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bcc17f27-59a0-4968-32b9-08df4ebf73b1
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003EF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4931
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d39a2 cx=c_pps
 a=Vk4XJBOTeTkE7YKYzYQsKA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=NEAV23lmAAAA:8 a=4YH1wZMMG2fv0t7oBQYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: QcK2xr5sm0NSTk_qCTVORZuZc2JLCDXa
X-Proofpoint-ORIG-GUID: QcK2xr5sm0NSTk_qCTVORZuZc2JLCDXa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX6xaS6U2rpTa9
 ts/DjkfbEse+NIEDm6QVQkJX0iQXTOahbKBKW7wgiuDEwsVmtCcCR9oEJ9sX2MmfzKUGtvLjjMh
 W6LEFEsoRep13JgQOJulrD0Zt3Dx76Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX36/b7cV/KYr2
 CnmN4Pz2iqBjjICo3kPO0chvXHVWZN6nhKCViQ/4ieB8wj1uiS3ppy+fbkgjKAOby+TyrqpxjaB
 oHFNV4a/OBlLax8BcVlOot/LXmbXsE0zmu2lvjF/iuDiPix0kM/1QVS7UpRqusOYFEWcxvAHAvK
 5E+t/9ndmBEIFVTZQR3AOARpUG7+vRb7BOIUzW7NA2s0ASw/0ngp/DVySvQjioRDncXpzYNmaqa
 vFvatjf8NUUHE6MvrMdrwwVDWMh0OW7dgJwBB4Uftl7QaAWh/aJpDyqDfwuy8PshEE8r4qudxfV
 446hD41cNmsE0Kmr1WsZPhr2/fnwsYjQZsgDc445ENEwxlwL+jPLv44rpnnfZoKQp9rw+HWylKa
 qVbfAcSlcM2Q33508E7cAAMmb/0tJ5r/sR3qeP6DiEQzZJwlJ59KPsOl2B7qTz4IESyzeG7wQzk
 YRbwo5TQPp0iyM+up/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1011 malwarescore=0
 spamscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300035


On 29/10/26 23:41, Beleswar Padhi wrote:
> This series does a lot of cleanups and refactoring of the TI-SCI driver.
>
> Patches 01-11:
> The first part of the series refactors a lot of common code from each of
> the TI-SCI message functions into a single place (get_one_xfer() and
> do_xfer()). Result is removal of net ~740 lines (~20% of the whole
> driver
> size) without changing functionality.
>
> Patches 12-15:
> The second part of the series does some preparatory work for being able
> to break down the single large TI-SCI file into smaller files.
>
> Patches 16-22:
> The third and final part of the series breaks down the single large
> ti_sci.c file into smaller logical files: ti_sci core, device, clock,
> pm, rm, and proc. This allows for better readability and maintenance.
>
> Note:
> All dependencies for this patch series have now been merged.
>
> v3: Changelog:
> 1. Carry Kendall's R/B in [PATCH v3 15/22].
> 2. Correct API name in dev_err() string in [PATCH v3 20/22]. (Kendall)
> 3. Rename ti_sci.c to ti_sci_core.c earlier in the patch series in
>     [PATCH v3 16/22]. (Andrew)
>
> Link to v2:
> https://lore.kernel.org/all/20260930160607.2674980-1-b-padhi@ti.com/
>
> v2: Changelog:
> 1. Fix build for arm32 platforms like keystone by including appropriate
> headers in ti_sci_rm.c in [PATCH v2 21/22].
>
> Link to v1:
> https://lore.kernel.org/all/20260929201746.4078803-1-b-padhi@ti.com/
>
> Testing Done:
>   - Boot tested on all TI K3 SoCs.
>   - Boot tested on Keystone platforms like K2G-EVM, K2G-ICE, K2HK-EVM.
>   - Tested some of the Core, Device, Clock, and Proc ops with remoteproc
>   - Tested each patch for no new warnings or errors.
>
> Logs:
> https://gist.github.com/3V3RYONE/b8ef9d63eaa45db251dc84306b1451e0
>
> Andrew Davis (18):
>    firmware: ti_sci: Move error message handling into
>      ti_sci_get_one_xfer()
>    firmware: ti_sci: Move error message handling into ti_sci_do_xfer()
>    firmware: ti_sci: Move check for ACK into ti_sci_do_xfer()
>    firmware: ti_sci: Remove out of place RM debug messages
>    firmware: ti_sci: Name response variable resp for consistency
>    firmware: ti_sci: Handle xfer cleanup inside ti_sci_do_xfer()
>    firmware: ti_sci: Pass request struct into ti_sci_do_xfer()
>    firmware: ti_sci: Combine xfer allocation and transfer functions
>    firmware: ti_sci: Fetch info struct from handle inside
>      ti_sci_do_xfer()
>    firmware: ti_sci: Use tx_message as message buffer directly
>    firmware: ti_sci: Use rx_message as message receive buffer
>    firmware: ti_sci: Do not export reboot control
>    firmware: ti_sci: Move the huge ti_sci file into its own directory
>    firmware: ti: ti_sci: Add missing includes for self-contained headers
>    firmware: ti: ti_sci_device: Move device ops into its own file
>    firmware: ti: ti_sci_clock: Move clock ops into its own file
>    firmware: ti: ti_sci_pm: Move pm ops into its own file
>    firmware: ti: ti_sci_rm: Move rm ops into its own file
>
> Beleswar Padhi (4):
>    firmware: ti_sci: Fix some kernel-doc references in structs
>    soc: ti: ti_sci_protocol.h: Add missing documentation for structs
>    firmware: ti_sci: Use pmops fxn pointers in suspend/resume hooks
>    firmware: ti: ti_sci_proc: Move processor ops into its own file

Hi Beleswar,

I tested system suspend-resume with this patch series on J784S4 evm. It 
works fine.

Suspend-resume logs:- 
https://gist.github.com/abhash-kj/e1dbfcc6992fef93b9a63d1939996666

Tested-by: Abhash Kumar Jha <a-kumar2@ti.com>


Regards,

Abhash

