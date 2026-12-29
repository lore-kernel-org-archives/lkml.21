Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530217;
	b=v7pixh0XdJ/H50LOnRtnAjMlhptjD44sBuBeijaQsp6cA/FakDuSVh/8c5VbKm/x8kBW
	 3Sj0eP9FwAHu76O+OoTuop+eYcoC/ZSAOSXkGk93G2vRYWlM6N8kv2ANdv7bdL+XqrvAy
	 LBII+DGMthoA/5UwoFmImDagWv50CvL0hjt/QoA73y8CEwEoDDzNjCkLgaM7wrbh/zIT3
	 T36cYMkGs/EyhL8PUBUprobx8WACpBCEFItWdjOzIgeZfVE2o5fisF58D+WtGKOkPO0Ai
	 tfgsbt9PC4iZBXSHGFF1QDv91FT7/GoGk50zzVkUIycEQmQW1dlt06Gjk1J1PaCeYJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530217;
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
	bh=Z9pwGFGUUFsoAp734oxQR/urk+PwOXIcbQrV4+57Oss=;
	b=xx1ldgPh9iH2YjuPql/x4BnDhw9GfZiQWPZwylHer+60XjbYWiZFk9YIa/P1h2hbi4vC
	 GEOdaYa2vhuSLUJ5OIoaN5Z//UPVmuXTC3HA5fNCS3oM6i5bTduvhZSvQ6A1e82BcNDwk
	 lT9e59PKawBfwAhZI2LEvQPNfjghmj26duyZ++4MkFZ73pvEwMM0kJtjVa/Bun7DkN9e4
	 9zt9/Pf9XKp2EIflxuZsfwq0qP79NrqPXKwh5dZ7m8oIPQvMOGD5jh+MVtdVjb8zSsMZq
	 E2Kuanbqk06PBLjaumfYMnful9/5SuddD0TbhyUSxwzz8BmsDHlZTmXGMMamqRMcaFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Xl2nSGfT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.54
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012054.outbound.protection.outlook.com [52.101.48.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FF4606A31F;
	Tue, 29 Dec 2026 07:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Xl2nSGfT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OtitKDbYmD+XF8EFMIru0zo2qyb7/ZfdM/kscNzfwAf/hDCQwP/E1/Hp2UR0F/2D6foxVRRH3Yws+unhJN9R7Z7ar++4ATZRwuWoxWdAdyrmOU311RG7bdOtakPc2SeJ1XS2E7VDonvxssWGOxqpP7XxiG8ukjR5T2ixv48tvqIpVX/oBYJS/HWgR/TQNcWZIHon1EFxvzBnH7SEfT6L/Knis1MO38d/ah2eVV3bWVS+Nzp0dfwEv+2YdB30Yb84ya36ahaDodBLL88PoQyhMi1Nq+Dw8Y1h0/qzrr0T3miEQKftoCfbr9dNPGDeIXx3jM0VqeZLox9izB9YGUAzYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z9pwGFGUUFsoAp734oxQR/urk+PwOXIcbQrV4+57Oss=;
 b=vPjFV/jZx39ohRVGxEhVDar3bSo5aMFcQOJUfQEs7hQ/rSwF9AFoKSWBSi/L8qk0KGaZTJ7ibT6/qH0vTDwWotqfqq9ikyF45279VDM02fKFus2G6cATvQGkdAmhU/VTW4ZwBXYVOrPWh6uQlgagaZFEpKECAgPGRmCWTbkmXf5HxhMeVB0xwBjKzKqeNLerYLAxryXrz9YpTOfgVIyBivpraHsFHoml77xmauUqPvvOH/2ixyF42IqeH+nY35X5MBFmCxIt3PO7UOICsCfk72DogNWVCrxHey61Ky+Y8wjuT/R2m32/vaNSU8ik1f4ImCrYwwOL4uiLIArj+oIyCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z9pwGFGUUFsoAp734oxQR/urk+PwOXIcbQrV4+57Oss=;
 b=Xl2nSGfTjy6PvQc6e/Bt+pQ6fbhXA3SRLegj3SKR96wJ3VmsW/vBbxZCtK9g5jeRx+HHFUCN2/dITyUtfTmIOa1duyyjPWoHdBKMpUm/ePz/nE9qhmQUvdehBmIaUlSIOrhqPXCRT/AETZDdt4X4bV5IqeeT/t/tIPYBYG2/iVw=
Received: from DS1P223CA0016.NAMP223.PROD.OUTLOOK.COM (2603:10b6:8:44e::13) by
 FT1PR12MB352093.namprd12.prod.outlook.com (2603:10b6:170:a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:43:33 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:8:44e:cafe::2e) by DS1P223CA0016.outlook.office365.com
 (2603:10b6:8:44e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend
 Transport; Tue, 29 Dec 2026 07:43:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS4PEPF000001C3.mail.protection.outlook.com (10.167.23.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 07:43:32 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:43:32 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 23:43:31 -0800
Received: from xhdlc190484.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:43:28 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v7 0/6] EDAC/versalnet: Fix error handling, teardown, and robustness
Date: Tue, 29 Dec 2026 13:12:41 +0530
Message-ID: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|FT1PR12MB352093:EE_
X-MS-Office365-Filtering-Correlation-Id: 920be326-9902-469f-9cc3-08df657f7019
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|13003099007|18002099003|261102123227099003|261026121527099003|261022075727099003|261022113327099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0NpvgplVV7V0Mbz501gGJZQQ4NBW9VlFNAXIhB83JxoULZNQNYy4ZgneWIritFN7g/uFKOI5iWxo296cSVl66evghWzlaWQ8K6aldEjlBIGf+w044baW8l6ZJxALjptp21ro9nIJkcLfGXi+h6u6zEmoMgRmkXogTIbWkPHyVoiPG7oDEb66TSxC68FCulEK/WAwNzH1A9kuewSyKIcmmArljC0HixA8WVHMjbbwDwjqjBC0r2duhBbxrIpAFPpD9RyJrNH5/WA9F0wZwdAutxaxnruCek+2HRPFDY/m0QZZ0zQSJRQytS0o/V9bkSn1+WxY1ZeFeXGuCuydIqSkrC2KXABwTAdOK7GDgGbL6Zd2qcexDZy3XOp7Xs5VDdmIQZSn0xBwjYfAJzdQgzW4bwvQKj1CFfuKFSgmVxsvl6L1VXt5BXfw8k+bIyFtzjqMr41qfJs+Ff6BuRB0Bp2pbgyknOMIXBEchKSTJ3tHnc/xYA00va10dUVaBJxPtTjuQmjJE+T3QM4m5UnceG0e/S9Wnctfy+/Rb0jLOtpl8dIPjPmG6yU3V5GB2JLS+dxUTbwglWJOIN59yQf1XRd+tyrFNHV7io8X7GTA/EW+19Ad0VPFfYTiYPiDCrkGzutSaaojXjMyPigXPjvX1BRqKg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(13003099007)(18002099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022113327099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4IaObe/pcugTnb4YvGQ4UdCKcLRuVo0ai7TgZnlexseV/rFaf6prK6astYAvrqZ1sM9RrbWp3Fuoo4Tklvj1d9BKVmyZmWo9zMa0EpTmLT8Ayfj7MIc1JhbVHKB3PhTyhn4eOOai27gi6u2eEiNJHGUrkR9c09s3F8RHA4xGA4iG4AggviKXIwonmSWGNZn8cpTRwwmY2F7svK8JCN/t6MXhVROUU4R5AjswzH8xThzGQHKdhkej1xPfGoGhzvjZWP0vjOXO5ePxewlnrC07YwTls8BO57snPVDoHOFSD5FD2SF76XrAgYEG2k+1138rwG73i1OAPqzcGYT0zoEpauTZqVk4XvcIS30V98pQVpPyZicnIOo1uJRTtaogPRaOOJ1X9RaLMUEU73kB88aS6Ft+zP4a0WHD1AYoEZFdX+ZG5RWYjSFlR4qhXG9k5tWH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:43:32.4341
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 920be326-9902-469f-9cc3-08df657f7019
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB352093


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


Changes in v7:
Merge the removal of the endpoint to this patch
Use the local copy instead of re-reading
[Medium] EDAC/versalnet: DMA double-fetch between msg_is_valid() and
  rpmsg_cb()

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

Shubhrajyoti Datta (5):
  EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
  EDAC/versalnet: Add bounds validation in rpmsg_cb()
  EDAC/versalnet: Make get_ddr_config() return errors
  EDAC/versalnet: Make dwidth per-controller
  EDAC/versalnet: Move platform_set_drvdata() to mc_probe()

 drivers/edac/versalnet_edac.c | 302 ++++++++++++++++++++++++----------
 1 file changed, 215 insertions(+), 87 deletions(-)

-- 
2.44.4

