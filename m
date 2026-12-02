Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224613;
	b=cdWSVMLsmBFxKgNZG1Q9a57sBzMzgeUghvtq1dJgTWMfk11Z2DF2gvjkJWhwnEb3e194
	 gspj6VyMdOQJnQpv+nx2wnoWMQciBm6XCF/sr69bC9+lj6YYjNe3hQRxRnOE8pCEH7Tsz
	 +GSpG4pZIUGIXmztxBobMjBZbhP3vB2+QkR9T8WGOsSeQ5bniG971taJYPllIRXnC/Qx8
	 +/K/bQyRAQeNFXaflWrgoTM3W823eNjkqOR/y2wsvo/wnGk7MpO6s+26s7rIOd63EUNI9
	 R9IJgsStTgTkz+GYCGL1tHzTxfTSZ9GnTemzuTllgTo4jn8HV59ZJfC0SBXCmvsK2bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224613;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VSlgF+6YJY5dAY0OekMEEwr05g4F+JRAO+jZW4zbGgg=;
	b=I0ju5xLC5MC94M37tYUPr3ts7wwYH5k83J1QkjbS+vfTtxtpQFXLdiR9wwEifalID8tG
	 lpkGvtMu69XbHaBKdSXSKzjoAdYCu5cwIIOW3UsKrKVnaVmRkYrgf9Zwsn0ALCFVNtuw8
	 3BMRhA2V+/rmyAvLzqqiLm79EQyC43JAjrOBJVb8g1CwF7iDdeNcvOxbwL3SW0lF7fTVC
	 8VN7/8BytYhysrMwSgPQqkkcSmGmb/EUxPDZgtH8Mm8dt8gN+rytNIh4cCCxyYdvAIyuz
	 vMsJyyp7Ek8Tvh9RtQqylcrztKu0KX9jnJqAvknr1vdaa2Rjn02WIFRbetGAlyrDIDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=csuakftB;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Ypf9xZ2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBB4606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBB4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=csuakftB;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Ypf9xZ2A
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2FEcnF2935249;
	Wed, 2 Dec 2026 09:16:48 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=VSlgF+6YJY5dAY0OekMEEwr05g4F+JRAO+jZW4zbG
	gg=; b=csuakftBFvzmd2O9z6nNnC2i/lwe/KEkKtRAGfQlwHkFjNUuR2KE+BSZf
	L5QAElszqo/FXCrOxC4NviCxe9yEXlOYFhGmaVfU+N95fhnxFsnUUsJPUDzC2kIg
	k5oGkXHnJUGgSg1Xp1ECB/SAMufcCgCiMwdcDmhoS5A/YmwJMN0zIcAct8F4M6O7
	lLWqSFpcNoiz4OwJZQ9hqO35VOMf99FP0BUJlw0Ms5Vkuo/ePDLdL4yjEDEUerRq
	mnyRVMI1C4eyDFszkHMocnEHtuCvn8BIRct543DdtJ/CEM47oavUhAnuYb1+9PMz
	i6Ac8rQ9/YuW3LknRTfLz7Dhmp/Lw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012031.outbound.protection.outlook.com [52.101.53.31])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jant700gm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:16:48 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oty3EVSVjwrpVdFl0NLyZjW6d1qeiyK9Fe9g0zpRrdDyAbc0Pffsve55C4nVhyZ9nwQivRHLuKAk0dO0S20JHp08EiGhahF/WzkLBKVZOs3bPza2Shiq7BHqVeDsnGEY3jkmmFnwOeLXu08LXqO8XA6FwJPnPGI1R+dCP+3gqxnUMT1Pn25qcUkYeQAiAu/Ep9HaCgqPjKQmjlgrJmg0Gzfb3mC/ZVSE7A8nftVOH4fHkQeRrmEOLKPgQgPjdVlgIv8uIMg+kZZurzoK681tbaSdpelnlms2Wv3q0hNoK/qKBzyoNCUEHbbDvzN4hTcxoD9hfH30NixfYGeBq/r30w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VSlgF+6YJY5dAY0OekMEEwr05g4F+JRAO+jZW4zbGgg=;
 b=JLmfznf63XUr7KTte/k4z3CU70icootNdpOImvXkWsjgB762e6E57XY15BF2X2CWDiWmw18z72awYmXl9dMdljDS9ealbJJY7e4Fd01Ty2nhOkCoT7wHH8WwMzhy2jKM2Z+xTNd1K0c3gMyf12D2zvItu8VsjKkZj+65SKmL6nT4N63a0A7ylY487hfInDWjT/KAJI7h7dnIrCmmYnIjq4uVweEdD1SaPsjcUjk8wPq+JoPN+NrF/ywQep5WNeL3E20HGw2kPwKek+FRRbTvsp1Bv0G3QhrD/sJu5KrTZEBzpVS9WNIV8HrhUd+WSjl+mxF5txwIyHEOXPHXcMV5vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VSlgF+6YJY5dAY0OekMEEwr05g4F+JRAO+jZW4zbGgg=;
 b=Ypf9xZ2ApCPBbO1pLwv+oIbPcPRPKPUx+qFwu9rSWeSxMT1oJyl1glmbxVm4uV42ttL46dOOJmGxhCKacdwm4op+9h4gn39is1nAwLEBe+75g2Q7WV2jigPJ8IigkvRpC4BwQQr/RQcl/EaAWyRpnFTI1pNS9PTqVJ/kdsQBBBM=
