Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281774;
	b=HJ50zJOl3UgZGVKRNYS67MthxmxPQFsW95L6o9dynCano3EXaA6ibW258wWSnoXnXbP6
	 jHodLsU+vQQYm9jwAfkh3Ct1kF6SWT9ML8XLHGgqbY9hsqobOXXupzAebFq/VgxnYtprR
	 DrcOlK9D6ZkthdwaQuN6D+y8HX09cA+4epGATP1HF3Cm6PB1pKY/SuHkS87jRg4bfRMS6
	 yv2yvF6Ilv0ojODgEoIopIhCMsE5oaNR6REpaoPrbBvfeB3fJnAZCE01H+wqMp63ueDef
	 q3cvuI9MQclej2aYmTXbi/CvZcg5mAbW/8swO0QqvZnCMS7XT8y8yYlkH1sBl94AKQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281774;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/u74rlzXigPKeQsD2OLZ9cWiyApOoiQwyCu43ytAtuo=;
	b=IbOaNvNtFc28BfHLpDEbcZg8fNEbPbK2YIr8gB1Y0PUwpFa2lbIpOuVhacH/a8fKrkTw
	 EJoqMoTnm9cgRyCtfeyCP3S1c6gIcU3cwcx4azRdn1j/ysbMtoL0MafMXoujsE+X0TTxj
	 9IVHJdPFaXi9yyLR3bg9/iL8HAzi6hXgAjpRHOzxgrS79pEv/9B+oM/iiHWZkVSFKxWjX
	 45pYtKdsZEBa/xpWBwvo1gGMJ/OOWrKS+7hJ0axql+suAc8aH5n8ELrlLDZ6lJNXzMeyi
	 6A+WFh7vRKTVpuXytdlMP9TZ1e0A73UG3mBJYiuGvOMjX0gXQR74WiHmk1zXRF9mi3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lkba4Ydv;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=EglLieAQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF34F606A32D;
	Thu,  3 Dec 2026 07:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF34F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lkba4Ydv;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=EglLieAQ
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jqQB639224;
	Thu, 3 Dec 2026 01:09:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=/u74rlzXigPKeQsD2OLZ9cWiyApOoiQwyCu43ytAt
	uo=; b=Lkba4YdvcBCDwdYQO2afWkgv2VPNNpmokkNge/k9gZ2Plu591zPdg00vF
	J0HkZx2ahvxSdq51atMyXpr14Xwi9eVsuMhUB3gIqETUtnQ6u0SR/GPSl7K8CTrz
	afxigBpOjPBcfjP88I3chUkRf288adziJfhHX/eq0oyZVvOEzyuNydnPdvf2E4Dk
	K2Ihg3ee33U1qo3aBkGqhUHFixnbAZsWKT1FtSbEbByJqL0XUjM9YLpC2oluQabU
	dfRkpSxBTta7ketlR8+19B3JzKCCwJXeXbfHRiju40c/ffKJYYerjvMlIokzfx2i
	HDh1IwTHKJEdPuq4QeCt9fwDzUDhg==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013033.outbound.protection.outlook.com [40.93.201.33])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jay9419xv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:09:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FklB+WRP8RqL87/sFP5C89ESkBKvGB/eiXIIeEbBM5iwBSTwSs5/pV3haJ3zDso5Xz2SJL8PjdMqxZPXCxDQEgGola+s7+BhhNLps4gdhLU0jijZ+BD5IIKajL1Zctg848FvB9PKzZqbNk8h9/cNTnqPg9/cSWiZSaTPpuaY4JKD8B90r2uVmgJm6DlLONB3Qp2FmT6La3ZD23YvuPonge5Zv7blNdAL3ezNzXfKnG1Iu5kWBPvY1R7lJbYP+RpcnFiUErU8fuX60DSbuKOGhGYmrRh2+d4HlteCK3bmLMGEc0bNXJA9SOIQ+0eUT3IP8vGK/QoSYdx9lAWOlcQVOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/u74rlzXigPKeQsD2OLZ9cWiyApOoiQwyCu43ytAtuo=;
 b=GQONvosaLGa97HuIuK8vpi5a0/vXH5jiElNVfEM9GqW0JNYplAKmQkpQ+HA939VbKOV8eP+lLLHRxTSOF/9aDhB4AXOF9tWHx99X7zw7tTkh8s8epN1ZHJH8kXkOuuvEID9INl2H5Jl1fOdBbTDUHcym7pgoRlZAKqI0/bXlwVoIbcRdR2GcgwB/ciIMYpK6m93VOSWY4uO2w9e0VzNM5lYOo7QfaozFONZmSXwkkuvevMTCSDWG/KBYyUlM9vGS6vwyMnZb5T9PFe6x+a563K3rU5ByaVSdPJiwvW5XskKNcKo//7cLvti1f3NHPpb8WP4EsN1RMe73UidVHTayVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/u74rlzXigPKeQsD2OLZ9cWiyApOoiQwyCu43ytAtuo=;
 b=EglLieAQQ6SMR3E2uALV9cNgvph3B/NVvK2Tr4kV5CGxKFsRvGz92BttxHRaQaWI+e8siaLh26FjsWksT0wYNadQILYvWzwPD8WIjJo3OfbDeAW+loAt1eLVvweG1mpuXb7YImOve/Zs1xXudtaOcpz5e/dLejAheP9R/SNEtlA=
