Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796995016;
	b=GMW8ZVG5IfPQfA6s3qyN1K2ugHSX28cc3SCJ6G4MKlJKM/jM62ddHjjOgkf4h5s3pFeD
	 TWwjQRCLHL45iYLmR89ipB8jI1MJQsNkm6BCkD66jw5kRRu5lqZ14WBXXME6KKiAhEXHQ
	 uJmPgW/WhFQC8VWmNE4GVgioCAcOS7PRNSJ7ioLQYnn3teIvKSf308kwQ351rwJyJDiT7
	 JYHIavpnQnV5+/fxbGV+gi5h+Ko8Ybhx8WKgSWOi/y84ZVcp4tXsHdog/UJJIzQdJ9q0F
	 3ozBAQty16C60UxFCJuU8WnG1ii03aRTW/PqW1tOiaSrSrFruZ2qkIHLz84DWW9QdWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995016;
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
	bh=n0oiHuxU+VOyHd7qScK8PfBTwrm/XMV2T4th/mxEhBA=;
	b=0Q7utHYMgRA5lzhDap5p51kYd78FbcBRovGBwMzx81Ccggux+4NJy1WiQf3pDdwGQ6RK
	 iCMSnWxO4crwAmtoySLhVPar+25+ZbI625jMHBUdxtPftH3RSwtN4/ihYfBdaaZzmwFXw
	 aB2Qp49UDKQm0wqHu3arK2uaKKKz0O79JUooO4SwD2lI/xXyy0o4yg3sBRjKtN0Ye7Qfi
	 9xfAQ4qV3ogP7f0dX+utelBqMkO+Fij4JhfMDclUqbJFjhy6D/Gt4X9Cg4d19kcZ+cRtu
	 wKI7JXSfhlzTLNA6y0rB8iKOQmSG4XFnEJX9IemYN/aEkr+QYMVwF1FPTN9OVRXbWzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=47Q7hrvI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.20
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013020.outbound.protection.outlook.com [40.107.201.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E101E606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E101E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=47Q7hrvI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y9IhqzFzy/FYhh64rScL7Ewl78pqZDn1UosqAQFvhA3EFmwxwDMPlJf8rfhNn9WHP62+y4/gv0pS9uI3PS3y2tNAEsci67RgAfeZXKv1+KtrfmIU+9JDWCIAonUc1IOTwdfHWLzDeuQCUG1wJCHjn+o91omRmkMBoBk5WVaglNvDO0FRmYtE7uatU9QlFupqxCWrE8b2dW5f3q01Nx+AuVy06jrehGeY6lj3q7zRneSorylrSUPQRQwIKOaA8JhFu/6ASKTzsYPa83IoLUjIZWu5r63q+Z8Cq7RaIybwcDIhzD73TBMjLursFTjEP8lVGirhaBLxd6tgJziB5tWwkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n0oiHuxU+VOyHd7qScK8PfBTwrm/XMV2T4th/mxEhBA=;
 b=j19Nmt7FYbecjKELC/e3GiFnrZkXfFhMbd+RBmXdpz06t3fEU8qVCSCGumEnhrItRv7e6EG6xR+U76vDSWoz2m/aziMFDLlfc7itskTRe21ypb1iCVjeSay85F46FPjIHAu3JyJxUZ93JXzOcjc9BB6JQuSIqrbsrqoBIuu181al+k5WctOJb2+/leQiUo7Q2TfWlOTZrTny+v4/SwhThvStMf6BEc6A8iUmVSyRp8XU7SLZjblOLnDMb6HSaoUF8ToIFar1mdOW8aXu6r3yuCqivw1dRRyEaMxTlT5zweY+24IpbkHOqCVPWrBmLJiirsXq/akF+7mGh5aqBDwaiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n0oiHuxU+VOyHd7qScK8PfBTwrm/XMV2T4th/mxEhBA=;
 b=47Q7hrvIhBxqlGt92QJYhFwl1ybHx9D4Ph/EXx09FTqQdJjr6uYLN42YbS7meIZZsVFID9DAEPexgXRdqUYkvz9bZ8+ubfr9PI0pufJ4e8uKnohggRKOrKA11pPKWDaztKf4IISWyHD6qDBBiDZ8VyIiFaPKcuX9X1u1PZ4J788=
Received: from CH0PR03CA0226.namprd03.prod.outlook.com (2603:10b6:610:e7::21)
 by DM4PR12MB6039.namprd12.prod.outlook.com (2603:10b6:8:aa::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:16:50 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:e7:cafe::5f) by CH0PR03CA0226.outlook.office365.com
 (2603:10b6:610:e7::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:16:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:16:50 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 07:16:49 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 07:16:49 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka
	<vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
CC: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>, "Farrah
 Chen" <farrah.chen@intel.com>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, <pankaj.gupta.linux@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>
Subject: [PATCH v2 0/2] mm/page_alloc: fix lazy memory acceptance before watermarks are set
Date: Fri, 11 Dec 2026 07:16:46 -0600
Message-ID: <20261211131648.280549-1-pankaj.gupta@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|DM4PR12MB6039:EE_
X-MS-Office365-Filtering-Correlation-Id: 71ea37db-05d8-4897-4fe8-08df57890430
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|36860700016|376014|1800799024|82310400026|10067099003|261021123027099003|56012099006|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261022075727099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	XtUnujzsPY/D/xf5G2v+v4TE8T6+SgF91gqNxWSNyvzMbaomS4ecy5C2loQX4j7A/AGbLziCxWyqNwUfObqNGD53niNiP8zCs8zcHV5l+UGJPcN6QaIvsITbQTJGcfGrQtYoM0NCP0kphL1fWbPx0cpBr8Kd6BaImicanqnOhHyQZjwL4nuhY4DeXYX/cKf2Hi158v/WHcvgsnzZ96zgsiW/u+p/ltoeYf9zaH12ST2B9rAg5Og1BMxNtglJt8KD9fepIxMYh2hUYuJHWBiW+K4BhHawUcbDc2i65Fpu7SUeAJ+MR7DbAeGc9/I2Pq8FQxKqO+eJoo0S6Ke4C/HMJdSzRlbi4om+DMyMuLpB7n8xcN2bSAtChVzqHMJ6XoEEAdbhcJd7J7WdtTVvwZ+g9X7kkq4OscNBDqnKDKaRUa51Xk6KXmcy0a7S/qnBp/th5s28cpGJxNROVQi+Td9imWFWB/T9u3KEE2LduJyxh5m+sFD+LMST6QBmY//s5f8n5MAG6cob5ZT/+VixHWPcofsdnA3tUqhfRc6puBVYqFPKyUhgaG9YTWHNL8yEyBCuPxow3Y9IqnPCrfT8MkjizR+gts8DHp1ANxKq8eh1eDz7iDCK+nq+WRUDqS32WbjBHmuNG/TSN2P8pWTlsRP73Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(10067099003)(261021123027099003)(56012099006)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022075727099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	oFudwIrEB8jhR7yKONSZljYF3gOgtcgMYxEB6HXbmpyL9o1oxhnVwf4ab6aQgm295UIpMKNW0BLXuGwZuDMPXU57Tv6rHdrVh1l8L2brVzO9AlwLIhlQwB+THHtZfvs8TMMM+vUxMOCXrIoITCNfD0QCpj6Xc6tRLy6Qo6fCtwBCHz/lMb6UTylIMBqScSVf0GEgH8S+zRzfIkx1OmZ43PCeQN+e6s/tSmIsAI0fcjmFKrzy2XJaO+EnlP4NH8Oo0xHyuhUiBM930VPt4tXkgt5LABLOP1DAnmJah7+TdGJKKR6YNSEVAJD3ftDQ1FiKDoJ3dahDRCt1DIWQQMLHbDHkae6nBFRRIi3nHTEQbReLS5hhdZhdUn6dPaFBPrTqQuiWzz0W+7mHMgkF7oI68oUXG4Cs0iKxQussnHdE0mky0CNqNwjH7bp4cj9YbwEO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:16:50.1858
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71ea37db-05d8-4897-4fe8-08df57890430
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6039

Lazy memory acceptance should accept memory only when it is needed.
Since commit 800f1059c99e ("mm/page_alloc: fix memory accept before
watermarks gets initialized"), a page allocation accepts one
MAX_PAGE_ORDER page (4 MiB) whenever the zone has unaccepted memory,
until the zone watermarks are set in init_per_zone_wmark_min().

Patch 1 renames cond_accept_memory() to accept_memory_to_wmark().

Patch 2 accepts memory before the watermarks are set only when an
allocation cannot be satisfied.

Testing
=======

SEV-SNP guest, 19 GiB of memory, 4 online CPUs, 4 and 255 possible CPUs
(QEMU -smp 4,maxcpus=4 and -smp 4,maxcpus=255) before and after this series:

                                4 possible CPUs      255 possible CPUs
                                before    after      before    after
CONFIG_DEFERRED_STRUCT_PAGE_INIT not set:
  accepted before watermarks    3.0 GiB   20 MiB     13.6 GiB  48 MiB
  unaccepted after boot         13.6 GiB  15.0 GiB   3.0 GiB   14.8 GiB
  boot time, total              5.4 s     4.4 s      11.0 s    4.6 s
CONFIG_DEFERRED_STRUCT_PAGE_INIT=y:
  accepted before watermarks    1.0 GiB   16 MiB     2.3 GiB   44 MiB
  unaccepted after boot         15.0 GiB  14.9 GiB   14.2 GiB  14.8 GiB
  boot time, total              4.7 s     4.3 s      5.8 s     4.7 s

CONFIG_DEFERRED_STRUCT_PAGE_INIT reduces the impact, as most of
ZONE_NORMAL reaches the unaccepted list only in page_alloc_init_late()
(Kiryl). It does not remove it: page allocations between
page_alloc_init_late() and init_per_zone_wmark_min() still accept one
MAX_PAGE_ORDER page each. With the series the result is about the same
with and without the option.

The alloc_pages_bulk() changes in patch 2 were not exercised in early
boot in any of these tests.

Changes since v1
================

- Corrected test results, v1 was measured with 255 possible CPUs (Kiryl).
- Added results with CONFIG_DEFERRED_STRUCT_PAGE_INIT=y (Kiryl).
- Fixed memory accept in alloc_pages_bulk() (Sashiko).

v1: https://lore.kernel.org/all/20261130172641.237214-1-pankaj.gupta@amd.com/

Pankaj Gupta (2):
  mm/page_alloc: rename cond_accept_memory() to accept_memory_to_wmark()
  mm/page_alloc: do not accept memory proactively before watermarks are
    set

 mm/page_alloc.c | 66 ++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 49 insertions(+), 17 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.34.1

