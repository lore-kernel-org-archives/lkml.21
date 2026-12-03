Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281846;
	b=OvmlKlvZ5k6/DnwdVoE+CDiyLfzU5JRS3yiIPxWnqSdLiJ5xld7nGeM+lNlWt0zUEYyP
	 9Pw2pQpUTZSuEMeIJVGYLxPksFImpNz/DNqmZYmWE55gsX7DYoAS0sidNYmTmjHhE58lk
	 M25Ifgi9HwyIN5wohcNwU3I/SYv6hBvTGr5UsA2EbJ+noAPvleEiz9n8BJVOWpXac0FD3
	 4SUcwBkuHKKWotKSpcdzEMNGx7I25RUwtbFCJJE9Q484QDTOzbyQfVev4egpkON4H75SO
	 yylAuBJn1t/vD+HPRtnyi7oUvBDCYM/HBtzxBnwOB/hQClA4btA8PQlFHNXFTvh8GoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281846;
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
	bh=5rFesbAuxotuQ9Z2YubvxVN+WGV00owO3E1CaixeCRs=;
	b=BNJ4CMO4uZHDCu5UFVZnPnDZX85Qb32k/nwgHTmEE+bdA6jsk9Q8ZlQTNMT2rFirRtB1
	 r11FBzKypSBKhc5yrwxVg984d1m9qmQIlycSLoyYm/zr1TrYva18/3Av3hrvWg5fR6JzT
	 L/hFZfc7QMXYfdevrA35IvIOwjtYK85ovzcx5jCkmlop3raoL66jobp/XZPo7XBOaPiyI
	 v1Ap3PkYevsiefgvJDlOuiO8A0/rgQ+cMd/iLm70ZfSwnxrousYK+8recr0BAzSjwoBvB
	 R5/9OSKl0eOAh1M6P3RU0917XJSZLP7nayDdse2zQlXw1qQB+aH6ey1AvaZeQgxGuYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=O4qMIyv5;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WkqgJdaA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB0E606A693;
	Thu,  3 Dec 2026 07:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB0E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=O4qMIyv5;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WkqgJdaA
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kJjV1413591;
	Thu, 3 Dec 2026 01:10:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=5rFesbAuxotuQ9Z2YubvxVN+WGV00owO3E1CaixeC
	Rs=; b=O4qMIyv5f3fpHaOh4vFswTpu8Zn06RusNIVVGwQCHEE7EGVya7dA9DkZq
	SHXzDjftbn0ovzcVgZJ5s1q16TYEPd2CKJEB3E9KnwR8Gx3eoMQufV0fdOfF448g
	SPT5in/fsyaUnztyyyYX+xsk34oHiLqcPr4ZjRcXbgYKyrxZLL6pgooBktGcvYhQ
	utnW+6wfhdASpQD08WrHxNP5gHOYodc+0F2hy9Si5R1iDBvHrFxhT4DvaN/8Wx4b
	vo9dECnKczzFKvuw+C3ldZu6gyMuANhvyiQIDUQ4IFQo6dSG5NLXszA9/RMblASS
	lKhzd+9dO0YZ7ZDsnbiCbrjj16UKQ==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012038.outbound.protection.outlook.com [40.107.200.38])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jansy4gxg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:10:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HvCphINonctxkRt3LyYIoA4nwwikBw1RPF5N5MOH+6V4SbndX18IT1zn5j813B0xuVUEZUTZNacS9bVHys4+zizsdyqH2oRVScX1kutIjYXea2X+iCAldlXQGslqcCQcz/beJB2z9OTulK2U3oF0cPs1sVM6I6GApMslh4fm3aR6DeQd6x7hQChAk9ZvIAhHqjC0hAU4/bN3k0C4xXSKAqZ3PAT6L+b9SH5AE1TuMrG4BsX50h9pt/0ZMp2GNDseOANjh3aknkH/vntJc0PIqNOveNPoNg5ao7tiQdLNKCYHXc40TXe3XeM4f2HlgdNroMmoiro6QD8aLzyLLncc0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5rFesbAuxotuQ9Z2YubvxVN+WGV00owO3E1CaixeCRs=;
 b=PdSieyUVGPqvgckaJX75c2EZEDztRan4ZrLw7B6NiN849/bKstFp8nc3jz3vhQEhDOdxwFwC18xKqTSjj3Q1q69joufDTXiBbIfYeabwjH33Qupip7gRiUZJb9hvj399u9RwOscxxhUDUjd7IlkuwTu6Ezi0/d2Q32r3P/4gme9vleyXcuBqQuV8dun3Doj2I2+XxsypRpeukW4aWIU8jPmy/5txzQIK97rbw/PeuCcPj7QS32IgQXs6lr7o2XVT3B61qjdHBii3azCe2NWmrP/gh76+4cIlQZNxVCI/pr4pMWlr4cTCGs0pYc8VilXwTDinMqCeC8pR9dh6Zl9NGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5rFesbAuxotuQ9Z2YubvxVN+WGV00owO3E1CaixeCRs=;
 b=WkqgJdaAER/JjTj0O3jC/ZyabWTw3EQalG4eGgHTWb7WLYv21Cd2uj1gZViMjT+aYZW96j7q2OAmXAteX3tgfyQPqhzd9hR1hz0NXjzXfCGoF9uUavxQMSATyad350nCR1yG836r6ifn1pDXY+RbIZZzLDoecXLO+An04y46aJA=
