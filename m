Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225407;
	b=giJtu6yvvkbOrMPPrMsTlJDJCt20uV+LV+eGX3S07aUT0+R7Oojxe2sjQG588oHHIIWp
	 8PU9SotYe/Tq7wlfDy+99fgSHfqnOgMNOjLlP4YXkLWK336wlS+EJ6xUkw/8/HWHxjtE0
	 DlH9qga9jGBOJo8kCBS8KyylxrnckppXdwFI8pjPv47WBRjnd5AHZq99Ec+cQY+KJifpr
	 Pr1S27pSOJGyZOkDa6SpGKGLzFEgRQ8YlZtXdHmSluKW+31H9RAu1M+SmwDFQ5FXKHFFR
	 A2Hq9eoc6dSFPjPWxcp/NBYqS2ovkg8tu99hcEvyI3sk2R7JjNkQ89tmfEUSskL+lcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225407;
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
	bh=F4Y1EwwBLw39XwSG3GVuA6R3lihqOAVD0LvDnYk9yrk=;
	b=kWs5oIbN4F0FevZVbs3DXU4MczkkpoOFdaLY1e1TeV9wRUjbMKReJMnQX5IiCHLEuWV0
	 V4C86zsWZOyPfVZLl6oD6gSYeInMjFDfPGpOtRL+OjIvI45jW1GXNqtjpf+Qrys9JLKYF
	 2MAJKA+R2coJaswTZCRXtb//lSYeG+6Cy0sx79bn+bvWDl1t+GEzjtZGna/n2vYv7/5qe
	 fdlYXymDAztBfwjFrC1QJOeEDYxEm8T3Fwk+d1QLAeGozFOEDr/oL55zdRjXi34eHxGUt
	 5/yG+qNqOphKYi93j4Ql7jQ2+5bGj8aqZvGdllMGxbwi/8vTGD4iWgtSeDeMmMYVT3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=BJuk9ecp;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="DLGbg/CT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BFB606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=BJuk9ecp;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DLGbg/CT
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2FEdhT2935310;
	Wed, 2 Dec 2026 09:29:59 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=F4Y1EwwBLw39XwSG3GVuA6R3lihqOAVD0LvDnYk9y
	rk=; b=BJuk9ecp+DgKWGW2ScaSFSFzRXcWnbinsUi3z/2lw1KJyIcJZScKAnKpU
	vbhL+RI2D3StTxoGX1JvVb/1TRqYqXM9k1FrQSjRu9ClhAITLSKsjej75RYIm6jB
	1UGF7AECrzP3MNjS9B42X43oPLL54sxjX4p7mqKwF80rN6KjU3+v5qB16pdeFtUN
	RjbZrbOoXDbziU7yuvH8wS71pr3VrRlKsvD1KjGzaAzifrlO/BDuhb+6KiXSLRPz
	6TXJfGGXDpe2rlGL2B8Y2vQoVci+G/zEZF9l/mYlcfJt72mYY4iqTyOf8i3wz56q
	pyTR1gHFi5lrwnF/AWz+4FlDhAFug==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013002.outbound.protection.outlook.com [40.107.201.2])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jant702t2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:29:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WYepWndf+4BqyrbQ+ZNSkTkmwrc2TtA7bv8dBF5ziB05ohjS1Vmb4Y6YJGj90Zu41km8bhZEoTGNOAewHFYtMfQluff77dyXiqs3OtxXxuQ+XQ9B2p9DlXU+avt3LjITYmfBfCFu16tSEVHsFl87i6G7Lot1JwdX/5CVvxdBccuyIHNbOeMBEgbpXk6D+caG6XQpb7nKFk+JW7am5lPek4ylJz9bKggIUxeMltVEdoP3dc8AOyaP+YKkizy7Ydi4ufmtubd/BZzX5iICWtcnZPdn0VAn6bYC+mNNZoud4l4N4eRNDU/qrq4K3SFnpDxcAmQ8HDeF/DteyWAfAHxLUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F4Y1EwwBLw39XwSG3GVuA6R3lihqOAVD0LvDnYk9yrk=;
 b=c70AfCLi2km94POviC/lz2/gota7i034anP0ZyBv5RID50qbFXI2wu5r6N8AMJ0K1MXLYYfyqp5R76KKNRh6mpkXQrWkONERbptMV1Tk36Z49Ignx8vJ7hehjymWRygQxS1+e6W3mo8U1hrM6oa7fZ0S5vB61vNwHqVYcWwhGsvNH8PW3u3pYfWeGwEvGXtd8WEVrrGmBfNJQ2S8iZqHSWVOFHxGcCSx2fzrvA+EyWa8XcdoAcY9o1w0WeDihaLVMDDhwUu2pYlwtJxgeJteNEtiLaw7iKFMfJAKqnA+G7WnUB1Raj5LRotdWUVDXTwhmx9E3RItLVVg9Xsm8qoMjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F4Y1EwwBLw39XwSG3GVuA6R3lihqOAVD0LvDnYk9yrk=;
 b=DLGbg/CTFsdsn81DFyDVTamo/oQIc9SgTKhLjXdEz0uh1lFAr7dhrC0q1Ugec9oTBfOJ6kajC9lLCOi1MD/Km9DJ5MHSEnA++WuNokFjq4AFYTdltqyIq/PGyobUB9+EN2eTidt+9fL7XxFMVAJGQB2DRsQ7baQUc+HuFzFwO/E=
