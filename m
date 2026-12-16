Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797415146;
	b=BR+SujXNlduniGK2Rs7l6dE4umRtXs4tbuzbKCHpEouMHovcusauyd4D1fLlbtswnwVn
	 uDSZfb/sEuF2WTHBFHA0EZRM4gSc2d1pWvVJWModxiHkNiv2LX/ij/UB+lB3sIdom6qEv
	 CXUkVb/8dL7Z9fK4JLAxJnJC7g26nfdjufzf0+towfv2Y4SH77QCoaNz6EHEC+U4RO7PR
	 QIq8Jv6fEmINDNZMOVTvzwJCgALN2sUZCl8GuYcQ8i6LQmFp8Ne8Rf2jaW3EUcfNnRoxb
	 xrCPea74sICd3P49ck6NfM+3ymEA0e0f4Z98kBGqX0Ol0FQwuAae7xZ6AKneD5CHEgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415146;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ibqbH6SJtJK5s5Tl6f4ED9Pe05xgV+Rxc/7Sgd3mHpA=;
	b=2VeKQQx7XqI7pY1lEbM7mWsiq7RAfpbSkJFiIxnrRrhxqKJZm3NBYafHk1T0pFoVncXv
	 8Q+Cat3Ni+fPmxBNHkC9KQkQI/dtl+rJ+2iEXFtIX/kQRx96XDjr5x1M6a9EoKDIlrpex
	 yUNKA/bdBVXbNkjJkTnTd9vsgmwvlyz1BzYL4FTYMoMc9/U+SatTWsrXZ9fUUDS9WCPdW
	 K0wpRJztoPxRTUVQGlbsFJcvryjCYLdPA5lifrrNGgkqfhbCngLFykqqw+853K3mtgrxc
	 8CE7X/5le4U77Be8dTWZHSxwSC+iBT59GXFpiQkg6mRdTbQ3CVYfrEnc/zijljftVEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Xt+SMOnk;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gspB9uq7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE54606A32D;
	Wed, 16 Dec 2026 09:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE54606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Xt+SMOnk;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gspB9uq7
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AFTa1835006;
	Wed, 16 Dec 2026 03:59:03 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ibqbH6SJtJK5s5Tl6f4ED9Pe05xgV+Rxc/7Sgd3mH
	pA=; b=Xt+SMOnkJSXrcXbLT1bmG5R6H3az/Q6qoLllps5eGiZR5y0Y07HVjJgm0
	3zFluLW831Ahs6rVAJV0D8rqHdz6hG1XvXvdFaePU+cQ56rU345kR5cXc0agKH8C
	NvG4KBylFdXjjoHCrbayfZboPk9VbgIFcyNLmHlk9gQiMRje6vUR0gt6SC3sIrez
	h4UuQ7etbUlBwbzRUi+KSA3Q0+iu9UqprGA92mFl2mhoCQ+eUX7lCip4uesB6jdx
	Yos/4hvyyWW3zAe5ClVO5eIGujfzQ/rkSzveQDIz9lisRHtMUyhmLJpAehGW2Xr1
	AvUwGmecRhGkmd2/laP7yup7xlVtw==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010053.outbound.protection.outlook.com [52.101.201.53])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq3ajg8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:59:02 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oj4gkE0MQUi3RJc/J8LQ1JRMjweoyndmYuzYrqMmyQWSWx0nesu0cI4qmvz9ZMFcr2adBCThV4T9JZzp8nN1nbW3voKR90FMiokN4FF49jjuDf6VxvzTIHL0jYIwsUDkTHXMCsogtI4iyABXHwlXngOEcuressz+ApFO9DSRO4xS9jkdn5QUReeA3Ls4qx6qCp4E3Pwiwm/PfG32cakO9SUUw2XeXzwrEJQGmvA7dkVnKxcfZXQ2IiaMAe32C6tJ9Zrd/v0ekOKN9rUE0J/mAXLIv5jys5ueCPzW0QwtLXyKGgud3DU/nOvV0IKD8jBszB+w1Qcl5is1AilRVmG0jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ibqbH6SJtJK5s5Tl6f4ED9Pe05xgV+Rxc/7Sgd3mHpA=;
 b=PigKaAuh11WYoHS2exO7WFSGmxcjKKK+4hUrqlnGNQ5k2Z0fCPR/hp4CP9CIoaAELxc6+t//M5Gona2rgIoYWS5vkScS1HJhbnmKw48cjeExlsqyEDUpZY4FqvDtaXFOlGo6aHAdAz7wL8Dh5TJV+jGGKs7TngKWqHGA41bJD8Smd41yOdcmjc5lOnBHkgcjs4sFl7zRrAdHDvxV/kic399KnD03m1A5rDLL+zGtLJ0Nc0pWzbIWCsv+DP6qTMSHmNnE40hMA3/reRzOhLluyWmW2xQMR3rSI3y+MridSE6eiAvE2eN8OmLy33SJk+tDFqJudwa8OtvUdnOxwEa2kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ibqbH6SJtJK5s5Tl6f4ED9Pe05xgV+Rxc/7Sgd3mHpA=;
 b=gspB9uq7rocEUSgWDmErPxTdvcN2LiGfi9FD1G+VoBOUtyt/Q10vdO58RWM4nYqHnwAC2WXF0ideg9q/i6Q8Xw6T0dA639iD0Syg19QbvuDbqVXBosIOcLPTy4On66IGRXIo9yKB5xmALXFCcDjOU3uyVLY0pmKDtn6b5yp3HEw=