Received: from SJ0PR05CA0203.namprd05.prod.outlook.com (2603:10b6:a03:330::28)
 by IA0PR10MB7381.namprd10.prod.outlook.com (2603:10b6:208:442::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:10:35 +0000
Received: from SJ1PEPF00002319.namprd03.prod.outlook.com
 (2603:10b6:a03:330:cafe::41) by SJ0PR05CA0203.outlook.office365.com
 (2603:10b6:a03:330::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Thu, 3
 Dec 2026 07:10:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 SJ1PEPF00002319.mail.protection.outlook.com (10.167.242.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:10:33 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:56 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:56 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:56 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797Wn3069243;
	Thu, 3 Dec 2026 01:09:54 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 16/17] wifi: cc33xx: Add testmode.c, testmode.h
Date: Thu, 3 Dec 2026 12:39:05 +0530
Message-ID: <20261203070906.1294171-17-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002319:EE_|IA0PR10MB7381:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a77fac4-e043-4b42-5795-08df510c8593
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|6133799003|261009223027099003|3023799007|13003099007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261026130827099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	QR++KOQ5CPlJjmOooFJIKKaQGEZITgWuGfvoRYsdHXoLgYJEdm4glZjGDjDtIN4NMp9wewbHPzUz05gw+q6bBa3D0k3J3fOCPuIni0iPgHP0IoelChEyybzo0PtKiDhGDR5Arq98saaTVZsXKxJFqL4vfJtB1fyuUCINmX15Zw11EtHX2ffNDlple0C+Af8kvJQc/Ac1bm+WjQg5HaQHZkfODqG9IcLmj/cQOqAvGxjumDgFBnybmREc6of53XlfZILd78Z/vEOntUFhrOE6doUhvHIt6Gc1c5ZYcEbhXkPUswIWc+37COK5OqgQpzPWuCgV/Z+TTCprMH09G21fNU/gSHsw8AWsMcXkFNFUJUtPL5myzvOWW6bf2BGl/6SFtHELI7lv+eyKg9NEMw6FE9l+LxRWZHEC3Swa5/Sv92Ij82H4l7+xdh/wT8+gxTvWOKsLE7zUVkq7D87U1EjExIH0AUnl/ORJExfHp1apOxnCkOQ1XR9dEHXHc78UiHVoQVmOiVs4XABSipQVW6J1mu7e5SRozIFn5qx+RE7Fdsjpcv5/sOjzyXbbuzrihxbYPKnSASxZ5FWRBKQ7vYOFJfOotZ4f7ZXbllofhL87Stu0p+ASdcMXHbXvbbt7ItzsxAy0jah0XEXiGGogS3pwiw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gJg8FJCBQ6eSdwzUQm7VSJ0eB0uVA8jvVA793Q9sbiwvWTw7FBmO07AURk5EE55YYf4jJs77UB3UhrCBmmpwFD2vBOen0EQNNqZs2ndJWBDuaPdIIgBYTi3JngDOQ6xlTZp3s/HXR9KAnhz2xSSEjS+zMmOaNTZljc5i/P4VGDN2yT3/0yo4O6Lpqsk6FlVtS1PXwAXrYRpdMLh8vWTN5lMJPnK9cac3Hwlv6rSh7HuHIhaNWZnfYqUYdehgANIwycOZQeAyahnlZslJdq7ZgOtLuPJFiOHUtxSzify5ftC71W9XmJ9QXS+hhFQKsVewnicFDoBhyGhX9rEmXMSNSaWnTCCIhrSt9lfO5AbBbyNZ4BkbxWig7DlYJjTwpK+gllYWZlPfHPSFF2TeQc5QvI1kngkSc6xyvetAONCmAy5g0+IE30Kd+d/1IMOYJC+3
X-Exchange-RoutingPolicyChecked:
	IPikhbnyAKDVAlVpfiCo82/Bp31Go+pcOvXzvGzT63ofsphUJI4WnnYcIR58buqXSpyS8erGYc/Q12w5HnMrGHlkdt1se7crpYC8NjhnhaDR/9/Bpq95ldI3QGxj5mPzZQKGGN52/KqYzBXfyxyyOlzrAOFeRgOZfEiaS2NC6QVEq5MW9oYXOLdAX76eW420n4M+Lhzr3jP6Q7iM7aySEBFEoYqO4ZaEkoQYuFvrabfeLWA8KUHokRFl4Xb9BQXtAtmO1bhFqZjqgbW1X017XVambPHmPx12MhHcd2NI2cor/DcGxr68ypueg4u9q31OAohTqwrEWWReWKc+XqUz2w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:10:33.1140
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a77fac4-e043-4b42-5795-08df510c8593
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002319.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB7381
X-Proofpoint-GUID: RAT5t7U_KCc6qIykuyeW7hWu-V1Um0c2
X-Proofpoint-ORIG-GUID: RAT5t7U_KCc6qIykuyeW7hWu-V1Um0c2
X-Authority-Analysis: v=2.4 cv=FaqiV5+6 c=1 sm=1 tr=0 ts=6b1115ee cx=c_pps
 a=xHz2x/H0+t1Z4EfVAX8SiQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=h64AREN2Lj0kyWvUCjEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX21ZrDxxfvqhl
 fY+gw1QXkzqMOr+gPgmobHat4fryjKLBh5eTIB0M4VuXAAVwBh/bACY7ZtIxJOQrVi8lohGfTQX
 fIr2FEdmvKuCjydyHYK6xaCbS9ZsUTU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX5d/MGfH0Dxae
 AD1lYXsMEy5ZnZNioJcT4POIJAWR9S9X94I2TsUIK0PMlcoSYEQV4qd6yJoPcIARPs7b/qNZbYa
 +BUeTKd1Ae98TrVGLsAuksiL4NXCIXCmoxKBLEjx09clnmcQf+O4utg8P3PdS8iM+3jAeKp9LE4
 NryzZM0d613AfaiuBrRdyX001JhDAofoUJSNDQHtvaaea5bSvSxaY7BXOI/Hb7Y855N4C6+whEP
 L8eMdXWQ5LEiSuws3a2K56pmDmwz0xeRU+sxRfp10rE3G2TgPN55ZUFWrXiqKz6JfTWAZlPjPo+
 7MNTfuo8YkioHc++xGR/VbTPVeVIKeorlwjQZaTkcEI2ca0/jGLKXH6IIsnB786I+tT8PMVEcnD
 lhOGPmE5opLjZkau/9BMzChXVvYsaRrxi5eM29oO4130o0h7lLHoIzL177wH7RCxxaPT+vuIAmn
 kfo0aZDT07PTr6H9sEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

Allows a user-space tools to access FW APIs via CFG80211_TESTMODE
infrastructure.

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 drivers/net/wireless/ti/cc33xx/testmode.c | 303 ++++++++++++++++++++++
 drivers/net/wireless/ti/cc33xx/testmode.h |  12 +
 2 files changed, 315 insertions(+)
 create mode 100644 drivers/net/wireless/ti/cc33xx/testmode.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/testmode.h

diff --git a/drivers/net/wireless/ti/cc33xx/testmode.c b/drivers/net/wireless/ti/cc33xx/testmode.c
new file mode 100644
index 000000000000..5d149f958b69
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/testmode.c
@@ -0,0 +1,303 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#include <net/netlink.h>
+
+#include "cc33xx.h"
+#include "acx.h"
+#include "io.h"
+#include "testmode.h"
+
+#define TM_MAX_DATA_LENGTH 1024
+
+enum cc33xx_tm_commands {
+	CC33XX_TM_CMD_UNSPEC,
+	CC33XX_TM_CMD_TEST,
+	CC33XX_TM_CMD_INTERROGATE,
+	CC33XX_TM_CMD_CONFIGURE,
+	CC33XX_TM_CMD_NVS_PUSH,		/* Not in use. Keep to not break ABI */
+	CC33XX_TM_CMD_SET_PLT_MODE,
+	CC33XX_TM_CMD_RECOVER,		/* Not in use. Keep to not break ABI */
+	CC33XX_TM_CMD_GET_MAC,
+
+	__CC33XX_TM_CMD_AFTER_LAST
+};
+
+enum cc33xx_tm_attrs {
+	CC33XX_TM_ATTR_UNSPEC,
+	CC33XX_TM_ATTR_CMD_ID,
+	CC33XX_TM_ATTR_ANSWER,
+	CC33XX_TM_ATTR_DATA,
+	CC33XX_TM_ATTR_IE_ID,
+	CC33XX_TM_ATTR_PLT_MODE,
+
+	__CC33XX_TM_ATTR_AFTER_LAST
+};
+
+#define TM_ATTR_MAX (__CC33XX_TM_ATTR_AFTER_LAST - 1)
+
+static struct nla_policy cc33xx_tm_policy[TM_ATTR_MAX + 1] = {
+	[CC33XX_TM_ATTR_CMD_ID] =	{ .type = NLA_U32 },
+	[CC33XX_TM_ATTR_ANSWER] =	{ .type = NLA_U8 },
+	[CC33XX_TM_ATTR_DATA] =		{ .type = NLA_BINARY,
+					  .len = TM_MAX_DATA_LENGTH },
+	[CC33XX_TM_ATTR_IE_ID] =	{ .type = NLA_U32 },
+	[CC33XX_TM_ATTR_PLT_MODE] =	{ .type = NLA_U32 },
+};
+
+static int cc33xx_tm_cmd_test(struct cc33xx *cc, struct nlattr *tb[])
+{
+	int ret, len;
+	u16 buf_len;
+	struct sk_buff *skb;
+	void *buf;
+	u8 answer = 0;
+
+	if (!tb[CC33XX_TM_ATTR_DATA])
+		return -EINVAL;
+
+	buf = nla_data(tb[CC33XX_TM_ATTR_DATA]);
+	buf_len = nla_len(tb[CC33XX_TM_ATTR_DATA]);
+
+	if (tb[CC33XX_TM_ATTR_ANSWER])
+		answer = nla_get_u8(tb[CC33XX_TM_ATTR_ANSWER]);
+
+	if (buf_len > sizeof(struct cc33xx_command))
+		return -EMSGSIZE;
+
+	if (unlikely(cc->state != CC33XX_STATE_ON))
+		return -EINVAL;
+
+	ret = cc33xx_cmd_test(cc, buf, buf_len, answer);
+	if (ret < 0) {
+		dev_warn(cc->dev, "testmode cmd test failed: %d\n", ret);
+		return ret;
+	}
+
+	if (answer) {
+		if (buf_len >= sizeof(struct cc33xx_cmd_cal_p2g)) {
+			/* If we got bip calibration answer print radio status */
+			struct cc33xx_cmd_cal_p2g *params =
+				(struct cc33xx_cmd_cal_p2g *)buf;
+			s16 radio_status =
+					(s16)le16_to_cpu(params->radio_status);
+			if (params->test.id == TEST_CMD_P2G_CAL &&
+			    radio_status < 0) {
+				dev_warn(cc->dev, "testmode cmd: radio status=%d\n",
+					 radio_status);
+			}
+		}
+
+		len = nla_total_size(buf_len);
+		skb = cfg80211_testmode_alloc_reply_skb(cc->hw->wiphy, len);
+		if (!skb)
+			return -ENOMEM;
+
+		if (nla_put(skb, CC33XX_TM_ATTR_DATA, buf_len, buf)) {
+			kfree_skb(skb);
+			return -EMSGSIZE;
+		}
+
+		ret = cfg80211_testmode_reply(skb);
+	}
+
+	return ret;
+}
+
+static int cc33xx_tm_cmd_interrogate(struct cc33xx *cc, struct nlattr *tb[])
+{
+	int ret;
+	struct cc33xx_command *cmd __free(kfree) = NULL;
+	struct sk_buff *skb;
+	u8 ie_id;
+
+	if (!tb[CC33XX_TM_ATTR_IE_ID])
+		return -EINVAL;
+
+	ie_id = nla_get_u8(tb[CC33XX_TM_ATTR_IE_ID]);
+
+	if (unlikely(cc->state != CC33XX_STATE_ON))
+		return -EINVAL;
+
+	cmd = kzalloc_obj(*cmd);
+	if (!cmd)
+		return -ENOMEM;
+
+	ret = cc33xx_cmd_debug_inter(cc, ie_id, cmd,
+				     sizeof(struct acx_header), sizeof(*cmd));
+	if (ret < 0) {
+		dev_warn(cc->dev, "testmode cmd interrogate failed: %d\n", ret);
+		return ret;
+	}
+
+	skb = cfg80211_testmode_alloc_reply_skb(cc->hw->wiphy, sizeof(*cmd));
+	if (!skb)
+		return -ENOMEM;
+
+	if (nla_put(skb, CC33XX_TM_ATTR_DATA, sizeof(*cmd), cmd)) {
+		kfree_skb(skb);
+		return -EMSGSIZE;
+	}
+
+	ret = cfg80211_testmode_reply(skb);
+
+	return ret;
+}
+
+static int cc33xx_tm_cmd_configure(struct cc33xx *cc, struct nlattr *tb[])
+{
+	int ret;
+	u16 buf_len;
+	void *buf;
+	u8 ie_id;
+
+	if (!tb[CC33XX_TM_ATTR_DATA])
+		return -EINVAL;
+	if (!tb[CC33XX_TM_ATTR_IE_ID])
+		return -EINVAL;
+
+	ie_id = nla_get_u8(tb[CC33XX_TM_ATTR_IE_ID]);
+	buf = nla_data(tb[CC33XX_TM_ATTR_DATA]);
+	buf_len = nla_len(tb[CC33XX_TM_ATTR_DATA]);
+
+	if (buf_len > sizeof(struct cc33xx_command))
+		return -EMSGSIZE;
+
+	ret = cc33xx_cmd_debug(cc, ie_id, buf, buf_len);
+
+	if (ret < 0) {
+		dev_warn(cc->dev, "testmode cmd configure failed: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int cc33xx_tm_detect_fem(struct cc33xx *cc)
+{
+	/* return FEM type */
+	int ret, len;
+	struct sk_buff *skb;
+
+	ret = cc33xx_plt_start(cc, PLT_FEM_DETECT);
+	if (ret < 0)
+		return ret;
+
+	len = nla_total_size(sizeof(cc->fem_manuf));
+	skb = cfg80211_testmode_alloc_reply_skb(cc->hw->wiphy, len);
+	if (!skb) {
+		ret = -ENOMEM;
+		goto out_stop;
+	}
+
+	if (nla_put(skb, CC33XX_TM_ATTR_DATA, sizeof(cc->fem_manuf),
+		    &cc->fem_manuf)) {
+		kfree_skb(skb);
+		ret = -EMSGSIZE;
+		goto out_stop;
+	}
+
+	ret = cfg80211_testmode_reply(skb);
+
+out_stop:
+	/* We always stop plt after DETECT mode */
+	cc33xx_plt_stop(cc);
+	return ret;
+}
+
+static int cc33xx_tm_cmd_set_plt_mode(struct cc33xx *cc, struct nlattr *tb[])
+{
+	u32 val;
+	int ret;
+
+	if (!tb[CC33XX_TM_ATTR_PLT_MODE])
+		return -EINVAL;
+
+	val = nla_get_u32(tb[CC33XX_TM_ATTR_PLT_MODE]);
+
+	switch (val) {
+	case PLT_OFF:
+		ret = cc33xx_plt_stop(cc);
+		break;
+	case PLT_ON:
+	case PLT_CHIP_AWAKE:
+		ret = cc33xx_plt_start(cc, val);
+		break;
+	case PLT_FEM_DETECT:
+		ret = cc33xx_tm_detect_fem(cc);
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	return ret;
+}
+
+static int cc33xx_tm_cmd_get_mac(struct cc33xx *cc)
+{
+	struct sk_buff *skb;
+	u8 zero_mac[ETH_ALEN] = {0};
+	int ret = 0;
+
+	if (!cc->plt)
+		return -EINVAL;
+
+	if (memcmp(zero_mac, cc->efuse_mac_address, ETH_ALEN) == 0)
+		return -EOPNOTSUPP;
+
+	skb = cfg80211_testmode_alloc_reply_skb(cc->hw->wiphy, ETH_ALEN);
+	if (!skb)
+		return -ENOMEM;
+
+	if (nla_put(skb, CC33XX_TM_ATTR_DATA,
+		    ETH_ALEN, cc->efuse_mac_address)) {
+		kfree_skb(skb);
+		return -EMSGSIZE;
+	}
+
+	ret = cfg80211_testmode_reply(skb);
+
+	return ret;
+}
+
+int cc33xx_tm_cmd(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
+		  void *data, int len)
+{
+	struct cc33xx *cc = hw->priv;
+	struct nlattr *tb[TM_ATTR_MAX + 1];
+	u32 nla_cmd;
+	int err;
+
+	err = nla_parse_deprecated(tb, TM_ATTR_MAX, data, len,
+				   cc33xx_tm_policy, NULL);
+	if (err)
+		return err;
+
+	if (!tb[CC33XX_TM_ATTR_CMD_ID])
+		return -EINVAL;
+
+	nla_cmd = nla_get_u32(tb[CC33XX_TM_ATTR_CMD_ID]);
+
+	/* Only SET_PLT_MODE is allowed in case of mode PLT_CHIP_AWAKE */
+	if (cc->plt_mode == PLT_CHIP_AWAKE &&
+	    nla_cmd != CC33XX_TM_CMD_SET_PLT_MODE)
+		return -EOPNOTSUPP;
+
+	switch (nla_cmd) {
+	case CC33XX_TM_CMD_TEST:
+		return cc33xx_tm_cmd_test(cc, tb);
+	case CC33XX_TM_CMD_INTERROGATE:
+		return cc33xx_tm_cmd_interrogate(cc, tb);
+	case CC33XX_TM_CMD_CONFIGURE:
+		return cc33xx_tm_cmd_configure(cc, tb);
+	case CC33XX_TM_CMD_SET_PLT_MODE:
+		return cc33xx_tm_cmd_set_plt_mode(cc, tb);
+	case CC33XX_TM_CMD_GET_MAC:
+		return cc33xx_tm_cmd_get_mac(cc);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
diff --git a/drivers/net/wireless/ti/cc33xx/testmode.h b/drivers/net/wireless/ti/cc33xx/testmode.h
new file mode 100644
index 000000000000..adb98c117b60
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/testmode.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#ifndef __TESTMODE_H__
+#define __TESTMODE_H__
+
+int cc33xx_tm_cmd(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
+		  void *data, int len);
+
+#endif /* __TESTMODE_H__ */
-- 
2.34.1

