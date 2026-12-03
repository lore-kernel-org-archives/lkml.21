Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310503;
	b=j4r/5w6UD0m+rb9DNWxCb2+PlnxGgNnlQ4OcfR++WS+ZpgMIL96HQVEwOzR8LA3edCQX
	 nw3/UsG+KMmYKRUZS/Ujmz5EI0fUnegK/yzzNf75JJWOje1O9oIyajo5ICpjv8E9rYtip
	 wEMnK2MxbJt6KmkV/K31vlD9kMmPuhBSaednffVoxSQzrHAgV0v8EQartNiQlUqleXaO+
	 8nSE25gSkvla4fLEYs5uVk5PbEpgY+QoluzqsnrS5TS6Ornt+tFX8BWooAXDvfQcnoahU
	 4/uEoVIDzoMJYYiJLb77+A5UEcF+r5y6PHvyHndLcsW0pgDMK+D4e3jJmvJJWBPHyng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310503;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Qhi7TVjgNHtSTpf75gZE7tQObymonBgmJiabkFIAThg=;
	b=ncVK3xdVhmzi2335nz0u91JxiOsqsqqcKYP0wAm2l5r3YrXtqw8Yjav7EoMJXj/B/tDd
	 kLYarDV3xWsbetz9fELsQkLGJVdBj+XgqH8BGktOksYrDMN65yZ3DEqmehyt5I1bOSKBV
	 uTeoNVSKqTne8f86UXks6Yso1DKHPuglV4Vf5qpSKjOGdCG7kpdvubDd5xkkS6KS8Vfwz
	 lHpkdegwkMSB5h3E39kIigdd//cZBN4ZVWlAl4W1FVB3gjT6hbvdkDmHnMiex9VJSpArr
	 Sm1PmsZTinp82Sz6On0QXHt1BuyKRTZUaT0AKx1EUNfqZ0+HQft8D6D2V8lRyeixIEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="P/VSWciE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.28
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012028.outbound.protection.outlook.com [52.101.48.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C70F606A32C;
	Thu,  3 Dec 2026 15:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C70F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P/VSWciE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LzVLFSewEbVhpQ/8YuECRSDjzolveKXEm5U/W02dfK+ZD/7KHck9yX31DmvMFvGC+kqWq0yAB4+fo1C/IBiR3cCZqESHI4utkOX8KKKHpDe9zUrBLB08Gv0mz50i9DlsCN38NI5vJwNoF73YuKGyCnXmtHZmNH3xCBB/2uon6HZNE0JRmoN/ShnEUiX68R96KFfmtVJubOKDOB6byI1+yS3g2hVIljj/C/2i+NutglOYHGok3gnQrcK5R+LsfYokahCK1ADHpL7uGVvPdAo27QQ+YmTkNYO4c8ZOOLntUavxJ5Z8bgRCg68UElF+qsecuEQataqJpFVLerAr1ojY9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qhi7TVjgNHtSTpf75gZE7tQObymonBgmJiabkFIAThg=;
 b=QNX59x6FNoqSvYpYE785OLP032rThr/lwq5ubRpb/s6nVy1eM8QP2Fo4zZ5HWwQB82WEg9h23LZyBFUWMcK6rd3jFUXHsQRUEyE5Nfq0GPBWH7+639iBq+yXsjXQGOEKQzyv10KSC7yF6+NwJB+5VIb7qNCXAiEWXwajcCvrRodsWja7wM6J6qaALFDeUyEiH/DBd7dwM0GuwhmsY8FKWSWjccQDZouieefkS41q22dq0RiyUZJ1uZPRcQbiQwq9QAiGd8wKB6GfLfOYe0Wz2xP83uWH9ZEGTjD9MakZBHpBWm1wnRNKmeCNkUHEBk3lSMzpv36/+DKx84VeYvPiGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qhi7TVjgNHtSTpf75gZE7tQObymonBgmJiabkFIAThg=;
 b=P/VSWciExPer3VuE00pP/wwlbkEV6DhkVipzzEB2qdpswml0uYL86zkbFNzob//pUskyGgvGwXWsDRDboW1IlTWMnlI75JIXluas4ADqYo9sLlHt4g9yBAbKcMZeHldFO6QP2MkxQ7qOl82VWbVE1n+Rz7oV9Go3iL1zJ18UqwL4XKsbW5TK9ngIIXWOQJ/aZIVvBLm3MJIN/ieJ9pmgF/h4tVR7FdOhVaI25rYbYYfDay6O8L9VxEAtzn0N7iIeQWXS7MlRs5E/gzC2IhwWt0nKv+dIADil5/4Lb501cMaLxXpKKm29CfqFT69lVAOPvoiX/6GWMHmMGBAKfdXU9Q==
Received: from CH5PR05CA0008.namprd05.prod.outlook.com (2603:10b6:610:1f0::17)
 by CH3PR12MB9314.namprd12.prod.outlook.com (2603:10b6:610:1c5::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 15:08:18 +0000
Received: from CH2PEPF000166BD.namprd04.prod.outlook.com
 (2603:10b6:610:1f0:cafe::c) by CH5PR05CA0008.outlook.office365.com
 (2603:10b6:610:1f0::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Thu, 3
 Dec 2026 15:08:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF000166BD.mail.protection.outlook.com (10.167.252.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 15:08:18 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 07:07:48 -0800
Received: from tuxedo (10.126.231.37) by rnnvmail201.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 07:07:44 -0800
From: Petr Machata <petrm@nvidia.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <zihengw03@163.com>, <idosch@nvidia.com>, <petrm@nvidia.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v2] mlxsw: spectrum_switchdev: fix wrong list
 member in flood rollback
In-Reply-To: <179630676913.3146.11195765689296855371@kernel.org> (netdev-bot's
	message of "Thu, 03 Dec 2026 14:06:09 +0000")
References: <20261201140545.1572541-1-zihengw03@163.com>
	<179630676913.3146.11195765689296855371@kernel.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 3 Dec 2026 16:07:41 +0100
Message-ID: <87zeums8qq.fsf@pmachata.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BD:EE_|CH3PR12MB9314:EE_
X-MS-Office365-Filtering-Correlation-Id: eb3e443c-b06c-43d7-4eef-08df514f438a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261022105027099003|261021121427099003|261021135927099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	6O6NKPUitSzI/NP4sX7ZxovQUWs/VArC2Fy7vgz7C+TTEWB0ZpUKKTSKlx9wRr+pTg8RMnRWZwuaeacihsKup0JksGG2cE2dwMgBF/TONQk8+Js54EiYWIWYtAqqLaSP+XyB4YBrM0op1DwJ2l2vXM4lNYq193OM5R0VuO7cKjJh5Iihb9F/ZHNeRGUOa6wvEzr3s/w9PR45K5tt/UjSUfLjlaUS1KePcgsGg3jeunrkibUjPTMvLDZzXNG2xiEm2SC4JvqWAzJ7kTRQwBngbhv7adYo1l3zZnGQORNa6nbUYbxWBOQL1YzdJDdmLnlD8n9vH/5pdx7yCrbrs8g7xNsw1RMI6I0C8T6WTaZrNHV4+eQFVQ4GGhYWn/fAmqNGXE9AZtsGnKQdUCZpB9EIFy59sjesxAn7LYHZVgzGqrvMHNd4ElQuK+UvMuPLZa672FTe/MNuW25cay3lnRshrJNClTxTpQmMB+9BSkFZRIUkQaH2k1w5/xCuXjUDNSzNEsi+BlAHt6AZNk3cID3yWd36MpXU3MWg99qgnKZIBJaQTD+1A1kPoMazCdslrpsLjAH6Tfu/ry+eFj/daxQd04CtlX17JVVxYwBg3xKI/Aq8xMFfSoUG3QvKbdcl+Fg49xh+nHCN2W9F06NiWCtGkNSMemU7UGHwDoqodZzkw4LJ5m8IBwLb8102jonJITEpBGvwcUEa8QjmmhoMaM8E6w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021135927099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	crXYLfgBrKMDXYwmv2DeUrYVLoGz7HjSFfRSajh1ao42DnE8p3s+XHQVoJ1QOs8KX1Sa2jdQ/0roQeD8pdOZ5N6mEo1rH89G+ggQBioKi/GQVkilOv3c25cLH+Bt/wBdJkHKD6WnQrF0lLtqR3uWSE7FNcH3Dww81snO6dMkvfEwVUYMMZphZyY2zYlobKS7fS+nJHlO0lIMcOQ7gpshGHmzEmH0Ltd+cTAL0kukb31JBxCY7lLYxOJ1oQPKZc8ZZHv986EF9+K6swAi9bsk39R7JSOLWwfF1K5BnHAsiMUG+YAkwLOof2HHY6/H0FkNP1S6fVqorCybW0R4CAnG4CvhlGhH3qbVGGnI3v78CD6MzmEbdDD8E1TUbaCV9eM9UeoxrNTqzV+Npl5klg4uYQ1lwbLUsKpyDiRCWG+1WClT45IN9tIHmNz81HLagRW6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:08:18.5487
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb3e443c-b06c-43d7-4eef-08df514f438a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BD.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9314

netdev-bot+sashiko@kernel.org writes:

> So the old loop walked the failing port's vlans_list. It called
> mlxsw_sp_fid_flood_set(..., !member) on the FIDs of unrelated VLANs on
> that port and rewrote their hardware flood membership.

> mlxsw_sp_fid_flood_set() then follows fid->fid_family and
> fid_family->flood_profile through that garbage pointer, which would likely
> oops. If it doesn't oops, the walk goes round the circular list forever.
>
> A bridge mcast_snooping toggle can reach this path:
>
> mlxsw_sp_port_attr_set()->mlxsw_sp_port_mc_disabled_set()->
> mlxsw_sp_bridge_ports_flood_table_set()->mlxsw_sp_bridge_vlans_flood_set()
>
> It triggers when mlxsw_sp_fid_flood_set() -> mlxsw_sp_pgt_entry_port_add()
> fails because an allocation or a register write fails.

> Documentation/process/submitting-patches.rst asks for the user-visible
> impact even when a problem was found by code review. Could the changelog
> mention the possible oops or endless loop? Otherwise the fix may look like
> a cosmetic error-path cleanup.

Thanks for digging up this info, which is henceforth available on the
list! Let's not respin for this though, please.

>> v1 -> v2:
>> - Retarget from net to net-next, drop non-regression Fixes tag, and add
>>   Petr Machata's Reviewed-by.
>
> [Severity: Medium]
> Should this keep a Fixes: tag?

I don't thik so. This is allocating non-atomic memory, the failure
there, especially in context of a typical deployment of that code, is
not very likely. Register writes don't really fail either, at all. Let's
treat it as a nice cleanup that it is and not stir the pot with the
backports the Fixes tag would inevitably prompt.