Received: from MW4PR03CA0085.namprd03.prod.outlook.com (2603:10b6:303:b6::30)
 by DM6PR10MB4378.namprd10.prod.outlook.com (2603:10b6:5:211::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:16:46 +0000
Received: from MWH0EPF000D894E.namprd05.prod.outlook.com
 (2603:10b6:303:b6:cafe::25) by MW4PR03CA0085.outlook.office365.com
 (2603:10b6:303:b6::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:16:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MWH0EPF000D894E.mail.protection.outlook.com (10.167.249.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:16:44 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 09:15:47 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 09:15:47 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 09:15:47 -0600
Received: from [10.24.50.209] (uda0490799.dhcp.ti.com [10.24.50.209])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2FFhNt702914;
	Wed, 2 Dec 2026 09:15:44 -0600
Message-ID: <351f5b2c-a17d-4de8-beee-4834f3509566@ti.com>
Date: Wed, 2 Dec 2026 20:45:43 +0530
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
Subject: Re: [PATCH v3 08/22] firmware: ti_sci: Combine xfer allocation and
 transfer functions
To: Andrew Davis <afd@ti.com>, Beleswar Padhi <b-padhi@ti.com>, <nm@ti.com>,
        <kristo@kernel.org>, <ssantosh@kernel.org>, <vigneshr@ti.com>,
        <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        Praneeth Bajjuri <praneeth@ti.com>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-9-b-padhi@ti.com>
 <7d3e9a7b-125f-493e-89ad-1c9142de5576@ti.com>
 <375c5119-7078-4c0f-8c81-5d873887441f@ti.com>
Content-Language: en-US
From: Sebin Francis <sebin.francis@ti.com>
In-Reply-To: <375c5119-7078-4c0f-8c81-5d873887441f@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894E:EE_|DM6PR10MB4378:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e8fe651-7b25-4cd1-32dd-08df508746d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	tPop97HKyU1STPdVk15wM42x8AVxhFRF+/V+tFBFYEDJs3aFZf0SIrCx48OGhJVsHQ1eAAnG5L5OVOnySQ3bPeup/gcxdWQlyDY7SJCnEC3NiWxxAyfjIeuzuBbC9/p7lxrC0kQLR+ybMcYoPuDV59gfjonoeYn5suQr+jvdc5PxbWrqo5sERhvLL6J/DiWJU86NbP+GtfV4Ph/nxFdx/vThdaOcmgLqZJW82cNJAB3J0WID+zb/AF7bsX0UaVuq6oKfb7qOPz5402TS0c9bNq2N8J8ae2y37TRQJ07NknAjhJCXOIhIVypsk/P17SptHIT2DpizVsgN3EvFnEEw5CZWu4LQjiu9mCtdy1aS5RQj2RGy0DWeNdp3SgBmWdwYrDU22Tik6NBBAfXnhkgtCbE4l/6uZq3KhCOogA4XYtD3GhihSH5HG0hxwH4BXZJoK9FLyD3sSBcTYPzkINpBl4ZLFAAin5tUJhjLJr+/C1lHy0AlHkbhA32ivLNZ34oOJhKW+ThZEB9ZN9fH6e+9Fxm0+M84ePoDOjodiHbpBH9hvAwYa5Rm9TjBsAJ7UY+KhDE7XoDYmLCu8e5wUXgB5bEUIJEKp/L2pQlqoUiloP4+TFyL1WKumzhTnwWzCrLEKNdhB8va2TcGa7FAtM1wo2XK/J4I4Us5vqR4IlGOnLk=
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	M+1ElaaX+p2lPnWC3T04bCSwAuY9tObzMOqONPMtTGOhkKcs7tLVghb7Du+4Txhy7n35gYBrmrll28EheY1w6fY3MQpu6Kc5ohhrhZyvzOA2rgNCwlSX2M7haYFV1ToK4OzZGgiOZQ1I+6cJOm8ZkBlpd05NO8dYN5OzWcIcfZr+y22aWerlmc/P7VT4ddebkMM6Y111gdk6qwHMfShCyaQq6PEn/pkF1a6MXByA3i764MRd8wMKbpum/kMmExSIAEMDzPeGKeVel4aczO7xPpKTI0bU2h+TEIH6JPM49r0nmuAuRsmmSbLCYlYIEvqdx45JAv2iZ//OZX7Ox6qQU1QsacYwueVzn2RXJBp9vMHFc45wRJRTwMw2zw7IgBKmET631p94rvaTRJsvN0YREfGqoHaheBj9k5com4ebEtklMJS8VV0RbyM/FuhywyTr
X-Exchange-RoutingPolicyChecked:
	VT2nEo0WT43Ccnv/4ZEb4TvfmPRk4oRWHUDywy4TgIB1QG7ZyHgIe4EUWsnIK0cKook/yu/az1FwO/IAgX9K9oxkO3drU293EwlGSrPYq/m2dMPobD6WsbckO9vgdXNKoiHOeZKxPF24yh0gCrI+QawwinKama6+as6BHd66Hh2nY6q6920RNQOpst+zkKVOM1ItUl5reCNZPBd2r3zDp2IHHn7gbFraEVbYMiRAPMF7Pgwd8L1emS4XTze75g77lmTX+l6/i1na/RytaUNsiAdOlTLPQQ96gM800xxN65OQToNZZkhJEn8Kx/LpR+LGmHIUUuxHF5HjscGRN7ciPA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:16:44.7804
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e8fe651-7b25-4cd1-32dd-08df508746d7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894E.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4378
X-Proofpoint-GUID: 3fE6m2Vv7IFQydz8pqrFeQC3_aJTa4MC
X-Authority-Analysis: v=2.4 cv=YJIKWhGx c=1 sm=1 tr=0 ts=6b103660 cx=c_pps
 a=yf4wneJBeBA4fm5+j3KMTA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=3KkZQp-HIOdqILb9m8oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX/QWZ9isYsoOa
 qC5PvlUrHNXhzYmj+xqqPRrWaTOMcBL6PpnDoB+CT/wVFzU4EfKmYYkZhR0x2WFr/e0qp9piFop
 4W0vx9hqH0Y619oqq4dpoESMAfY/iEM=
X-Proofpoint-ORIG-GUID: 3fE6m2Vv7IFQydz8pqrFeQC3_aJTa4MC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX+PjG67qQhaqI
 j7PyhVj0naldxyMRZO9andKnMOVS/qK0lgEpLyDEWJPYgkCl+hjaNEeEQgLk+pmSo9B1e6gP8es
 SzFMD4R8ogbhQv6Ot4/jSesRdFInDhWIv7HptcE5g7jI6SRQq9RFZkAwTq9/VPy94KXnE1qkw3F
 zsU3lNfLkoHYQaQZqvFC6q58Ne+Ii8Q3yeW1xy9ZRi7PVpOu6keAl2VNheJCJ+/Lf/dIghGM7G+
 IBYGu8XgdpHUt+padoSMbHm7LzCR16XiY7bchddDRhQ5rktjoRbwf6JY2CiTCfnw50RQhL31mi5
 BmREpAhePdP3HRM3oAkQTGUubi9f9oTtB1p//7RwV5iMr+quzdAGUJPFTSZvqSGgu9DGQc+pB1b
 ye24atrAPgsk7cR9bDtk5lX3G78H9UhCf0Wlv3WGext/g6xEoawpvhG6WA7ShHbOmGNngFJbK41
 0V0jzm9g5r95EpSNwlg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 spamscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020060



On 02/12/26 20:35, Andrew Davis wrote:
> On 12/2/26 8:17 AM, Sebin Francis wrote:
>> Hi Beleswar,
>>
>> On 29/10/26 23:41, Beleswar Padhi wrote:
>>> From: Andrew Davis <afd@ti.com>
>>>
>>> In each TI-SCI message function we allocate a xfer struct and use
>>> it to perform a message transfer. There is now no reason to do these
>>> in two steps. Instead make the ti_sci_do_xfer() function do the
>>> allocation internally. That function already does the xfer free so
>>> it make sense to have it also do the allocation. This reduces the
>>> complexity of all the individual message functions.
>>>
>>
>> The error check that you are removing `if (IS_ERR(handle))` is not 
>> done for all ti_sci* functions, is it intentional?
>>
> 
> We don't remove `if (IS_ERR(handle))` in this patch, was this comment meant
> for patch [9/22]?
> 
> If so then, yes that is intentional, the functions that keep the `handle`
> check all use the handle in their function body (to get `dev` to print
> a warning message on failure). For the rest of the functions that
> don't use `handle` directly the check is dropped.
> 
> Andrew

Thanks Andrew, make sense.
> 
>> Functions like ti_sci_msg_cmd_lpm_wake_reason, 
>> ti_sci_msg_cmd_query_fw_caps
>>
>> Sebin
>>
>>> Signed-off-by: Andrew Davis <afd@ti.com>
>>> Co-developed-by: Beleswar Padhi <b-padhi@ti.com>
>>> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
>>> ---
>>> v3: Changelog:
>>> 1. None to this patch.
>>>
>>> Link to v2:
>>> https://lore.kernel.org/all/20260930160607.2674980-9-b-padhi@ti.com/
>>>
>>> v2: Changelog:
>>> 1. None to this patch.
>>>
>>> Link to v1:
>>> https://lore.kernel.org/all/20260929201746.4078803-9-b-padhi@ti.com/
>>>
>>>   drivers/firmware/ti_sci.c | 487 +++++++++++++-------------------------
>>>   1 file changed, 170 insertions(+), 317 deletions(-)
>>>
>>
>> ---
>>
> 
