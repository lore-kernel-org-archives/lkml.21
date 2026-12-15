Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342796;
	b=EbYJ5zyhEKzZRumtsbW76Pnoe6pyGgagDMOr/zQgLBFNcrTruNPIjAT+0DcxDAVIrNOB
	 3u8wui1oy/qvD0im7EZVS0be4Cn8Wf+j/hXu51DsEPor87iC1y5gQ75C9Jo/czfF6oT5Y
	 MrqAhugvBOnoT7aim29m7/x4JpJCSlfD05gKqrX6M9A6tTaDmJUplG9lD7SGQUCKgujar
	 w1KGXdSMFEm+3UkQqUHYEQiXxEVmY0fA1n190ib8QWtJc2uXopUTHm0EZx2UM40prmtXH
	 6teLvrXHZruYoFdbsqoNV8zxBBVd75GC/E71kSelp6XacbodTASYXQf/dHto+58cUTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342796;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+OTenZrkfC7cV/8ww0sYFyEeWLpvH9IhTmlZBATQW6c=;
	b=tCrq4uWOlbl/8Bw9f9bUDwXV9o2tx9w8NejRHCrQhlnC+LzKQkDvFEBF+L3NKWZvzBoA
	 2+z3RC466GKO7OMic1nT59TxwiIhPQmLEa800AxBoj5n3eWKAW3e4eW4BbjegKMuEVF4P
	 VNVHd2KGSiluC4GJadZx5on779VP8qKTGxuTq73MSA3RaCfBhkJBGC3/N4n/hQk88EnOI
	 yH83bJC309AXupk+18bOzMP78bMksvlv2DZdhijVmrVVvCbiMmzPvhcL8sICuEJ/pWeCt
	 BcN9L4fowS9jzVQRKSW13ATEMAGup4FsMNoEbso+jAX8b88uqN7GPAfLLG6FDBl83aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=m+qB7W1c;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=eQbShHM0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC22606A31D;
	Tue, 15 Dec 2026 13:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=m+qB7W1c;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=eQbShHM0
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1RSx760990;
	Tue, 15 Dec 2026 07:53:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=+OTenZrkfC7cV/8ww0sYFyEeWLpvH9IhTmlZBATQW
	6c=; b=m+qB7W1crxIQO1v7sDG/xYdLEuuXE9S6YCoOC454kbtiAoDU4WsBzdTBt
	t73/F7kZE1V/WNT7fmxxr23BmFkRqKzF5U+eVSrvpjZ3fMi5TehyCITIIDyiAa59
	S18+5q/+ETV/Xr5yWsUxxzkFghhwZuaE0MPUYDv9+aM2uYxeOESM2cHEWJ/Uyi6Q
	QNe1IpbxZBpTRXCVo/VdrjpzUu3cGuZW52hWIkLo18psicbUojp9IJUvFRbPE1wm
	p0xbtw46e8cDeAtwtE/YvyXglqL1efyLP6g9IPoV08haDYO+xoS0Uvm0WVxonoaM
	4rnaAHemaxsIrz+V5emanpBN73H4g==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010021.outbound.protection.outlook.com [52.101.46.21])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7t8da-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:53:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FVReOnK3IfIg3cAtJUlZGRYvdyZuW+UQPFN1nh+s5lZB9Wc+zL5S0JtlfU//iitT05v/EUhvRhNX4A4pDwM2XTxFrGpKDUD103RrN9aN4uP6tQ4W5+sDJZx7QERZ3veCo3KikJJ06ruWMxsIE7qt55+h3sJVkx0+lUJXL3x2izGoApdPdZYMjsXZ2bzMBkDpnkun9VNjrQimdUGTiYwzqrY9bcsfzj+09uDKxDY2COKJf1hmAEc+gv5Ve0/tnY9MbnD+E3JM5NHv6S1cLIHLC4z0RHre6GdbmjAOKsRwQB/+tIh0qjBqANqNVf9NJ84irpwVPHI3WlGrIPIgjlGu4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+OTenZrkfC7cV/8ww0sYFyEeWLpvH9IhTmlZBATQW6c=;
 b=RGH7JOCGiYv6ZVTQWnOmLARiymbHdA2V+pJZlm28xpnNUmaDkFRpQ2HXkWzd7iTySBn9ae6M+Iij5IVI2XRsVEZQ05CReU+8T2lxUksukx4qgKtf8HB7MaEKq7DKQ4TfaO9+JoJ45QmyfpVBd4JlB3/LxSWYtphX7XQbwvjFyXOFzgQffuYIOQzIuD/BOwPmYhdv/Trre9WijZ9941vsX9D4kYN/lR5F79vJ+9kRQSfSb9y50+jEOenF+jxFdEPuTOuC8dbkN4rklp/2snnkeirnQlExp1KRZ0XlcwAX7ufw3g3bFJmnbkvMn2+QZLpXMHKhBrM+mAZ+ZWNgQFn0vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+OTenZrkfC7cV/8ww0sYFyEeWLpvH9IhTmlZBATQW6c=;
 b=eQbShHM0K8vmudV/Q1E+hrEDtTDpWb1lvY964SaRlRD7/5XlSWIVSLEgeBtym34irAYO78PurbXusq3x2yCROr1LmRfx39ojowOtmXlqE/Un4gbmqhnJlfGmRWX8PE0Y3auVpJr3Qb5aqiK13paxxzaYhSGJJnj28C0fEc7XSts=
