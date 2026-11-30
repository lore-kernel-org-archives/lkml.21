Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059614;
	b=4uHAHxStp3l3PtgUQQtXOplBf07YHZrcTbsL1um8RqNxTRkaqW7C9h7RZEr6ui5qMmsI
	 yQ6gLLv/xlDmqaPKJEPMrQrMJpN/YsGC6hFtB61sZXifqI2FN8F8SUozrpTq2DFVoU5sJ
	 ixFdtZ+1tVNNee5hs7wme5j64mwsvtuP+nmW+rSTYNCQ0wAABRpdg7u1J8jdvyjXdCiRM
	 ACdyFt+mOG0jQ78dp+HmmyicLOkOwqGMMPVdawUT03X1a+RSeB3+OR7U525I39PLvCFmj
	 eeE/IVNrEk5HemjcRhEIkIgz6Cj0Qr4jYvYXTev0Lv1efK9WbcsvjEqPrhCsocp1g/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059614;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=sCUDMF9OomAMh+B2vL0wL2OxtoC0huRsL01rzU5O1QU=;
	b=Stv0eaeNRf0aJrqoodzpI0rDZNxd4q/uLCcaPyj0tWudLrmmXycDAgW7wBJ003zlzEdu
	 RF/isEftYlN38j0bcwqmVo3PG3Jaep6XIm/rjMD9s+XhRycPkUW12tq5O8qLZNsBX9jyM
	 roGtfG8o6fDBFpSU2g8FnlXMGafTUVNMXQcPykJjdAg+XKTt8J+9aDXfGdUwe3neTcdlN
	 sNsTcAhdX3nuTTmRh55XCZNDzv9DCYMCH/ujz8o6aB9rtRxTxOw/52OOyoOToEg5gG6v3
	 RLXZg4a0MSWCEl0l3Fuf1Wx8Ha14vjU689bBLBWXrh05mLGMwxGBIHwx8pHAE/vUQBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bl4ivkcz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.19
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011019.outbound.protection.outlook.com [52.101.52.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6556606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6556606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bl4ivkcz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zm+CozuqD58lkNChqzCbB19wifzSUe9vPyGKMXSCLTn9tkRxEoMXWYFHtiNROGzp3heA/fIWoZP/+wPfKs8Zo156rYxIv7UOWCxhvexvMoVNv7etkfc20Eg+QB1yP0pEFKCyFArmtKLZmpdA+TEFIms9axfirKarwuYj4nV0/MzXku8NDFoqrSuJRYTf6AMrPlZx5an0RYOpkp574aqM1cihkUFD6Wqd81X5djrIJmfYKQffR7sBfyAEw/zBcmcWJ2L0YvyYZDqV6NJtz5ubAB+V/916VYDaEhuYK7pWU75zPcILCfCFpY0d2/GKdOgBYLMhhve7Zb6JYr9dmw/d6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sCUDMF9OomAMh+B2vL0wL2OxtoC0huRsL01rzU5O1QU=;
 b=UShQwvWAUMylGybS2ytHT9xFQW1p8n4vMJu+WwK/ZML0LocC8o7Me78seXRKtqL9ik6ZFOwH7PR2BO7R2BKF5U9RAKb51ZWi6gcJ/K30K/vfN6Pxu0Me9hLuufHkTKhzP61fg91r7ZhHAlFulHpVnJBspOt3nnkro+gU4aJI8/7C3M0TrCMc+Bvh9JBE2HCCtbGYh7FroRCBky4ucgReuBpQPYp1iPxPuzeNEoLgtnQnwF6gizE/cI3VdJzmtEyF9XX5DoWLedwJ1o0zYUMOiTlket+z+5EROtsLwDijZuaHAOyC2LWb28jtILRb0QvxRx86P0EnqfFzTP2C14/z+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sCUDMF9OomAMh+B2vL0wL2OxtoC0huRsL01rzU5O1QU=;
 b=bl4ivkczy2ti524RUW2vc/8bB+XaoB2Ha+HFzG5Y5GQIo4iKeQq8QYNwb6xt7oQYxRyfnZcnCV4LjO0Vf3r048/T1tuhrclRoLnKkZg67/0x1SE7zZj4JT0h68Z+luyi/2joi92S3ocwvfOmSWgE4cI69EpiqhjI/VQ9XXsIY6Q=
Received: from DS7PR03CA0268.namprd03.prod.outlook.com (2603:10b6:5:3b3::33)
 by SN7PR12MB7131.namprd12.prod.outlook.com (2603:10b6:806:2a3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 17:26:47 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:5:3b3:cafe::42) by DS7PR03CA0268.outlook.office365.com
 (2603:10b6:5:3b3::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 17:26:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 17:26:47 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 11:26:46 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 11:26:46 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
CC: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Farrah
 Chen" <farrah.chen@intel.com>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>
Subject: [PATCH 0/2] mm/page_alloc: fix lazy memory acceptance before watermarks are set
Date: Mon, 30 Nov 2026 11:26:39 -0600
Message-ID: <20261130172641.237214-1-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|SN7PR12MB7131:EE_
X-MS-Office365-Filtering-Correlation-Id: 02f28484-44a8-431e-6dec-08df4f071c94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|10067099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	+i3VQvn1OOK4BXqIkjy50qKgPU+MYq7jekrEMOfwWhp3bIUmYRvIO9AACh+mbCfr0qegakuQxnf93ZJYsUHxVOYZiU1BuNd8Z+T1vWffkNFBAk59bJrZlqOvKE+zyz/Ygfhaa62bS+73Nn4kZL2jS9C433O2giiCRk/PaNLhnV0pYFilOdbpPnaFyETB77npNQGzQUNxG/hqFDnSk7W5YyOSLz+dujfYSo/BOme64FhWmR/elEft7PYSyBCdELIfL5LP7WGHvfHcSj1t8tNFA68IPCYreLZGt3NIwDsEFkMKqsuci41B8IstNW3LsotOFYHFDlt+2EztkCadxohWtg6LQGEQeTaVz7Cyf2d0TQXCSM4/VM6XK6yfU0Sub7lbSBw/W/ENcjCUVJ+X+TYwHOgZHAim0qfTlMOhBStDwffYvn9IoNkYo6VP5Y5pDmjfYDsbA3RcZm3VMfTtosVug/7WbgSD5jd6+zldllV2TwszVH+fIAtwUJseR87itPVK/JNKZwpo498uh4Jz1Mlz7OC76NNse3qKGULz96vRVMEMpcdVCgj1g63EF1wcnyrwH4gyyz6750Ho4ztB4ZbfP0L7ZgdKBYs1H6WgjIxv8wKpeaOAUjhHL2jm1qoy2UPCxmRnttlSP8ZNkviVEZknEnrsnXs5aiHwkUxnudecGmaPX1ru7VJng/7bhxyOusjmLetbdIXZWdpJITom8zR6+w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(10067099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4prKufupPwqHRqFLT95nY3l0QJ8dSnLK9vcdBohln0rR29aHdHC2tJO0uGS45sflePlf1yOTGnCXmrJLvwbj63xIxCKtqfz8/NwGVxjkeeQOTjTMCLw/DM9mx9hlkv2PWAu8ZLvVIdTlKXMJhg5TqQv5HJnGa7QWT718y1JI0b+C3om7kVvakKiyZyAM8bRZPNft3doDIF0GU2uqJCwEwEanke8U2WjYuJudiEcOdJ/wcH+q3yG1I30tcZObDJbRVfweqJAxn4+PFHBL6txDPWtvBGAGXlWtFyfhW6W3qpHhw/Py0E2xDxm/SO2bmZgFAUrCv2N3LclocGsoy/DYM19lcXEg8HkeQWICSdjdgQbNJ2aOq5nLrjGmJeXdJGTEwsG3GE4QQ4llQwImIvX5AXdst8QP1O91KA2I55X/Sb7wXS8QS9Ym74F4xpSiwika
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:26:47.2001
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02f28484-44a8-431e-6dec-08df4f071c94
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7131

Lazy memory acceptance should accept memory only when it is needed.
Since commit 800f1059c99e ("mm/page_alloc: fix memory accept before
watermarks gets initialized"), one MAX_PAGE_ORDER page is accepted on
every page allocation until the zone watermarks are set. On a 19 GiB
SEV-SNP guest this accepts about ~14 GiB during boot and hence reduce the
boot time.

Patch 1 renames cond_accept_memory() to accept_memory_to_wmark().

Patch 2 accepts memory before the watermarks are set only when an
allocation cannot be satisfied.

SEV-SNP guest with 19 GiB of memory, memory left unaccepted after boot,
before and after this change:

             before      after
  4 vCPUs    3.1 GiB     14.7 GiB
 64 vCPUs    2.8 GiB     13.9 GiB

This also reduces the boot time of the guest.

Pankaj Gupta (2):
  mm/page_alloc: rename cond_accept_memory() to accept_memory_to_wmark()
  mm/page_alloc: do not accept memory proactively before watermarks are
    set

 mm/page_alloc.c | 59 +++++++++++++++++++++++++++++++++++--------------
 1 file changed, 42 insertions(+), 17 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.34.1

