Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281794;
	b=TdB/1/e7+nq7jQb93KFp4bTGWJc+7+7JAR/D6G4J/fcnK9MQnuI9vKkgEMrQ2vwsbRvN
	 rE1yKEVPWV3nN0bz7Z1CM7nuyImHM0PWSVmRFnW+DVdiTzNFN5L9L1C7knQaenKf8Lzul
	 +01u9OwfONo4glUykDeN3F2Ysh2mYFjdmNu8U9jNVHQpFXotJ3UkwFypjj2+YHi2f/klp
	 Wy+gKg8lSSKGyznu4VBPM6Oy96xN3r+KZ7wY6sL+VBTNi/WShogZDJjwtoelyvMmEWwHG
	 2IuWM59YaXDw924fQbMhqKeIypUQ48rIsJ6pNh+zFIzHtlZzf+b/RAQyiXoNUZrhFcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281794;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iDmQKNsz4/3krc5+fc6+8oanOY7MnL57jM3p1/xmWqI=;
	b=LVIfckRAZ0pZNMauSTmiW2nmb6hqXqVdWC0pWlkj32MIULfB3utBe7clb8VNwMBhmR4+
	 WlMbA/j0voFa+LribE+VlOlnArKGaXyztr/g7TW9pKvkwAB9tctwLGtQjnJUeD8UwvjxE
	 92SmnYdujqrDW4Ece4vKGCZeNFsCZilFktv1nZB+tMZS1RwBYP4S73w/TBAj54JQYfQhz
	 RVOIrNcKoxOFELwhf8USB+JirlEqWVcs9YHT+vbbJft4UgVuUYwAIvVaecIiXFY4j1xaI
	 Yr/n0f/xL6uBFg/PONsT0DBokBuEgip8ImP1aIrgbRMOIs65PMDDeS95SDB+NhTyRpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EhWgWU5N;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ZHWzjbBe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F035C606A32C;
	Thu,  3 Dec 2026 07:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F035C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EhWgWU5N;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ZHWzjbBe
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B36jLZP512233;
	Thu, 3 Dec 2026 01:09:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=iDmQKNsz4/3krc5+fc6+8oanOY7MnL57jM3p1/xmW
	qI=; b=EhWgWU5N0CCedvk40jM2798/+yozMZymEaJM2xr6CocFKDb+tfXyBsAmk
	jDlFDgG+ZbSAbxgcPrK5rHCysyUuCSk38X8mz5dfySPMUCJ5+MwYMWtb2lnAxMR2
	YRjRrVMOnCadA4IbeD57bl6kZwoWb8ayjUQOsIHcZGZLmDN6AHBK3OfvKZIqtSYB
	yNH6TDQXrYEKCf3jJ+prN4bk4Jj1D4YpbPBxkqyZpVc5iWAptnKEFNJNkDpQtG9v
	/c2XiEWHVF0CUQXmr4aLU9CH0/lj4nBQFJEneCIrnjnw1FVI+8SV41GYVMgz5bjB
	R05sSykrNo9iUkzaC1zkNjW6rTaJg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011000.outbound.protection.outlook.com [52.101.57.0])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jant74grh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:09:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=caJAotBRBN8oY/522RVQ9FWgy2slDrK4DYYjGrbtbI7f/SHdhC8Nih0BHn6EQsCbSymvFx4b+BZDpbgyBsappftBRma+t9L4GmWnaSFY0/fLaTogwue5tH8JV7IfWAuu2LGAA/scbin8nGl+2+B1I/4lj5NSQGeGt5Q4R6gLCg1vJ/drfH9lTm80HBumv/37fSjly6IgUWikZFRZzpxgJtl47Xzvbfo8Kzcl8MC724uMnPHMCcCoGKUkwQLpIc2qkNq1mTKTP4BMkCcbAPr4YGKND41/h4o4eJ7Y0+5CQuhN0h/HVw+04fWM53tFHduz9lbrAGoCLbi6AUW3SiV6NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iDmQKNsz4/3krc5+fc6+8oanOY7MnL57jM3p1/xmWqI=;
 b=aYrQoiJM1icyIWGCMpu9Lh/l15E4+3N2BXzRrEoL4ihg6JE97ACNbGdsPs2ugFVC73mtnMLJ0pbRExXMDl2nDis19zxpJOyJaLE3Uu5cFrRrejce8hH84Awv/E78MMHAMHX8ilNpCXbwDfFRjZPkNLyPJ91FMZWrsPImObEyiVrJd2ftz4M+X5FdH7Z0AAcHfWiAsV8xeGtJG+RqzY00LRz4LEQxvsz5aTOUuDuOhHkU1DpuYiXr+4bApVJ2A/wod6PYgvFFVJS5UIDu+dhm68S46ZWgKSHRKGQKoBFEnQMEq6Dug4aABToDQa7PWwtB9yuhOO4MxdxCjQJ2m1cqmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iDmQKNsz4/3krc5+fc6+8oanOY7MnL57jM3p1/xmWqI=;
 b=ZHWzjbBeCaljnOP1qC7EHz/DPNDI7QQIiw2g+CftPdWAr1KMLkRSmBPtOvuzci4tHf+9+JD5pO5GcxBFcjGDUT6bVUgmoEROXDtdAGEWFW7MNj6IlGCavxqYKR+SDIQ0lymFgwICmeK39dtCQ2lOMaSwbxCjrB2KJxKE3vgwa/A=
