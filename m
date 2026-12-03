Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281842;
	b=zDUJAoaKBvTOl2zgEVXa6DDy6yxDYoq42+QOwLegj5BF7HbtOn3e6Ma2sacrV5n+ePju
	 Dszyh5ikusKryKMhA5c2DMgohx4eVh+qWt/Wo8bm+sKi1VeA5jJibFgotP2VvhSR6Yh93
	 wR3HQ7jI04Q6u5vyiZ+WYdb62xK//xfHYMDSunLH3KL6GBLmqygdkI+LCF27xAxsGCq8Y
	 sYGTl+frfasWfBL0E18WprulxkU2AUDMMVniqqYg05KiaqpsKEQH7D+XHkc7Uv6yXjmKp
	 qo3nucMLZg9+/u2YgHu8zvKjeslrHhqZWRHuXuIpH2FJQtrewp8EDkJa24nIB4QZSVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281842;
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
	bh=5I5re+TSqN6IyCst1NqTHk9XROJ5WWguk03y1GxlPN4=;
	b=pOblou4YBOCqVcvVx75SbYhVeO4pS/aXuRa7qBUkr/Vipl7TMOP+hh1DJT7qjWl7/16G
	 Jc4Q/TZTfoRzqVFfcACdXNt9E1qqs/hFixWEQLbX8H5H8gsQYkHeXj14gczlTQw4Y6pj6
	 8zR6JNiarY5IuL5UoagW38nljgk0DYd1JKp5X70RSCLtBlwaXiB3noGtMu0SF8UDbbD9B
	 VX5yicss35SaBA58j6XJK8MvdoCsOdwmiN2sxYnhmzUrIRT7BmWUJzOaFefBRRsQ4I2Yx
	 cdpWlt78APxUc0Tfm+vnTYYJreh6nthu0nehrpApxLrWjLgBGF4N/ZDlu9HyR5IrL8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EEzajL9Q;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=elcfRQYk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A51606A33D;
	Thu,  3 Dec 2026 07:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A51606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EEzajL9Q;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=elcfRQYk
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kGpw1413474;
	Thu, 3 Dec 2026 01:10:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=5I5re+TSqN6IyCst1NqTHk9XROJ5WWguk03y1GxlP
	N4=; b=EEzajL9QJpBxIJTKYG1uSWYHQJDyUWb7exQOPxkT/PJ0O0zC+bA2VWAO+
	nl0Sp/l3jcN25woKFOkjcgnxWn/PmTZCO0RGPA/s2EYfhEjDp6lrsqb2Zenzosk4
	j0M8qYNQO50bGctxI8ZqSEwrm9lU/HCBWZbJMyCR+7DeqJVQOWSoBlQPfHFSc514
	LLnBevuy5ECey0jMx0Rv7qhsNeLpeUdIJ2yJu73ZEOVoSUEv8FOjITwA2xgeiF+y
	+gK8vK2aC26sRBoaOx9lrboWOCQu47TkBJiGVt3+bckLE6yaPX10T1y06glkCKq+
	hBUIorlLTpppDewt+7BRIf/F3OREQ==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012020.outbound.protection.outlook.com [52.101.53.20])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jansy4gx3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:10:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hf0DcrmpythJIm4rJ87zGJMjCOnTzxZoBj/alqHSZy0qYEYdLCo4L2xnMEZ12hXlmWhKEx/pcnAzuS5B+Irce9yZas5cx4QkNV2ilQjLOuSCztn/U8C82Q+CoLQ0j4Z7EAmgVE5DAEz29pAcddvLGOlpyl4TS5hQGYIMD9XkvJ9BEV5wplZZmbw9LGe+ijiYUTy1PEq35+v6eeBo4fbSc8uqvzGmWUr74OUFUWr00yFfN1DvJ/GJGsHtEsshK4ydL81BZpuQeRCRv5wI9EAhzEJW2gqkQhG+EXDpk3TkYzHsmJpiUsb2yAyBEmmh3Qw4BPBR7b2YKQqTEH1uRrlx3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5I5re+TSqN6IyCst1NqTHk9XROJ5WWguk03y1GxlPN4=;
 b=p0u5kbFBCppf2ZFVmHM3ygY4uKKWpqBONqOuNzZ0NOOW2ju2Xl9Ss80wVtO/9Dbh2W8O83SP23EAN0UZmQzRtebrnpWVWZGQX+WC1n+bA+GkcSfslmQcbkbdeiRxCp1dQ8nPX57GLJvxNfsgHe+4sPinW8YdUURT66DX8YBTxzJApaarQolJpozkcpldrc7T8jV0rBqXdmy098A8sqe7ZR3iTecHLaagpYjO3T87GlZTj1yV+ZXOECUVKpCMpry7u3RyYXvWNYifhAIJA8T9WNWeQJCViTUJKzbqzDYqNcS70X5zVZRk7xPa4GRsczGNAnSS+ik08niu1mFVLaTwJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5I5re+TSqN6IyCst1NqTHk9XROJ5WWguk03y1GxlPN4=;
 b=elcfRQYkCzZntx63KwbKzVsw3eUE1ZdYs0J3575Yv2zUA9xbL9PfkoVguwsfT/JTrluafbjuKWRxp2R7ZykkIgE/mHsGxvwOICk2JfK70ZDt9PhfgcKI8LJIy2NJYY0WuNtvAZPgP5jWsf3tnfIV3qVBQnpVCY4/5FIh7eGmuYU=
