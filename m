Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181635;
	b=mTYNgXKfgmjSyseMAqF/toKaunDIfxnPMmk7ia6B/RTANjcjarWTdOHDNpu8sDg6PRaK
	 Mjils1kNMncveTOL8/5NTmpmeMJOJJxf0GAs7Ltrh/KffBccTY1cC2HHNxczh52jh0bXz
	 X+MtqfP3z+7vOirNnmellpjqQib516lUGCAiR3BzMnDEdRT2SWJgvW25CdgmTOA12ODLE
	 LKjo/jr39LPeSE+20QHyLo7zMByKP0uQT5MX2jqVQTxooPFZq+zdP9usofHdLdVXbICll
	 Q2gxoPfP0i3OVFA8OdmrJ/yOCAoJ77HDMlEWtztAUh2YXMbZGIF+K5bSVKJrb1RyUwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181635;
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
	bh=HRpRirN13zDcXQLPtsf0zVybxoEiC9bviQLmIdiZTkw=;
	b=i5rc2dWQnZ9hLtLpeBE/ej/ybCVgReozg4yB7GG887Vk+H6KLhlV+luUt6PFH4OC82Si
	 C4pNUGMJHvTS6nBjm21MQd3/a0ihB6dEEIx3qVdL1LqCRBwvhmOb0HUoyRpjmpNJWflIe
	 Gs0ZeNpXI9bx7Z2RJXAiVq/a8Ch31hRlPkOIUkOyASN5tIT0s7e/Hi3Qj2FBZtJ/GsuXC
	 jRINzEmPJZz0kq22yMrZje3zvG/UPelvFtrpFndmnjrUeO5uXtk8yD1W0MNoa0R6ZGlkg
	 pqUv8CD/9evUzeExnLpjv+yp8nPFNIhYfqlTRksj4jzwlJPBOVuofZ+pQDvNr1KDPWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2dqH+bKw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.29
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011029.outbound.protection.outlook.com [40.107.208.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D71606A31A;
	Fri, 25 Dec 2026 06:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2dqH+bKw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oN2Zh+ISrYKblow0PGRSwy105NWwvoj3TYngdn7VaF/xfZmUOTUlNghwdrJ2tWZCicmXMgNlkc5tyYt2BlrYBHySSR8Kg+0B+1hAkkI6KFBEmSGHdIIVaIxdVglBi0rBxPfSK6sh0G9/ItBkIf/QRplxkYvwZ5muuQDigFtwpJOk/Bs6wZPZoMIFljAeLzjT3o9K3uQWJwwqFqAEAYKjq80TYsNFYDv7DjpGtr6Cgso0HdBqMuwdP54Q8ufbkZTP5qaOGvX2Bxlm8BtL9QZAXmuU11/QRVaCmmnrYF4jg3aUlVmSv/wKh3K3ivcNSrBMAs708+73i1n4V0fCb5T4WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HRpRirN13zDcXQLPtsf0zVybxoEiC9bviQLmIdiZTkw=;
 b=ugJ33kRNrpY9XNm2l2ZhBlRfDzy3U3Qcnn1ypYNr51CHQyzYjs8qzSD8f1r+MoAfQrgkpn+NGXh7HeO+nRXWESIssm4PUldEeFKA9DTMBtxpG+TpKE36LemsQC1n973bmktwmTcPNoim8L1Lwpa+G2jTImlbeaG1kB4gvRjy+vmVVZvdnzlyXoSu/Wl2woL0sp5FEhtJdjAJ4JSovhC/vNeezY+xOdjB/40Dsl5XF/nksEpoZKB1q2bLqgCZPxYAog7oIACCOSuGR5IECpgEMk9pZSTcI3NLGbsdvH79+WlQYQuHEKfcNOzB69DT7IZ8NlCcEOtH2XLr9f5ZcbA0wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HRpRirN13zDcXQLPtsf0zVybxoEiC9bviQLmIdiZTkw=;
 b=2dqH+bKwEeCMZwxao9a9h2ch5nI0PUfmu880tfIhbcpKZAzqF69Vb4+JboX2M/jpGUT8L3grZQLu0SA6Hzi14Ol0WCot16AI12F/6/4RKmeDAxcIa+VYE2CvYY2fvSeqD0rdtXx2DWeVfs/tnxzJ1K8JQySUrejN0UQSgvMb4Es=
Received: from CH01EPF000C6BBA.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::be9) by IA1PR12MB9524.namprd12.prod.outlook.com
 (2603:10b6:208:596::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 25 Dec
 2026 06:53:50 +0000
Received: from CH1PEPF0005BD5E.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::d17) by CH01EPF000C6BBA.outlook.office365.com
 (2603:10b6:61f:fc00::be9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 06:53:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH1PEPF0005BD5E.mail.protection.outlook.com (10.167.244.247) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:53:49 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:53:48 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:53:45 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH v6 0/7] EDAC/versalnet: Fix error handling, teardown, and robustness
