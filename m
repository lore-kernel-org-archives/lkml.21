Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224011;
	b=Un+HqX8769r3lN6SCntA20Hth+MuP4vU2+ywgVnDKNgGXl91+70p5SPLYf9UfntAFPuu
	 wn2abyqCrLtn5A2OtqLdPD7HzbZa7/BabaWbVgZ5cvE5AwsZfs9h4q2kMV+Hqms4WSQBf
	 69ea/dsLeZaxjKLBYTkqJHsRnaZpb4EOAKBTw+6mn0ORG4Bv9ckQNOkvN3U9bJ0zCqLQI
	 NVCH825m55aR9Js1FDTEtgXIW8ERc5Yv8uq8tq/59+cZfAx7s6KuMsr1HbgGZ50DkG9ka
	 dA8xZCyHM+TA0KxxhD73FbDnKrUBZVu6UhaztzjL8/KDI2fGlykC0z+jq/LRN99LqCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224011;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4Sg5tRYUDa7Khyi+x1SvOTIOz3RmGLRpZVC5bmZ+LsI=;
	b=VdHC90PMMUTQj8XTjVRybr2Poimlw7tfNuyxh1NYbMY/GA1+dJf7b4LJgJSI1D3Xta7E
	 IRmWffnAz8UmuF50N/xWY8d67HWlmqBQp2I6OhCYSB540FlrYgchTnvmgBpuVdcDnfwgH
	 l8qR1uLOBZ3X5Fc07/0+0SpUXIH93yUxgWm2E0k5C37u3hB0qDtfNunJMlvClseaqv0dM
	 EGYAduHnNCKFBt8gBulVZVz6CCdL08e6BKfJB4r3AHQ3Yqrs4cgvuJHSG3O0hmvTnLrP0
	 wAYTXdODoYBqj2VVY9GRi+KzFn3z2pKhYsLLH7SOSe0UurijS8O3IrHXzays4jxO9VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NxhABKbU;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WMO8Ze2l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4F3606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NxhABKbU;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WMO8Ze2l
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERhMC2842837;
	Wed, 2 Dec 2026 09:06:42 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=4Sg5tRYUDa7Khyi+x1SvOTIOz3RmGLRpZVC5bmZ+L
	sI=; b=NxhABKbUKBHDntPzyVncnSuQceFHgWyY9YMhXWc4c04j4PjSltxOpYl2L
	xU9kYtF+i7oqtA8cNJJ54z2gEt7ptVvXh+fMAhX3CX4OEAj7dzsjQQPln2BEjrJx
	ZIhTQgB2O2tG7reUNON571N0jzyFHVr5ArULaCjEPsX1Za4ne1konN/ChMnEbvmU
	A30J+zqbgr5XUGt60mL6r06fiA7x3RPRJ/VUzvjsCMcUjhdyAlWBwPsppUddEGhb
	2VLIog/y0OPq2Fp/d9v2glf7F6236cTXaC4E+7/JKdPNfCcljNl8iv4GEWXg5FFi
	VubiftSW7Lb+EoPzMCtGUThACz/JQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010063.outbound.protection.outlook.com [52.101.193.63])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jac6gb8fw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:06:42 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EOz5ngxdi4SpuvKX/gn7EsJIz0u7uW26fc2mFXZTzyNLd7MkuaCXnHp21MqI/iOKZpkiDoGiCdlyAPNYWpsS8h3k7TRlMJE2NlhKeBdRfrAqefb5qIdm2EVH4HiLNdP0kgMKq0ROMGwAXZ/akfby14HzTEjBDIbWOblpr/6Knha/RJOs2FJ9cfBDSjT7iIV7ZrLcgB0kFQz/J2DVmA+6hmzxpagUMofPA7iz0bJwarjLsGJYkw1HA7I3ZBVKu1cTD8PcpxQbC7t4wRxu2WLY8m/M4zJlXAcveKCx34FgczUvIHXYC5mNbP9dYuYIiEgmKREaLex3ETbfucUq3/fBQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Sg5tRYUDa7Khyi+x1SvOTIOz3RmGLRpZVC5bmZ+LsI=;
 b=gowl4VnAc5xYyhFqrZAgc9m9ZVUH2GLmDkqrvMY8szLFNB9l+9ZX270R4LfAgpppMhQ4D7LzuAb6hNq7Zxtuop3YiIkwvMjpQF4DuG6nUXHd0KCUX542olJhKFVcwDREucfnaFFy/EWoK3PtzQVk5HYowvvhixCOpZP4dYlvUpx+EhZLEMQqSESNYYesy/z3M6yWGr3KmHFbtbd/O0tUw/k2PK9EL9m7N7y24DPA2NlP5Xr2itnEUGKOVpNyzfXPtLnVb9b1CZx5/xaQt2e49F3Tpy6wdXgj07IHl0FESnivsZq5NSaxI/oEaYbZPzRW1ViBTk8PYF+ygHQIYnFfyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Sg5tRYUDa7Khyi+x1SvOTIOz3RmGLRpZVC5bmZ+LsI=;
 b=WMO8Ze2lpColwKYwWNUqlsw3imq/Br4emyzPvpVamPASaBx+Wx2gb+BiH0Qqfh5/uqLMbxMaz/89N4h0ck6luwfQrJmuHBU+HAeLCRA+uL1dD1z549EF2Mr5i2DBAEhD+iEYECbbj32uo+HzukGBuYxrGML6rWSMmmREtxXu6eE=
