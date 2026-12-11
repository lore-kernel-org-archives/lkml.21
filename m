Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796990998;
	b=WwgMV21taK9Mfk/hRZnM4ZWRrQX07YjNqd9vXYgYqmFd1n58537YqVYtQq82YqAo2EMr
	 AARbE7w3010MtKZFy0Cq+9RZFkVAg/3ekbs5yPxzhH59nXqGLJA2U58rlrhttyY+sYwHX
	 o8HFk6IKhI1SsCQ07b6adX1HMlMzZrbHeJtsBNVf5G2qIHsdf2/AeGoBGivWputmAt8bK
	 ky0K6qVjLNqmKUv7F0YlhU1MoAPvKveQUhHpPa46zqDLKZIZCxIVgxcSGHYV2PXUaIGpy
	 JlScNkwzb05DbFxvocT9yRyC7Ql5mGQ96XkehZTsK87bZncxYZ1L8NRm/cdhQd1yhwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990998;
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
	bh=/oulVUicICfnK7VPfcJmMIDm+9aWx4KBqvx02D6qXa0=;
	b=p6ZSRhdNfwbvW+Y6dxwV0zcWFHUjKFVxTndKu2G2vgEslQWHz9x51IbdJczJpSwDSyY5
	 jNXzgj4M5RDPL8qTCNaiDPi+IuU34mup3N0U66oC6aOfHomRFbVEWWCqv1T7C7WhYCQ3Z
	 QEqpD7Yi+tNcwEULx/c2q3L5x1CsxlqzmWsNEfOrHgAwFzJd71qA+fnG50BRIbGjo57MX
	 3svojH/zs1FWPC+cCJ0nNTscmuFP7DRTI8WT5mpIvNNyFi7ujJG71mEFTYWtKlN/qc7Jl
	 UjJU4ZPuoJInUaeEFUshpM+Xh4fj2S8b0w9ZtFXfkOPRfivrUUXXAfEBWPhUul+Hcdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RbThdE+s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.1
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011001.outbound.protection.outlook.com [52.101.57.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39436606A31A;
	Fri, 11 Dec 2026 12:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39436606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RbThdE+s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wklDWw9k3rd9zx0IhOODIhsSofPgHBZc+ypHbfFKtno9mORBDAdl2MADRu484q4eRfY0n/itl7R6sEGR30c/6xBgj1HpFtrQUfxa+rmQc8dGFFvv4aZu4JaH+sGap5Jj1j3ow0Nk1tdRoPUczng6bm6UI9NX2fq/cEckphcppylUycWzvBOZjLyZh4UmE7RVY49qaTiLMRsQlbQDoiCVfanRIfMjTVu2Qp8PklOj7pWGTg8nq9LGjVUZe6UbWELfA4oRqzXTonNnoRLz7jw7jWo8Ng+Pw4+YqRSn6QIKFzJfd14fDTLD2Ng1uJDa/2eaSPoefVvh1Jb+KhmOXUtq7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/oulVUicICfnK7VPfcJmMIDm+9aWx4KBqvx02D6qXa0=;
 b=vB4dL5HcLOLSS/5mvKuyZ90+S1RERqA9kHyZm0ucCF56S+kuXUU82rtlgWoe/Fw4nuzHE6C0zxBKucOaCPKyKxriqoMVFWvunBWz1kWsdlTrRTL2sHyXqp+r5S6FwDy/yOr7HhdnXpR5oJQ+ipKoC8P6Dg5pODrGRIBCZgaY0YOR4e9tswTEGUtC86GTuvlf9XDPoJCKHQAyEtA1ywFHN//JV9XDBl11vrP0/EmhZuL0DmiKrNjlbLlx8aw3pcwCOehPESP3N4xMuC/mGuwWZh3j2tp5+LF3Obj+NANHUZpHCem7mcWWMgCZnKcliaYaHylXI3lmVM8FlVUylRFalw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/oulVUicICfnK7VPfcJmMIDm+9aWx4KBqvx02D6qXa0=;
 b=RbThdE+s8EwJWFm4gVNUWFQiZgE24QGuBrvuQqp9tH3ozxlksZE2NxH+Jp3WNAjscjeaiQsq6yuG71uNELdwTOV5d2w7Yb6if0OWNf2CG88U4tp820v0dJvUBx9xZR6FYF7B786fDEujIhAqbaQ6UWRIFUuF/lXEzo0JlSluvgI=
Received: from BL0PR01CA0008.prod.exchangelabs.com (2603:10b6:208:71::20) by
 MN2PR12MB4109.namprd12.prod.outlook.com (2603:10b6:208:1d9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 12:09:54 +0000
Received: from MN7PEPF0000014F.namprd04.prod.outlook.com
 (2603:10b6:208:71:cafe::40) by BL0PR01CA0008.outlook.office365.com
 (2603:10b6:208:71::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 12:09:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF0000014F.mail.protection.outlook.com (10.167.254.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:09:54 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:41 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:40 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 06:09:37 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<michal.simek@amd.com>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Borislav Petkov
	<bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: [PATCH v5 0/7] EDAC/versalnet: Fix error handling, teardown, and robustness
Date: Fri, 11 Dec 2026 17:38:06 +0530
Message-ID: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014F:EE_|MN2PR12MB4109:EE_
X-MS-Office365-Filtering-Correlation-Id: e40f83ed-f715-4193-8102-08df577faac3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|11063799006|6133799003|261009223027099003|3023799007|13003099007|18002099003|56012099006|261022075727099003|261026121527099003|261022113327099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	3hnlnCFR6TkAxvgkvveLsh5RSBFWVRGE03Mh9S0fqXt+PVzKj1+VtV+D+JIA4ILEK72FZTM4+Fx6CzfYv7aEoMoFIzDAOWAKD7g5ebQcmQ+bJGJiekGb5PA72wrVv5MOVaHoFcyMQ5cM2x7bShxhAihVbHek6w2xyGmag5XebRswZlRDkgqBDh6ickYw+sBQ++krh5eIn0HiCp90pmgZAaOLGm2m9KbZy1PI33KGGM+o/qynvGyF4/TG79tsH4Vuv3HqrKF+HESVjsdrYCD45zIO9U/hiTOR7gRrC1HuV0YCroKZCq9jPPZe8/VjO6969yyqlYImMcR7pKvx4xCrwIZ0QGnQWsVvzpO18HcbAv3MFJuRRU7CEnLfhmExRUKFB/60iefS1jdqcoSZIZJ8GKm5IU5WQ8MFSn6mwRYaImwNdJhbYm67pGuH28JncgVyodJ1tLESMNBoz7tlaS+fxwn/r0lBMXyETWtLKJXPl/tzUDP8WPeVqKNMQPucEOdngOG5ooClGy2VYNHkkFRJ1rhUcz810n/8V9Sa2LzhxHRZf/ENx/FqNHt8QNZpNA5QMXvXRO6gokqVJK6Z9kQiXdXB/BJ07GVEQEmgl0MJrynzOKvIHt06rXL+NCKRxNhp/HGzipvsc6xsv5SYP4o6gg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(56012099006)(261022075727099003)(261026121527099003)(261022113327099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hSLzCXBN4suQP5spvm/KuYXKO6FRuu+ZPEXMhfdvc9Wl1uKmEWtUIUCAB0ooDKL4upKMd8Np4f7M9yDacXIYn9lyPO7A79b7LaEKDA5GbKVcCS//gKCRXwIl0KTYn3YJVQ5Q38XUAl/jgSfijfLRr8UYlGGvMosEOv7YjPtibsqFEB/5i8sRd1mOijs76VvXV/EOc7+Uz6lhxxz047obAP2P4+ChUDmZGIMMClyF0PopmfdItOO4c8RzeS1PSTHU8iCfg2TobMduwua0tt3M96wdF1lnfQID4LLkJd/7Z4jMxz//2WxODa+Ah/MxiFVzpEBq2hmkZNO0eJj/pWqH2oI2Qphn37QiHWXWLD9nAo2srGLJJC7lfftSHL+r5FiXvrXEPVsWavkzxuGTkt39h5CGJtfN/Vuwmh53mEl364EG2UxxecwmvPX/w+Uu0oxd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:09:54.6877
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e40f83ed-f715-4193-8102-08df577faac3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4109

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


Changes in v5:
Fix the error path for the when the get_ddr_config fails
Update the setup_mcdi instead of the probe
Exit the loop at the first occurrence of the disabled controller
Rename the variable dt to dtype
Adapt to the variable change to dtype from dt
update the return type
Add a typecast for the len check
Add review tag
Update the commit message and add the reviewed by tag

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
  EDAC/versalnet: Make get_ddr_config() return errors
  EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
  EDAC/versalnet: Add bounds validation in rpmsg_cb()
  EDAC/versalnet: Make dwidth per-controller
  EDAC/versalnet: Move platform_set_drvdata() to mc_probe()

 drivers/edac/versalnet_edac.c | 305 ++++++++++++++++++++++++++--------
 1 file changed, 239 insertions(+), 66 deletions(-)

-- 
2.43.0

