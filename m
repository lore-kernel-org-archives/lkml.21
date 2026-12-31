Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798733134;
	b=GLYnSkct4XIbtikNvMT8FW/YEfZdQ6YRBr9NWo75UnrlyGLk5F1YqMwLHK1UvqLe12L/
	 o8b1YstS6z1d0Bi3/I+ZaDzbbGf4JGQ8mJ3R7S8SH0W6g/C/YUF3T2FiLhfdDxnd2UVfB
	 RDA9zLxdSOEy10xEk/CR5tajlvevtfaJleYD9cb9/x4Pp1GaTZI3RIw3wo9Cl2WXVUrL3
	 vF3y9ttsiq7maVR9QjcX73oqcyl3aEmdJoq8gb0lVwDFwt4k5afWcGu7yA1tOz11OcMyp
	 bJ2GF4ukVLEmRc06Jqvw3pCRqGfadULbtACpz4lxtcAI/2ArHe2FGMJ37ZRWbJzkelQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733134;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ls0zFl8Ma1BHwsEG+ReBI/J4WzmC9mneyyxsJ3lOg+4=;
	b=v7UHaMMt/XQ0464H38mSTwcKCBLTTkyPE9fyOCys8/1lkd2LbV5e1f00ivTvbsoqx3PK
	 T3y4S05TEeKg8Y6q0WpABpSV9xvK5ISiGdcdFR1++7OldAWu/JmcMTKRUrf4y0Zy/ViFP
	 aHigz4EKFcbpi9BkgU5iokrEd1NjDEsB0Mwy9vgOcpXPR29BKv3s2pX1atdo512qcj4/M
	 D7caZ7Gn50OFwbgcNdMD3rJ641lCx6BulhuXZERYijGBmq8qgLKQyw21AuCXlsNSCydl5
	 MHcH2tCNMjgosRyTdcjVg7daA2n6IKq3xamyM43Rixy9iQIy7MM0wXw/2Pk7F4BeEGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ajaJWzK9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.13
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011013.outbound.protection.outlook.com [52.101.57.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99425606A31F;
	Thu, 31 Dec 2026 16:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99425606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ajaJWzK9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=soHzFJbVvzwzzsuKpx2lE/WpBa7F/jEhf5uorGTybia83hIGyHgr3dw3I6CETl5nK+dWHYxwccLjSXBfo4yZBxag4CnF/iwN9n1LtnIC0A1jZWsvOfYiLjVYI5dGEiTHdiuE8b76ChYaq525gYVG9nOX54JGhxi5HqSH5SPkrbC5k90EI9AXXBHip5yQk93gNnNOjX/wWiX/95/xtECgowZ2FbDRT+fbH4q01aC8yRPdQNzbA+qbvwZIaA/5GzTncFENT97FxX68SR7PZV3NhkZp749kOgDNpBqQX+/+Y6vIbWSKw98t6Qf6iq95NQmdPrbbssDmRv/pIc4XCsmPAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ls0zFl8Ma1BHwsEG+ReBI/J4WzmC9mneyyxsJ3lOg+4=;
 b=c+bnAMJ0btJZjtyA4Rt3I2+GX35RFcrr7y2BEsSTXRMe5ZL2V0iHSA9ZYGo4rKamZSMS4SpyDQaHDgqgT0h8AnFvV9G0Cw68PJHDDm75KO7qN8AS2N5NRPG12WQvTOVcXN9XiZBfLlhgwlVF9n49nYhAtu+TseFILuCKM4ciBRLq4i6ccYBK/1cbJSigoLD+chfsOms9NquqNCo2m6GtMjoJegOyBrrQPh5IRvDyqm6IVpXlAMY9rRSUAFOBZ4KHLlg5Y8bEBkPUX2SubyoY5XOfBp8rE61VZ70jNZ/pPALTbjlj4L8zm3C0JXbkhzS/W976wy1GGLtBeIctP/G4fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ls0zFl8Ma1BHwsEG+ReBI/J4WzmC9mneyyxsJ3lOg+4=;
 b=ajaJWzK9o6pkl79CIEYQot6C3nkUvSYoHEhwcSO7+rRDrgr1i0/L1LdRlpqisl1GTnbsjALvbKrJrjZlGk6P6LRsTFhQWm9gxL6orTHs18tZpAby4vGn+HuWeJxc3cTA3LwFQvno7Hy5lp60w7q+0ToHkWzfJZfQ1K1cC66GjLYEBcvEGNO5eSqOoOJtpHPLBuWPcrAO8553NhVTZ9P8Q8ZiP0Ud0RaPqHS23Yg/jYcWpBG7stSKvvNnBJgUp+s2v0s/3IAmhSytbpTeS0ufav2Raj6vZM2a7Sc7yhjXui6BNg7onHU9KJccc/bVni2Xsx4KZ85PCjBQXrk3NuWoPg==
Received: from DS7PR03CA0036.namprd03.prod.outlook.com (2603:10b6:5:3b5::11)
 by SN7PR12MB6670.namprd12.prod.outlook.com (2603:10b6:806:26e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 16:05:27 +0000
Received: from CY7PEPF000000F0.namprd05.prod.outlook.com
 (2603:10b6:5:3b5:cafe::17) by DS7PR03CA0036.outlook.office365.com
 (2603:10b6:5:3b5::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 16:05:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY7PEPF000000F0.mail.protection.outlook.com (10.167.247.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 16:05:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 31 Dec
 2026 08:05:10 -0800
Received: from vdi.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 31 Dec
 2026 08:05:08 -0800
From: Chris Babroski <cbabroski@nvidia.com>
To: <kuba@kernel.org>
CC: <andrew+netdev@lunn.ch>, <cbabroski@nvidia.com>, <davem@davemloft.net>,
	<davthompson@nvidia.com>, <edumazet@kernel.org>,
	<linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, <pabeni@redhat.com>
Subject: Re: [PATCH net-next v1 0/2] mlxbf_gige: disable MAC after panic
Date: Thu, 31 Dec 2026 11:04:57 -0500
Message-ID: <20261231160457.538837-1-cbabroski@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216154348.7dad8b55@kernel.org>
References: <20261216154348.7dad8b55@kernel.org>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F0:EE_|SN7PR12MB6670:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c20793d-24ed-4504-1218-08df6757e2b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	9aVyEj0qwWRK5qkGxEL9KEsJ/MDp79R8kUDHs0PTLWYaLRCIi/S/iyVa9wAwIpcOijcoKl8l+NRr4eGPKwrmb+7e6ISVJYaAzlLzFetsqjnDis64nH95JQkN0DT40zAMwrg37De4CoMuPaS7EwpGpFt+cmT53smLUARkI2GT5A/gNZGjNd5lRiL9QsA4V4uUGTSgng+LZManrgEy1ZIW64s3ar577h2NpkGPN8ne67mf/lzyYMmq/ca8mJrQQu/QHB4+c5oj9ME/7CYBpYzRuPKR0a0hE8DSklc6TV+9OUs6IivfJxLDgfaae9GGKQzdu3MSHHr2gpZ21uK8tS+P7x8NHYNf1CeP+VEmLTRE/vpTZF4VF4vvSEGkSrSzj6uyWgWg/bzeFMFKVo1oDMQarDW0fCM5g3qVrmW2tMZNHixy8vylds0MihHSJbTqw0iSS5UeUVmLHS1qPuVJqIxCnZOOnaRGL64P4gwTIDPohA7MCj3Y4ryjYLICAxxAyx6YOFXEGTUi9AQR5+K/hH34EH0JOQFrNQK0rnR1/49XEaFUc3cUN06exlvTkqsgWDVHTodZ8c3F1/QIe5vs7i6IF4sE2rWjeTzvZTDSR0EOiUajA8JeQsOfEpmqLq6OelJ7mQNnXRe/EjG77EO3cX7Lnpqz/JPE30nf7mX6PAIDsjsuSLPmm0dUTOO8dgZIEPlv93kl/1OSRD0StCo+VjuhGg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nE9Awn584aPCH1xxkKNWk7GLDAi2NoReq2S/AgSn1G7QwlUoef1kIw+azBrkDbxN0gq3o4K9fwusJpfOWvWEC4t6Yz65ZuTkB+9+YGtUWpZrnJpmWGaXexLDPOs6Y+jxbnx5ahBiwW8cARLF+FIICcyJG1SYEVbpmAD/vuppAgLgxG7ge8ZegD+FyfQWIrqAGZ1lzQy+mGH78uwz9hk8UMJsD3z1EQ+gWVg3Hi2x1yrB0/Z+85XkyD7WBjCtlDkY6xrZebd1cSAlqF5rndfC8ZUbG07B31VrAH47DlkA5Ap2/DBtKHpvCz/OOvDwTlqujBsw5ke+vbgONtSNSB3IsySKlQYiyWKG21ZsTSiMegbwmHvjDeQQlVJPUgg/sabm5kf4GOCaJyztb1DmQYb+Vy1+6VxItirjycrNT306KX7hIZwl/e+nSpQukBfhB3E+
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 16:05:27.2422
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c20793d-24ed-4504-1218-08df6757e2b8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6670

Hi Jakub,

> These patches fell between the cracks.
> If none of the AI complaints are legit please update the commit
> messages and repost.

Some of the complaints look valid; I'll work on v2 and post again when
net-next is open again.

Thanks,
Chris