Received: from PH8P221CA0003.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::31)
 by DS0PR10MB8175.namprd10.prod.outlook.com (2603:10b6:8:1f7::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:10:32 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:510:2d8:cafe::93) by PH8P221CA0003.outlook.office365.com
 (2603:10b6:510:2d8::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:10:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:10:30 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:59 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:59 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:59 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797Wo3069243;
	Thu, 3 Dec 2026 01:09:56 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 17/17] wifi: cc33xx: Add Kconfig, Makefile
Date: Thu, 3 Dec 2026 12:39:06 +0530
Message-ID: <20261203070906.1294171-18-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|DS0PR10MB8175:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b0be509-07de-4df8-4d58-08df510c83fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	36p11LjUKl8psEkKBCzzl8xk5MGgIhW0lUI5fPME4OtFkQ0IYx3ZrK9co5rxeHdMBO0h8WyEEe+IOClI1zEfXoyr0dbIH6sWNaunjN65vrdLH8pULZzSQ/22iK3yT7UOxtGSnS/lIpk1Mqf3exDfPNrh6ZsIk380w8u3226uBIg9DyF57sbYWEgMS8MNHp6Omf+tPEgPzaq01HU3ntFul7zUSvv+5OPSUuLXRfC23DOKPiI++J/enIg7aRdPehNiyrbT8FxdQcp50HLbPzX6obvOePRUbHQ0NU8XVx43pq/gE3g8ApIUJlMPtFQg3xy3jZtd1/gHXEXzv4dozht6UrULssqHUgQWGRm1VKujRaRZVn0ZrCePQgV0sSiucYDNFR1KLxMbmBsQowQLR7C7NFt6BudZDApJ/KMgyESoBAkC24ABfix6/La9ay0lAQVeRNhTOWJMFnk0bV1w8rtpzXqv4GQoE/5LTWbm4hoxtFEEEHLGfVEk/e01Qirkc6NB8HpwbHaGj+nNgXKts62DncK3Bnm+gocVKKcfUBJ27ckDhJmino6xHfafnkbiLqpN3HBVqwtTJXzR/PJYFJMwW5vhWZax9zJUZUTQsYANagqsjEC1rXlvGQJ6tfL7OLNwbjjHUEmG2QHBNNjHVHZgPEpK9ChYRZqeTppD2je/qN4SgMg69rYjWWBKWGwBGpv2H2k/9NbRv6X1FiA2mSsI6g==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1nWnGxw7cSf0sqV6A2gfQO9oLJLcyrTgrFtWEWJYAMHcXnsnMqCk6/6rBNrXAvcw/D/SqNTjvZmvNR0Eq4rw5tHO9eFC4x+xtYY8O9MDx3ItAuDLXOQ9VbwFAelbLyNj+R2Sb2zoIYk+Ll2tBUg+ENQkoBtH4HJoW5/SUWs29/HBCKxSwyb9nKsazTKNix1sx6cjcJb2fWjMCw7q+d84NVp04WAq2YPNpGN1Nt6+sNdwq/kv09xwZ01nZ4gXt3sskx1cH9bvL+rhnxGmoe3LfD8Ujs/m10Kq7EUyQ9TSC2DFKQj44JwDNLw34LJJjzMZusM4Ej/rbTdKVZicZ3SjhKLk+Z1ZnO9TvZd/Z2Fl5CxTZSy80Df0cVDqW1E1LbxR5Kt+9x+gzKNQCKx6ySuK52KcNAF+lqJdrwqaZP5GrLfgDjF78GAo/ExpcILQ1yVs
X-Exchange-RoutingPolicyChecked:
	oVKSqyHMaPvcT46wZUDC8zFjqA3ldlHuLOi+4cuxwfZfQ1hvn7WXFTuMHKY8EWG/3ePXhjzA/sp++bGo4Mu9Tq5I/GHtqdN9k51PUapTigBaVYQIh9NTglzs86T+MM/61277wN36xWaQZ3RHJpCZj0zcXQhwvLEPxwot54yMjU5e1hhnOVskwnQm/XAn0oxMKj8SKC7QvKzrEl0GAGointSAkY9GccpOkDSBqUqKajs6AzM22LdI4iqsJ86bwo+gD+gKFyfRTk2cPWjxnkr+jXo9q62Kme35S8x3ze34LZ0OKzqK3WUNgtP4HtNgKFRA+mZKAtAVdRQW/8QETqtdSQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:10:30.5024
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b0be509-07de-4df8-4d58-08df510c83fe
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB8175
X-Proofpoint-GUID: DKXWb3KvqZN_V_C5Vj7iuI8CGsjdQopR
X-Proofpoint-ORIG-GUID: DKXWb3KvqZN_V_C5Vj7iuI8CGsjdQopR
X-Authority-Analysis: v=2.4 cv=FaqiV5+6 c=1 sm=1 tr=0 ts=6b1115ea cx=c_pps
 a=3tfckwpITFtzIurveUQz+Q==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=yor34UaELtPsMBkmdAcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX9XiKBM7NT7Qu
 5S9Cx8gBCaYlk2xGMXpWG7JbpL6fzcXDVS6q9tFUiMh7Bw+YJTJXKILB4yFEuybHXL6dqFQ8sZn
 Nh+olJl9MkvzkhWmhmLGuuq6h46YE8U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX3JK1ZnUc6hmY
 TRcmxeD/Fn+gYSWPVqLQMVHkxsOzXbsUFPHASq0XGnzfuHbHjUfvrini61k9wGi3vDIF9yU3/5A
 SJwJzJc06xCJDV5etd0ZPyKLvbExb3FKwGz86PIdfhDH2LHrDatik4OZ6+cwqfLiaxCIwZFTjq7
 L0TE8yv5mJsYMaDX7QT81Wnv98WH+d5pxv+sHNCP3eJhCCFS7WFoHOe86I/O689unpv9h+9rsd4
 +xDjyzMbyul4RQGXYHNBD4pZdFTarl7076oGWgQmvFYqRTNGyGpZVzSDBo0Q74VzdBdTPXkoZ54
 Xh2NRKbmaYqijNaPGNSM21b+OZf/Y2w/ZzGp/WAfRWYQfTwGl/fxnEM90oXzy8+QOjacTwOg1GF
 Hv0U4gavhROzy5U2inCLeA/tUmOXcWwME67hOjJCxTctWm/ddK++TmXIg2wcoUefG+lxNRitUms
 S1rDEW9rVvsOnLca4+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

