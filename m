Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238932;
	b=33GjQ6Pm3wFBuziGRzfwu8HpdkVobrFsMk0fPzBxvIRQWICAMKcgJS8jrelWXH+1pRG0
	 OzR/vvPiC4YCt+1Oa28fy+mas1zZxvrpeB+htLo6uWpA3Xb5dvNKnwYx8Yow5k3nz3RfY
	 PiMt5CB105tnvArQGruUdb6RWGbsosLkYF29BRda4PegtQjE8Rc4g6ge1eNWXRZuMMX+z
	 mtLZNWjucrWXBrCWUCxZ+DHkwzAyTu6phww48a8lYB7DcbSl8euHm7P+5V325CHBPM1CC
	 Au3syXaAD4dBR9JZmT1mGGUkycGL7cQlb67Kd5s7iK0m4JOUJQctBsCk0WbCVgEdEHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3qiwzwPhajcIbZ+1FSBXxHD/iioey1ZzhFhNm8/Bchc=;
	b=3jDnXFmt5pFwcURX1JrrM+WfF13rxDrCcAmFe8a2QkK3HJW0rJ/nnGQLtMS9D6Fu5nCf
	 DBD0Z8utf83M9p0TCvqxhTwkobTiwPgq9PyRsW6guNQ6MCGi/NXa91rrU4rLEbXLyZm4B
	 251uhXxgIGOSDGuN55A4S0gZrOoGB3NkVomonz4imeY1KrCMQ8vYXYXn9mDB5uHbqiQCT
	 ow1ZpqAPoEepOkMRvqv4o+tM+Kv6YH0f8/ZwE5LUPa4a0z0lmrIUtq3xqHij/NflWuZtV
	 s29xvER6IuyWXIjH/cCf4HCDZ45LfKlFPqRVfAkrsjdNvgErcpHx0UDKl7rAhFgioJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UtqMwaLM;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=V6aIHKru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D225C606A32C;
	Wed,  2 Dec 2026 19:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D225C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UtqMwaLM;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=V6aIHKru
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Ith5F015646;
	Wed, 2 Dec 2026 13:13:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=3qiwzwPhajcIb
	Z+1FSBXxHD/iioey1ZzhFhNm8/Bchc=; b=UtqMwaLM+LMnOgZzYUuIpJEirGS0m
	iDLrED2dBe9v8cp2Nydns59tQ4QWXvQU7psjQ3eKKsftUXMfKVBTrBKItslBucrT
	sWwhLzxG63Jf+veE5w5DqmkKud8goNIZqeZkKf1Pv5Y+7FIXma4IM8iUnOB1f6cX
	Ah53c3bvEIkSxQZ6iv9iXRiVEiZNXDJ329KLW6iAE4qVtqjs6yhnCNRkHZd8eE7Y
	eEDpJpdyeCx3chFMmZJZmBLRVM+tODXBTr4G2BQDtIO2v3vzr7jnN7Q/1WpdiRKm
	+ptnO8xRqrE/OYpbhsMv8/g3PxeOoB9YS3cotFGlro5iVqyDJu7i5EX1Q==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012029.outbound.protection.outlook.com [40.107.200.29])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jansy1dbs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 13:13:50 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ynGxYwiz8peAPC8QSsmtzJx08m0SDzQBI3uJwtlWloNcd16FnvfvajulRV1wWjvydUfKZrdo6pQmC93YQ/ySe0nEqSQD0Ovs8GiXV49Pa8qUjrl15zOkFCu6fG6BHi9X6bWt+NwFt8iaqcyQSUWWLMT30UAjizevTEIQh4hpRi5iJfewHpj6ay85mJOtT5UAKjtu39N4icziQB0UaVXzYfHn5U/YYOyrKtAXJgcfa56rzoF4ibFGdZOTwV9BnVIpkXUuPZzsA0Nu5JC7KovSFL84YL32Ec3uIjM8YhbREYjA8qlCAKY7Jw/oIfVhTiZJuF5JViA8IQDfarQKoELaZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3qiwzwPhajcIbZ+1FSBXxHD/iioey1ZzhFhNm8/Bchc=;
 b=BHlNoRRea5ATwkYc04JDUZ6sti2rbQucUNID0f1cA1+QFnIkPU3V+VpAzKxYXArqbsAFAyXlCZlF6fGDJ2xjSz8JapxkU5eCN59/xSkscScJssAj8rE/KQ4mR/7RtIvbiLhqIfZYsNp0FTlccJo3F0zB+NWXZfbmAP+qctwdY/Jgwz7wCBlWVG0TEdyrfI2NflXpHs2katpcN14YVJjdIWAOz/e4B+lVPr52Ubw1cWnG1/lWsHLFtCOeNF5vHWKIYWYuk7l109d7ij0oW9q0GMmoQgV+Ghstmn1VO6v227SZCl7objS8JGoVTpFA6COQssNeEpOBHt0IdGsiKZJX0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=nvidia.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3qiwzwPhajcIbZ+1FSBXxHD/iioey1ZzhFhNm8/Bchc=;
 b=V6aIHKruL6R8xPdvMsuXUM712RyNh/TjZaB5Kxxuij98E+cf54HGe9NRdsN2r377fqGf0Xe3pIVnrPELmzu8OiWRmc90BBR/PIiOxzoxbWwW1vkaci/+4zwlD3DKhXypcajsaElmU6HeYBJW1pglyPhU+fAVym5MCB8J2HjbLbw=