Received: from DS0PR17CA0019.namprd17.prod.outlook.com (2603:10b6:8:191::8) by
 SABPR10MB997918.namprd10.prod.outlook.com (2603:10b6:806:50c::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 09:59:00 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com
 (2603:10b6:8:191:cafe::24) by DS0PR17CA0019.outlook.office365.com
 (2603:10b6:8:191::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 09:58:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 09:58:59 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 03:58:47 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 03:58:47 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 03:58:47 -0600
Received: from [10.24.50.20] (moteen-ubuntu-desk.dhcp.ti.com [10.24.50.20])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG9wgCW3334781;
	Wed, 16 Dec 2026 03:58:42 -0600
Message-ID: <808a4879-b174-495e-b670-3591aff76c72@ti.com>
Date: Wed, 16 Dec 2026 15:28:41 +0530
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
Subject: Re: [PATCH v5 4/4] soc: ti: Add TDA54 SCM configuration syscon
 support
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: <conor+dt@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <nm@ti.com>, <ssantosh@kernel.org>, <u-kumar1@ti.com>,
        <gehariprasath@ti.com>, <vigneshr@ti.com>, <afd@ti.com>,
        <a-limaye@ti.com>, <y-abhilashchandra@ti.com>, <johan@kernel.org>,
        <kees@kernel.org>, <jm@ti.com>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-5-m-shah@ti.com>
 <20261216-olivine-grebe-of-symmetry-4c841f@quoll>
Content-Language: en-US
From: Moteen <m-shah@ti.com>
In-Reply-To: <20261216-olivine-grebe-of-symmetry-4c841f@quoll>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|SABPR10MB997918:EE_
X-MS-Office365-Filtering-Correlation-Id: ab04f685-90b9-4438-c1a4-08df5b5b34f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|36860700016|23010399003|82310400026|22082099003|18002099003|261102130727099003|261102123227099003|10067099003|56012099006|261028144727099003|261022075727099003|6133799003|261026121527099003|261026140227099003|261021121427099003|4143699003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	LG+aacDl8lxB3w40ByZLquV6nI7gntane+TP80PuVMAjNiJrML3aW/4AQqRjfb9L5wBCgu6f5prPz6h1TdOJIJt/wuH1E3qjtXt5sUVM/mlAe9mQQPD/aMxo+Zy8nRXVf6GTRP3S+UcN8vGkj4wGQLJqVi8Cv4rOCCZPdhA/WGkPqCNZn6gZP7jqjh/BOufjgRr+4TTOCfV+H1G39Zw+jObjriR9LL/8alWS0L6qEYsc3lgtYXpI9rlUo3td5y2h2WL/ktqcZr7dOQZ2Q4samJKJzw2uIqSbj8S11jZdpZgckHCAyR+njAxB7ez8xhJFqg9PYtOIsB+aRbCrqSyok4c27B0fJ9AyA74Ycoy35QG8hoAN1vZIKgxHHShgNJxLe9KcRUtBE/FmlFKrq97smFk80L772Cd4HLPzVm/JDDO3qd+2yJl1DypY/iDp3ZlcxLU6uZvC/mZwXs4Y8pIQoEdyG+gTgt5T0dE/WuCdmR3wfY5nnMKV/FOyY/M3XBF7Es+CtKfhWiYer7CpYtHb7JJ0zbXh33UgitVYpJIHzRXj7MPtBmZkzPC/4g8i+28LYR1XOdg2FpSxTZmUMVqxBYaTm4h2+LA6LJ2uVhnYYtmKXhd/fqsg3Mfvl3QRMf1uaKMnw9yiW/gsHJbHhLT1ZSZmMCWY1k6ASie4DAd9rYxXIVDEarjrLbj48pzzd1JcSfJ7GdpgSDO+e+FPS78kiw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(261102130727099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(6133799003)(261026121527099003)(261026140227099003)(261021121427099003)(4143699003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KcRoziuj8WVykz5MQufkdXZjqIIg1gt/d6Az83Sto64D9jg1zcdOwWwF/tkh2GqygMW5jbUNYXNWF5S4+fZ7YElpfLRVw+CbXy3EaSxehmtejvEKxY3CqF776uzRlltG4tAU5Zl0arj0Mygxw0N8RmqKt5nC6IrWuSRikoh0y292qIZa8jbPxD7eanJyHUuprGdE+MtSyEVMJDg1sJILpQYAxcucr5VNSPW2VV4E7Sn6dAFcvZANGTPZCBRf5Gw+UO6LHD4pMlP4pMkrhcGzO2/oghV1GACqNKi3Yuc899YvdUbSrrvKNW9W4i8KyjVPw/RIiYKhWGTi23Yg/0uTBOLJT3aJBMt2p+XYulvk6HenwEWHrMaBQLPXI8EzwETGrmZMdF1OFRLILNaqegGkM3uWk9oenPt79Nhtr1Mj8FYUTt8poR6KE3F+6jPteyD5
X-Exchange-RoutingPolicyChecked:
	C2yX4btlESPXh9A2nTJnJnK9XQHw4lRpy1wCjyMSHGVi8TH45jVHSBkTuq7Xm1QZlz02jjyC4Fc3NJS0/JVHtf98v032Xto3AmLd+KlowtSBR11wIH4Xm+TnUIjD7tnuMoJla7d+7MNxXOViSdg8zw8uEq0ByqHXejXCJt6aOtsqjvz9iQvZvsYQmVR43HQHEyrwN2YqA2NBbRTO6u7uOYSZOBWqHBN2alC/ZVj11m3zYboIQIY+JDsEvqdViaDsEZipBCmWFmeW6FXYG4Apna2Yn6x86lZtyU7nV2Tr+MDO7g86A8awDuxCjWudHv1bt5FJUyfwXrBPILRnQPLY6w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:58:59.7741
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab04f685-90b9-4438-c1a4-08df5b5b34f9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR10MB997918
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXyaIVskVHglD7
 BnXTdiuWkQnzjjEpSh0TRzvq4z5on6yw/+Dw1WJloYyBaIYrvP1XBVQ/C0G22WYUFhZatTBGJTo
 IaOvOUhXNt4+5f5xfA5vQKRmlFohxc5kght3Q2y0ZTQyxMDrSVBtBZQPnqbC0hbAhCzwbYK6h/i
 i0u0DZcUDchWgb3mW/O11xT38F9HSBE2hKzEeFDK3CE8tvs4IuTz4S7u7+Avu5c4FV0IC6dduY8
 AIR00u/6BQ9b/xaPJzH/DgEvSrkqIojcAf0IbcPSjHAY3lvo/DbnvgH2l7lIUbYqM+1W3RVhTnq
 yKgndlSMvMS4/YGhKWnymwHsv+3dFV0UArNm5nxEC46AwHAWx7/uH3it4LG9+QTVjsfoFpubVPt
 HbFZjrOjhlWe7zf4S3o4QD1pXc6awqvWZY8Ppm6lK2liMqFFIrcvDwDvaW5fejXjEr6UCQ0Xv/P
 sFY1CjfBCuYWuXy288g==
X-Proofpoint-ORIG-GUID: f7P__L2kaQWAJ5Yw7zjaGrx0yqddbAxh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX6AlBCX22Yoo5
 SvSZBivPigKtWDjsaW49SJ1SAV2/v0MLUNgqzbmskeTiRTMu2d/UsK7gS9wghSx2kMJ2Cc3a49Z
 Cy++RdbrF1WyDhrw/S5NOGcjDLUGFRw=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b2260e6 cx=c_pps
 a=0vJwjWeN+wUybMchBBml3A==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=tB963yPvdRtgtcZ6ZqsA:9
 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: f7P__L2kaQWAJ5Yw7zjaGrx0yqddbAxh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1015
 impostorscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160039


On 16/12/26 14:47, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:21:47PM +0530, Moteen Shah wrote:
>> Add the TDA54 SCM configuration driver providing access to the SCM register
>> space through regmap/syscon.
>>
>> The driver handles proxy-based register access and SCM unlock/claim
>> handling, and registers TDA54 SoC information using the common K3 SoC
>> info helper exported by k3-socinfo, for which the TDA54 part number is
>> added to the SoC ID table.
>>
>> Default the option to m on ARCH_K3, so that the driver gets built for TDA54
>> boards without requiring a defconfig change.
> Where is the DTS patch?


The DTS series adds support for the whole TDA54 SoC and EVM, not just
this node, and it needs its own review. I am planning to post it once 
this series
is accepted, so that it doesn't have to follow every revision here. I 
can share
an RFC of the series if its necessary for the review of the current series.

Regards,
Moteen

>
> Best regards,
> Krzysztof
>
