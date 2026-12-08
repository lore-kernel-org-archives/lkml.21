Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750016;
	b=iSZCm/WAZDSsDuPKEkz2fkeBkFzZO4Y5wUjkAhA+u3h8cGWyUofWh0VnrHsn7zKt4GOp
	 0HbvvQ2tBONwLwfXwbVvDW3LZ2c3hkHOvn0wrbWr93WLjcvjIt639O6r9VoOg4T/N2QO2
	 nvm+ysipExu/lSCFjKUdk1WOlHRLsCcVBcsC7wJaoQUFqgw4Md1x+rstjnoCnR9mcHx7Y
	 wGLBEIY3nsSEL4350RuiRpYu0gTx7XIhWKm7iQKM2uD8cbPS8PgixOO/KKx7NL5lE9tXq
	 fNI5FoG/bANYXMgrNORQ+bPqxWDxopV2hsf8Wfx/ofQtu20TEh/k0BnRbExGOCW1ORA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750016;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WqiXmttT+TXqNdT2dy+gKSzT926EUmGJEVmMHrB6cYk=;
	b=QmCQlmEi60/DfC//fUMuc7qWV/L834SOYaap4S7BrLKBBIC8oYQNv46IrUTiO4GQTqoh
	 W9SER50LzEoMMjhQw5Fb16dEggNfXjpjekLrGYV5cZhZ0TsnoHx9B3Skb7cJjdyAXeenc
	 +vxWZL9IrXZSC4j0GCfXbQZrO8AUF/aNTebfiq6Euost5z2E7nPxeQ97pS7LGRtdTUhEE
	 TmrWyxYO1tVVAMziKH38quATC6A+3QN7lLhFvxUXaZ8h1TzEi/3W0u2d4zBRTP5cVMD+E
	 oZDxkGQqLRtAi9Z5ST3k6RNW1AG04w0xEvU1vt8KbT08Mhr4aQOCJdYUxnoA7+w3wcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kYQCdAlk;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=RllyHoHC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3FB606A31D;
	Tue,  8 Dec 2026 17:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kYQCdAlk;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=RllyHoHC
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8Fjosn3205930;
	Tue, 8 Dec 2026 11:13:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=WqiXmttT+TXqNdT2dy+gKSzT926EUmGJEVmMHrB6c
	Yk=; b=kYQCdAlkzj+dDh2pvE+0f6zQq4/sQUkCa/N1uIRBafibxYwr36QDUkD9y
	xCcithmprro1Sra/N3UmcMonH0CFIYGuCJLjkTgTTMmWTm38BFNEg7uQrQWr5UkN
	Oe8yUoKpGwhfi+1fXESaAhPAls4ZLO8rL1kHu64iUde0x6yBs/bTXurVYx9t/OCj
	y//3ufyZYM1w18sP05TLOeBfr6DP3KGMfjfZ9oko9gZZ9o12KaU02Mxufby96tUf
	6NY5r+aataQQw+CwNgnc653o6tn4fQ4IMDHre/7OoPwNBW74J664OrydjT5Q5grZ
	kGn8YH/fmxFO50qsh6JTaaZyK9z9A==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012047.outbound.protection.outlook.com [52.101.53.47])
	by m0380145.ppops.net (PPS) with ESMTPS id 4je8awcb86-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:13:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OcaeAILXraFOwLvjcP2c5gUuBgnkcbT1gjiHfAXftenEp6nOpkJW7+9dkjPjKRD5kUNZ1Cunn56jP84E+NzG1k658uRUeFg/mJZjR3mn85i7SC2lxZk54oI/1rWa5T86pR6Z5+FN7FlBf9ovayI/wa8q1JUJLA9vS8mtcen1O8jgeSdeR9x31lblQl7otIsdddNgp0jA00qOmW+XROMMGgZCOko5eU38khMqUdCGG0PXV74Gkj46DIBTqZJrmZDnjIgA3kTTBaMncMjBCYII6V9ZZgNgFM3TaCKE+PsEDNXSFRVjEBhEOnT58uIgzrwY3egR6o1xLaqrSqdTo2/pMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WqiXmttT+TXqNdT2dy+gKSzT926EUmGJEVmMHrB6cYk=;
 b=mav2viJXVwgG3Hv2Cu55unkTcbxB7sSRMdkMuEThzhlVaclI9hnCBQtS6IE4jOMl/mPCfiMHtphL7X4FlpooeleTj/7YrYry2NH2bA+QxWUOpUoisL57IppxD0BDzHte92L1eYk4xwEpDZRu1DZCKI7AQ8FpVA++azfjWLHxw+ztPHd/q1h46sLpeaAdga5OUYEyz7iNwqLThZvIaEy0vAfms4xcyCzOUGMqjx1HRmcQyM3alfRweDgSDPL4qm+Jj+yRw1iuprXmM0+FYV06plZFzrcpvo+CLtoQwkjvHTLNFebNxTMe0ft4DgAL275DbErBOrdw3oKUMtWE1VDTVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WqiXmttT+TXqNdT2dy+gKSzT926EUmGJEVmMHrB6cYk=;
 b=RllyHoHC92SBdMhasujv2FLb5SvR7gEP0DCGXi/6fsUtd2EFy/HvOuuj23hxrOOf4WkHGKxHX71rRNSviGz+bXXAHO3XAE3brefb3u+owxuIwyecacvLiB4MVjzpXw7uBVwmmCbGYKLKh8i67Qwp0gZuk3ve+bsQ74aDS669V3M=