Received: from BY3PR05CA0048.namprd05.prod.outlook.com (2603:10b6:a03:39b::23)
 by SN4PR10MB5797.namprd10.prod.outlook.com (2603:10b6:806:204::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 13:53:02 +0000
Received: from MW1PEPF0001888D.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::51) by BY3PR05CA0048.outlook.office365.com
 (2603:10b6:a03:39b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Tue, 15
 Dec 2026 13:53:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 MW1PEPF0001888D.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 13:53:00 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:52:08 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:52:08 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 07:52:08 -0600
Received: from moteen-ubuntu-desk.dhcp.ti.com (moteen-ubuntu-desk.dhcp.ti.com [10.24.50.20])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFDplQp2482685;
	Tue, 15 Dec 2026 07:52:03 -0600
From: Moteen Shah <m-shah@ti.com>
To: <conor+dt@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <nm@ti.com>, <ssantosh@kernel.org>
CC: <u-kumar1@ti.com>, <gehariprasath@ti.com>, <m-shah@ti.com>,
        <vigneshr@ti.com>, <afd@ti.com>, <a-limaye@ti.com>,
        <y-abhilashchandra@ti.com>, <johan@kernel.org>, <kees@kernel.org>,
        <jm@ti.com>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v5 3/4] soc: ti: k3-socinfo: Export SoC registration helper