Integrate cc33xx into wireless/ti folder

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 drivers/net/wireless/ti/Kconfig         |  1 +
 drivers/net/wireless/ti/Makefile        |  1 +
 drivers/net/wireless/ti/cc33xx/Kconfig  | 24 ++++++++++++++++++++++++
 drivers/net/wireless/ti/cc33xx/Makefile | 19 +++++++++++++++++++
 4 files changed, 45 insertions(+)
 create mode 100644 drivers/net/wireless/ti/cc33xx/Kconfig
 create mode 100644 drivers/net/wireless/ti/cc33xx/Makefile

diff --git a/drivers/net/wireless/ti/Kconfig b/drivers/net/wireless/ti/Kconfig
index 3fcd9e395f72..fa7214d6018c 100644
--- a/drivers/net/wireless/ti/Kconfig
+++ b/drivers/net/wireless/ti/Kconfig
@@ -14,6 +14,7 @@ if WLAN_VENDOR_TI
 source "drivers/net/wireless/ti/wl1251/Kconfig"
 source "drivers/net/wireless/ti/wl12xx/Kconfig"
 source "drivers/net/wireless/ti/wl18xx/Kconfig"
+source "drivers/net/wireless/ti/cc33xx/Kconfig"
 
 # keep last for automatic dependencies
 source "drivers/net/wireless/ti/wlcore/Kconfig"