Received: from CY5PR17CA0002.namprd17.prod.outlook.com (2603:10b6:930:17::22)
 by SA1PR10MB6496.namprd10.prod.outlook.com (2603:10b6:806:2b2::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:13:04 +0000
Received: from CY5PEPF00000E88.namprd05.prod.outlook.com
 (2603:10b6:930:17:cafe::50) by CY5PR17CA0002.outlook.office365.com
 (2603:10b6:930:17::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 17:13:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CY5PEPF00000E88.mail.protection.outlook.com (10.167.247.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:13:01 +0000
Received: from DFLE209.ent.ti.com (10.64.6.67) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 11:12:02 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 11:12:02 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 11:12:02 -0600
Received: from [10.249.35.225] ([10.249.35.225])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8HC1cS1554156;
	Tue, 8 Dec 2026 11:12:01 -0600
Message-ID: <7fc2010b-b2c5-42e7-981a-5525705d44a2@ti.com>
Date: Tue, 8 Dec 2026 11:12:01 -0600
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
Subject: Re: [PATCH 1/3] dt-bindings: soc: ti: add AM62 DEVSTAT syscon
To: Rob Herring <robh@kernel.org>, Ahmad Fatoum <a.fatoum@pengutronix.de>
CC: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
        "Tero
 Kristo" <kristo@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        "Conor
 Dooley" <conor+dt@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <kernel@pengutronix.de>, <f.diener@pengutronix.de>,
        <linux-kernel@vger.kernel.org>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
 <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
 <20261208163534.GA449882-robh@kernel.org>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261208163534.GA449882-robh@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E88:EE_|SA1PR10MB6496:EE_
X-MS-Office365-Filtering-Correlation-Id: a3ea89be-0f66-4800-d547-08df554e83f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|4143699003|261009223027099003|6133799003|3023799007|13003099007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	XVnhSxI7nZnjEz+OXQRJ0vFqBpXs5e1o77yi88195rhBOWoWlWMEltjcR3iLFu5Vi82nt0MYLS10eIRyXCkxmDg88oj/AbExFhAZMo34fb6+bpJCt29haH6zwpOoounSagDpNUYats+ujVwmoDYnONR2ItP4wxO+egnI2aaAHQPgVLw8T5X7AYfeM8s11iwk3RcBCeST6zt/ER3IstqZC7TG1c5byRYRX9BN/91SQULr9j32nWnm4Qfi+OVi8qWbiPD+gLW1wmH1HdJJ1nNe+cUyR7otZjcIiJw2CQo3sO2cGknSbC9mra+P9OrlWUC0cmiFyxi9Tsss4Vcp7LwwDPKJPB0VL1QZ+xR8BzljW2dA9QrwJIjQly//I63YWkyWfSvpkma/JTppqPul1c6fn6okjYekkt3xupwNjGXSBM3PZfZmibzu+Wf7WUiQahRGHRCWAR6zZ/ljBNmzEDWlohwNarPR7AWIVooLE+K1cnZCwkYpZQrTeHQysqptZbY4Voa9NQLA6fLJ6Q6D3Qsr+bn47x8eNi3021HY3ZVoXt415I1w0NvTQ53tFpJ/p70bge+XsBfTJPzuyyyGX4uvighGxXwVOtKjdc3xZ/J8bba+7t2x+n/ZqoI090HB81hoSrO+eJvxqQC80k+8oZffbw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(4143699003)(261009223027099003)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Tpo9d3alay+EpBWWR84kzNq5kbK1fu0oFzZJj9avTzZniTYchLs66/mD52NuTtaMg2TGRr7BwHImKrmda00ng6k1hGuTKo9+1ht/ZMtEndcG2lxz4vb2y+zpI6wzhO0n8ag09jF88c9NYw8T6S49e4ingKybSBKPC+FMVZi9o8FVB+3mF/URqJxU63mfZG1Srx+Ii9A9ix0MgrRWjnKgPKyciF56z275cjwMI0mxb4N2+jYzYWgSpZpd846RYStmtmARgZR2iin0q1VXhUbH8XDx4iMNmuF/ug0N/W+mao1Q9PMNX7wFSdeLc52XgYNIMn+QQyzWHjnZ24ybixM9k4fz6Q8UCeBAJ4eRk7CijZqxGi1Jcp7slU6bp1OW5GwII1kRONckU6Ot2DGHX3ydMu9ZYxj7icWjse8gN3i2UX3rYHpVM1YC/5tos4LPmJ6s
X-Exchange-RoutingPolicyChecked:
	L3G8I3V2N+K4Z002ohkfMk8F+zCBA6KOkUzwZE/VpgfgFOB5DJLW06ugxkb1v6sgHWXW/VXhTCN3DeYX7EUHYHnXQ4T1rCchHL/0HYJlv0ut+gZmsVZLAMKURXp1mfQ2M7cvxdN9Od9JXnDERlDv5TWS7FNKNOs1eWsvVqLGn+3jmjsTf4FgUJ7Z+FlSi/OBPvMG/tnYdSXq37MslLkGnbeKVCp4nkTiMcwlicuJkBl3IuuuzWrL7N74YKT81z/7xivR8w3Gu+GRWMRDyXgTg52+itOKdBKTtAIPRiKwIaDeDwLwnJjjPyQHnM5sSwPqkc1t4c/cacPNFT3AStq5zg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:13:01.8755
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3ea89be-0f66-4800-d547-08df554e83f5
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E88.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6496
X-Proofpoint-GUID: InsuSMtW1QxVBwJ7EBuc9GBkccoqZYND
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfXz2dGiorckGt2
 gssPLze1/lX9DMONDC8O9qnXuESePD+l0uMfAmOH6FpBhIAWvaYWhmhTVbxjvep0oqZiZCqlOHO
 GallbCSJpVZo+sIO3fFhmfhubYtRUHfcgTi8qTs4bzvn90Z4A2Fa4XSPHF90Z5IUA3bHFWDg3Ll
 jeU0DUHnr6NsZnkqc7VlOLFx0Ny8KwrS1sOZ44Xv2sR3MN0XJQkQ4jOj+CMB0+29o2CkwaUWD9h
 8QrX9KqY+KGCaq4zEYPlDS+NKrK4mm857/jeVvKwsRHZFV+ijbwxD9HtLxmNTMBNHVq/BMHCpq1
 XXeFABZn3xhkz6Annapps5ZJYaHXIi3u4ZJ5VHITIHeCZ/aGTxKDoKUMIUcGU7pp3i3uIVG3JYM
 8zX6egw1Xl0SVArIjf52PuEPJYzN3b30Mcxa17wuNf4pN1Acsh9cZeXt/PiCa5eK8AeEtw4QD+y
 pjiVkATdVgQDB+crb3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX+hjWAKx5hVV6
 R1ZXBDx1vApqdSexc4UaiDHtUGbK70EOaCeQtbGshdAk9QH5Xl3KAavYMz2PrzISnGnWz372DOy
 /kY4qYoqOPZNJ+TliQFECK3g1rs6ZlI=
X-Authority-Analysis: v=2.4 cv=NIBAaE6g c=1 sm=1 tr=0 ts=6b183ab1 cx=c_pps
 a=NwWuzY5ekLRC++Nx77IK4w==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=gEfo2CItAAAA:8
 a=WhNuyXxWbnsxsByZzb4A:9 a=QEXdDO2ut3YA:10 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: InsuSMtW1QxVBwJ7EBuc9GBkccoqZYND
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080061

On 12/8/26 10:35 AM, Rob Herring wrote:
> On Tue, Dec 01, 2026 at 03:45:18PM +0100, Ahmad Fatoum wrote:
>> The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
>> the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
>> configuration that the mask ROM evaluates to select the boot medium.
>> Software can rewrite it prior to a warm reset to boot from a
>> different medium next time, e.g. SD or USB DFU.
>>
>> This readily matches syscon-reboot-mode, but lacks a binding for
>> its parent syscon.
>>
>> Add a dedicated binding for the register with an optional reboot-mode
>> child. syscon.yaml isn't extended instead, because it allows neither
>> simple-mfd nor child nodes. The AM62L gets its own compatible, because
>> its ROM supports a different set of boot devices.
>>
>> [1] https://www.ti.com/lit/pdf/spruiv7
>> [2] https://www.ti.com/lit/pdf/sprujb4
>>
>> Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
>> ---
>>   .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
>>   1 file changed, 54 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
>> new file mode 100644
>> index 000000000000..1a9b5d2fc68e
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
>> @@ -0,0 +1,54 @@
>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Texas Instruments AM62 DEVSTAT Syscon
>> +
>> +maintainers:
>> +  - Ahmad Fatoum <a.fatoum@pengutronix.de>
>> +
>> +description:
>> +  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
>> +  boot mode configuration that the mask ROM evaluates to select the boot
>> +  medium. Software can rewrite it prior to a warm reset to boot from a
>> +  different medium next time.
>> +
>> +properties:
>> +  compatible:
>> +    items:
>> +      - enum:
>> +          - ti,am62-devstat
>> +          - ti,am62l-devstat
>> +      - const: syscon
>> +      - const: simple-mfd
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  reboot-mode:
>> +    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
>> +    description:
>> +      Reboot modes selecting the boot medium for the next warm boot
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    syscon@30 {
>> +        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
>> +        reg = <0x30 0x4>;
> 
> Looks to me like the parent of this is already some form of
> syscon/simple-mfd. And with a single function defined, this is not a
> *multi* function device.
> 

Agree on this not being a "simple-mfd", but the parent region is not
a "syscon". It is a "simple-bus" as it contains a mix of syscon like
register spaces in addition to normal device nodes (like "ti,am654-chipid").

There is some debate on if the parent *should* have just been a
"syscon", and going forward our new devices will be treating this
region as one big syscon, but for existing devices it feels a bit
late to go redo this.

> So get rid of this intermediate node. If "syscon-reboot-mode" doesn't
> accept "reg" instead of "offset", then make it accept that.
> 

That feels like it defeats the point of "*syscon*-reboot-mode"..

Maybe this devstat region being so simple could just be added to
the trivial syscons list in bindings/mfd/syscon.yaml?

Andrew

>> +
>> +        reboot-mode {
>> +            compatible = "syscon-reboot-mode";
>> +            offset = <0x0>;
>> +            mask = <0x3f8>;
>> +            mode-emmc = <0x48>;
>> +            mode-usbdfu = <0x250>;
>> +        };
>> +    };
>>
>> -- 
>> 2.47.3
>>
>>
> 