Received: from CH2PR14CA0028.namprd14.prod.outlook.com (2603:10b6:610:60::38)
 by BN0PR10MB5062.namprd10.prod.outlook.com (2603:10b6:408:12c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:29:56 +0000
Received: from CH3PEPF0002457F.namprd04.prod.outlook.com
 (2603:10b6:610:60:cafe::95) by CH2PR14CA0028.outlook.office365.com
 (2603:10b6:610:60::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:29:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH3PEPF0002457F.mail.protection.outlook.com (10.167.252.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:29:55 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 09:29:27 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 09:29:27 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 09:29:27 -0600
Received: from [10.249.36.63] ([10.249.36.63])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2FTQNU722987;
	Wed, 2 Dec 2026 09:29:27 -0600
Message-ID: <3ff6b4c4-f1d6-4661-bff6-bafa5c09fe95@ti.com>
Date: Wed, 2 Dec 2026 09:29:26 -0600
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
To: Sebin Francis <sebin.francis@ti.com>, Beleswar Padhi <b-padhi@ti.com>,
        <nm@ti.com>, <kristo@kernel.org>, <ssantosh@kernel.org>,
        <vigneshr@ti.com>, <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-16-b-padhi@ti.com>
 <7191a26a-71b6-4617-8e53-f698a6b46d72@ti.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <7191a26a-71b6-4617-8e53-f698a6b46d72@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457F:EE_|BN0PR10MB5062:EE_
X-MS-Office365-Filtering-Correlation-Id: a6e27b9c-e3cf-4458-2e46-08df50891e36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261009221227099003|4143699003|5023799004|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	Z4x+s4joPfmZ/LIgsfmbLJ4HEsWMOPy1fT1qu3GYXbByOgB/JTyx937HJhFQx/r44lAT/A94cH0eAjVQYjb3thKFcwzSBkKdnhJ6ma+wUR/DDhqY5bCSDSuaG1oC+3I/1Z/NQTQJNzRjjYSLpjEePsZqenFyVa2pds2nPdr+1VDiGmbw0goUF6Ms4lrJhqIfQTlRshWAxl9+PGKfuFVcrVPvhBstha8BfLCF1vB30ywPZe0SUQ0iFU25NYI8LXQmxHeJ5HYH1A33ngXnT3fhaGA1BGRcbRqWm/yaMnoz5M7yjIMmR2HckLAXt4JuSMK/T3JAZmzckvyIkKlsfyt1JJYOVuNZ3TWt6QlIgsWUlaw+B/JVX0JueJirWjUlSNCqSm4F1BiWRhkFJbdtmrN7+dKuzx9rMgL6Jh891eC3ecl+Gedcvuxyey6EFISrt7LNpmOcAXjaDUy5xMhHb1TlqEMrjcPtLfixCD59C085T/Xiko3FKgTN3xaKRuA2y5iGqYMYaZJsewcoMxZqQBJcphQk44qgnFzX0SZFbpbTW+gLA9+tLvuJlWhL20c+teJY12Hntl0+3YxdKLKGFZWSmCBfpNYSiB/c7ohSfBevf8+lkXirnCXdWeomiofXm7UAyFsoE/GLdBe+2eBe0Z6AZA2YEMRwRBNHxSAl+iQ8fFo=
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261009221227099003)(4143699003)(5023799004)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hCYyid7jIe4dMo7P/rXKmTzicBSEOSjHGk4tJ4NJlwS8a8uFHzc+Aa/CqIZ9VT5FGicAezWomQGRw23Uu0xFeDuhHH5+kmZs+LSjYzJKmt5gbOe+u4qLcLGVpNuJLOgF9ta2mgowkRRXkE7bJUSBEF5wdUS4nFGjFOmc8DIPbVQhh9oBijIgrU3XpbS+Lbih1T539NzNP/mQVH5XiqVr8zd/v536uu57znTrnc9Yx8bzZ8O6/FrnP96TxnjMySzvfzwI+v4I3p84fzCRRbyXjQPkEe2tUpOfyqrbizYBXRtKNQIr88Ybq+SEyNpu+cyAH+SEIl0e5nyBnoAcb/7wl0fG6oJHdF6IvZbxR6cqRkII+EQjLqJVGi7Afq9L3NQAt9KMQjI3WkAOhDQlLHjEHletxMgVOvn3YQnP5TAAyQMbxZm8Nt1/PnZ57Ed5Q8WM
X-Exchange-RoutingPolicyChecked:
	NJlbA7UaqEY9LwNhB71DOm2oKvpLikUPQxA9aRedP1fTCy8bvsTmgcP31ja2mFKfZUajdEr8lMA1tkonU6kVf/vca8Dd5U6CWEMCg5kDZMPEty+mA01ww5RLxhWu4+TRfhnRt5krP09y0e2JZNOPFJPUt04ybHHl8GNQBKjcsHqfHmCBcy5rjFT7/GHAo4Ut6fhta/K7x+RMLwZAtpd9PG2y3ajMuN+TLRo7t8POCh07+keiaxHIgZcFfhv/CIc4CxJJ2moXeUGGxY86XVZ7eE8XCP4qLO6eKGpKt/CnYK7Zo4Y+mHbmiggDn0Gzly2DcZR2chhy++n5BmMvuLuCZg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:29:55.6444
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6e27b9c-e3cf-4458-2e46-08df50891e36
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5062
X-Proofpoint-GUID: TgfWya1RM184Pl1AoUx9-BINtr7mUZ6r
X-Authority-Analysis: v=2.4 cv=YJIKWhGx c=1 sm=1 tr=0 ts=6b103977 cx=c_pps
 a=uYXQfM3GD41LpGGBCGkGnQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=5qrTe0ukoJuM3-gSjtEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfXzdKmap9T3fpN
 A+o9oahnoFwJsHAhFXTAaPSvMQzqSPaeUCcyPRYNgV8UpccGR+TlkduCdKLKeq6eHjParpxFeek
 HP3lnh/qc5ID3XYGB7k1kmiY3tjTRrg=
X-Proofpoint-ORIG-GUID: TgfWya1RM184Pl1AoUx9-BINtr7mUZ6r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX68l/PwI8+V52
 7JoXtHK+5iGQv0WJzlJWVEl1qHpHy8M2wgAbx8B+LhBkFeRpjS5KLcrFHuXq8Cg2PO1U5E8oJ8M
 nsm0vqK8GD+cM34lCZCCd6Nc9CNfzybedCdqkLEh7RoSfXd9atYOFwMncyvqi3CTwnUs/juzt+E
 FKkwwH0XkStAJRQEasq8Y1THu2DRFkkRTDqRfeImOcOaYPAIk/eaL0TQbze5JuXGQ38POmxN2uG
 Dn6J0VesC9yH0jQ3hfqUlLihtJUDkExOM5EHa/xB754f57DdkNWYYzUOUfjYez6/ICi9AUUswdb
 6Sw8zVG3dcZkPh8BHzu7qeCQgBwVnPHQweYvNgBigu/nnjg8BIivHTpYokaTYyGNVjcME4zWjdp
 mvezbFPXCb6IcwFvyKIdSdqJ2pOYxvijeJWeouzTRxkF8OuNWW3eKKx+zrc4UfNrWLnCdDj4KDX
 T3du6Uu52b3xCx3+Vqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 spamscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020061

On 12/2/26 6:55 AM, Sebin Francis wrote:
> Hi Beleswar,
> 
> On 29/10/26 23:41, Beleswar Padhi wrote:
>> The suspend/resume hooks invoke ti_sci_cmd_set_latency_constraint() and
>> ti_sci_msg_cmd_lpm_wake_reason() functions directly. These functions are
>> already exposed via pmops function pointers and pmops is available by
>> the time suspend/resume hooks are executed. Therefore, switch to using
>> the pmops function pointers instead of directly invoking the functions.
>> This also helps in a cleanup later.
>>
>> Since commit 60357991f6b9 ("firmware: ti_sci: Introduce Power Management
>> Ops"), pmops->lpm_wake_reason is only populated when the firmware
>> reports MSG_FLAG_CAPS_LPM_DM_MANAGED, but the resume hook bypassed that
>> by calling ti_sci_msg_cmd_lpm_wake_reason() unconditionally. Guard the
>> call with the same fw_caps check which should be the correct behaviour.
> 
> This assumption is wrong, ti_sci_msg_cmd_lpm_wake_reason message is used
> even both ̌MSG_FLAG_CAPS_LPM_DM_MANAGED and MSG_FLAG_CAPS_LPM_BOARDCFG_MANAGED, I think that's why its kept without guard
> 


Are you saying the TI_SCI_MSG_LPM_WAKE_REASON API is also available
when MSG_FLAG_CAPS_LPM_BOARDCFG_MANAGED is set? In that case then
we should fix the pmops->lpm_wake_reason setup as currently it is
conditional only on MSG_FLAG_CAPS_LPM_DM_MANAGED. Then in this
patch we could just check if `pmops->lpm_wake_reason` is not NULL
before calling it.

Andrew


> Sebin
> 
>>
>> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
>> Reviewed-by: Kendall Willis <k-willis@ti.com>
>> ---
>> v3: Changelog:
>> 1. Carried R/B tag from Kendall.
>>
>> Link to v2:
>> https://lore.kernel.org/all/20260930160607.2674980-16-b-padhi@ti.com/
>>
>> v2: Changelog:
>> 1. None to this patch.
>>
>> Link to v1:
>> https://lore.kernel.org/all/20260929201746.4078803-16-b-padhi@ti.com/
>>
>>   drivers/firmware/ti_sci.c | 21 +++++++++++++--------
>>   1 file changed, 13 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/firmware/ti_sci.c b/drivers/firmware/ti_sci.c
>> index d22686f9346ea..5d3151571ac33 100644
>> --- a/drivers/firmware/ti_sci.c
>> +++ b/drivers/firmware/ti_sci.c
>> @@ -3154,6 +3154,7 @@ static int ti_sci_suspend(struct device *dev)
>>   {
>>       struct ti_sci_info *info = dev_get_drvdata(dev);
>>       struct device *cpu_dev, *cpu_dev_max = NULL;
>> +    struct ti_sci_pm_ops *pmops = &info->handle.ops.pm_ops;
>>       s32 val, cpu_lat = 0;
>>       u16 cpu_lat_ms;
>>       int i, ret;
>> @@ -3175,9 +3176,9 @@ static int ti_sci_suspend(struct device *dev)
>>               cpu_lat_ms = cpu_lat / USEC_PER_MSEC;
>>               dev_dbg(cpu_dev_max, "%s: sending max CPU latency=%u ms\n", __func__,
>>                   cpu_lat_ms);
>> -            ret = ti_sci_cmd_set_latency_constraint(&info->handle,
>> -                                cpu_lat_ms,
>> -                                TISCI_MSG_CONSTRAINT_SET);
>> +            ret = pmops->set_latency_constraint(&info->handle,
>> +                                cpu_lat_ms,
>> +                                TISCI_MSG_CONSTRAINT_SET);
>>               if (ret)
>>                   return ret;
>>           }
>> @@ -3209,6 +3210,7 @@ static int ti_sci_resume_noirq(struct device *dev)
>>       struct ti_sci_info *info = dev_get_drvdata(dev);
>>       struct ti_sci_msg_req_manage_irq *irq_desc;
>>       struct ti_sci_irq *irq;
>> +    struct ti_sci_pm_ops *pmops = &info->handle.ops.pm_ops;
>>       struct hlist_node *tmp_node;
>>       int ret = 0, err = 0, i;
>>       u32 source;
>> @@ -3262,11 +3264,14 @@ static int ti_sci_resume_noirq(struct device *dev)
>>           break;
>>       }
>> -    ret = ti_sci_msg_cmd_lpm_wake_reason(&info->handle, &source, &time, &pin, &mode);
>> -    /* Do not fail to resume on error as the wake reason is not critical */
>> -    if (!ret)
>> -        dev_info(dev, "ti_sci: wakeup source:0x%x, pin:0x%x, mode:0x%x\n",
>> -             source, pin, mode);
>> +    if (info->fw_caps & MSG_FLAG_CAPS_LPM_DM_MANAGED) {
>> +        ret = pmops->lpm_wake_reason(&info->handle, &source, &time, &pin,
>> +                         &mode);
>> +        /* Do not fail to resume on error as the wake reason is not critical */
>> +        if (!ret)
>> +            dev_info(dev, "ti_sci: wakeup source:0x%x, pin:0x%x, mode:0x%x\n",
>> +                 source, pin, mode);
>> +    }
>>       return err;
>>   }