Received: from CH0P220CA0020.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::33)
 by SN7PR10MB6668.namprd10.prod.outlook.com (2603:10b6:806:29a::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:09:34 +0000
Received: from CH2PEPF00016D49.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::13) by CH0P220CA0020.outlook.office365.com
 (2603:10b6:610:ef::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Thu, 3
 Dec 2026 07:09:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF00016D49.mail.protection.outlook.com (10.167.244.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:09:34 +0000
Received: from DLEE208.ent.ti.com (157.170.170.97) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:31 -0600
Received: from DLEE200.ent.ti.com (157.170.170.75) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:30 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:30 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797We3069243;
	Thu, 3 Dec 2026 01:09:28 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 07/17] wifi: cc33xx: Add event.c, event.h
Date: Thu, 3 Dec 2026 12:38:56 +0530
Message-ID: <20261203070906.1294171-8-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D49:EE_|SN7PR10MB6668:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ebfc679-9356-40d2-950d-08df510c62b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|261021130227099003|10067099003|56012099006|261022113327099003|261022115727099003|261009223027099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261021133027099003|261026140227099003|261021135927099003|261022105027099003|261022075727099003|261026135527099003|261026130827099003|261026121527099003|22082099003|18002099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	nE+NiE8qdDw7SdNzZECR1DA26EztG8/jc6Xy6AzQeZck4/J5etNYhDqzmtQkhBCjQmm3udyToxeyPOejNwEFbVkoiNziup6P7Ay79jNHdHH1gb3SJ6WqaYdtCtxjPzh8m4ik+INibzDlq/N8GW8uwu5nMWAnLYPDk2GXffuWdHnmYL4W7ziYcQ05Iw1e1Cmtas4yoE/dFFr70sj5jiPb/hyd+cLDmUoel0uhtju0p4ygINuNtuH3qXVpgp+qzaUQS0JjzS3ps8XFRY3VpFRreiE3MOmYamyjZBVrGufk3QwHTsK6TazI0Fj36NQGTXMXJlcVvd8TXiL4HI/agMQTEu+u+KqWUM6lty6FlnSK/7WfNQ2CSjaroCdAXIWm6TB26wWEJZYMIERTZMrimWZYj9cyHe0eGqmsvcpNeKmRncOUFRiPT7e/axph6tk3HZvd9KiyYnHvjmHr6g1/8vrfS2ES/rmDStrOtVFYVMqYj1TEeZJ+e0ybFbiPiCcEQHSZKRCERQxwUFh+K8CfjOv01OsXuGCuor6l8mX9tgYlezhV/tPseE+H84aZGoths1fIEiFgiF4tdpwdPIPQToWKdUMoWUc2hOjz7vvl0uRDVresNPQKmLKTMpKdM8VVy9hx7TxWh/cecCXmPCReZkDMRw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(261021130227099003)(10067099003)(56012099006)(261022113327099003)(261022115727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261021133027099003)(261026140227099003)(261021135927099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026130827099003)(261026121527099003)(22082099003)(18002099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UP5ky01Elih9ehvBtznZfK6PtnjGQqpg304NhMq+QjbSJ0toa1kXmJaOyJShKXDdySybct10oJWUIj3Hz5WaJLx4LSPU7nrFU30rpLULlOTSuln4tYSLN0BMg7qD0rC1YhwHdsBscAb0XOQYa32HqEtrLI1sFkTAvHD4ay86bIQc19WzrRf8hGCt5hdzpozxoPhgadAtdHCgphrEkO7CjBIXz1sX9j8eeobhamSzw/u35sQ12xy+nXe3+aqHZg7hEraW7beC01NlX0kMXfgA5ECLhYwgjP+spwYEF0LVA/2b15tOtZjaAjIV1YoBBKmRp3j/SxYQiLTVvZYmalAOTBpkCs3Y15CLztSVqlh4ERYi4Z03OyjXaNFC/CN7M2uT2mGhLcCw9b8cFPl4Wee8IjAGIhaFr9dmpLlj0AFlkM6cq6t03pB/og7SyeY1NzOs
X-Exchange-RoutingPolicyChecked:
	S64GjVO0UTDv+8vtiDhA2t4iTI2p7tGS9h+uWKPC7GOfSLGY65JvepFJ1JZJhThaUVBxeWawKKctuhhHBgdHVxSt27VK+TsiYlojPoEEdy3odM9mI+z57GxwCh+RldKqQijcKkffCr4TYO/knI5IypvwGzeQdShbp+o+cNlmVc64C0RDfX6fXJg1BCU4fVdI/E1FU4fH3vgoHDFuPKm648qjL2YRRkMOiJWK6nInbm6I9Gw1+I/0ObvG2WUmva+oGmVoNJ8QmzY/V0XL5VXv45p6qy3Sxp+LFAfmWSiVpsq7MmLPSNezxkVK53HkmLEd1bInqRBqdxcD3aZWaiHBfw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:09:34.6617
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ebfc679-9356-40d2-950d-08df510c62b8
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D49.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6668
X-Proofpoint-GUID: 2wnrkuCNSSLyVN_Ovj70AgHZmLl8z8nq
X-Authority-Analysis: v=2.4 cv=YJIKWhGx c=1 sm=1 tr=0 ts=6b1115b4 cx=c_pps
 a=3ImmgSqUqdqu0AlmHxYeZg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=5CZ3VDJD86PAUp9Iq-IA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX+ZVQe3XmtF/a
 S9C6NdPSJmFiwd6YpH6IO1K0fJUQB5lCVo7jDrSgdhAinrEYX7v8YwApiRMpTYJu7cbJ2OwY9Xe
 dCaL0/FyQKdLKIPRk2m+TXxUhYe5Jik=
X-Proofpoint-ORIG-GUID: 2wnrkuCNSSLyVN_Ovj70AgHZmLl8z8nq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX7i3/5owK2jsS
 SQZH1/LGDRSMku+cq4Bztwt44KCr5oC2oDNTI53dDBqXPeFZMwyXwruO25Gl5eL7SdLzo4la9Wi
 Hn3qno02tBMH9zG5S5b5OwLsTaByuPF+dNWYiWU0/nZpSU2jzfCnVDnKjB9X18XuaQHXsbPxWKV
 I73Hq4tN0BiofnhOQ/ynTV5SKghFmNIhjkoRrLLG7ItuwdCqA3rfibNwRkBaw5SKXJF2EIne4Qx
 hRwdSxGTAPutkMHeekjRqc+3QR0TFlZph8fbwT2Kep4pfCOssScMjr6BNJlK7phM9jXHeHY5TSN
 C8QPVI7p04GY6+zK0W6vwcDlxPqaXdrNRTPncxJOvDuQ7kc91pMfiz7dgj1Bqmun3DfpSZu/UmS
 nWIxdFFMAL+Tb/Zy2Ij2dT/WlNiQDr9EjUJteu6UJSbIWA7oUdbOzMSGz+6+7lLXdWnn/P1APKb
 5olnCvsIvaru1f+XOhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 malwarescore=0 spamscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

Unlike in wlcore, events are queued on linked list
(cc->event_list) and are handled outside the IRQ
context. This will be more clear when looking at main.c

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 drivers/net/wireless/ti/cc33xx/event.c | 313 +++++++++++++++++++++++++
 drivers/net/wireless/ti/cc33xx/event.h |  62 +++++
 2 files changed, 375 insertions(+)
 create mode 100644 drivers/net/wireless/ti/cc33xx/event.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/event.h

diff --git a/drivers/net/wireless/ti/cc33xx/event.c b/drivers/net/wireless/ti/cc33xx/event.c
new file mode 100644
index 000000000000..04653a727a2a
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/event.c
@@ -0,0 +1,313 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#include "acx.h"
+#include "event.h"
+#include "ps.h"
+#include "io.h"
+#include "scan.h"
+
+struct cc33xx_event_mailbox {
+	__le32 events_vector;
+
+	u8 number_of_scan_results;
+	u8 number_of_sched_scan_results;
+
+	__le16 channel_switch_role_id_bitmap;
+
+	s8 rssi_snr_trigger_metric[NUM_OF_RSSI_SNR_TRIGGERS];
+
+	/* bitmap of removed links */
+	__le32 hlid_removed_bitmap;
+
+	/* rx ba constraint */
+	__le16 rx_ba_role_id_bitmap; /* 0xfff means any role. */
+	__le16 rx_ba_allowed_bitmap;
+
+	/* bitmap of roc completed (by role id) */
+	__le16 roc_completed_bitmap;
+
+	/* bitmap of stations (by role id) with bss loss */
+	__le16 bss_loss_bitmap;
+
+	/* bitmap of stations (by HLID) which exceeded max tx retries */
+	__le16 tx_retry_exceeded_bitmap;
+
+	/* time sync high msb*/
+	__le16 time_sync_tsf_high_msb;
+
+	/* bitmap of inactive stations (by HLID) */
+	__le16 inactive_sta_bitmap;
+
+	/* time sync high lsb*/
+	__le16 time_sync_tsf_high_lsb;
+
+	/* rx BA win size indicated by RX_BA_WIN_SIZE_CHANGE_EVENT_ID */
+	u8 rx_ba_role_id;
+	u8 rx_ba_link_id;
+	u8 rx_ba_win_size;
+	u8 padding;
+
+	/* smart config */
+	u8 sc_ssid_len;
+	u8 sc_pwd_len;
+	u8 sc_token_len;
+	u8 padding1;
+	u8 sc_ssid[32];
+	u8 sc_pwd[64];
+	u8 sc_token[32];
+
+	/* smart config sync channel */
+	u8 sc_sync_channel;
+	u8 sc_sync_band;
+
+	/* time sync low msb*/
+	__le16 time_sync_tsf_low_msb;
+
+	/* radar detect */
+	u8 radar_channel;
+	u8 radar_type;
+
+	/* time sync low lsb*/
+	__le16 time_sync_tsf_low_lsb;
+
+	u8 ble_event[260];
+
+} __packed;
+
+struct event_node {
+	struct llist_node node;
+	struct cc33xx_event_mailbox event_data;
+};
+
+void deffer_event(struct cc33xx *cc,
+		  const void *event_payload, size_t event_length)
+{
+	struct event_node *event_node;
+
+	if (WARN_ON(event_length != sizeof(event_node->event_data)))
+		return;
+
+	event_node = kzalloc_obj(*event_node);
+	if (WARN_ON(!event_node))
+		return;
+
+	memcpy(&event_node->event_data,
+	       event_payload, sizeof(event_node->event_data));
+
+	llist_add(&event_node->node, &cc->event_list);
+	queue_work(cc->freezable_wq, &cc->irq_deferred_work);
+}
+
+static inline struct llist_node *get_event_list(struct cc33xx *cc)
+{
+	struct llist_node *node;
+
+	node = llist_del_all(&cc->event_list);
+	if (!node)
+		return NULL;
+
+	return llist_reverse_order(node);
+}
+
+void flush_deferred_event_list(struct cc33xx *cc)
+{
+	struct event_node *event_node, *tmp;
+	struct llist_node *event_list;
+
+	event_list = get_event_list(cc);
+	llist_for_each_entry_safe(event_node, tmp, event_list, node) {
+		kfree(event_node);
+	}
+}
+
+static void cc33xx_event_sched_scan_completed(struct cc33xx *cc)
+{
+	wiphy_lock(cc->hw->wiphy);
+	if (cc->sched_vif) {
+		ieee80211_sched_scan_stopped(cc->hw);
+		cc->sched_vif = NULL;
+	}
+	wiphy_unlock(cc->hw->wiphy);
+}
+
+static void cc33xx_event_channel_switch(struct cc33xx *cc,
+					unsigned long roles_bitmap,
+				 bool success)
+{
+	struct cc33xx_vif *wlvif;
+	struct ieee80211_vif *vif;
+
+	wiphy_lock(cc->hw->wiphy);
+	cc33xx_for_each_wlvif(cc, wlvif) {
+		if (wlvif->role_id == CC33XX_INVALID_ROLE_ID ||
+		    !test_bit(wlvif->role_id, &roles_bitmap))
+			continue;
+
+		if (!test_and_clear_bit(WLVIF_FLAG_CS_PROGRESS,
+					&wlvif->flags))
+			continue;
+
+		vif = cc33xx_wlvif_to_vif(wlvif);
+
+		if (wlvif->bss_type == BSS_TYPE_STA_BSS) {
+			ieee80211_chswitch_done(vif, success, 0);
+			wiphy_delayed_work_cancel(cc->hw->wiphy,
+						  &wlvif->channel_switch_work);
+		} else {
+			set_bit(WLVIF_FLAG_BEACON_DISABLED, &wlvif->flags);
+			ieee80211_csa_finish(vif, 0);
+		}
+	}
+	wiphy_unlock(cc->hw->wiphy);
+}
+
+static void cc33xx_disconnect_sta(struct cc33xx *cc, unsigned long sta_bitmap)
+{
+	u32 num_packets = cc->conf.host_conf.tx.max_tx_retries;
+	struct cc33xx_vif *wlvif;
+	struct ieee80211_vif *vif;
+	struct ieee80211_sta *sta;
+	const u8 *addr;
+	int h;
+
+	wiphy_lock(cc->hw->wiphy);
+	for_each_set_bit(h, &sta_bitmap, CC33XX_MAX_LINKS) {
+		bool found = false;
+		/* find the ap vif connected to this sta */
+		cc33xx_for_each_wlvif_ap(cc, wlvif) {
+			if (!test_bit(h, wlvif->ap.sta_hlid_map))
+				continue;
+			found = true;
+			break;
+		}
+		if (!found)
+			continue;
+
+		vif = cc33xx_wlvif_to_vif(wlvif);
+		addr = cc->links[h].addr;
+
+		rcu_read_lock();
+		sta = ieee80211_find_sta(vif, addr);
+		if (sta)
+			ieee80211_report_low_ack(sta, num_packets);
+
+		rcu_read_unlock();
+	}
+	wiphy_unlock(cc->hw->wiphy);
+}
+
+static void cc33xx_event_max_tx_failure(struct cc33xx *cc,
+					unsigned long sta_bitmap)
+{
+	cc33xx_disconnect_sta(cc, sta_bitmap);
+}
+
+static void cc33xx_event_roc_complete(struct cc33xx *cc)
+{
+	wiphy_lock(cc->hw->wiphy);
+	if (cc->roc_vif)
+		ieee80211_ready_on_channel(cc->hw);
+	wiphy_unlock(cc->hw->wiphy);
+}
+
+static void cc33xx_event_peer_remove_complete(struct cc33xx *cc)
+{
+	complete(&cc->peer_remove_complete);
+}
+
+static void cc33xx_event_beacon_loss(struct cc33xx *cc,
+				     unsigned long roles_bitmap)
+{
+	/* We are HW_MONITOR device. On beacon loss - queue
+	 * connection loss work. Cancel it on REGAINED event.
+	 */
+	struct cc33xx_vif *wlvif;
+	struct ieee80211_vif *vif;
+	int delay = cc->conf.host_conf.conn.synch_fail_thold;
+
+	delay *= cc->conf.host_conf.conn.bss_lose_timeout;
+
+	wiphy_lock(cc->hw->wiphy);
+	cc33xx_for_each_wlvif_sta(cc, wlvif) {
+		if (wlvif->role_id == CC33XX_INVALID_ROLE_ID ||
+		    !test_bit(wlvif->role_id, &roles_bitmap))
+			continue;
+
+		vif = cc33xx_wlvif_to_vif(wlvif);
+
+		/* don't attempt roaming in case of p2p */
+		if (wlvif->p2p) {
+			ieee80211_connection_loss(vif);
+			continue;
+		}
+
+		/* if the work is already queued, it should take place.
+		 * We don't want to delay the connection loss
+		 * indication any more.
+		 */
+		wiphy_delayed_work_queue(cc->hw->wiphy,
+					 &wlvif->connection_loss_work,
+					 msecs_to_jiffies(delay));
+
+		ieee80211_cqm_beacon_loss_notify(vif, GFP_KERNEL);
+	}
+	wiphy_unlock(cc->hw->wiphy);
+}
+
+/* Caller must not hold cc->mutex lock */
+void process_deferred_events(struct cc33xx *cc)
+{
+	struct event_node *event_node, *tmp;
+	struct llist_node *event_list;
+	u32 vector;
+
+	event_list = get_event_list(cc);
+
+	llist_for_each_entry_safe(event_node, tmp, event_list, node) {
+		struct cc33xx_event_mailbox *event_data;
+
+		event_data = &event_node->event_data;
+
+		vector = le32_to_cpu(event_node->event_data.events_vector);
+
+		if (vector & SCAN_COMPLETE_EVENT_ID)
+			cc33xx_scan_completed(cc);
+
+		if (vector & PERIODIC_SCAN_COMPLETE_EVENT_ID)
+			cc33xx_event_sched_scan_completed(cc);
+
+		if (vector & BSS_LOSS_EVENT_ID) {
+			u16 bss_loss_bitmap = le16_to_cpu(event_data->bss_loss_bitmap);
+
+			cc33xx_event_beacon_loss(cc, bss_loss_bitmap);
+		}
+
+		if (vector & MAX_TX_FAILURE_EVENT_ID) {
+			u16 tx_retry_exceeded_bitmap =
+				le16_to_cpu(event_data->tx_retry_exceeded_bitmap);
+
+			cc33xx_event_max_tx_failure(cc, tx_retry_exceeded_bitmap);
+		}
+
+		if (vector & PERIODIC_SCAN_REPORT_EVENT_ID)
+			cc33xx_scan_sched_scan_results(cc);
+
+		if (vector & CHANNEL_SWITCH_COMPLETE_EVENT_ID) {
+			u16 channel_switch_role_id_bitmap =
+				le16_to_cpu(event_data->channel_switch_role_id_bitmap);
+
+			cc33xx_event_channel_switch(cc, channel_switch_role_id_bitmap, true);
+		}
+
+		if (vector & REMAIN_ON_CHANNEL_COMPLETE_EVENT_ID)
+			cc33xx_event_roc_complete(cc);
+
+		if (vector & PEER_REMOVE_COMPLETE_EVENT_ID)
+			cc33xx_event_peer_remove_complete(cc);
+
+		kfree(event_node);
+	}
+}
diff --git a/drivers/net/wireless/ti/cc33xx/event.h b/drivers/net/wireless/ti/cc33xx/event.h
new file mode 100644
index 000000000000..21cde2f96be9
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/event.h
@@ -0,0 +1,62 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#ifndef __EVENT_H__
+#define __EVENT_H__
+
+/* Mbox events
+ *
+ * The event mechanism is based on a pair of event buffers (buffers A and
+ * B) at fixed locations in the target's memory. The host processes one
+ * buffer while the other buffer continues to collect events. If the host
+ * is not processing events, an interrupt is issued to signal that a buffer
+ * is ready. Once the host is done with processing events from one buffer,
+ * it signals the target (with an ACK interrupt) that the event buffer is
+ * free.
+ */
+
+enum {
+	RSSI_SNR_TRIGGER_0_EVENT_ID              = BIT(0),
+	RSSI_SNR_TRIGGER_1_EVENT_ID              = BIT(1),
+	RSSI_SNR_TRIGGER_2_EVENT_ID              = BIT(2),
+	RSSI_SNR_TRIGGER_3_EVENT_ID              = BIT(3),
+	RSSI_SNR_TRIGGER_4_EVENT_ID              = BIT(4),
+	RSSI_SNR_TRIGGER_5_EVENT_ID              = BIT(5),
+	RSSI_SNR_TRIGGER_6_EVENT_ID              = BIT(6),
+	RSSI_SNR_TRIGGER_7_EVENT_ID              = BIT(7),
+
+	EVENT_MBOX_ALL_EVENT_ID			 = 0x7fffffff,
+};
+
+enum {
+	SCAN_COMPLETE_EVENT_ID                   = BIT(8),
+	RADAR_DETECTED_EVENT_ID                  = BIT(9),
+	CHANNEL_SWITCH_COMPLETE_EVENT_ID         = BIT(10),
+	BSS_LOSS_EVENT_ID                        = BIT(11),
+	MAX_TX_FAILURE_EVENT_ID                  = BIT(12),
+	DUMMY_PACKET_EVENT_ID                    = BIT(13),
+	INACTIVE_STA_EVENT_ID                    = BIT(14),
+	PEER_REMOVE_COMPLETE_EVENT_ID            = BIT(15),
+	PERIODIC_SCAN_COMPLETE_EVENT_ID          = BIT(16),
+	BA_SESSION_RX_CONSTRAINT_EVENT_ID        = BIT(17),
+	REMAIN_ON_CHANNEL_COMPLETE_EVENT_ID      = BIT(18),
+	DFS_CHANNELS_CONFIG_COMPLETE_EVENT       = BIT(19),
+	PERIODIC_SCAN_REPORT_EVENT_ID            = BIT(20),
+	RX_BA_WIN_SIZE_CHANGE_EVENT_ID           = BIT(21),
+	SMART_CONFIG_SYNC_EVENT_ID               = BIT(22),
+	SMART_CONFIG_DECODE_EVENT_ID             = BIT(23),
+	TIME_SYNC_EVENT_ID                       = BIT(24),
+	FW_LOGGER_INDICATION                     = BIT(25),
+};
+
+#define NUM_OF_RSSI_SNR_TRIGGERS 8
+
+struct cc33xx;
+
+void deffer_event(struct cc33xx *cc, const void *event_payload, size_t event_length);
+void process_deferred_events(struct cc33xx *cc);
+void flush_deferred_event_list(struct cc33xx *cc);
+
+#endif /* __EVENT_H__ */
-- 
2.34.1