Date: Tue, 15 Dec 2026 19:21:46 +0530
Message-ID: <20261215135147.1094419-4-m-shah@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215135147.1094419-1-m-shah@ti.com>
References: <20261215135147.1094419-1-m-shah@ti.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888D:EE_|SN4PR10MB5797:EE_
X-MS-Office365-Filtering-Correlation-Id: b887e91f-09a7-4e4f-08d0-08df5ab2bb83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|36860700016|1800799024|261021121427099003|261021123027099003|261026140227099003|261022113327099003|261022105027099003|261009221227099003|261009223027099003|3023799007|261026121527099003|18002099003|22082099003|56012099006|261028144727099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gMOqVKw+RBNzQIZMbRxX2loCDYX12NZlD8Nbjhq85jJrSivmmcV7PX7ndNSabkwree9+M6yRWmM14LNVvuH+X5JaZUrWi+yL0/q3pZ+6cNGjU4EuJKVjC+SxlJWw1JvQNO3/ZC142/lEnjKU7l9RbencSFOk90cAdX3e/fs5VI4hKqsGe3VhukvOcSyWuiiDQHLU99gVQasMYtZeOVDAef4+7XjA/6UQ6nL/ZZZAR8fcYd+hiMyD8ynkbOnazG7mSWik6W1NSiFFCNGJcllDXqeSRVZ0k9zYjVNWu+DJut7LByxbjybuW4Nk0xtIXb96XlmGnakus1Icnlm4I88qh3q8eFTpEVXNiiWqanABD+4T7i4wWOAnEtliOT0bmHphZ0EeSSBusxBTuDy/OpBJnJ/v2/OJW624bTBiBQkoTsd76dVQRpJAcImE8kBH/qtkv8ZA2oqA6sQYpEVH2yYkHjQg0r0J6cYixKWpRsAoycjDBlZKJshjVvmnBZZ/B0MmukXxDa0HKQEoxW+y/c2WxYq1KTpUo5hHXcaFniUN3GLqnt8jr5qV4qm2DupS56df6FyrDpYne/tn1DzIWM58TE0XCwNFzRsfDo0BuxWkpHaPIAEgjspqSnJVYLU0FlWnl7oNo+7gPA7GD+7TMsDbUw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(36860700016)(1800799024)(261021121427099003)(261021123027099003)(261026140227099003)(261022113327099003)(261022105027099003)(261009221227099003)(261009223027099003)(3023799007)(261026121527099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2jkiSo23Z2ElwpESim5loVoDWYnJRQsAx4ngo7WQ4XXMEoMbrJxJv0peFfNesjnarZthdaqtAptirueMok+bZXfD+ZiBbnm7H7ZClY9BJ5wMUNfWKkw/cV6Med/57D2rGvk6aGDjy+PahNdXKap2dUrgor6vCzWvw/TXFbkRXi/8YBXxxwp9BpHsHFKwdxxBK0VS6zvhJlrGhikghq76lM8x/ofsSNF7IxYZL0x/Yinmn4C/SJAdKnK3TyeK5PyYYTS9DQRcaRyudt0IMMsnqHZqzjFyccDIQb3f9WrEl1T7GcNKdRV1mNjDCTyw7qlsxZ7cV7WGPGfLnIn4qePDqkoVrtAH+DO5anQU2mm/wocDvIbjjJC++KhG5m0a+r2r6uZRaFf4IMEXIAKQUPCBnufFL1Eun9stP0Erc9T8cS9y3i0xwoA8s3AyEYzEfFoc
X-Exchange-RoutingPolicyChecked:
	FzuaE1trsMVUZ/YOipDl9Somw21xElVHJZW31HPoVA2FSbYb3gFY/qt54zeDGtkqPeSATwAzjk91UWU8bHZALbujRn0ERL7FW3EyykfXHbtYwdKq8w/axfTtj6dzzz0qw8KEuKtkPYP3caxY2QLWVs9BL/bb4fT1FTGBuOoBqqTkM4FHMgqHg72/H9nRXESNTHTwEI3suHdlyzeXeUyWUIF95yT0O/JMo6dl1iYgq6N8gW1011Y9//PsbU95CAxyoAc0l72lPMmflFOBuipD/4D95RyCfvP+FABxfY+UuY9xLXeZe3w8BAUXLhOimH1l1qs+qjbdA01KMfxLHRQCQw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:53:00.5120
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b887e91f-09a7-4e4f-08d0-08df5ab2bb83
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF0001888D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB5797
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX5ceIC314PGps
 NzMDaNeQ+QCMVEOG8adfgvahdPV+/TcqQBlmGhQ+gsxQgQQJ7XeDds5idjR+b/aTb4RA+p8pZ2T
 oOIUz0oWE8kPgBs+XyKZRdb0GPIR0Twr/EEEGTCDfkAS/uNLlrvbfrHfQW73cI5OJBq6c6aMYc9
 po1j0Y2sYTv7HJYhe9Lxhk2Ssf314PQif2Kc2QKFxfrLG0ofqgy1bXglRP/2rHlgipdlsM3a+U1
 uV1GzXT9qntanNUk6ey+uyhTUtDGvx6u/Bu3jPk6suO3UcadLCxzA8Sjap2L8PE/YPAHxPMf3Rl
 3dA6g7F3z2poZgMSo2ZoA32PQriUmzDcSWAtFLOHzVASFKXXzFNH+QnjCiN7i+V+7O6m3/BH3nd
 Evwh6GleIWxq6dD/+al6wMJzCj7ZnHnY2njWp1YW+TlEY8M9QYyn7/PF+2oWza5uj3AnUK0D/hZ
 WmfVsjOMTIZSBDRYSrQ==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b214646 cx=c_pps
 a=ReLZl+GdXdFt35wSL8r9Ug==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=MppJNvndz3xZZ7pgNAYA:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
X-Proofpoint-GUID: N0SKx0xbtUd2hOvz-AHwhuiAjNN8PS3H
X-Proofpoint-ORIG-GUID: N0SKx0xbtUd2hOvz-AHwhuiAjNN8PS3H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX0LZGtCaKsNd1
 atnDyUL504eXnqqZhT2hOOgmy82T2q83lu8AM9UisXquye/0s1AZk2yGKOKTced9YBDheVS3m83
 Cy8anYjKTKOw5DM/+0ow0oPGsGNtpbQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

The k3-socinfo driver reads the JTAG ID through a dedicated MMIO region and
then decodes it and registers the SoC device.

Newer TI SoCs like TDA54 use a different path for accessing the JTAG ID
register, but the decoding of the JTAG ID into the SoC information remains
the same.

Split the decode and registration part out of k3_chipinfo_probe() into
devm_k3_socinfo_register() and export it, so that other drivers can
register the SoC device once they have read the JTAG ID through their own
access path. The registration is managed by the calling device, so callers
need no unregister counterpart.

Signed-off-by: Moteen Shah <m-shah@ti.com>
---
Changes since v4:
- Rename the helper to devm_k3_socinfo_register(), since its registration is
  managed by the calling device.

Changes since v3:
- Add the missing k3-socinfo public header declaring the helper.

Changes since v2:
- Split out the devm related changes into a new patch (see PATCH 2/4).

 drivers/soc/ti/k3-socinfo.c       | 70 ++++++++++++++++++++-----------
 include/linux/soc/ti/k3-socinfo.h | 11 +++++
 2 files changed, 57 insertions(+), 24 deletions(-)
 create mode 100644 include/linux/soc/ti/k3-socinfo.h

diff --git a/drivers/soc/ti/k3-socinfo.c b/drivers/soc/ti/k3-socinfo.c
index 55580dd7e44e2..3fd925b51fdee 100644
--- a/drivers/soc/ti/k3-socinfo.c
+++ b/drivers/soc/ti/k3-socinfo.c
@@ -5,6 +5,8 @@
  * Copyright (C) 2020 Texas Instruments Incorporated - http://www.ti.com
  */
 
+#include <linux/device.h>
+#include <linux/export.h>
 #include <linux/mfd/syscon.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
@@ -12,6 +14,7 @@
 #include <linux/regmap.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/soc/ti/k3-socinfo.h>
 #include <linux/string.h>
 #include <linux/sys_soc.h>
 
@@ -152,43 +155,32 @@ k3_chipinfo_variant_to_sr(struct device *dev, unsigned int partno,
 	return -ENODEV;
 }
 
-static const struct regmap_config k3_chipinfo_regmap_cfg = {
-	.reg_bits = 32,
-	.val_bits = 32,
-	.reg_stride = 4,
-};
-
 static void k3_chipinfo_unregister(void *data)
 {
 	soc_device_unregister(data);
 }
 
-static int k3_chipinfo_probe(struct platform_device *pdev)
+/**
+ * devm_k3_socinfo_register() - Decode a JTAG ID and register the SoC device
+ * @dev: device on whose behalf the SoC device is registered
+ * @jtag_id: raw JTAG ID register value read by the caller
+ *
+ * The registration is managed by @dev: the SoC device is unregistered and its
+ * attributes are released automatically when @dev is unbound, so callers need
+ * no matching unregister call.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int devm_k3_socinfo_register(struct device *dev, u32 jtag_id)
 {
-	struct device_node *node = pdev->dev.of_node;
+	struct device_node *node;
 	struct soc_device_attribute *soc_dev_attr;
-	struct device *dev = &pdev->dev;
 	struct soc_device *soc_dev;
-	struct regmap *regmap;
-	void __iomem *base;
 	u32 partno_id;
 	u32 variant;
-	u32 jtag_id;
 	u32 mfg;
 	int ret;
 
-	base = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(base))
-		return PTR_ERR(base);
-
-	regmap = devm_regmap_init_mmio(dev, base, &k3_chipinfo_regmap_cfg);
-	if (IS_ERR(regmap))
-		return PTR_ERR(regmap);
-
-	ret = regmap_read(regmap, CTRLMMR_WKUP_JTAGID_REG, &jtag_id);
-	if (ret < 0)
-		return ret;
-
 	mfg = (jtag_id & CTRLMMR_WKUP_JTAGID_MFG_MASK) >>
 	       CTRLMMR_WKUP_JTAGID_MFG_SHIFT;
 
@@ -237,6 +229,36 @@ static int k3_chipinfo_probe(struct platform_device *pdev)
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(devm_k3_socinfo_register);
+
+static const struct regmap_config k3_chipinfo_regmap_cfg = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+};
+
+static int k3_chipinfo_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct regmap *regmap;
+	void __iomem *base;
+	u32 jtag_id;
+	int ret;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	regmap = devm_regmap_init_mmio(dev, base, &k3_chipinfo_regmap_cfg);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	ret = regmap_read(regmap, CTRLMMR_WKUP_JTAGID_REG, &jtag_id);
+	if (ret < 0)
+		return ret;
+
+	return devm_k3_socinfo_register(dev, jtag_id);
+}
 
 static const struct of_device_id k3_chipinfo_of_match[] = {
 	{ .compatible = "ti,am654-chipid", },
diff --git a/include/linux/soc/ti/k3-socinfo.h b/include/linux/soc/ti/k3-socinfo.h
new file mode 100644
index 0000000000000..fc361639cf697
--- /dev/null
+++ b/include/linux/soc/ti/k3-socinfo.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __LINUX_SOC_TI_K3_SOCINFO_H__
+#define __LINUX_SOC_TI_K3_SOCINFO_H__
+
+#include <linux/types.h>
+
+struct device;
+
+int devm_k3_socinfo_register(struct device *dev, u32 jtag_id);
+
+#endif /* __LINUX_SOC_TI_K3_SOCINFO_H__ */
-- 
2.34.1

