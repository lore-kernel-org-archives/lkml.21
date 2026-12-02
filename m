Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796216169;
	b=I7hlbiP41iAstllht98S4b5BamOic+r4/C3imZy4dmVx8NfqzWkZZeHsRhJW0zu+GJl/
	 5ALeG/dNfPI/fLo3VbL9+n8AymZZ0sdt7YexrogQbGlxZ4wW5iC5neJ8ToEGgVsgykJ9N
	 O6Vf3gJXHuYTyAwVLdZ8eecBvfJfXb2tka4J5YegdtSAuUmMRHUZk6bdXEbumPebQZP0+
	 W2DnzDjFZbJLK+1/sDblUQPzvoRAArbV7gLAV4ZfntGeh3C3uHhAId8M+JABccbsBnyKM
	 Z+PK8EjDs8iXt/v4z3f8lWU6Z8I9A2V1TY4Tri5+nDAukkjZqEOznHyOuNH1jzMcSSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216169;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3DOhR633qOyUeUlTl5mnmL5XZ1mipHnS8XJMJBCGxW8=;
	b=3Nsqv8fJ9A74rMSd1MQMXSG8RVctWYVBjwwbKqeQvsBsESNkmyGkV4ASj/Ahd1E1iBxf
	 fw9ydDgVpjhaluY6661g1fXDLluEb4OHaKv+1eDy1lsv+WAe0BYM/iURhaovDJcf7KqxW
	 AqssmDNzhLD37CYpayU0/CjnOWOe5cBQPzYgvqe6smpMxQyhlq8scz8TL4Kz+GSL1hB1a
	 SKkjTiZtcAjGDhugOUILPba4Z/lw5P5ah8ngXrzpKIm+CKcAw+4lTAlX0Wn6tHVqnkXSl
	 +NMxp24RHh3Whrpy4ldSp63zxhYB5L3x+1alTbS7bBohgM9Qhrs4rUWMYFQBS8lRgBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Cs5b3ysH;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=H1Oy+S7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42A3606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A42A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Cs5b3ysH;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=H1Oy+S7U
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B29I6q83074065;
	Wed, 2 Dec 2026 06:55:48 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=3DOhR633qOyUeUlTl5mnmL5XZ1mipHnS8XJMJBCGx
	W8=; b=Cs5b3ysHzpO1lTHVp0xrdYM/9zyZZ3nKYEwkyWJZy5sdfOl23TQjIkr5o
	uQvCWgEIa5vLH7myInEpubX9dVQ/B4LSmsKDmEjnOm4XexsU8QBJ4Zpc2XhHlKpN
	EP2y1WU6X+R5ZFVKnk3EbGQs3NB0HBPnqU2IPDBxqvz0OAZhEgql/OCUK7fKkL0S
	3E3lK/kNzHxi8r3S3xA8LM1iNsfSmsx+0bMl8jmh9xWTaxWCGgdg+LzjgstDOzSt
	MswzhSQjDDVk3qlErpV+cdSBbCbMDLxV0fVe3By8ucdV9G2Hzpl9p75p0K92qGSt
	dOcyE6vL1gg5dRrDmOXsLkkgclS5A==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012022.outbound.protection.outlook.com [40.107.200.22])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jagk30wmm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:55:48 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nW6KYziljn9jedRHYz+8NqPEykS/+etrWwKfxZYIpRN13G7cB6pctc3P7E9KTcr2amb/ktccQPHqZa1aFTOEYXxM8kXJQHShoLtFpLnvQ/JPcsMjgruhyjAD6Bt/Z6JUxep3FBXdW+veUhwjl7QEGpM5r1YY9hq4dklMem4k/p8kAKlDSdojBoXVogG/5KQSng+v02z5hsyMaJZ9J+y3QcBRVXTUwudWzFCSHx98lasouQuBOuXD9nBJgx7vi4TZcc9a4o9PL95fKkTG7jCD9z5Z+TLnPBfln8OJpC7wlqa57C3+VgbAI3lOlHc7ni1+osjzmNLpr0ZN9jcFgD0POQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3DOhR633qOyUeUlTl5mnmL5XZ1mipHnS8XJMJBCGxW8=;
 b=vt5NzEq0qq8lPsoQqOcJN+et6CppiSLFTyJJOmYNvGFi/Zj2YkA3cdOLk/HClJ0kk37tHHAdqCCkwGkqki9rgrYXEv5u6VlRuvQIvQh0IG0zvostaDy7myPxuVYP3wiGVD4koGA1oSSo3Wop2/EumyiszvWnaKOf7Os3C8xMMzOWtfkcfuFFa5Ps56quhBX2z7xO+Ttf0We+pDxTOW7Del1Ac6u2ozKGVoLiW3SIKN4RQLulLtuNT0rOz2eR0VBYBiofEBkQG09R/wg8x36I/4iO9k1IhmjVnz2J6F9jhQmHhmGRb0QkfO43xR8UgeuRNKdnqJUla9Fi/9aWZU6lnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3DOhR633qOyUeUlTl5mnmL5XZ1mipHnS8XJMJBCGxW8=;
 b=H1Oy+S7U5Jsf0CmhcE/c3VCn3v4dpFs8QGaQt55X5djyGT9W0JzS/Dbogi0trcwD5KNzfBAcbQn9FaHMNVOLtRLP5XbCql7GM+9LqQnOmPXaqzHFCX5xSeSm7KiCRVfUCRQoFEO3j5L4aKPo6Pk1QWvwKq8SBOZtJz8gWSTVIVk=