Received: from CH0PR03CA0218.namprd03.prod.outlook.com (2603:10b6:610:e7::13)
 by SA6PR10MB8109.namprd10.prod.outlook.com (2603:10b6:806:436::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:06:30 +0000
Received: from BL2PEPF000352D0.namprd02.prod.outlook.com
 (2603:10b6:610:e7:cafe::22) by CH0PR03CA0218.outlook.office365.com
 (2603:10b6:610:e7::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:06:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BL2PEPF000352D0.mail.protection.outlook.com (10.167.249.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:06:28 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 09:05:49 -0600
Received: from DLEE207.ent.ti.com (157.170.170.95) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 09:05:49 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 09:05:49 -0600
Received: from [10.249.36.63] ([10.249.36.63])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2F5mdc1637144;
	Wed, 2 Dec 2026 09:05:49 -0600
Message-ID: <375c5119-7078-4c0f-8c81-5d873887441f@ti.com>
Date: Wed, 2 Dec 2026 09:05:48 -0600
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
To: Sebin Francis <sebin.francis@ti.com>, Beleswar Padhi <b-padhi@ti.com>,
        <nm@ti.com>, <kristo@kernel.org>, <ssantosh@kernel.org>,
        <vigneshr@ti.com>, <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        Praneeth Bajjuri <praneeth@ti.com>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-9-b-padhi@ti.com>
 <7d3e9a7b-125f-493e-89ad-1c9142de5576@ti.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <7d3e9a7b-125f-493e-89ad-1c9142de5576@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D0:EE_|SA6PR10MB8109:EE_
X-MS-Office365-Filtering-Correlation-Id: be44f8d7-ed36-47e7-7d55-08df5085d7a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|4143699003|6133799003|18002099003|22082099003|13003099007|10067099003|56012099006|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	2rjQki5ER7wPzD1EeSOIKl7qbeu7v82HfCUcDuXdgIDm59Xuj5HkxDRgxnYlis2t21irVGHOZ2n8Qy7E0q/AM267zYobm7ck/pcoQj62wb5K3IEVEgvZNEAsAn/XEC2cGPfC/0TeytuB4guUtftxTwSgpiZ58YnRA1wGZQqh4kEvWDDyEd2926Vd5JuzTENqEAfR7QlEMvpuQqROZpEV+P8+UbwOhlXvSySNgtbtBL83L2PfRHS+IRC1OvzSA80LYT6prhLJk24SKb9TyALj6e+nSVLxcWdbFGOdaoG3SuMrsdQeqnScOlP9O0+P9xVFyVzHHIjzX9l3dO8hgxuB2haMYpOCSRyYOq+Tawi/zx7VU/kK4h7TFJVjvw9Y0n9uB2XBKsriJIa6TP6jBwejATTzKgLn39XWKnSqV3PdINbBkzoE1yeodL5OwQvwkYNLlBC4s9N2w+QXdx/ZN3cmLgXK2w7Lk/lR7qx4r1F2rFZwj9XFs9NnQBtckhxq61KkAlr/HrrWMVaQ3s7bDVe8InaO5F0tmagKxee/jR5SQ0QsIOHJpnuPqurQyMh9T/9mJf1QfuGEXCchBde58/t1WvX49YWQ0JMbnUvTHW2zVlGGNHOAt/wmNJPEt1xluAnXuxVSJFEJz5sUh3q6NA3WtYXWC3ZMZ+59PlZSRecJMj8=
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1+Jt3ostPQbYY0FwdCqi4LaHuH3Ho5M2ECY56lxY8/+eKFRZQZOUGQkuP/S7oT3xrLrYLE+X54cyP9rY6Fu0bccOZWi+i3Wg4t2fDkNRetDk7ZcqDkGdCn5d7DBU8LknB60d1a6xTZoaiuM9zx3WbY9V/VcXmCt+wBR5+V3y8TlvPQh3mn4jOI5rdMll8JeVYpTjl1V3901kdU1e25OTTpviIN0Sd+kZrcsdGnceq9tHPviGPU0+Qr7oIedpcFdrVQNl6NXFfIoF1RnydCHDhhTnxYtcnBKdB/0SP+O/T43BtMoisRwE8buOq1Rq3RG6S/8xmdUwYJpU4IVnnIUcmbScMsm6jNHvccxPbtcGl3v75TPvQK6ywxqY1exLJRLvhZAuJ1TlVAYMicjPVY+KGrXMQ5tLBK1B71/i5TAKqUjzJ53pYro0g/sF0+U65rz2
X-Exchange-RoutingPolicyChecked:
	jf8rXTZiRy4PnMjpn+ykGNE/ZZTGEjlHQR6SKvwPMuHOLUq0GvsvmulAkDq2lKVQf254we680EBREdf+6RTTxPRuc96CRqlP3opqZVJtfeh0MF1XPARKlWhrCHbjl+YivbI8EWtYtlUkQHrG2TMSLWYGK8mdZcshKOKdXJPthCLPMGxtyYA1bV6AjTFIP94DVK4EXDvrl9IqOxLzM8TUgPXgNvdLV9GR5G9VHeddaCyQM5DITsvsRWp9EyjWrirnYqbFIbzAWti/jysaBOvRYu6mXzELB2SmKcM4xz5MO0Wx1kQ1d/4crTJLv/i7v82VScoNo1q2v015T2JIUJFLNQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:06:28.7436
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be44f8d7-ed36-47e7-7d55-08df5085d7a4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR10MB8109
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXw1ZpNpZES2yr
 zYHTEwNCDheKh/YbqFmN1+BEDXdHI6G+3hCoC+uBn5+6Aj+uZ5quN3WEDxDwg/La89jR1QD89kF
 qvSXLoYFBa6iWeumZHAVqUf8EsJkz10=
X-Authority-Analysis: v=2.4 cv=OvzaWC/t c=1 sm=1 tr=0 ts=6b103402 cx=c_pps
 a=FmVrivm6CVS+kYk2MGmjxQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=9hIogg1wvs0hhk0fKsYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: N2DLJFhW0lbITHs52bTAvEO8IgPpoX8C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX/I+yB5LoGev3
 /LE1sjSHGNJz9nN8ejkUrxnfEjX6v8UohoM9x9WwaqQTlnGtlLNx4cBHrSCvKy5B8fGMbW5fv+l
 hV339kKoOe9n1N4J964yzlsZnwBvmORUX2A2wzXp7+0EaprZSH83L1NaMZu3MSGim147ZHxEcmm
 IRi3pKLp6tTpASdEM0KzRegu7/U29kfiEOX4b8ZEsDkSbJSs8oy2UHP6VZPcXM3WLHjQPyhWhkG
 jN78y4T0RzBMKDSVYeFwBTiWavMMt2q0bfecoNphhQxGr64G60jVLV+zbF92uGzIe3b7EpexCQB
 dI7+H/LF1obadeKUfoQNMEtdhRNTZp+FE9J0UhJ2hXUbDiczghK2z7p6jzcUbv25yF7qfS3f6Mk
 opXbTWpRxCLDIKfENHNu5dhXoW/OfFca9wM+cB9nfxPBNwJBB5UVMDSI3+SlIg7bFTEIDwpelyg
 +uKu/d+XTWerXt349xA==
X-Proofpoint-ORIG-GUID: N2DLJFhW0lbITHs52bTAvEO8IgPpoX8C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020060

On 12/2/26 8:17 AM, Sebin Francis wrote:
> Hi Beleswar,
> 
> On 29/10/26 23:41, Beleswar Padhi wrote:
>> From: Andrew Davis <afd@ti.com>
>>
>> In each TI-SCI message function we allocate a xfer struct and use
>> it to perform a message transfer. There is now no reason to do these
>> in two steps. Instead make the ti_sci_do_xfer() function do the
>> allocation internally. That function already does the xfer free so
>> it make sense to have it also do the allocation. This reduces the
>> complexity of all the individual message functions.
>>
> 
> The error check that you are removing `if (IS_ERR(handle))` is not done for all ti_sci* functions, is it intentional?
> 

We don't remove `if (IS_ERR(handle))` in this patch, was this comment meant
for patch [9/22]?

If so then, yes that is intentional, the functions that keep the `handle`
check all use the handle in their function body (to get `dev` to print
a warning message on failure). For the rest of the functions that
don't use `handle` directly the check is dropped.

Andrew

> Functions like ti_sci_msg_cmd_lpm_wake_reason, ti_sci_msg_cmd_query_fw_caps
> 
> Sebin
> 
>> Signed-off-by: Andrew Davis <afd@ti.com>
>> Co-developed-by: Beleswar Padhi <b-padhi@ti.com>
>> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
>> ---
>> v3: Changelog:
>> 1. None to this patch.
>>
>> Link to v2:
>> https://lore.kernel.org/all/20260930160607.2674980-9-b-padhi@ti.com/
>>
>> v2: Changelog:
>> 1. None to this patch.
>>
>> Link to v1:
>> https://lore.kernel.org/all/20260929201746.4078803-9-b-padhi@ti.com/
>>
>>   drivers/firmware/ti_sci.c | 487 +++++++++++++-------------------------
>>   1 file changed, 170 insertions(+), 317 deletions(-)
>>
> 
> ---
> 

