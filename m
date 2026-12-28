Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798441862;
	b=HoIYjtPyS60Ip+54w2L9eoW6aRRMpS28Wxi/Jfo5UAD1Tj1ASntoMx/mUnOkvYch4v6U
	 LCL3GhD2xBRDi4SdB4asG+7U1UHfiMEK5DM42xsEbPjjkvCRV9xgWSZwd8s6edOV16N09
	 IgD/iG2h1L75i1ehcbAgrwf5i3Xd1PHWbKjPdWyCmVz+cvCnosFpMvfVim2eVS8F1cbWD
	 b3WvAm6syEU9skI6jt9qMGRSSaNZv8b5SM5PJU7LLWF85wpmey78JRRHqeSIffw85RzaG
	 0U7EPq80/RGHmcopr18m3I9MVdItF2MfTlEXdfk7KND4s2Szjk0En2kI7FOnQyun5tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=W0bPAKegXOah2KcwfUcRzZpRHqAVjDj1zm43N9F/Kjg=;
	b=KFU6tnGJE6kpbhimoJOJS6qQZ/AEq3v2/0XfUaiGg3cNy6b7cxvuE5BaiFLbpWOtxh35
	 xUWLTDIPddxrcYqUFfig4v6bgu31okTsM8NX7r4dSXN2p+F3DMBfULMvajftcbn0Hcnhi
	 yduOn8zhL63JFWAHT2aP9HzSycEtKQrwfUubqvjbZdl6HacR3x0ggkNB+bpl5jIR3y5jq
	 WlPKaX0F8f8JtAviyqCPl2Xf9oegS7iKz+Q5fjTixSnlYDaxxuO8qz6mE4sbaJBHWhKgI
	 Y34UeIKVoTRCgCatIYGa/awFoC6ZChJEutPKxbNKatFCnTUbXJ63GFsYtG20LPTrd1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lgL2pFQe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.38
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012038.outbound.protection.outlook.com [40.107.200.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877AD606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877AD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lgL2pFQe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gEN44z2nVuCmUG8O3YX9A+gRuYBWDEmK2VsnbLSWVWx6WyXJayU21c5CJW+jk5WnC/aUrxLRC6i01b9w/zKlYZXpkiE48NOt9BMT1360mfkJAj4XFKIgK0jEZNePfuPCyTNYBbFlkA3NUb+Vlo2pUJhjhrxjcjJNmJaUmOHPO9NMzseEoD6WwqB6956PrlwBfovT9Esf/hncEJ9nbGJLhjYcw+dNFlQBtKvFzQhcW0D2JV6zHSaeJteM7QQTXQ/7T7VYAJqz73Qul/1IY2PgCYx7rTwzYMTwo9XXQJeLgZwrZKwFl/VBTSfh4X44cHCMlXxh1H8zLrlXdsV2ucQ5Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W0bPAKegXOah2KcwfUcRzZpRHqAVjDj1zm43N9F/Kjg=;
 b=tVLdcmthcy9ampqt9ZYFu6y+yeQ2ZkPkLvVAOvVfX02TygFFYiaFg/IKKPUyq/nJXl4cMYgLQIOn4eJcCcnLR/4x3bpcSnkGbEukENNy7tsSe5yoD3sqSfoOf7+rqUpl2t3eyBtsWZZsbW8KpX4PYbRmu98ApP/JoXPQCyC/X0mw7njfC/3uUE8WOgJIm9DlDJojjrI+VgUnYdGghypwNsXm3uW7qZ/CTwmxUwNjjE2nEnCNKQ2RguESpxKLBXMHxmhLLKtgRdvAOgj4rvKa1dgO/bWhlUcw653oMzJWIh6RsH/fkGoIni5U2NaJci2WVZzKL8fpNjqAG7WdzDY0JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W0bPAKegXOah2KcwfUcRzZpRHqAVjDj1zm43N9F/Kjg=;
 b=lgL2pFQexbGlg2DJMf2CESPExdA6NkWyxywAriMLl6GLxuZGhPRCvQTscJKypS1bmsRaHgiVVW2ETgyqnCCfbTAGH7LZ324q25z48LCa6P1Npn0fouJw64tiBloeSTmz5RToLzLERPVypDf7qOYz6uch070FIb6YidJlDUxOlMc=
Received: from PH5P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::6)
 by DM4PR12MB6206.namprd12.prod.outlook.com (2603:10b6:8:a7::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 07:10:56 +0000
Received: from BY1PEPF0001AE19.namprd04.prod.outlook.com
 (2603:10b6:510:34a:cafe::ab) by PH5P220CA0008.outlook.office365.com
 (2603:10b6:510:34a::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 28 Dec 2026 07:10:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF0001AE19.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 07:10:54 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:10:54 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 23:10:53 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 01:10:51 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
Subject: [PATCH v7 1/3] i3c: master: amd: Add support for in-band interrupts
Date: Mon, 28 Dec 2026 12:40:41 +0530
Message-ID: <20261228071043.864331-2-shubhamsanjay.patil@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228071043.864331-1-shubhamsanjay.patil@amd.com>
References: <20261228071043.864331-1-shubhamsanjay.patil@amd.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE19:EE_|DM4PR12MB6206:EE_
X-MS-Office365-Filtering-Correlation-Id: a1c231c5-b455-4d96-072c-08df64b1b6de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|82310400026|376014|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261009221227099003|261022105027099003|261009223327099003|261009221727099003|261009220027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022113327099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	6pdMij58OuRn97Q+V82OMI3L5W8CTY+nLyIFCniNYo+ChIx0y+JcMgbLAkQ7Waj93hDW8NhZP3lDYnbbV7m5g9Z23/1QH3oxXeOrGQVBMNrsK9AtzvJ2dp/VsFWe1ZVWHLZQ1ITmOPviZvT5d2F2wopejeCvyquXs3WDbypcscPhWFQT4qpkIc/kXd0yi/kGiNeXDYVYDwZXmIwULeW7Emjz8yGWzwXOB5H0pQJqdOCqRJcSsaBwriLAFNiTaBqHgZSpfa0QOjQkHXc0pws8QjvpZtNkY2IWCB63VYTpdjY6z3sFOemvOWUCJI1lcM9DKZ5sFsac27v8AH4n7YoFyAORZV5vLuPoCZXZv6Qkxfv1IqwHlH52rEkaAu6rxcyVAQdDMjNV+ivH7Z9dNF5UBIGWzA0qCQFq4o+rEjD6EaA8e8F3bHvGNGjetq1yb1t6v/ew64BoVbcSYWGWMxDgrdzK3iZuC5uuQFM9hwgGer+YmSJDxEei4MuAAiX4knugMhowm9p5u9Ko2qxOP8xbgHNYkmDFoILDsLahTqZU2r4YoS8GYhTthlyMy7vjK4q+gWdoP7vKcB0oB5AJ/Db/y7FnerfxL9lR3QgrLlrntoK4bjhNHzt6dFMawJ0B3P2gYNQEPy6AV5dRnHeDvIJ8p61YXEELGB0Z7ZzP8ZmlHwParzbEpgSlB3n6U2haBKKFo+Z8ZFMn3qPxrUlG/Rh2kQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261009221227099003)(261022105027099003)(261009223327099003)(261009221727099003)(261009220027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022113327099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Yvqg2R25QKIdxGYGuN+C6iUHns2mlZAWZrAQgiVyo7n2vokEnu2cMA1ylFKeq3xPcVWsxa3MMmqyHRfCOXKnX+ItpnwLRwTQsuzWOVaaYd2S0CiMWtJEAS4cOvaKoP4SkIU41u1eb/Nj4xsg0/3xK40kwdO3QGxBZHYZeKzYl9FQPo8LMvCFFwPI/iBrlFe1s3LRBR+6SuZZzYjAbU+cJe3tPO1aBVZEmnOxNGPDb7GRsvlhOOGSOPxqYz1jlwqrKglhe4csQGNRYHYgW37aJ9zpH/CjZ2hsTG1WvTfg/2yOOeF/0spP1lep6Qt473Ff9oYT0dr/Z+4umXyCztJMxZfRukcPvyczzJDGbdptB2YkQcZKDzkUgesGDo/Qg6Mh9DfywXT1a8HP5lDvIS6z1IebrHoD5MxoH2W6JbcZTEW7dFguakcQHzvXjZo6cecw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:10:54.8639
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1c231c5-b455-4d96-072c-08df64b1b6de
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE19.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6206

IBIs are reported through the optional controller interrupt. When an
interrupt is described, request it and check whether the controller
supports IBI.

The IBI ACK-enable bit is writable only when IBI support is enabled in
the hardware design; otherwise it reads back as 0. With the core
disabled, write this bit, read it back, and clear the control register.
Register IBI callbacks only when the bit reads back as 1. Otherwise,
leave them unset and keep using polling mode.

The IBI ACK enable is controller-wide, so arm it when the first target
enables IBIs and disarm it when the last target disables them. When IBI
is supported, enable the falling-edge IBI completion interrupt to
recover from NACKed requests.

IBIs share the response and read FIFOs with normal transfers and use
the reserved TID 0x0F. Hold off IBI ACKs during transfers, wait for an
active IBI to complete, and recover the controller if the wait times
out. Demultiplex responses by TID so an IBI queued ahead of a transfer
is passed to the IBI path.

Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
Changes in v7:
- Bound transfer-side response polling using a snapshot of the
  response FIFO level so continuous IBIs or faulty MMIO reads cannot
  keep the caller from checking its timeout.
- Leave the shared IBI status latched when processing a raced IBI
  during a transfer so the IRQ handler can service trailing responses.
- Skip IBI ACK register writes during transfers when no target has
  IBIs enabled.
- Set the per-device IBI enable flag after ENEC succeeds and before
  restoring the IRQ. Remove the workqueue flush on ENEC failure.
- Warn and stop local IBI delivery if DISEC fails so the core can
  drain pending work.
- Probe the IBI capability before requesting the IRQ. Request it
  with IRQF_NO_AUTOEN and enable it during bus initialization.
- Stop and synchronize the IRQ before unregister and on bus cleanup.
  Clear controller enable and IBI ACK under reg_lock, then mask and
  clear interrupt status.
- Mark the IBI payload consumed before handing the filled slot to
  the core.
- Move the DAA FIFO reset changes to patch 2.

Changes in V6:
- Clear the IBI interrupt status before processing an IBI that races
  with a transfer, so a later completion can remain latched.
- Remove the early return based on the initial RX FIFO status so read
  data queued while processing a raced IBI is still consumed.
- Skip IBI quiesce and resume work on controllers without IBI support.
- Quiesce IBI handling before resetting the shared FIFOs when DAA runs
  out of device slots or dynamic addresses. Drop the duplicate reset
  after a DAA transfer error.
- Protect per-device IBI enable state with the IBI lock and check it
  before queuing a payload. Update the controller's enable count only
  for devices that were enabled, and flush queued IBI work if ENEC fails.
- Mask and clear interrupt sources before requesting the IRQ, and make
  it available during client probe. Run bus cleanup if master address
  allocation or registration of the master's device information fails.

Changes in V5:
- Remove the IBI capability property lookup; detect IBI support by
  writing the IBI ACK-enable bit and reading it back. Register IBI
  callbacks only when an IRQ is available and the bit reads back as 1.
- Guard IRQ enable/disable to preserve polling operation without IRQs.
- Handle IBI completion on the falling edge of IBI_STS, including
  NACKs, and remove atomic response polling.
- Wait for an active IBI before issuing transfers; reset the FIFOs
  and resume the controller if the wait times out.
- Deliver early-terminated payloads and resume the controller.
- Stop draining when the RX FIFO is empty; remove redundant checks
  and clarify comments.
- Update the commit desciption accordingly.

Changes in V4:
- Probe "xlnx,in-band-interrupt-capable" again, matching the restored
  v2 binding.
- Update the commit desciption accordingly.

Changes in V3:
- In xi3c_xfer_resp_available(), read IBI_TARGET_ADDR before
  popping RESP_STATUS_FIFO so a raced IBI is not paired with the next
  address (or garbage).
- Call i3c_dev_set_master_data() before publishing the IBI slot so the
  IRQ handler cannot see the device with NULL master data.
- Probe "in-band-interrupt-capable" instead of the xlnx, property.
- Update the commit description accordingly.

Changes in V2:
- Do not lose an IBI raced with a transfer: hold XI3C_CR_IBI_MASK off
  for the duration of a transfer so the target retries.
- Deliver an IBI accepted just before that through
  xi3c_master_process_ibi() instead of draining it, which could also
  consume the transfer's read data.
- disable_ibi(): return early on DISEC failure instead of disarming and
  desyncing ibi.enabled_count from the core.
- synchronize_irq() before disable_ibi() returns and before free_ibi()
  frees the pool.
- Update the commit description accordingly.
---
 drivers/i3c/master/amd-i3c-master.c | 748 +++++++++++++++++++++++++---
 1 file changed, 684 insertions(+), 64 deletions(-)

diff --git a/drivers/i3c/master/amd-i3c-master.c b/drivers/i3c/master/amd-i3c-master.c
index b62157729a5b..32eacc0eed59 100644
--- a/drivers/i3c/master/amd-i3c-master.c
+++ b/drivers/i3c/master/amd-i3c-master.c
@@ -12,6 +12,7 @@
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/i3c/master.h>
+#include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -20,6 +21,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/time.h>
 #include <linux/unaligned.h>
 
@@ -28,6 +30,9 @@
 #define XI3C_CR_OFFSET				0x08	/* Control Register */
 #define XI3C_ADDRESS_OFFSET			0x0C	/* Target Address Register */
 #define XI3C_SR_OFFSET				0x10	/* Status Register */
+#define XI3C_INTR_STATUS_OFFSET			0x14	/* Interrupt status event (W1C) */
+#define XI3C_INTR_RE_OFFSET			0x18	/* Interrupt rising-edge enable mask */
+#define XI3C_INTR_FE_OFFSET			0x1C	/* Interrupt falling-edge enable mask */
 #define XI3C_CMD_FIFO_OFFSET			0x20	/* I3C Command FIFO Register */
 #define XI3C_WR_FIFO_OFFSET			0x24	/* I3C Write Data FIFO Register */
 #define XI3C_RD_FIFO_OFFSET			0x28	/* I3C Read Data FIFO Register */
@@ -42,13 +47,18 @@
 #define XI3C_TSU_STOP_OFFSET			0x50	/* I3C STOP Setup Register */
 #define XI3C_OD_SCL_HIGH_TIME_OFFSET		0x54	/* I3C OD SCL HIGH Register */
 #define XI3C_OD_SCL_LOW_TIME_OFFSET		0x58	/* I3C OD SCL LOW Register */
+#define XI3C_IBI_TARGET_ADDR_OFFSET		0x5C	/* IBI source address register */
+#define XI3C_TARGET_ADDR_BCR_OFFSET		0x60	/* Per-target {DA, BCR} SPRAM */
 #define XI3C_PID0_OFFSET			0x6C	/* LSB 4 bytes of the PID */
 #define XI3C_PID1_BCR_DCR			0x70	/* MSB 2 bytes of the PID, BCR and DCR */
 
 #define XI3C_CR_EN_MASK				BIT(0)	/* Core Enable */
 #define XI3C_CR_RESUME_MASK			BIT(2)	/* Core Resume */
+#define XI3C_CR_IBI_MASK			BIT(3)	/* IBI ACK enable */
 #define XI3C_SR_RESP_NOT_EMPTY_MASK		BIT(4)	/* Resp Fifo not empty status mask */
+#define XI3C_SR_IBI_STS_MASK			BIT(7)	/* IBI in progress */
 #define XI3C_RD_FIFO_NOT_EMPTY_MASK		BIT(15)	/* Read Fifo not empty status mask */
+#define XI3C_INTR_IBI_MASK			BIT(7)	/* IBI event (INTR status/enable) */
 
 #define XI3C_BCR_MASK				GENMASK(23, 16)
 #define XI3C_DCR_MASK				GENMASK(31, 24)
@@ -57,6 +67,7 @@
 #define XI3C_REV_NUM_MASK			GENMASK(15, 8)
 #define XI3C_PID1_MASK				GENMASK(15, 0)
 #define XI3C_FIFO_LEVEL_MASK			GENMASK(15, 0)
+#define XI3C_RESP_FIFO_LEVEL_MASK		GENMASK(31, 16)
 #define XI3C_RESP_CODE_MASK			GENMASK(8, 5)
 
 /* Controller response codes; PG439 page 34, Table 46 */
@@ -69,7 +80,9 @@
 #define XI3C_XFER_SHORT_READ			1
 
 #define XI3C_RESP_BYTES_MASK			GENMASK(20, 9)	/* NUM_BYTES processed */
+#define XI3C_RESP_TID_MASK			GENMASK(3, 0)	/* response transfer ID */
 #define XI3C_ADDR_MASK				GENMASK(6, 0)
+#define XI3C_TGT_BCR_MASK			GENMASK(15, 8)	/* TARGET_ADDR_BCR: BCR field */
 #define XI3C_FIFOS_RST_MASK			GENMASK(4, 1)
 
 /* Command FIFO word layout (bit ranges encoded in the GENMASK/BIT args) */
@@ -121,9 +134,15 @@
 #define XI3C_POLL_INTERVAL_US			10
 
 #define XI3C_I2C_MODE				0
-#define XI3C_I2C_TID				0
 #define XI3C_SDR_MODE				1
+
+/*
+ * TID tags: I2C/SDR are driver-chosen for normal transfers;
+ * 0x0F is the spec-reserved IBI response TID.
+ */
+#define XI3C_I2C_TID				0
 #define XI3C_SDR_TID				1
+#define XI3C_IBI_RESP_TID			0x0F
 
 #define XI3C_WORD_LEN				4
 
@@ -150,6 +169,7 @@ struct xi3c_cmd {
 struct xi3c_xfer {
 	unsigned int ncmds;
 	unsigned int nissued;
+	struct xi3c_i3c_dev_data *ibi_enable;
 	struct xi3c_cmd cmds[] __counted_by(ncmds);
 };
 
@@ -160,9 +180,30 @@ struct xi3c_xfer {
  * @membase: Memory base of the HW registers.
  * @pclk: Input clock driving the controller.
  * @lock: Serializes transfers and CCC submission.
+ * @reg_lock: IRQ-safe lock serializing read-modify-write of the shared
+ *	      control (XI3C_CR_OFFSET) and interrupt-enable
+ *	      (XI3C_INTR_RE_OFFSET) registers.
  * @daa: ENTDAA enumeration state.
  * @daa.addrs: Dynamic addresses assigned in enumeration order.
  * @daa.index: Number of responders enumerated so far.
+ * @irq_started: True from successful bus setup until IRQ teardown.
+ * @xfer_resp_valid: True once the in-flight transfer's own response word has
+ *		     been taken from the shared response FIFO. Guarded by @lock.
+ * @xfer_resp: Response word claimed for the transfer in flight; valid while
+ *	       @xfer_resp_valid is set. Guarded by @lock.
+ * @irq: Controller interrupt line, used for IBI events; 0 when the controller
+ *	 has none and runs in polling mode only.
+ * @ops: Controller ops handed to the framework, assembled at probe time from
+ *	 the base ops plus, when @irq is available, the IBI callbacks.
+ * @ibi: In-Band Interrupt slot tracking.
+ * @ibi.lock: Protects @ibi.slots against the IBI handler.
+ * @ibi.slots: Per-device IBI registration, indexed by slot.
+ * @ibi.enabled_count: Number of devices with IBI currently enabled; the
+ *		       controller-wide IBI ACK is armed on the first enable and
+ *		       disarmed on the last disable. Guarded by @reg_lock.
+ * @ibi.suppressed: True while a transfer holds the IBI ACK off. Arming leaves
+ *		    the ACK to that transfer, which restores it from
+ *		    @ibi.enabled_count. Guarded by @reg_lock.
  */
 struct xi3c_master {
 	struct i3c_master_controller base;
@@ -170,10 +211,35 @@ struct xi3c_master {
 	void __iomem *membase;
 	struct clk *pclk;
 	struct mutex lock; /* serializes transfers and CCC submission */
+	spinlock_t reg_lock; /* Protect control, IRQ masks and IBI ACK state */
 	struct {
 		u8 addrs[XI3C_MAX_DEVS];
 		u8 index;
 	} daa;
+	bool irq_started;
+	bool xfer_resp_valid;
+	u32 xfer_resp;
+	int irq;
+	struct i3c_master_controller_ops ops;
+	struct {
+		spinlock_t lock; /* protects slots[] against the IBI handler */
+		struct i3c_dev_desc *slots[XI3C_MAX_DEVS];
+		unsigned int enabled_count;
+		bool suppressed;
+	} ibi;
+};
+
+/**
+ * struct xi3c_i3c_dev_data - Per-device controller state.
+ * @ibi_pool: Generic IBI slot pool backing this device's IBIs.
+ * @ibi_slot: Index into &xi3c_master.ibi.slots.
+ * @ibi_enabled: True while this device is counted in
+ *		 &xi3c_master.ibi.enabled_count.
+ */
+struct xi3c_i3c_dev_data {
+	struct i3c_generic_ibi_pool *ibi_pool;
+	s16 ibi_slot;
+	bool ibi_enabled;
 };
 
 static inline struct xi3c_master *
@@ -206,44 +272,25 @@ static inline bool xi3c_is_resp_available(struct xi3c_master *master)
 			 ioread32(master->membase + XI3C_SR_OFFSET));
 }
 
-static int xi3c_get_response(struct xi3c_master *master, struct xi3c_cmd *cmd)
+static inline u16 xi3c_resp_fifo_level(struct xi3c_master *master)
 {
-	u32 response_data;
-	u32 resp_reg;
-	u8 code;
-	int ret;
-
-	ret = readl_poll_timeout(master->membase + XI3C_SR_OFFSET,
-				 resp_reg,
-				 resp_reg & XI3C_SR_RESP_NOT_EMPTY_MASK,
-				 XI3C_POLL_INTERVAL_US, XI3C_RESP_TIMEOUT_US);
-	if (ret) {
-		dev_err(master->dev, "XI3C response timeout\n");
-		return ret;
-	}
+	return FIELD_GET(XI3C_RESP_FIFO_LEVEL_MASK,
+			 ioread32(master->membase + XI3C_FIFO_LVL_STATUS_1_OFFSET));
+}
 
-	response_data = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
-	code = FIELD_GET(XI3C_RESP_CODE_MASK, response_data);
+/*
+ * Discard an unconsumed IBI payload from the RX FIFO, keeping the FIFO
+ * aligned for the next transfer.
+ */
+static void xi3c_master_drain_ibi_fifo(struct xi3c_master *master, u16 len)
+{
+	unsigned int words = DIV_ROUND_UP(len, XI3C_WORD_LEN);
 
-	switch (code) {
-	case XI3C_RESP_CODE_SUCCESS:
-		cmd->err = I3C_ERROR_UNKNOWN;
-		cmd->rx_actual = FIELD_GET(XI3C_RESP_BYTES_MASK, response_data);
-		return 0;
-	case XI3C_RESP_CODE_READ_EARLY_TERM:
-		/* Short read: valid data, but controller parked in STOP and must be resumed */
-		cmd->err = I3C_ERROR_UNKNOWN;
-		cmd->rx_actual = FIELD_GET(XI3C_RESP_BYTES_MASK, response_data);
-		return XI3C_XFER_SHORT_READ;
-	case XI3C_RESP_CODE_NO_TARGET:
-	case XI3C_RESP_CODE_NACK:
-		cmd->err = I3C_ERROR_M2;
-		return cmd->is_daa ? -ENODEV : -EIO;
-	default:
-		cmd->err = I3C_ERROR_M0;
-		dev_err(master->dev, "XI3C transfer error, response code %u\n",
-			code);
-		return -EIO;
+	while (words--) {
+		if (!(ioread32(master->membase + XI3C_SR_OFFSET) &
+		      XI3C_RD_FIFO_NOT_EMPTY_MASK))
+			break;
+		ioread32(master->membase + XI3C_RD_FIFO_OFFSET);
 	}
 }
 
@@ -323,18 +370,201 @@ static inline void xi3c_master_enable(struct xi3c_master *master)
 		  master->membase + XI3C_CR_OFFSET);
 }
 
-static inline void xi3c_master_disable(struct xi3c_master *master)
-{
-	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_EN_MASK,
-		  master->membase + XI3C_CR_OFFSET);
-}
-
 static inline void xi3c_master_resume(struct xi3c_master *master)
 {
+	guard(spinlock_irqsave)(&master->reg_lock);
 	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) |
 		  XI3C_CR_RESUME_MASK, master->membase + XI3C_CR_OFFSET);
 }
 