Date: Fri, 25 Dec 2026 12:23:32 +0530
Message-ID: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5E:EE_|IA1PR12MB9524:EE_
X-MS-Office365-Filtering-Correlation-Id: 07d2a8d2-910f-4770-22ce-08df6253d49e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|261223233116899003|1800799024|376014|56012099006|11063799006|6133799003|3023799007|13003099007|261009223027099003|18002099003|261022113327099003|261102123227099003|261026140227099003|261021123027099003|261026121527099003|261022075727099003|261021121427099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	B3Dce8ayrBZjCzFyvYiLLUfQr+6P0C3EFpt21W0We68sW4vDCEpo7zn1wnUxIYKwuMpCarBJpB4LUAabxpoHiPwlgo41K8Jc92cydv3OtpAwrmsb2fWCf+1jbLQwsBYia36wQQsk9NMTodGC2YLOrtYaP9VcJtpfYx8pI6UWSh/ZjrsePxh4vxQLuDlAsfe4C8o1Sdpxmuy53Is4E8hqWjA7LYtGeBQ2VMd9PrgXyDXPwX6Q/2xehva/sVu0mfOGYRtqX0V5QBuIM2JWzZ7P1pkpYAoe+XxwLx3JA8HwYowKXVGVI4V1xlLkOc+TH4oUnbrKYtORBiHWgNnpAGBFpShM2H2X+PcYh1kREeh2w85852zJ3HjWWUFEEdYdmi0dqMekGIDm7U7OakzbfWZxKNC17r8l1TssqDHU6iuQ7ow0RRRXFr5UQ4YEbzdI7MssHQefQEBc8wkCEO/o2zA2s37GUPM+7oS06LlW8WEaD1N9WkqOwFSx3I93wHsCimFC/MtgBssIVtrV0SE2qM4Z97vL99jGFnFL2j02MFzrjlh8LShwJ++CRK0c/s2L2UnGwZt+KDdnuZRLu/s75T7lFMh/tWIzLCtRjscXl+42XKknXGH6Ae4EV+FCa7lSUB4UyPVoNlhpqkgzHigvH4z+SA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(261223233116899003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(13003099007)(261009223027099003)(18002099003)(261022113327099003)(261102123227099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YdnUWuGR14ebk17J1RGJEVmq115GTLTYV0RrYxJ1l9OgrJBr/jNY7bPcfU9awT4QcJyDhI81V6el+yJ6dO6WcDmGYVc1X1ZVhwlTGLUSLsck7SJ3aA/a9ppJdqQ6bD9nNUqZkjDkkdIgT6ksUqOJrTe8XLdqfzO0BsECQIdhPX1kc1+V61yzydMnpM4GtgTBZa2T7fMDO35PQGRSBpdyFDPX/TgBRzCslnnm756oAOfvXdJESP/1OTCldxn2K39+l66VOVJwiRIkimJiO7kpkyjXacQbsbhi33cL0VFOINPyFLcE7oqNltPzknJP/gNz5sTJLpbLv4cdssZ1+eKF+YqjcjhCT9tJlqtj1nUhY/E1r/BjjmOCQ7PdAcgtjrXXw2IXD7Ixk+MKOzpivqcb5pTXAST0ghn364lz9+F6MyoGoZNvUXq72oOdoasGRBqa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:53:49.8289
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 07d2a8d2-910f-4770-22ce-08df6253d49e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9524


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


Changes in v6:
Add reviewed by tag
reorder patch to have the fixes early in series
Patch added to use the endpoint by rpmsg framework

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
  EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
  EDAC/versalnet: Add bounds validation in rpmsg_cb()
  EDAC/versalnet: Fix potential NULL pointer dereference in RPMsg
    callback
  EDAC/versalnet: Make get_ddr_config() return errors
  EDAC/versalnet: Make dwidth per-controller
  EDAC/versalnet: Move platform_set_drvdata() to mc_probe()

 drivers/edac/versalnet_edac.c | 283 ++++++++++++++++++++++++----------
 1 file changed, 203 insertions(+), 80 deletions(-)

-- 
2.43.0