Received: from BN9P222CA0003.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::8)
 by PH0PR10MB5778.namprd10.prod.outlook.com (2603:10b6:510:12b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:13:39 +0000
Received: from BN3PEPF00022BCC.namprd03.prod.outlook.com
 (2603:10b6:408:10c:cafe::96) by BN9P222CA0003.outlook.office365.com
 (2603:10b6:408:10c::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 19:13:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BCC.mail.protection.outlook.com (10.167.248.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 19:13:37 +0000
Received: from DFLE215.ent.ti.com (10.64.6.73) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 13:12:43 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 13:12:42 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 13:12:42 -0600
Received: from lelv0854.itg.ti.com (lelv0854.itg.ti.com [10.181.64.140])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2JCg8W1059489;
	Wed, 2 Dec 2026 13:12:42 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by lelv0854.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6B2JCfBr024406;
	Wed, 2 Dec 2026 13:12:42 -0600
From: Meghana Malladi <m-malladi@ti.com>
To: <icheng@nvidia.com>, <kees+treewide@kernel.org>,
        <marco.crivellari@suse.com>, <haokexin@gmail.com>,
        <laixiangwu@cmss.chinamobile.com>, <m-malladi@ti.com>, <arnd@arndb.de>,
        <afd@ti.com>, <basharath@couthit.com>, <parvathi@couthit.com>,
        <horms@kernel.org>, <vladimir.oltean@nxp.com>, <rogerq@kernel.org>,
        <danishanwar@ti.com>, <pabeni@redhat.com>, <kuba@kernel.org>,
        <edumazet@kernel.org>, <davem@davemloft.net>, <andrew+netdev@lunn.ch>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <srk@ti.com>,
        Vignesh Raghavendra
	<vigneshr@ti.com>
Subject: [PATCH net-next v10 0/2] Add Frame Preemption MAC Merge support for ICSSG
Date: Thu, 3 Dec 2026 00:42:35 +0530
Message-ID: <20261202191238.2221903-1-m-malladi@ti.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCC:EE_|PH0PR10MB5778:EE_
X-MS-Office365-Filtering-Correlation-Id: 63fde6d6-ffae-40f0-6ded-08df50a85e72
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|7416014|18002099003|3023799007|13003099007|921020|56012099006|10067099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	vHvcDfawggCWUoaHppfB1C2kUgGfCB6Ur8MbCWrj+/jFCkt5stLRstS3dQP2HQTGZJsB7//agBk9+yRYte5B42VfnmegrwrxMxeIr2+PStnShwn1aRO5HzkvoTPK0X0iJBYr1kvDwXdxLlT6soEy2h1nB9QrN7798oZ1s9B4lQtP4HfR66oSXHGvYrEKW1YOSaTUHJlmUDDBahMlzMC2S2flV94IYF33KrPLiK+X1aV0T6HMlGmlQZJ8sLgxYv/tOOSeZEWcXxHRxXev7yf+q+YdbfFTzL+jwQvnHQ8D2nH95BdtH5e7BOV4wO+ncYK8e3fklrqPPCpXjRyXDA5WtdjCgixhqHoK7pTQJMytIDsf+trYxx8dIt/PranRROGwwy+8tTMi2nHfwyYUvRlzIB/p8zjwfpFmus1VuMjH7+qbazGc/BgbegD1vyHBLrS/JECXgtHdo2ujN0FE9FAjKyUjWJeq27nXE9l7Lgk3SI7s8akCNULPSB7tXlDhHtaCbSlq+UyVn+9GwXX36Exw3rK2W0G1YrA0fozLUeUMZ2BQGQQddrSa1Fv5NMtJc3SaL6uDax86rFEG/FORaDT4b5jCARQIA5mbch/gBqEd+Rwk/iN+uN0Fb1O7OZs1M79b0Sg3TqsIQUHgN3IEZT+vPLiOCj+kL7TRjQVqrLnioX7HkBGSePuBdVK+VE86sPMsJp/x+mGehY6SU7jaLGSebQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(7416014)(18002099003)(3023799007)(13003099007)(921020)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	prR5pfe7gUsnEovwU4Wyf6Z2FF+GRw3y6VUEWiBsctCyqNd7DqNDdwd07SMqvCLQLfMnawtV+815Mcr1cBKbovUGqfa0BSLVmu3rJzWkaMgx6+NdOredPeFSkH204l9jBBSLp8ychetzMod2/2ohXaSR/1EQPc3gvF3Z8GdM+zt0/XmxoB1RE1qFVIf62GYQ5Mfir0i06LLSSCrousITPtU/gy9sCMDmbzjXHH9ZPii5Dwkp1raZFVuHnfXpJYN4FrH8hzHpCBF28VtdbyXy6ABlhvxh288F2k37f3J7fy2aOOaBM6XH5BI3azh1C925FgHgkgZCy6TUSvQabrxX820oISL+51lUB5ojBCKTVFYqa8aEOWuUJkjpvRZtj4smm2pDR7uInfh/m/Rb/QnGDuqC/BZXra2O2k7KBUf/gQvgTcM0culYKsIswxgsMivs
X-Exchange-RoutingPolicyChecked:
	oKCeaFtTPJUL/c0Z/o1AzovpYQ4FLReRbTO8a8g3K0XF3W+W0IR5wX9Jupi0xyJhBrdQrqhf96H6PdZa/jGJJ4P56AqGIdjOhFtYWl+Em/YkHBMgZCKucF5uqPalrYRpv2SZUkeK1zbcyUeNzB0lL1K4NoBAflZrxH4XPNjLThmtxO7f2B4wvH+d7IGtWirlx4QJ6uqOtDj6tJyVok6QCXG/MRvw/nt8d8yyrQYHeU7vNgEvZ6WZTwNWXbcnjUuac9d8luTPxFi0KWqiceOCV7O24xMpF0CITcukOUBZ26aW/hfTKmCEeDaNKsbjxxrZdbCotW+vl0X3x2Ht8VGzYw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:13:37.7998
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 63fde6d6-ffae-40f0-6ded-08df50a85e72
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCC.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5778
X-Proofpoint-GUID: lqbySO9EfrkHw6YgW5zxK5Vmx-a_RgT6
X-Proofpoint-ORIG-GUID: lqbySO9EfrkHw6YgW5zxK5Vmx-a_RgT6
X-Authority-Analysis: v=2.4 cv=FaqiV5+6 c=1 sm=1 tr=0 ts=6b106dee cx=c_pps
 a=6BjqzLHNfcmCQygjyc7k5Q==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=AlozGp8UGvTbKfocxfAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX8Jp+ZwLgaDUN
 cbTitr02l2bTt7hjUflBKlDdLcARt1n3YMyCmsqhNogndKbzK1tWXctAO4z6KIg5OI6AhY+40Vg
 abH4EIF00q1oDWRoeYCVbQe65bzlAC0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfXwvrCsNHjXWHr
 aK+RQKbDtgJ7g93WVMnrvoXszvSAxNlekqEyngtbq0cdBc6Kz9TkNSpP16DELjdJvrzIulQsb8o
 GKzZuZV92c9GrLvmBkmJtxPfdXKknvumCaZ7EopnSgG/9b5MELISLeNxIgs+vTI/TWay9c3ta1W
 6t6Gt7avo4fM6rYBsd4Y5T/UITmDSzhaPpKx7rL7CaFZsywDkph2OjsKhMiPf0Py7cRwhp686DW
 55AR/lJGxYGXH/JbSaE8UMdogd3cvh4O0rebm5lKg4IClqs1QvAfY+M08r9eFJPfrCkFBFUaHtq
 hTNy0jfyExjcB7GRtLICDY+y7PY8O8JPXFyLvwk2Up1q8axlL69F/kRM93AKEJ0spSUG4sF3sZz
 B32wxPCI5UqCpoc7uA1rMAkyDIovXOfIC01R/pufbfqoc/Zp0X3A7OvaKiJZvQQi/0/d8MPMiDB
 LxBMmhWUy84uVuOOtSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020076

This patch series adds QoS support to the ICSSG PRUETH driver.
The first patch implements mqprio qdisc handling and TC offload hooks
so userspace can request TC mappings and queue counts.

It also integrates a driver-side mechanism to program the firmware
with the IET/FPE preemption mask and to kick the firmware verify state
machine when frame preemption is enabled. The second patch adds ethtool
perations for the MAC Merge (Frame Preemption) sublayer, exposing .get_mm,
.set_mm and .get_mm_stats so admins can view and change MAC Merge
parameters and retrieve preemption statistics.

v9: https://lore.kernel.org/all/20261121144618.180542-1-m-malladi@ti.com/

Meghana Malladi (2):
  net: ti: icssg-prueth: Add Frame Preemption MAC Merge support
  net: ti: icssg-prueth: Add ethtool ops for Frame Preemption MAC Merge

 drivers/net/ethernet/ti/Makefile              |   3 +-
 drivers/net/ethernet/ti/icssg/icssg_config.c  |   2 +
 drivers/net/ethernet/ti/icssg/icssg_config.h  |   9 -
 drivers/net/ethernet/ti/icssg/icssg_ethtool.c | 129 ++++++-
 drivers/net/ethernet/ti/icssg/icssg_prueth.c  |  26 +-
 drivers/net/ethernet/ti/icssg/icssg_prueth.h  |  14 +-
 drivers/net/ethernet/ti/icssg/icssg_qos.c     | 346 ++++++++++++++++++
 drivers/net/ethernet/ti/icssg/icssg_qos.h     |  71 ++++
 drivers/net/ethernet/ti/icssg/icssg_stats.c   |  16 +
 drivers/net/ethernet/ti/icssg/icssg_stats.h   |  86 +++--
 .../net/ethernet/ti/icssg/icssg_switch_map.h  |   9 +-
 11 files changed, 653 insertions(+), 58 deletions(-)
 create mode 100644 drivers/net/ethernet/ti/icssg/icssg_qos.c
 create mode 100644 drivers/net/ethernet/ti/icssg/icssg_qos.h


base-commit: 0a837a30e55bbea2afb01cf0b3ec0c1d789a73ad
-- 
2.43.0