+/*
+ * Hand an IBI whose response word has already been taken from the response
+ * FIFO to its device, consuming the payload that goes with it. Runs from the
+ * IRQ handler, and from transfer context for an IBI the controller ACKed just
+ * before the transfer suppressed them.
+ */
+static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da)
+{
+	struct xi3c_i3c_dev_data *data;
+	struct i3c_ibi_slot *slot;
+	struct i3c_dev_desc *dev;
+	unsigned long flags;
+	unsigned int id;
+	u8 code;
+	u16 len;
+
+	code = FIELD_GET(XI3C_RESP_CODE_MASK, resp);
+	len = FIELD_GET(XI3C_RESP_BYTES_MASK, resp);
+
+	/* An early-terminated payload (0x05) is valid; deliver it below. */
+	if (code != XI3C_RESP_CODE_SUCCESS &&
+	    code != XI3C_RESP_CODE_READ_EARLY_TERM) {
+		dev_dbg_ratelimited(master->dev,
+				    "IBI: non-success code %u, dropping %u bytes\n",
+				    code, len);
+		xi3c_master_drain_ibi_fifo(master, len);
+		xi3c_master_resume(master);
+		return;
+	}
+
+	spin_lock_irqsave(&master->ibi.lock, flags);
+
+	for (id = 0; id < ARRAY_SIZE(master->ibi.slots); id++)
+		if (master->ibi.slots[id] &&
+		    master->ibi.slots[id]->info.dyn_addr == da)
+			break;
+
+	if (id == ARRAY_SIZE(master->ibi.slots)) {
+		dev_dbg_ratelimited(master->dev,
+				    "IBI: no registered device for addr 0x%02x\n",
+				    da);
+		goto out;
+	}
+
+	dev = master->ibi.slots[id];
+	data = i3c_dev_get_master_data(dev);
+
+	if (!data->ibi_enabled) {
+		dev_dbg_ratelimited(master->dev,
+				    "IBI: disabled for addr 0x%02x\n", da);
+		goto out;
+	}
+
+	if (len > dev->ibi->max_payload_len) {
+		dev_dbg_ratelimited(master->dev,
+				    "IBI: payload %u > max %u for addr 0x%02x\n",
+				    len, dev->ibi->max_payload_len, da);
+		goto out;
+	}
+
+	slot = i3c_generic_ibi_get_free_slot(data->ibi_pool);
+	if (!slot) {
+		dev_dbg_ratelimited(master->dev,
+				    "IBI: no free pool slot for addr 0x%02x\n",
+				    da);
+		goto out;
+	}
+
+	slot->len = 0;
+	if (len) {
+		xi3c_readl_fifo(master->membase + XI3C_RD_FIFO_OFFSET,
+				slot->data, len);
+		slot->len = len;
+	}
+
+	len = 0;	/* payload consumed */
+	i3c_master_queue_ibi(dev, slot);
+out:
+	spin_unlock_irqrestore(&master->ibi.lock, flags);
+	xi3c_master_drain_ibi_fifo(master, len);
+
+	/* Early termination parks the controller in STOP (PG439). */
+	if (code == XI3C_RESP_CODE_READ_EARLY_TERM)
+		xi3c_master_resume(master);
+}
+
+/*
+ * Claim the response for the transfer in flight into @master->xfer_resp.
+ *
+ * The response and read FIFOs are shared with IBIs. A transfer stops the
+ * controller from ACKing new IBIs, but one ACKed just before that takes effect
+ * still queues its response word and its payload ahead of ours. Deliver such
+ * an IBI here rather than leaving it in the FIFOs, so a transfer cannot
+ * mistake the IBI's response code and byte count for its own, nor the IBI's
+ * payload for read data, and the event still reaches its device.
+ */
+static bool xi3c_master_claim_xfer_resp(struct xi3c_master *master)
+{
+	u16 pending;
+	u32 resp;
+	u8 da;
+
+	if (master->xfer_resp_valid)
+		return true;
+
+	/* Bound IBI polling so IBIs or bad MMIO reads cannot stall timeouts. */
+	pending = xi3c_resp_fifo_level(master);
+	while (pending-- && xi3c_is_resp_available(master)) {
+		da = FIELD_GET(XI3C_ADDR_MASK,
+			       ioread32(master->membase + XI3C_IBI_TARGET_ADDR_OFFSET));
+
+		resp = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
+
+		if (FIELD_GET(XI3C_RESP_TID_MASK, resp) != XI3C_IBI_RESP_TID) {
+			master->xfer_resp = resp;
+			master->xfer_resp_valid = true;
+			return true;
+		}
+
+		dev_dbg_ratelimited(master->dev,
+				    "IBI from 0x%02x raced with transfer\n", da);
+
+		xi3c_master_process_ibi(master, resp, da);
+	}
+
+	return false;
+}
+
+static int xi3c_get_response(struct xi3c_master *master, struct xi3c_cmd *cmd)
+{
+	u32 response_data;
+	bool available;
+	u8 code;
+	int ret;
+
+	ret = read_poll_timeout(xi3c_master_claim_xfer_resp, available, available,
+				XI3C_POLL_INTERVAL_US, XI3C_RESP_TIMEOUT_US,
+				false, master);
+	if (ret) {
+		dev_err(master->dev, "XI3C response timeout\n");
+		return ret;
+	}
+
+	response_data = master->xfer_resp;
+	master->xfer_resp_valid = false;
+	code = FIELD_GET(XI3C_RESP_CODE_MASK, response_data);
+
+	switch (code) {
+	case XI3C_RESP_CODE_SUCCESS:
+		cmd->err = I3C_ERROR_UNKNOWN;
+		cmd->rx_actual = FIELD_GET(XI3C_RESP_BYTES_MASK, response_data);
+		return 0;
+	case XI3C_RESP_CODE_READ_EARLY_TERM:
+		/* Short read: valid data, but controller parked in STOP and must be resumed */
+		cmd->err = I3C_ERROR_UNKNOWN;
+		cmd->rx_actual = FIELD_GET(XI3C_RESP_BYTES_MASK, response_data);
+		return XI3C_XFER_SHORT_READ;
+	case XI3C_RESP_CODE_NO_TARGET:
+	case XI3C_RESP_CODE_NACK:
+		cmd->err = I3C_ERROR_M2;
+		return cmd->is_daa ? -ENODEV : -EIO;
+	default:
+		cmd->err = I3C_ERROR_M0;
+		dev_err(master->dev, "XI3C transfer error, response code %u\n",
+			code);
+		return -EIO;
+	}
+}
+
+static void xi3c_master_suppress_ibi_for_xfer(struct xi3c_master *master,
+					      bool suppress)
+{
+	u32 cr;
+
+	guard(spinlock_irqsave)(&master->reg_lock);
+
+	master->ibi.suppressed = suppress;
+	if (!master->ibi.enabled_count)
+		return;
+
+	cr = ioread32(master->membase + XI3C_CR_OFFSET);
+	if (suppress)
+		cr &= ~XI3C_CR_IBI_MASK;
+	else
+		cr |= XI3C_CR_IBI_MASK;
+	iowrite32(cr, master->membase + XI3C_CR_OFFSET);
+}
+
 static void xi3c_master_reset_fifos(struct xi3c_master *master)
 {
 	u32 data;
@@ -354,8 +584,18 @@ static void xi3c_master_reset_fifos(struct xi3c_master *master)
 	fsleep(XI3C_FIFO_RESET_DELAY_US);
 }
 
