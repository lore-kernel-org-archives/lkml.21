Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733995;
	b=jEX1pB3w1P+g9BzD/qfZtVIoIw/LMTKgXUKHhBtbglNABudAHEVC8Rgt8qKQBi5JcIC5
	 30/NC7HO2fqP/G2N79W0S6sckufwS7kNKBxltns2f0ix91VO4fZmpblU+fp9EFNvCRzO2
	 VTlUlFChzeFSzn0OYlhjpx8Iuz/ju+jgna/xv6LbmwC12IPA73dEOCnZFrfvQenpUtdvp
	 f0uxM8Yv1dCJuaoY84SPPrL8IlWiThLiUZZK/RSFd/N/ybbqs5LyUhme38Tv/jVhAZGuH
	 cYR8rtarSmK8h4+pc8W8XNXDtWd9poO6PLoS4dCe7AOx+vpFlFtOx5wr6pVEEH1XzfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733995;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=opPJTTJQgdWvbAzpkldj/Mhs3/vRtQm4XGVD+66Fi5s=;
	b=n8vijn87+0nZGB6mNQ7Elm2kYe72ucMt3ajVs/X68Vt0qokJFClWgaewq1HGdTlwAWR+
	 JmGRSz9BlmA/BE5WTLw88u+scDLeR0nhXzCS8RVheRP7gWdzSkPajDkganImIY2Xi7Lsu
	 iZxX/DDxVgooZFd2fTu26smrIfwi90VJEDnGfKUpwvfAlXYxNWKyt3v7jT6zLyIeIEzLd
	 SJou+1FtuHH6oElbHdsPpHV74zX7IPGUQcRxKrvFMpmX0mGpjKJzv406k1OlspSLq+gp+
	 YlaqgJY51IvPEWHywmJBO769d0FPuqAIZW11sxpHZ2BeHONf9KcIZNidhWgK9HF7cTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Dk/GJr3r";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.58
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013058.outbound.protection.outlook.com [40.93.201.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727C8606A31D;
	Tue,  8 Dec 2026 12:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Dk/GJr3r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQuJ32oSISRbnVIS2TwHFqmRmKd69YI6C0G/vQl/EDyNdqpPXxAp+LojvtMYEGc8AXeFxjPui3kSLft6yF17+dtXi6psRt4gm2Gsqg8PbbdiTqUKmodMsVMnYw8CKaYd1KufYsLIz+7HA/bYRD8y0hmpPPVWMJTR9ei6HwCARqOV+fu0zwsUKGpkT8xadnlPEgZEDBJ1x5CoXUzWLFhmXLGWsilVDed5xS5CVlgFuyRMQW75d1oXi7Gye4f+/oaWFJJPjgwnhHdwKhPTVYRkktSS5i4vJK3l5bMLakE3qDicybGpAsmOvVQf7z5Vz+abE4WN2ZYYRckbZWw3WqO4Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=opPJTTJQgdWvbAzpkldj/Mhs3/vRtQm4XGVD+66Fi5s=;
 b=RcsKFBxpTh6XChvPAm657Rx7/D7XlqGJyq5tdFzKp1Me9dRQzmoi+jmxAAgNX+NCAUmrNn0mKPuU9HPQFcO8sqIa0olfIwAHw+YZ4gGEdTgU7n5gyFxSoiVgB6dVL6YK1bijgP20go99DX3Rh/VgpXpfTBXUTJ4ZlEoBKMWTCGh5xPv490BZg5bIc5s6H9mg1LjBdACVO/v3X7xhho5Hh4hvXjqhNvD7UNTmVDz18ui0i5wY7FfZSRZ0ypsexUjChtkeZarupmdt/IVMBa43tWmXpzj65htyqxuUKFV6GesZhTUYMJRdM8jSMuBPiAkt72nfom/l4Va/2pt0hNFwtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=opPJTTJQgdWvbAzpkldj/Mhs3/vRtQm4XGVD+66Fi5s=;
 b=Dk/GJr3rWmkDtWBef+eX8ZpJXXa2//6XV594/vcExx1o6XQYGj2E44LY70+65QS+AJd39JgYlUHtf0ktHmAnq75EjTamoa/qfvWqMPdRue3eVJQQgXQPNt/5Um1ODFCJSVkl13Z0aNAj/exZ+EmO1R2X+v8rdAF0c8yt9xwJwLg=
Received: from CH2PR18CA0034.namprd18.prod.outlook.com (2603:10b6:610:55::14)
 by CH0PR12MB8464.namprd12.prod.outlook.com (2603:10b6:610:184::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 12:46:29 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:55:cafe::8) by CH2PR18CA0034.outlook.office365.com
 (2603:10b6:610:55::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 12:46:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Tue, 8 Dec 2026 12:46:28 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:28 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:27 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 06:46:25 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <shubhrajyoti.datta@gmail.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <haydenrinn@microsoft.com>, Shubhrajyoti Datta
	<shubhrajyoti.datta@amd.com>
Subject: [PATCH v4 0/7] EDAC/versalnet: Fix error handling, teardown, and robustness
Date: Tue, 8 Dec 2026 18:15:13 +0530
Message-ID: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|CH0PR12MB8464:EE_
X-MS-Office365-Filtering-Correlation-Id: 65b11a6a-2af1-46c0-b9c2-08df55294770
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|11063799006|6133799003|18002099003|3023799007|13003099007|10067099003|56012099006|261022113327099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	pNoNnxbFNF0OYZmjfj3u5Xgyq++PKwV4qWjXPCIjmO+6WCB09dHnldQa+Hu+T1KxXQADKcW8w85QQBdxiU4Xf8CZsAw4L5ORwVA7Fk9KX8KgFSEqXelWQy3FHq5e6BXaJqL+kBDjdEKo6Y6NBoOZ9IlA/QGWRSjBgp/g6iRaDAnxQVSQCfRhXgn+6Gb56tGvi4Qou9pjgpuBrRYj3md5Nw6f4aKJ0wm71E3x9RL3xNL/8xEQJoXLZcpcW52ztM5HaxSf095Cw/imESzMhyut+sszBd23KkNioEoBHcNHod9U5l0zKC3wnu+d88zKj+/BF6eid1kMo4gkGSGIfXBMCz5otChEvXlgll6DjYMvZs7j8TF765ASI3uzv/nf8G6PUhv7eELbmwvECI/CR0sUu03C6gCHmWYN6r183Z4OsShph6XfjHovztoz8Igo+kU/AKcGOhmdkbTzmmPSqZeNP48o6fMCXvylvFnE4WKXJ14DV4JMo16d1xb90mABTc220DOhJmHQbfJb1JXSpAT07ryuVLsCaaljCmXRN/AaXrtyJpa9kZK73m2u5xA5TAhpmBirGNiImuWn49rKt8J1iyssV+hxTV+2k9v/E+d5oXQ0g9OZAxSbY6t/T33jHqXF5VEz9ondfc87FjuVRbuR2w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(11063799006)(6133799003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261022113327099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	poTUR1ndBAz7gaBAbqaEpZI8LrxyglcPvg5+ULD4TYNbGKW3IYUcH3AIZkmCDbBP8Jdopi8O5bvtNV/ypoqrcTSylhOaX5++f2DCzj1rUKiS+1PatSn24pj2O7Xd0u03eDmE7gHvZ6FVIx6qKkkd0YqGiI9jXsul/nTmUAp0HRDH5fV01rTdbXwMRM83iXuuXQ7YdOX0TEgOekEJsmB+H8/f2I+KuN/majjhJGG9ieC52/S+EXuXuDeE37PZU9GU92hUe332WlG4isR0LebllPU+c3/SZ3uIxJS/hNK0iHOIRwMmCv2tC8qYOweEGPXmmLrpjooUnKpKUsW3jkabfSPXED9mTiZBVcGILkZCPrlPv87FNvchVRtKr1zQzEcXdKFSWJ1IPycrRLUDbR+X3NcQBbUcQV+T8m+d5h5PhZAU4biSaFSA6T/A7nKhE7cC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:46:28.9022
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65b11a6a-2af1-46c0-b9c2-08df55294770
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8464


This series addresses several correctness and robustness issues in
the VersalNet EDAC driver, including NULL pointer dereferences,
resource lifetime problems, shutdown handling, and probe/remove
path cleanup.

The main fixes are:

* Robustness fixes
  - Add bounds validation in rpmsg_cb().

* Probe and initialization cleanup
  - Move platform_set_drvdata() from init_one_mc() to mc_probe().
  - Reorder probe flow to initialize MCDI before RPMsg registration.
  - Remove unused pdev parameters from internal initialization
    functions.

* Resource management fixes
  - Fix error handling in init_one_mc() to avoid a potential
    double-free by reordering device_register() and edac_mc_alloc().
  - Replace sprintf() with init_name by dev_set_name() to avoid
    use-after-free issues caused by deferred kobject cleanup.

* Code cleanup
  - Use a designated initializer for rpmsg_channel_info.


Changes in v4:
Remove a comment as we are not registering only one controller
Update the commit message
Check the received length against the RPMsg buffer (header and payload).
Check offset + length against total.
Treat offset 0 as the start of a new message and reset part_len, so
one lost fragment does not cause the next valid message to be dropped.
Check total for the CE/UE error IDs and add MC5_ERR_ID_CE/UE defines.
Update the @dwidth kerneldoc.
Reordered the patch
Move the "ready" check from rpmsg_cb() to msg_is_valid(), limited to  CE/UE
Shorten kernel-doc for @ept_lock and @rpmsg_ready

Changes in v3:
Add reviewed by tag
Update the commit message
update the numctrl check
implement get_dtype
use sizeof outbuf
If it is a split message then discard both the messages
Updated th description to dtype
Update the memory allocation in edac_mc_alloc
Update the kfree sequence
Squash the "EDAC/versalnet: Wait for RPMsg endpoint initialization"

Changes in v2:
Patch addition for the rpmsg drvdata race
Adding the device tree parameter was suggested in the review in v1
https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/
New patch added to bailout if the cdx_mcdi_rpc fails.
Sashiko comment
"This is a pre-existing issue, but are offset and length validated before
being used as indices?"
https://sashiko.dev/#/patchset/20260724171945.2812749-1-shubhrajyoti.datta%40amd.com
New patch to fix shashiko review comment "this is a pre-existing
issue, but is the per-controller width overwriting the shared
state for all controllers?".
Patch addition for the rpmsg endpoint race
Add reviewed-by tag

Hayden Rinn (1):
  EDAC/versalnet: Wait for RPMsg endpoint initialization

Shubhrajyoti Datta (6):
  EDAC/versalnet: Guard against NULL drvdata in rpmsg_cb()
  EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
  EDAC/versalnet: Make get_ddr_config() return errors
  EDAC/versalnet: Add bounds validation in rpmsg_cb()
  EDAC/versalnet: Make dwidth per-controller
  EDAC/versalnet: Move platform_set_drvdata() to mc_probe()

 drivers/edac/versalnet_edac.c | 304 ++++++++++++++++++++++++++--------
 1 file changed, 238 insertions(+), 66 deletions(-)

-- 
2.43.0