Received: from SJ2P221CA0007.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::18)
 by SA1PR10MB997559.namprd10.prod.outlook.com (2603:10b6:806:4b8::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Thu, 3 Dec 2026
 07:09:25 +0000
Received: from PH4PEPF0000B610.namprd21.prod.outlook.com
 (2603:10b6:a03:5db:cafe::9e) by SJ2P221CA0007.outlook.office365.com
 (2603:10b6:a03:5db::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 07:09:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH4PEPF0000B610.mail.protection.outlook.com (10.167.243.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Thu, 3 Dec 2026 07:09:23 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:13 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:13 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:13 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797WY3069243;
	Thu, 3 Dec 2026 01:09:10 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 01/17] dt-bindings: net: wireless: cc33xx: Add ti,cc33xx.yaml
Date: Thu, 3 Dec 2026 12:38:50 +0530
Message-ID: <20261203070906.1294171-2-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B610:EE_|SA1PR10MB997559:EE_
X-MS-Office365-Filtering-Correlation-Id: 24b01cf1-f8d6-4c65-2d80-08df510c5c34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|261009223027099003|22082099003|18002099003|3023799007|13003099007|261026121527099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	pngyHtsJWxvn1TQWhd466q8mB1iC+uN4ixQt2DnGrm8cpjEq32JLERZe+c/lbMDLtHNMKF+zoFjjb6Y0DDoYL762h/XeM3Hbd5hcF9UQVp5VlOXgJccGAZu+REPLUkEIAmvbENdfiKxAkx48yYszpUjtjM/a4OVbxRyN25ue1EJLVCIQlXtUtTs9tPeQeP/dN7tvB8/bBBRj7OIoBjlRCsDw3uQ7peRiD5L6AuExTJxXvn8iGW+9g+E3HFuH8C96hsam8k4hsktruAvYyYBahf/QMIL6sWgG3PNMdBN1jT+eItrtjRMBhM8VA4lorxm0pn9k6rv5wBionAiuaQSqwLJkQTjv6PIBRXnRQ9PfjoCPCJb6mlBp6FFpmMjkrIAJnBeMCy67tIWMyD4mpy0VR0Qd95plPNO8xMq/29xoKk4gysrD+phg2YsUOf2nQwzzk8KjLhfPh7jSJKm9zhf0FM0PqxUgGNR0LMFNILY8YuP1G+911T6+KTA7RwwmaQCa5T0hHjl9IgR5oujCW2ZvN6KtIOX2gjlNUHrcxmRiuQHesv6rZmhrwSu4L2qWkhAPwdNvj9POCDnpTwvvp2Vb6Fhj5dQJHf5zlwj6o24bmZPTuW/LsiUNT54zeCq59SJMKK6WpQTkEzS7e+7elkGUag==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(261009223027099003)(22082099003)(18002099003)(3023799007)(13003099007)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ngpeKMOenr3wBnk3WSd1q34gCgfMAg3HHk5cqgJZ2VIIiefjWpbp5cNXXVrYXPspSXQDzqdjLAy67Pv3/YhbY26fGj0bF0Cam7SvY0SOk6+H5QTs7RH3+lWqwiqCIgk7h2wUcpndSS1eN1IKIUqdLCa55KVvroBan0ijKHpKQXWlkNmXPA9klta5gZFqdvKqjB5d9tNTpiLrj8UIg90PSncjECgnjLE9agL3NfazrB3lCzaJgdEISGdfzeZUCLboe+Q6oxN/RpMqIjh4bn8nZJwQVnnQVLlcUKqZ0j0gw8JhvAyagSBRiKFd4jjD0K/mr/8EDhEdYw2XgJ/7JV3j2E5MnO1oQ1ld/89L6PDn1wu0xGu63Ss8OoYRs4gDkSkhzBOqOO9kQRzRxBo6P/Kl0T1R9msTUGLJNY0zBmYLkv0TGNNhZ8Sz0dPwQ4PZLnK4
X-Exchange-RoutingPolicyChecked:
	UbnxMfELy7VZoJwvQGbj9jTHpW8OnkDUPeqEXxMha6wOdZS4/rVPwa2tGegPu52lNVXvBubvZThUWX1ge88j95rDQQF7r2CC6yCK9XCuIlsr1K2zlM4Odtq9nLaCXGXARpZZiYyG7c6RTYiYcthE+5Uz7xAywLJtr+gX4yrQGRfUD92vc8MglO+LV8VluQKs8nTu8B6YY1gJynf+ASu1CcsKhRNAPpOU1sqX4mcrQ9uI2n9qv7vl5RKfo4+ycRBflyOjSz/pQnGboXuIFCinEUmkjM0CiVk3cxMEujaxX/cvqAfzEHT0X9C7oqQcbVSIPVC1IHzLYelzuohU2M51eQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:09:23.7209
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24b01cf1-f8d6-4c65-2d80-08df510c5c34
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B610.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB997559
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX3HfamWBwAUoO
 tYfIC0UtuMemgfCuZ8Cs5uAW6EskZydvc8EY1lVdQQo06sNgE65yKsknisWuYnkQFIYEbPrijGS
 wHyfd7msVzc8aZq50eb6MM9LDWb1NQs=
X-Proofpoint-ORIG-GUID: 6JiXwbfWMKrbFGPkFXc4At0_TXLDHm7X
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b1115a7 cx=c_pps
 a=ZRTQSBiCf/ik28kxSsFIIQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=gEfo2CItAAAA:8 a=sozttTNsAAAA:8
 a=_c2AxAb1cxvGOhKjQ5YA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX20ruR4B4KqAp
 4LXWnwUll+BDOtv5tSaaN62YLl0W5YSKXhJrnd3F7Eana37QJgbAAhXxusWi8s+/0SRn5sh765B
 QOJheFyv9QIZ4rc1h5JEwtbtaCz5Hl1LJa3zH2ukxu/dAYmysoGUlPI6rUov/Rxqks+EZ9f9r3Z
 NGU7IaV+lhzrOf+FKIK22pq158ManL5v7zQZyt+m2eBHsbC5D57wn3qdOkIvYQsm8sL8nHY6Mj9
 CpS9lenst5Pf0ueEcEIz7O+qrORBNUf4THkF5m1OqjImMC0ocsQshJ+rfhzfQe0ZS9r5z8i+jk7
 AuI879Y338eysqa48GCmYuodk4DTjz/0QEOyYCoOz/QXYE4a9KuWBCst0mjZMMgdnRt8MYI/+jx
 hJJR+4E6aORDIJLpwqBfVGtDZVSy49HGDSRQTHdFfDQ49w9koAa/AuT5rXVoxKyLJiO2mYmtKVr
 lA/9OOkXznXSd8NulEg==
X-Proofpoint-GUID: 6JiXwbfWMKrbFGPkFXc4At0_TXLDHm7X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 adultscore=0 clxscore=1011 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

Add device-tree bindings for the CC33xx family.

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 .../bindings/net/wireless/ti,cc33xx.yaml      | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml b/Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml
new file mode 100644
index 000000000000..cf2c9a0e87c9
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/ti,cc33xx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Texas Instruments CC33xx Wireless LAN Controller
+
+maintainers:
+  - Ramesh Ramalingam <r-ramalingam@ti.com>
+
+description:
+  The CC33xx is a family of IEEE 802.11ax chips from Texas Instruments.
+  These chips must be connected via SDIO and support in-band / out-of-band IRQ.
+
+properties:
+  compatible:
+    oneOf:
+      - const: ti,cc3300
+      - items:
+          - enum:
+              - ti,cc3301
+              - ti,cc3350
+              - ti,cc3351
+          - const: ti,cc3300
+
+  reg:
+    const: 2
+
+  interrupts:
+    description:
+      The out-of-band interrupt line.
+      Can be IRQ_TYPE_EDGE_RISING or IRQ_TYPE_LEVEL_HIGH.
+      If property is omitted, SDIO in-band IRQ will be used.
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@2 {
+            compatible = "ti,cc3300";
+            reg = <2>;
+            interrupts = <19 IRQ_TYPE_EDGE_RISING>;
+        };
+    };
-- 
2.34.1