+static void xi3c_master_mask_and_clear_irqs(struct xi3c_master *master)
+{
+	iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
+	iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
+	iowrite32(ioread32(master->membase + XI3C_INTR_STATUS_OFFSET),
+		  master->membase + XI3C_INTR_STATUS_OFFSET);
+}
+
 static inline void xi3c_master_init(struct xi3c_master *master)
 {
+	xi3c_master_mask_and_clear_irqs(master);
+
 	/* Reset fifos */
 	xi3c_master_reset_fifos(master);
 
@@ -437,13 +677,10 @@ static int xi3c_master_read(struct xi3c_master *master, struct xi3c_cmd *cmd)
 		return ret;
 	}
 
-	if (!(status_reg & XI3C_RD_FIFO_NOT_EMPTY_MASK))
-		return 0;
-
 	timeout = jiffies + msecs_to_jiffies(XI3C_XFER_TIMEOUT_MS);
 
 	/* Read data from rx fifo */
-	while (cmd->rx_len > 0 && !xi3c_is_resp_available(master)) {
+	while (cmd->rx_len > 0 && !xi3c_master_claim_xfer_resp(master)) {
 		if (time_after(jiffies, timeout)) {
 			dev_err(master->dev, "XI3C read timeout\n");
 			return -EIO;
@@ -452,7 +689,7 @@ static int xi3c_master_read(struct xi3c_master *master, struct xi3c_cmd *cmd)
 		usleep_range(XI3C_POLL_INTERVAL_US, 2 * XI3C_POLL_INTERVAL_US);
 	}
 
-	/* Read remaining data */
+	/* Read data queued before the response was claimed. */
 	xi3c_master_rd_from_rx_fifo(master, cmd);
 
 	return 0;
@@ -503,7 +740,7 @@ static int xi3c_master_write(struct xi3c_master *master, struct xi3c_cmd *cmd)
 
 	timeout = jiffies + msecs_to_jiffies(XI3C_XFER_TIMEOUT_MS);
 	/* Fill if any remaining data to tx fifo */
-	while (cmd->tx_len > 0 && !xi3c_is_resp_available(master)) {
+	while (cmd->tx_len > 0 && !xi3c_master_claim_xfer_resp(master)) {
 		if (time_after(jiffies, timeout)) {
 			dev_err(master->dev, "XI3C write timeout\n");
 			return -EIO;
@@ -543,6 +780,41 @@ static int xi3c_master_xfer(struct xi3c_master *master, struct xi3c_cmd *cmd)
 	return ret;
 }
 
+static int xi3c_master_quiesce_ibi(struct xi3c_master *master)
+{
+	int ret = 0;
+	u32 sr;
+
+	if (!master->ops.request_ibi)
+		return 0;
+
+	/*
+	 * IBIs share the response and read FIFOs with transfers: stop new
+	 * IBIs, keep the IRQ handler out, and let an in-progress IBI finish.
+	 */
+	xi3c_master_suppress_ibi_for_xfer(master, true);
+	disable_irq(master->irq);
+	ret = readl_poll_timeout(master->membase + XI3C_SR_OFFSET, sr,
+				 !(sr & XI3C_SR_IBI_STS_MASK),
+				 XI3C_POLL_INTERVAL_US,
+				 XI3C_RESP_TIMEOUT_US);
+	if (ret) {
+		dev_err(master->dev, "XI3C IBI completion timeout\n");
+		xi3c_master_reinit(master);
+	}
+
+	return ret;
+}
+
+static void xi3c_master_resume_ibi(struct xi3c_master *master)
+{
+	if (!master->ops.request_ibi)
+		return;
+
+	enable_irq(master->irq);
+	xi3c_master_suppress_ibi_for_xfer(master, false);
+}
+
 static int xi3c_master_common_xfer(struct xi3c_master *master,
 				   struct xi3c_xfer *xfer)
 {
@@ -551,18 +823,24 @@ static int xi3c_master_common_xfer(struct xi3c_master *master,
 
 	guard(mutex)(&master->lock);
 
-	for (i = 0; i < xfer->ncmds; i++) {
+	ret = xi3c_master_quiesce_ibi(master);
+
+	/* Skip all commands if the IBI wait failed; stop at the first failure. */
+	for (i = 0; !ret && i < xfer->ncmds; i++)
 		ret = xi3c_master_xfer(master, &xfer->cmds[i]);
-		if (ret) {
-			/* Count commands sent on the bus; the rest never ran */
-			xfer->nissued = i + 1;
-			return ret;
-		}
+
+	/* Enable IBI delivery after ENEC succeeds and before restoring the IRQ. */
+	if (!ret && xfer->ibi_enable) {
+		guard(spinlock_irqsave)(&master->ibi.lock);
+		xfer->ibi_enable->ibi_enabled = true;
 	}
 
-	xfer->nissued = xfer->ncmds;
+	xi3c_master_resume_ibi(master);
 
-	return 0;
+	/* A failed command counts as issued; the rest never ran. */
+	xfer->nissued = i;
+
+	return ret;
 }
 
 static int xi3c_master_do_daa(struct i3c_master_controller *m)
@@ -758,7 +1036,8 @@ static int xi3c_master_send_bdcast_ccc_cmd(struct xi3c_master *master,
 }
 
 static int xi3c_master_send_direct_ccc_cmd(struct xi3c_master *master,
-					   struct i3c_ccc_cmd *ccc)
+					   struct i3c_ccc_cmd *ccc,
+					   struct xi3c_i3c_dev_data *ibi_enable)
 {
 	struct xi3c_xfer *xfer __free(kfree) = NULL;
 	struct xi3c_cmd *cmd;
@@ -770,6 +1049,7 @@ static int xi3c_master_send_direct_ccc_cmd(struct xi3c_master *master,
 	xfer = xi3c_master_alloc_xfer(2);
 	if (!xfer)
 		return -ENOMEM;
+	xfer->ibi_enable = ibi_enable;
 
 	/* Broadcasted message */
 	cmd = &xfer->cmds[0];
@@ -818,7 +1098,7 @@ static int xi3c_master_send_ccc_cmd(struct i3c_master_controller *m,
 	struct xi3c_master *master = to_xi3c_master(m);
 
 	if (cmd->id & I3C_CCC_DIRECT)
-		return xi3c_master_send_direct_ccc_cmd(master, cmd);
+		return xi3c_master_send_direct_ccc_cmd(master, cmd, NULL);
 
 	return xi3c_master_send_bdcast_ccc_cmd(master, cmd);
 }
@@ -997,6 +1277,30 @@ static int xi3c_clk_cfg(struct xi3c_master *master, unsigned long sclhz, u8 mode
 	return 0;
 }
 
+static void xi3c_master_stop_irq(struct xi3c_master *master)
+{
+	if (!master->irq_started)
+		return;
+
+	disable_irq(master->irq);
+	master->irq_started = false;
+}
+
+static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
+{
+	struct xi3c_master *master = to_xi3c_master(m);
+
+	xi3c_master_stop_irq(master);
+
+	guard(spinlock_irqsave)(&master->reg_lock);
+
+	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
+		  ~(XI3C_CR_EN_MASK | XI3C_CR_IBI_MASK),
+		  master->membase + XI3C_CR_OFFSET);
+	xi3c_master_mask_and_clear_irqs(master);
+	master->ibi.enabled_count = 0;
+}
+
 static int xi3c_master_bus_init(struct i3c_master_controller *m)
 {
 	struct xi3c_master *master = to_xi3c_master(m);
@@ -1028,10 +1332,19 @@ static int xi3c_master_bus_init(struct i3c_master_controller *m)
 
 	xi3c_master_init(master);
 
+	/*
+	 * Interrupt when an IBI completes (IBI_STS falls), ACKed or NACKed,
+	 * so a NACK that parks the controller is resumed even when no device
+	 * has IBIs enabled.
+	 */
+	if (master->ops.request_ibi)
+		iowrite32(XI3C_INTR_IBI_MASK,
+			  master->membase + XI3C_INTR_FE_OFFSET);
+
 	/* Get an address for the master. */
 	ret = i3c_master_get_free_addr(m, 0);
 	if (ret < 0)
-		return ret;
+		goto err_cleanup;
 
 	info.dyn_addr = ret;
 
@@ -1045,14 +1358,267 @@ static int xi3c_master_bus_init(struct i3c_master_controller *m)
 	info.bcr = FIELD_GET(XI3C_BCR_MASK, pid1_bcr_dcr);
 	info.dcr = FIELD_GET(XI3C_DCR_MASK, pid1_bcr_dcr);
 
-	return i3c_master_set_info(&master->base, &info);
+	ret = i3c_master_set_info(&master->base, &info);
+	if (ret)
+		goto err_cleanup;
+
+	/* Client drivers can enable IBIs before master registration returns. */
+	if (master->irq) {
+		master->irq_started = true;
+		enable_irq(master->irq);
+	}
+
+	return 0;
+
+err_cleanup:
+	xi3c_master_bus_cleanup(m);
+	return ret;
 }
 
-static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
+/*
+ * Arm the controller-wide IBI ACK on the first device to enable IBIs.
+ * Per-device SIR control is still done on the bus via ENEC/DISEC.
+ */
+static void xi3c_master_ibi_arm(struct xi3c_master *master)
+{
+	guard(spinlock_irqsave)(&master->reg_lock);
+
+	/*
+	 * Only the first device sets IBI_EN. While a transfer runs, IBI_EN
+	 * must stay clear; the transfer sets it when it finishes.
+	 */
+	if (master->ibi.enabled_count++ || master->ibi.suppressed)
+		return;
+
+	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_IBI_MASK,
+		  master->membase + XI3C_CR_OFFSET);
+}
+
+/* Disarm the controller-wide IBI ACK once the last device disables IBIs. */
+static void xi3c_master_ibi_disarm(struct xi3c_master *master)
+{
+	guard(spinlock_irqsave)(&master->reg_lock);
+
+	if (WARN_ON(!master->ibi.enabled_count))
+		return;
+
+	if (--master->ibi.enabled_count)
+		return;
+
+	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_IBI_MASK,
+		  master->membase + XI3C_CR_OFFSET);
+}
+
+static int xi3c_master_request_ibi(struct i3c_dev_desc *dev,
+				   const struct i3c_ibi_setup *req)
+{
+	struct i3c_master_controller *m = i3c_dev_get_master(dev);
+	struct xi3c_master *master = to_xi3c_master(m);
+	struct xi3c_i3c_dev_data *data;
+	unsigned long flags;
+	unsigned int i;
+
+	data = kzalloc_obj(*data);
+	if (!data)
+		return -ENOMEM;
+
+	data->ibi_pool = i3c_generic_ibi_alloc_pool(dev, req);
+	if (IS_ERR(data->ibi_pool)) {
+		int ret = PTR_ERR(data->ibi_pool);
+
+		kfree(data);
+		return ret;
+	}
+
+	i3c_dev_set_master_data(dev, data);
+
+	/* One slot per possible 7-bit address, so a free one always exists. */
+	spin_lock_irqsave(&master->ibi.lock, flags);
+	for (i = 0; i < ARRAY_SIZE(master->ibi.slots); i++) {
+		if (!master->ibi.slots[i]) {
+			data->ibi_slot = i;
+			master->ibi.slots[i] = dev;
+			break;
+		}
+	}
+	spin_unlock_irqrestore(&master->ibi.lock, flags);
+
+	return 0;
+}
+
+static void xi3c_master_free_ibi(struct i3c_dev_desc *dev)
+{
+	struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
+	struct i3c_master_controller *m = i3c_dev_get_master(dev);
+	struct xi3c_master *master = to_xi3c_master(m);
+	unsigned long flags;
+	bool was_enabled;
+
+	spin_lock_irqsave(&master->ibi.lock, flags);
+	master->ibi.slots[data->ibi_slot] = NULL;
+	was_enabled = data->ibi_enabled;
+	data->ibi_enabled = false;
+	spin_unlock_irqrestore(&master->ibi.lock, flags);
+
+	/*
+	 * If the core frees this IBI without calling disable_ibi() first,
+	 * undo its enable_ibi() count here.
+	 */
+	if (was_enabled)
+		xi3c_master_ibi_disarm(master);
+
+	/*
+	 * Clearing the slot above keeps the IBI handler from finding this
+	 * device, but a handler already running may be copying a payload into
+	 * the pool. Wait for it to finish before the pool is freed below.
+	 */
+	synchronize_irq(master->irq);
+
+	i3c_generic_ibi_free_pool(data->ibi_pool);
+	i3c_dev_set_master_data(dev, NULL);
+	kfree(data);
+}
+
+static int xi3c_master_enable_ibi(struct i3c_dev_desc *dev)
 {
+	struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
+	struct i3c_master_controller *m = i3c_dev_get_master(dev);
 	struct xi3c_master *master = to_xi3c_master(m);
+	struct i3c_ccc_events events = { .events = I3C_CCC_EVENT_SIR };
+	struct i3c_ccc_cmd_dest dest = {
+		.addr = dev->info.dyn_addr,
+		.payload = { .len = sizeof(events), .data = &events },
+	};
+	struct i3c_ccc_cmd cmd = {
+		.id = I3C_CCC_ENEC(false),
+		.ndests = 1,
+		.dests = &dest,
+	};
+	u32 val;
+	int ret;
+
+	/*
+	 * Program {DA, BCR} into the IBI SPRAM; the DA field self-selects the
+	 * row, so a plain write keeps the entry fresh after DAA reassigns the
+	 * address.
+	 */
+	val = FIELD_PREP(XI3C_ADDR_MASK, dev->info.dyn_addr) |
+	      FIELD_PREP(XI3C_TGT_BCR_MASK, dev->info.bcr);
+	iowrite32(val, master->membase + XI3C_TARGET_ADDR_BCR_OFFSET);
+
+	/* Arm the controller IBI path before allowing this device to SIR. */
+	xi3c_master_ibi_arm(master);
 
-	xi3c_master_disable(master);
+	ret = xi3c_master_send_direct_ccc_cmd(master, &cmd, data);
+	if (ret) {
+		dev_err(master->dev, "IBI: ENEC failed addr 0x%02x (%d)\n",
+			dev->info.dyn_addr, ret);
+		xi3c_master_ibi_disarm(master);
+	}
+
+	return ret;
+}
+
+static int xi3c_master_disable_ibi(struct i3c_dev_desc *dev)
+{
+	struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
+	struct i3c_master_controller *m = i3c_dev_get_master(dev);
+	struct xi3c_master *master = to_xi3c_master(m);
+	unsigned long flags;
+	bool was_enabled;
+	int ret;
+
+	/*
+	 * Stop delivering IBIs even if DISEC fails so the core can drain
+	 * pending work. The controller may still ACK while other devices
+	 * have IBIs enabled.
+	 */
+	ret = i3c_master_disec_locked(m, dev->info.dyn_addr, I3C_CCC_EVENT_SIR);
+	if (ret)
+		dev_warn(master->dev,
+			 "IBI: DISEC failed for 0x%02x (%d), disabling delivery locally\n",
+			 dev->info.dyn_addr, ret);
+
+	/* Clear ibi_enabled first so no new IBI is queued for this device. */
+	spin_lock_irqsave(&master->ibi.lock, flags);
+	was_enabled = data->ibi_enabled;
+	data->ibi_enabled = false;
+	spin_unlock_irqrestore(&master->ibi.lock, flags);
+
+	if (was_enabled)
+		xi3c_master_ibi_disarm(master);
+
+	/*
+	 * The core samples the pending IBI count as soon as this returns, so
+	 * wait for an in-flight handler to queue its slot; otherwise the count
+	 * reads zero and the pool is freed while the handler still holds it.
+	 */
+	synchronize_irq(master->irq);
+
+	return 0;
+}
+
+static void xi3c_master_recycle_ibi_slot(struct i3c_dev_desc *dev,
+					 struct i3c_ibi_slot *slot)
+{
+	struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
+
+	i3c_generic_ibi_recycle_slot(data->ibi_pool, slot);
+}
+
+/* Called only once the response FIFO is known to hold a response. */
+static void xi3c_master_handle_ibi(struct xi3c_master *master)
+{
+	u32 ibi_reg, resp;
+	u8 da, code;
+	u16 len;
+
+	ibi_reg = ioread32(master->membase + XI3C_IBI_TARGET_ADDR_OFFSET);
+	da = FIELD_GET(XI3C_ADDR_MASK, ibi_reg);
+
+	resp = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
+	code = FIELD_GET(XI3C_RESP_CODE_MASK, resp);
+	len = FIELD_GET(XI3C_RESP_BYTES_MASK, resp);
+
+	/*
+	 * TID 0x0F marks an IBI response. A transfer masks this interrupt and
+	 * demuxes the response FIFO itself, so its response must never reach
+	 * here; draining one would eat that transfer's read data.
+	 */
+	if (FIELD_GET(XI3C_RESP_TID_MASK, resp) != XI3C_IBI_RESP_TID) {
+		WARN_ONCE(1, "XI3C: transfer response in IBI handler, dropping %u bytes\n",
+			  len);
+		xi3c_master_drain_ibi_fifo(master, len);
+		/* A non-success stray response parks the controller in STOP (PG439). */
+		if (code != XI3C_RESP_CODE_SUCCESS)
+			xi3c_master_resume(master);
+		return;
+	}
+
+	xi3c_master_process_ibi(master, resp, da);
+}
+
+static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
+{
+	struct xi3c_master *master = dev_id;
+	u32 status;
+
+	status = ioread32(master->membase + XI3C_INTR_STATUS_OFFSET);
+	if (!status)
+		return IRQ_NONE;
+
+	/* Write-1-to-clear the latched events before servicing them. */
+	iowrite32(status, master->membase + XI3C_INTR_STATUS_OFFSET);
+
+	/* Event latches once; drain the queued IBI responses (TID checked per entry). */
+	if (status & XI3C_INTR_IBI_MASK) {
+		u16 pending = xi3c_resp_fifo_level(master);
+
+		while (pending-- && xi3c_is_resp_available(master))
+			xi3c_master_handle_ibi(master);
+	}
+
+	return IRQ_HANDLED;
 }
 
 static const struct i3c_master_controller_ops xi3c_master_ops = {
@@ -1065,9 +1631,21 @@ static const struct i3c_master_controller_ops xi3c_master_ops = {
 	.i2c_xfers = xi3c_master_i2c_xfers,
 };
 
+static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
+{
+	if (caps & XI3C_CR_IBI_MASK) {
+		master->ops.request_ibi = xi3c_master_request_ibi;
+		master->ops.free_ibi = xi3c_master_free_ibi;
+		master->ops.enable_ibi = xi3c_master_enable_ibi;
+		master->ops.disable_ibi = xi3c_master_disable_ibi;
+		master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
+	}
+}
+
 static int xi3c_master_probe(struct platform_device *pdev)
 {
 	struct xi3c_master *master;
+	u32 caps;
 	int ret;
 
 	master = devm_kzalloc(&pdev->dev, sizeof(*master), GFP_KERNEL);
@@ -1090,16 +1668,58 @@ static int xi3c_master_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	master->ops = xi3c_master_ops;
+
+	spin_lock_init(&master->ibi.lock);
+	spin_lock_init(&master->reg_lock);
+
+	/*
+	 * Event callbacks require an IRQ and writable ACK-enable bits.
+	 * Without an IRQ, the controller uses polling for transfers.
+	 */
+	master->irq = platform_get_irq_optional(pdev, 0);
+	if (master->irq == -ENXIO) {
+		master->irq = 0;
+	} else if (master->irq < 0) {
+		return dev_err_probe(master->dev, master->irq,
+				     "Failed to get IRQ\n");
+	} else {
+		/* Mask all interrupt sources before requesting the IRQ. */
+		xi3c_master_mask_and_clear_irqs(master);
+
+		/* With the core disabled, read back which ACK bits exist. */
+		iowrite32(XI3C_CR_IBI_MASK,
+			  master->membase + XI3C_CR_OFFSET);
+		caps = ioread32(master->membase + XI3C_CR_OFFSET);
+		iowrite32(0, master->membase + XI3C_CR_OFFSET);
+
+		dev_dbg(master->dev, "Event capabilities: CR=%08x\n", caps);
+		if (!(caps & XI3C_CR_IBI_MASK)) {
+			dev_warn(master->dev, "IRQ provided without IBI support\n");
+			master->irq = 0;
+		} else {
+			ret = devm_request_irq(master->dev, master->irq,
+					       xi3c_master_irq_handler, IRQF_NO_AUTOEN,
+					       dev_name(master->dev), master);
+			if (ret)
+				return dev_err_probe(master->dev, ret,
+						     "Failed to request IRQ\n");
+
+			xi3c_master_init_event_ops(master, caps);
+		}
+	}
+
 	platform_set_drvdata(pdev, master);
 
-	return i3c_master_register(&master->base, master->dev,
-				   &xi3c_master_ops, false);
+	return i3c_master_register(&master->base, master->dev, &master->ops,
+				   false);
 }
 
 static void xi3c_master_remove(struct platform_device *pdev)
 {
 	struct xi3c_master *master = platform_get_drvdata(pdev);
 
+	xi3c_master_stop_irq(master);
 	i3c_master_unregister(&master->base);
 }
 
-- 
2.34.1

