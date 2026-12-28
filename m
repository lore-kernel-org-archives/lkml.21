Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798424431;
	b=GvSvF0PNyj8nVvucSoUCv1uHwuku/qtYNhligo11b+TEGZ6u1zsINHeVg7R8laFxuMsn
	 2OU3Q7APoiALBQI+U1mFOMJ+jgFDcLVsuOIfkZpFOFat6bm7Fd9YtQk1jZQOSRwVslSTj
	 69QyaGzf3LTF9C44LBizy6bKt1rNPT6wOzeVCp4rWGGDH3g0hzFkJfQo6a095ut5WGxkb
	 08bRxmvu2aHxvUOTgu+qSxe4LBtG/OW+IubXRCGvmFDV8rx+vqf2O57lYUUdyyGLu4Ul3
	 Ot+EO/KUEhJwWVURS/sdCbTS3rqMaifw8/GF3+vS5xxm30V/wCZC1Jiku7h9WxDIR9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424431;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=gaAfPMrz3gfYD7YeViLi0gBCDInzPqJxDtHfuySuLCo=;
	b=Xuskm0GpF9gzKqn7X28VJL65P+Gyyf7qmd6x8GS6gS0Wbud8sWVrvYAX05iuZDUi90fL
	 M0RR+iTUY4LNfvO0JdRgOcq5kDIn9eO2iyHKX7TSEANYHer56hDKHHPoi35SgtlqKHfbY
	 76N/DGVQqeSsnlibcTG43kLUuL6foNgEpgSXX5/+7ticK4lW/dswl04UTubAJi5H8eTab
	 SHf6i4rmzqmSu3oYTMa+GCATmwR+YQY2zLqzUvRAM1b4N82EsBr3sDM2h8OFYcrBYW0/t
	 7Y/etkNgU6YdePifAIrCZNxrTxUJjlqnX2/F0eckzWcrs5bzfBljJSGt38GUhvUFspw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CzlT8FBP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.45
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012045.outbound.protection.outlook.com [40.107.209.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2579D606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2579D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CzlT8FBP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U6sAIeunH9AjDPDzKhBoU+09uKD5dyB7FkGQflcF6jiUo7MrvIXLytEXAC8ookOcYIl+w/YVJQq+pmUQBj9haf0ARoya611tB4NGq/Q/IkjLRYRlFQqDf7ajd7o9dUi+6yYrbuPcTkbLsEJspD6SCnGtQkJUBCgg+/ENPaj9As8iWmCBHBWX77arj2qLEVIwUELJyGkJkFk8diGD3jEbsc3U2H7cr2bqhC5BhPO2pU0P8UI9dVJTc/hzbE3kjmQ+qVP9ybwzA6tM4/Zx7+G1mwg6RoJMAEYyFKaWMQsMlDi3ZYpEVdylldhjDUMCFTDpUCOtxj07AoO7KeB3IZoWgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gaAfPMrz3gfYD7YeViLi0gBCDInzPqJxDtHfuySuLCo=;
 b=LF2D5jW50abRE+zw50KOT8Q1HM7f+p3EPuphw7FpDnQxnVd7CWKO58eTI3Snx81eEnRTY8M6IdDzw31NxC06+3v4a0Sxmz2FfE1Z7HjNTseYgcF8S7n3eXwcLdzSyNh/eH3T3fuAIjsz9OBXHWLL6uRq17a3+LKjBCEYaIIgis2j9jNIn1ayoWF1oXUaUCkOx+oL133cIE5/rmOeqDYGkVySeJYiJTyViKtaAlOFUqJ3ZSIQIbgi7b/8Tnks6jZ65EZ+Sz4P1rC0kCphDKF1+Y5WLb1KQvLNstjJC0Qae/Jy9//YB0wVwD4bSjH1MXpho26jwmKlKZ8S7IoPp0uQ7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gaAfPMrz3gfYD7YeViLi0gBCDInzPqJxDtHfuySuLCo=;
 b=CzlT8FBPULUHyIna8VdiAK1O2gNS1zIwOmk8rF8tgvanCebij8u98Lk9khTKgKIyaE+avsEmxXR1CteEOoLTAlsW5rS0mItYEa5gCtbLiOp7PPtrRe8huQn1eJRDUe9lDY/OUOlXImTNqjFIzskXHGF7uYcoryaILXJ49I85yow=
Received: from DS1PR02CA0005.namprd02.prod.outlook.com (2603:10b6:8:452::6) by
 DS3PR12MB740446.namprd12.prod.outlook.com (2603:10b6:8:43e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:20:27 +0000
Received: from DS1PEPF00053451.namprd04.prod.outlook.com
 (2603:10b6:8:452:cafe::51) by DS1PR02CA0005.outlook.office365.com
 (2603:10b6:8:452::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 02:20:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS1PEPF00053451.mail.protection.outlook.com (10.167.23.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 02:20:27 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:20:26 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
	Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
	<sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	<linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v8 0/2] gpu/buddy: find range-biased blocks in the free trees
Date: Sun, 27 Dec 2026 21:20:12 -0500
Message-ID: <cover.1798424024.git.William.Palacek@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053451:EE_|DS3PR12MB740446:EE_
X-MS-Office365-Filtering-Correlation-Id: e8dd77f4-e49b-4288-8e02-08df64892309
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|23010399003|376014|1800799024|36860700016|11063799006|56012099006|9063799003|13003099007|18002099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lhmAYhiWSORHlRzchpfjyA/qzpngWeaftBbhSUcAboUCMvgC/oUrgi/X3NOarkGlNcdHjHQPYRl25UVN0mFlDuYvlxbj4Mj0nmLdpxqICskYqYVgtXqKIlfCTzGBE1LvQBQCYRR2c76jd0wWQQSLv/RzBnu4EfQ9UF5gsoc6HTwXk0ic9N9D8gpAA9eNLh5BdmMB0EECp57dbIH6eNQGRYvh99UtzR5oPcJ9oggwMdjGv4OglI0wOz8oCjcRiPrgvCpp7k9ejN6Kpz7aaRKeEQohRDyBI562GJCw1mHUPHdu+BtmUEWCvC2hHMPi6R7ajwdhjrYdERioFPGSWs9Y84ecw1emoWfPaIZBDmOBooUxpFlx2e8UYgr8XRmxP6egjb4gS0h1do5XoyF7zpBP2A7FGM1FLhh5jC9gUJVaoFxtTGx8hSAZmKedLyYMowVGq6UdowUbzTB6JLafmWn3/sGRigXf6lcV6hKCxSuCsCx+2PeJ7TqjBg3Y6TjxUroE8QIgSCHowWQZ5q/Jw8IEWeY9ZDUgFzfIdikzE/anmupBfGhdKWhVQEf69TKZ8UZKEUc1PeQ5DScFZExrXFeQ2h48ltSTA5JLpdnWSaTQBrlHuD+jHaGBq/06YeqKSrThKkL3ZXvJA6GmJr7j8ZUOGA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(56012099006)(9063799003)(13003099007)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lUtmLhbOtaMfTVCvKMXB0qBib6PlGn48DXTHB+nFHp1JcXy2GNKhvb4H/cWf+tqBFFnONt0H1Q6QTgPFQ2wb3cbZ3JoBgq3kK/8lkJqg9rjkmAD2s9W3YoWd+EbmGs1njqSQsJncJZbBJxW8ZLlcAhGYf++S1hrvtN1g27+DIlp+dzklt2xgp5iBOCgZMWaAxdfyj7TkuMNZkZta9jmJBeH5oeIbdmyPBxRrPwaOfR0dJRDeq3DXSNGv3pbPQ6jk1it1YIsjoKiqvk2W86XokKHO3yErDsezPR42Bl/Ap0eZTPs+F9U/b5MMrmiB/RTI2hk1yxPRRjqnaSwaJPhTbUwMgmv32PuLOSkhVtQEgxDYJnrE5EairXBpfrT0/KQqimLO6J/y4zTzEY85iu1ILxMB28ENSWTQGbQAhpBpPc6X/GZ8ZFZ/tMFhNPJ9pgWa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:20:27.0134
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e8dd77f4-e49b-4288-8e02-08df64892309
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS1PEPF00053451.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB740446

With NPS2 or NPS4, amdgpu restricts VRAM allocations for KFD and
for each partition's render node to that partition's range. A dirty
allocation can get progressively slower as more cleared blocks become
free in the range. The first pass walks each of those blocks and their
split ancestors before it finds a suitable block.

Patch 1 looks up a suitable block in the offset-sorted free trees and
drops subtree_max_free_order, which is no longer needed. Patch 2 adds
a performance test for dirty allocations among cleared free blocks.

Changes since v7 (Matthew Auld)

- Simplify the tree walk and skip branches beyond the range limits.
- Skip the dirty tracker lookup for uniform blocks and exact-size
  mixed blocks.
- Clarify the state names and selection logic.
- Put the new performance measurements in a table.

Patch 2 is unchanged.

v7: https://patchwork.freedesktop.org/series/181880/

v6: https://patchwork.freedesktop.org/series/181139/

v5: https://patchwork.freedesktop.org/series/179088/

v4: https://patchwork.freedesktop.org/series/178969/

v3: https://patchwork.freedesktop.org/series/178108/#rev2

v2: https://patchwork.freedesktop.org/series/178108/#rev1

v1: https://patchwork.freedesktop.org/series/176957/

William Palacek (2):
  gpu/buddy: find range-biased blocks in the free trees
  gpu/tests/buddy: add a range-biased allocation performance test

 drivers/gpu/buddy.c                | 455 ++++++++++++++++++++---------
 drivers/gpu/tests/gpu_buddy_test.c |  36 +++
 include/linux/gpu_buddy.h          |  29 +-
 3 files changed, 363 insertions(+), 157 deletions(-)

-- 
2.43.0