diff --git a/drivers/net/wireless/ti/Makefile b/drivers/net/wireless/ti/Makefile
index 05ee016594f8..4356f58b4b98 100644
--- a/drivers/net/wireless/ti/Makefile
+++ b/drivers/net/wireless/ti/Makefile
@@ -3,3 +3,4 @@ obj-$(CONFIG_WLCORE)			+= wlcore/
 obj-$(CONFIG_WL12XX)			+= wl12xx/
 obj-$(CONFIG_WL1251)			+= wl1251/
 obj-$(CONFIG_WL18XX)			+= wl18xx/
+obj-$(CONFIG_CC33XX)			+= cc33xx/
diff --git a/drivers/net/wireless/ti/cc33xx/Kconfig b/drivers/net/wireless/ti/cc33xx/Kconfig
new file mode 100644
index 000000000000..3296201ef7c1
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/Kconfig
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config CC33XX
+	tristate "TI CC33XX support"
+	depends on MAC80211
+	select FW_LOADER
+	help
+	  This module contains the main code for TI CC33XX WLAN chips. It abstracts
+	  hardware-specific differences among different chipset families.
+	  Each chipset family needs to implement its own lower-level module
+	  that will depend on this module for the common code.
+
+	  If you choose to build a module, it will be called cc33xx. Say N if
+	  unsure.
+
+config CC33XX_SDIO
+	tristate "TI CC33XX SDIO support"
+	depends on CC33XX && MMC && OF
+	help
+	  This module adds support for the SDIO interface of adapters using
+	  TI CC33XX WLAN chipsets.  Select this if your platform is using
+	  the SDIO bus.
+
+	  If you choose to build a module, it'll be called cc33xx_sdio.
+	  Say N if unsure.
diff --git a/drivers/net/wireless/ti/cc33xx/Makefile b/drivers/net/wireless/ti/cc33xx/Makefile
new file mode 100644
index 000000000000..f3bf2f5c9682
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/Makefile
@@ -0,0 +1,19 @@
+# SPDX-License-Identifier: GPL-2.0
+
+cc33xx-objs		= main.o \
+			  cmd.o \
+			  io.o \
+			  event.o \
+			  tx.o \
+			  rx.o \
+			  ps.o \
+			  acx.o \
+			  boot.o \
+			  init.o \
+			  scan.o
+
+cc33xx_sdio-objs	= sdio.o
+
+cc33xx-$(CONFIG_NL80211_TESTMODE)	+= testmode.o
+obj-$(CONFIG_CC33XX)			+= cc33xx.o
+obj-$(CONFIG_CC33XX_SDIO)		+= cc33xx_sdio.o
-- 
2.34.1