Received: from BY3PR05CA0055.namprd05.prod.outlook.com (2603:10b6:a03:39b::30)
 by IA1PR10MB7488.namprd10.prod.outlook.com (2603:10b6:208:44f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:55:44 +0000
Received: from SJ1PEPF00002311.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::39) by BY3PR05CA0055.outlook.office365.com
 (2603:10b6:a03:39b::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Wed, 2
 Dec 2026 12:55:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF00002311.mail.protection.outlook.com (10.167.242.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:55:41 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 06:55:29 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 06:55:29 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 06:55:29 -0600
Received: from [10.24.50.209] (uda0490799.dhcp.ti.com [10.24.50.209])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2CtQ3O1434110;
	Wed, 2 Dec 2026 06:55:26 -0600
Message-ID: <7191a26a-71b6-4617-8e53-f698a6b46d72@ti.com>
Date: Wed, 2 Dec 2026 18:25:25 +0530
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
To: Beleswar Padhi <b-padhi@ti.com>, <nm@ti.com>, <kristo@kernel.org>,
        <ssantosh@kernel.org>, <afd@ti.com>, <vigneshr@ti.com>,
        <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-16-b-padhi@ti.com>
Content-Language: en-US
From: Sebin Francis <sebin.francis@ti.com>
In-Reply-To: <20261029181147.266771-16-b-padhi@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002311:EE_|IA1PR10MB7488:EE_
X-MS-Office365-Filtering-Correlation-Id: beac79fa-c756-443f-f663-08df5073924a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|261026121527099003|10067099003|5023799004|56012099006|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261009221227099003|261028144727099003|261022105027099003|261026140227099003|261022113327099003|261022075727099003|6133799003|4143699003|18002099003|22082099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	egQB/IA8boOz74PUKxMHCZBB0ItshnEzP03RkFQ83Y7kDbcpB/Cr9o2oGXrQKF78KSdgc02aOb/qxPze3NkNaDcPCIwQBaEjtPs/fq3+a6LDj10t2cGi/Y8V0QQRwsf22b2Na0P5M/6yLLiJz5HyG/ajOZDG/Hbk1rDjwrfXve20ss48KYFsf3msFwp3Ef5K68gNRU1GAQ7tKTE6bIFWpNfQxS7BJ96dUUzPzOBOorjzq+pYIcDy+QJAMXo1MZ3wWaG5p5QD/QV1LNVJU0z+Xx7DeTmYe5fv1tjzZpBpcgCD7KX5y4v/YtjCOLUgYK6G2L9Joy7WJ5bG4vm/tW6G0WqU9rZO/X6Bc26wF5j7lIIOvOcR35ZRveWkUtgGTN0Zvarnl8k2gmpEbvZqN5YGBiFlH10ZZOK7NWFLF5kz+0yl9kXFORlSKT8NMNn5CbVguEd3wvrWWmLqvL0yuxKFr68g07g1ouST86ytchA3Y4/tXO2FYZYyIXb+PSe6IUGWRncEac08IGxMheHi8844qxZC5cHbevNXDY+pGXx/Po75sL+Pb/82JdJJutKqjqRx2weuTIgJGI0FITWt5+Thtgchc1bMc0wW/s8xCb5jhilNdtdXmXvI7lKlf93nbs2GsHRWh1DxOKP4AU6eeamyhGjwPlvQj4KydlcnvLi6ioE=
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(261026121527099003)(10067099003)(5023799004)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261009221227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022113327099003)(261022075727099003)(6133799003)(4143699003)(18002099003)(22082099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lxsqNAQsVBM7xJE/qMw+WGEfsIe1KHFXHCJiTagt+S+smV3nasVk54qSQU100skPLidkkTzlpMXzgwOv0mjMbFvpiDogeIQiIZDKZv0eMbVnHrHwWA/ZbKNkzLyHdqdkZvDLuTYOqxxhRHK7HQiS7IAKzABEZxtV4ztMX2H3RS/szZ7bVp2h5tz5DEYgS+Y7Icyeqb2Vd+k82/5auTgJq5TOw8pxVpcFyrfXTceGIgTfghFYzTGi3NyKNO8KXrHnalXcMHOu9vFadFU4r8OGRON7W5msYn6wtkt6WVhvsgYYIHnG4Q14xPRtyf3P3j9RyHRMCRpQn4f03jM/8v6HpASb44JoXiiKOCnZk4VVsM85F1diiv6l63Fm7HB9F2ukDDiMCMR0ZaIT4p3qhQloWc3IMBcO6rdN1y/LXou+yJMT6TzO4RYxZhppCycjgg/Z
X-Exchange-RoutingPolicyChecked:
	lQr6GQcYNEGUs1xJfw3Lj77UFEglzk+00HIArGVA4tc+48pv4NIRWPhTYJ73Yh3/Ak7i3IbNRKJal24VPVimB4CWAAvTfQQ2lzch9/cVbeuXazd6XABlcEXLMpt0eShuH1e4xzTyjdrIvKhcEwbWNBRwmTgt46GaOuDf0ffdZTdVzhVWYa0N1FBjcPmUza3uy6Md/E7MNTWFjwwoZgcsK8Q7Q7XRU/G8NRAH9BaUUmSTSwJvYa3Wi9uNlko5Nx26sNBu0qXAs/ddZM2sHpgA2qC3y4lDHnd9DMBjb3mv7vdtmKibz3Twa0h/iDSbFu/Uc5GqSUDOnbZSfcAg5QkACg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:55:41.4520
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: beac79fa-c756-443f-f663-08df5073924a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002311.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7488
X-Proofpoint-ORIG-GUID: l6a5YR_7OVfDCdR22guZcNcFJginXpmQ
X-Proofpoint-GUID: l6a5YR_7OVfDCdR22guZcNcFJginXpmQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX52lFnL29u2sp
 jXCdiTh8wAZRcANH+7ge6IQu2sCKKeEx+AyXMBlnzX9QfnJ5Lo/kii5vhOQmChij/jGg0An56Zo
 oT7gbrD2VfKCdmX8mXy6vRpJ3dpglJ9m2adNoWhSLO7dMYmjIZoNGXLmYXcp3W8JuEu/AJApo6f
 5bPLzJ1AEsubObuTq0eNRp1CQfCNbtD0pxRFxklNIcq3In6RDtkrcexr+fwCEDb3Ir4HdUrVt8O
 7KLCx8I7KkcDInNnvBhiaqyJY1mI6+t3e+eDa+qaC7LwmNnJyQdzJc2HNg3TWMN0lkoOrNVX3Mz
 xOZMYAz9B08wWB9WZKMqzC1fm9DbhT7VV8y4PQ/3PCei3lMxUG7knONIg78DWFUnKKMW9CrlNe6
 xEZwzjPDF+V0JiUlMDJEu0dAR1d9fEotIqQ0EDXS9hxVbNudMwx1dLsiSoPkvMo71qKpgf9JymE
 QRjGH6IUuTHshtiCbNQ==
X-Authority-Analysis: v=2.4 cv=SugFe/O0 c=1 sm=1 tr=0 ts=6b101554 cx=c_pps
 a=cqrExuG+o96ZXwTaJI9uFg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=maJC2wlQRvkhB2iUsZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX71STiy41TEIZ
 HGTqQGsXlL+Q6sfZiDKNOVo3qKX6/IeE+PcDrd3eKQzk0wuPgafyZGpBXEBvXhx12OclvV17Ss8
 IiViW1cxIK4wFnlutiTsD0coPDX2f3E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 suspectscore=0 clxscore=1015 phishscore=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020051

Hi Beleswar,

On 29/10/26 23:41, Beleswar Padhi wrote:
> The suspend/resume hooks invoke ti_sci_cmd_set_latency_constraint() and
> ti_sci_msg_cmd_lpm_wake_reason() functions directly. These functions are
> already exposed via pmops function pointers and pmops is available by
> the time suspend/resume hooks are executed. Therefore, switch to using
> the pmops function pointers instead of directly invoking the functions.
> This also helps in a cleanup later.
> 
> Since commit 60357991f6b9 ("firmware: ti_sci: Introduce Power Management
> Ops"), pmops->lpm_wake_reason is only populated when the firmware
> reports MSG_FLAG_CAPS_LPM_DM_MANAGED, but the resume hook bypassed that
> by calling ti_sci_msg_cmd_lpm_wake_reason() unconditionally. Guard the
> call with the same fw_caps check which should be the correct behaviour.

This assumption is wrong, ti_sci_msg_cmd_lpm_wake_reason message is used
even both ̌MSG_FLAG_CAPS_LPM_DM_MANAGED and 
MSG_FLAG_CAPS_LPM_BOARDCFG_MANAGED, I think that's why its kept without 
guard

Sebin

> 
> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
> Reviewed-by: Kendall Willis <k-willis@ti.com>
> ---
> v3: Changelog:
> 1. Carried R/B tag from Kendall.
> 
> Link to v2:
> https://lore.kernel.org/all/20260930160607.2674980-16-b-padhi@ti.com/
> 
> v2: Changelog:
> 1. None to this patch.
> 
> Link to v1:
> https://lore.kernel.org/all/20260929201746.4078803-16-b-padhi@ti.com/
> 
>   drivers/firmware/ti_sci.c | 21 +++++++++++++--------
>   1 file changed, 13 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/firmware/ti_sci.c b/drivers/firmware/ti_sci.c
> index d22686f9346ea..5d3151571ac33 100644
> --- a/drivers/firmware/ti_sci.c
> +++ b/drivers/firmware/ti_sci.c
> @@ -3154,6 +3154,7 @@ static int ti_sci_suspend(struct device *dev)
>   {
>   	struct ti_sci_info *info = dev_get_drvdata(dev);
>   	struct device *cpu_dev, *cpu_dev_max = NULL;
> +	struct ti_sci_pm_ops *pmops = &info->handle.ops.pm_ops;
>   	s32 val, cpu_lat = 0;
>   	u16 cpu_lat_ms;
>   	int i, ret;
> @@ -3175,9 +3176,9 @@ static int ti_sci_suspend(struct device *dev)
>   			cpu_lat_ms = cpu_lat / USEC_PER_MSEC;
>   			dev_dbg(cpu_dev_max, "%s: sending max CPU latency=%u ms\n", __func__,
>   				cpu_lat_ms);
> -			ret = ti_sci_cmd_set_latency_constraint(&info->handle,
> -								cpu_lat_ms,
> -								TISCI_MSG_CONSTRAINT_SET);
> +			ret = pmops->set_latency_constraint(&info->handle,
> +							    cpu_lat_ms,
> +							    TISCI_MSG_CONSTRAINT_SET);
>   			if (ret)
>   				return ret;
>   		}
> @@ -3209,6 +3210,7 @@ static int ti_sci_resume_noirq(struct device *dev)
>   	struct ti_sci_info *info = dev_get_drvdata(dev);
>   	struct ti_sci_msg_req_manage_irq *irq_desc;
>   	struct ti_sci_irq *irq;
> +	struct ti_sci_pm_ops *pmops = &info->handle.ops.pm_ops;
>   	struct hlist_node *tmp_node;
>   	int ret = 0, err = 0, i;
>   	u32 source;
> @@ -3262,11 +3264,14 @@ static int ti_sci_resume_noirq(struct device *dev)
>   		break;
>   	}
>   
> -	ret = ti_sci_msg_cmd_lpm_wake_reason(&info->handle, &source, &time, &pin, &mode);
> -	/* Do not fail to resume on error as the wake reason is not critical */
> -	if (!ret)
> -		dev_info(dev, "ti_sci: wakeup source:0x%x, pin:0x%x, mode:0x%x\n",
> -			 source, pin, mode);
> +	if (info->fw_caps & MSG_FLAG_CAPS_LPM_DM_MANAGED) {
> +		ret = pmops->lpm_wake_reason(&info->handle, &source, &time, &pin,
> +					     &mode);
> +		/* Do not fail to resume on error as the wake reason is not critical */
> +		if (!ret)
> +			dev_info(dev, "ti_sci: wakeup source:0x%x, pin:0x%x, mode:0x%x\n",
> +				 source, pin, mode);
> +	}
>   
>   	return err;
>   }
