Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921228;
	b=pKAVB0X+J4Q/6qtDkjUNIqtwrULLUPJDLjFm6zG+FiUv69fsoOuu8CWPOTvqA9Btk+K1
	 ogywybSDEiyeVs/+U4yvj1P1fshe7Zeya4QV+TR+aomRXV0GaWlD1jh7txRxN3tPSOUKd
	 4fCcVHVUovNGq0bnuoE3bLu/vztuQRFCHdPyOc7sI5Lld3LDDpx8RRsKmRk9efX1TnQ4o
	 Q/2kZpEoXjBwMNwDDbO14n5dSvo0Fbl2fWyAriW/W+QhEOcOpppFvo7dbzR0Duttc6lYI
	 5gSuV2WgmFozacEENrrqCuoXIWCP/SRIhCiCWZJ/t9F8EWwnWPXgc9GsfoicB2zXeNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921228;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=y6h5an0gY+lAZ3wXjaue4NqnyJL7ThM7976M/uCV4UM=;
	b=umXD4l4s2msZfJRumZJ+waXSO5xlnz/75ST1mWM4k/2cMfGSD343RS/trDwlkRUqLbK6
	 Tdn9b8EvwGVLEykuaUsKub30pE1EvUPURH9neQuSufxg/69x6wiKLnJkZxYAO98jAovqP
	 efXPYB5HlxH2ksusFTA2oFPjwFUwQW8OsbrxQH13Aqlcm01FNa3RmrS2b+L9vzNiilW7F
	 +pBugFPTxVKH95XeuRoEniywsD5QyETdtAC6iH0+Aqfg2//r5rwRXyLsMJS3DN0dUxpPo
	 5+vLRVADcU+jrUHgJYt8sl8U3mnGAx3GzqufzWKE87q5jfWOVpE4wyra5T1SfTMEJzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Spd8w/hP";
	arc=none smtp.remote-ip=209.85.221.226
Received: from mail-vk1-f226.google.com (mail-vk1-f226.google.com [209.85.221.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60D0606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60D0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Spd8w/hP
Received: by mail-vk1-f226.google.com with SMTP id 71dfb90a1353d-5f1ce55e584so367081e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:33:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921227; x=1798526027;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y6h5an0gY+lAZ3wXjaue4NqnyJL7ThM7976M/uCV4UM=;
        b=nL5x03cSwG3+vwvvoL3SoV2rO9TB10/JNv010acyVcAWNodF2W9PCrURGCcglkuBeQ
         hcsZffuG6PPpGC2Hw/odsv5/KNQwefMW3N0M9v6rhjf6JmQCwXbdm6DYVLt0bMzRPZEh
         Rg+IYYxVFKd+4IO4FYIWd6wGnrjVubVU5nzp8dXSzN7hZOityoxykPJm72bknBYniooE
         htqjIXwxSgBXcIHf2DM7JTuMrnuC8eMIwE6YhMFV3qh4mPjQxXly20/6rktH/Xb57MpZ
         O0UZ4qLmLLvUzd/fpCBNl/ur4rvgzCrgEWIFHN2E5lbyIFpPgc3FuHC3jxWSIpgfpx8d
         tdQw==
X-Forwarded-Encrypted: i=1; AL+hErF2qFloO5n4hH5m+9xVSJvl9W0tt7Cb/i/vt6mnm4JyceAgTnUIdCsf03hPNdcSi5gUOou3TFwAZrVPvcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC4lALSAbsylkozN68wW7mRz7RHC9AE4lya0XvpHEKY4A3n5fk
	nWJcnF50uMcdsCoNtSF3Wti5jOoDcrBDfj1zy4o0bq9A+vgAaDWlxjKit+3osbkTS+/44cbyUY+
	06HAAtFohlRiWMDL51ntnrbgk4sV8cHlljphklQJjeWf0VRfpCIZq+Hy8ThdOv+xC0ztsCHwPTS
	JuvefvR0/Gqq4d8byflDD6snBvtmPU3GQO5/POXh7NfnSBiVDJEyJX76zA3G91QvX9GCEipthIZ
	fkazCEKBhXbNLEAmQ==
X-Gm-Gg: AZFdTZeVfVG4LzR6t+Yhwc8NTK56rfyOyuNoiHMP/x2chhRjlkxwDWs4PPw656IN4EX
	CcjgOJwTDNTNZz1hiK5hGoJApWfuvHRrOLhKwYIHIxLfkTgWHfH2jyeYcJCKkQQQPSaXbWbS9+9
	goEDR+wATinmD5qf2znfjBhqLCbdPPVB0KPrvz3IMViB3eDoawWEYJWzejUrAjtZHyDqXqZLVSX
	tXaSsNfmTsrXCaWuA7q6Mt/S1lmitEiqXpJFVNWpnN1rGTjTc6/d0Tae/MBEBs34MztQ4IOs5HF
	rznLQWZ/bjPVPmE/ZENlJegqZ38xV8MWmNUlKj2baIGz8VgUj7hW+ZoNspJ3llKLI3kpf0W21h8
	5KO9nZeQt1AuuzK1LzbjvhCBhWHG/JxLTuAwRO4ER1ClvZm9OthkjlJJko/AQiAKI5jGybSnTm+
	yVovYiY2UVP/RJRaivBTkAS8K/jnjiCoXOiQkPdKRX9A==
X-Received: by 2002:a05:6122:1818:b0:5f0:f3c:6475 with SMTP id 71dfb90a1353d-5f1f4bf410cmr251561e0c.12.1797921226738;
        Mon, 21 Dec 2026 22:33:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 71dfb90a1353d-5f1d9049ef3sm302966e0c.15.2026.12.21.22.33.45
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:33:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38abcd4209eso805697eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797921225; x=1798526025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y6h5an0gY+lAZ3wXjaue4NqnyJL7ThM7976M/uCV4UM=;
        b=Spd8w/hPimkwmIANYcFu3V0GlFJk9LhD27OvPJctpGP3tJUNLOD64QD3Ys5y5G1PDG
         5osVRj7Ucw8Bgeikwdlg1a6Rt/7x10yvkmQ8OoNFSs3stfHyC47aBYIm4IU9t2yq50zH
         t9qKYRIQbLxsAJ3TZ6y1MucOsZwxGYs9P5Pbs=
X-Forwarded-Encrypted: i=1; AL+hErE403YD14RtDpIZKk0WPuOiYlcgOnLB+y8C4dLeWnZ+hhiuxhfyK2SVuP/i3pAlOKCqKwpcQ58G0PhhNHs=@vger.kernel.org
X-Received: by 2002:a05:693c:a79e:20b0:38a:cc6f:fbdc with SMTP id 5a478bee46e88-38b2794c362mr1023128eec.26.1797921224527;
        Mon, 21 Dec 2026 22:33:44 -0800 (PST)
X-Received: by 2002:a05:693c:a79e:20b0:38a:cc6f:fbdc with SMTP id 5a478bee46e88-38b2794c362mr1023088eec.26.1797921223470;
        Mon, 21 Dec 2026 22:33:43 -0800 (PST)
Received: from matt-workstation.dhcp.broadcom.net ([192.19.38.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm38181405eec.24.2026.12.21.22.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:33:42 -0800 (PST)
From: Matt Wang <matt.wang@broadcom.com>
To: vishal.bhakta@broadcom.com,
	James.Bottomley@HansenPartnership.com,
	martin.petersen@oracle.com,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Cc: Matt Wang <matt.wang@broadcom.com>
Subject: [PATCH] scsi: vmw_pvscsi: add validation on ring entry mask
Date: Tue, 22 Dec 2026 14:33:25 +0800
Message-ID: <20261222063325.273707-1-matt.wang@broadcom.com>
X-Mailer: git-send-email 2.47.3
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Validate and save the PVSCSI ring buffer mask during probing, and use
the saved value directly. Previously, an unvalidated mask could lead
to out-of-bounds ring buffer access.

Signed-off-by: Matt Wang <matt.wang@broadcom.com>
---
 drivers/scsi/vmw_pvscsi.c | 77 ++++++++++++++++++++++++++++++++++-----
 drivers/scsi/vmw_pvscsi.h |  4 ++
 2 files changed, 72 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/vmw_pvscsi.c b/drivers/scsi/vmw_pvscsi.c
index 4c9de0f4b..43448d763 100644
--- a/drivers/scsi/vmw_pvscsi.c
+++ b/drivers/scsi/vmw_pvscsi.c
@@ -91,6 +91,10 @@ struct pvscsi_adapter {
 	struct PVSCSIRingsState		*rings_state;
 	dma_addr_t			ringStatePA;
 
+	u32				reqNumEntriesLog2;
+	u32				cmpNumEntriesLog2;
+	u32				msgNumEntriesLog2;
+
 	struct pci_dev			*dev;
 	struct Scsi_Host		*host;
 
@@ -486,10 +490,21 @@ static int pvscsi_allocate_rings(struct pvscsi_adapter *adapter)
 	return 0;
 }
 
-static void pvscsi_setup_all_rings(const struct pvscsi_adapter *adapter)
+static bool pvscsi_validate_cmdring_log2(u32 num_ent_log2,
+					unsigned ring_num_pages,
+					unsigned max_ent_per_page)
+{
+	return (num_ent_log2 <= 31) &&
+	       ((1u << num_ent_log2) == (u32)(ring_num_pages * max_ent_per_page));
+}
+
+static bool pvscsi_setup_all_rings(struct pvscsi_adapter *adapter)
 {
 	struct PVSCSICmdDescSetupRings cmd = { 0 };
+	struct PVSCSIRingsState *s = adapter->rings_state;
+	struct device *dev = &adapter->dev->dev;
 	dma_addr_t base;
+	bool result;
 	unsigned i;
 
 	cmd.ringsStatePPN   = adapter->ringStatePA >> PAGE_SHIFT;
@@ -514,6 +529,25 @@ static void pvscsi_setup_all_rings(const struct pvscsi_adapter *adapter)
 
 	pvscsi_write_cmd_desc(adapter, PVSCSI_CMD_SETUP_RINGS,
 			      &cmd, sizeof(cmd));
+	adapter->cmpNumEntriesLog2 = s->cmpNumEntriesLog2;
+	result = pvscsi_validate_cmdring_log2(adapter->cmpNumEntriesLog2,
+					      adapter->cmp_pages,
+					      PVSCSI_MAX_NUM_CMP_ENTRIES_PER_PAGE);
+	if (!result) {
+		dev_err(dev, "invalid cmpNumEntriesLog2: %u\n",
+			adapter->cmpNumEntriesLog2);
+		goto clear_ring_sizes;
+	}
+
+	adapter->reqNumEntriesLog2 = s->reqNumEntriesLog2;
+	result = pvscsi_validate_cmdring_log2(adapter->reqNumEntriesLog2,
+					      adapter->req_pages,
+					      PVSCSI_MAX_NUM_REQ_ENTRIES_PER_PAGE);
+	if (!result) {
+		dev_err(dev, "invalid reqNumEntriesLog2: %u\n",
+			adapter->reqNumEntriesLog2);
+		goto clear_ring_sizes;
+	}
 
 	if (adapter->use_msg) {
 		struct PVSCSICmdDescSetupMsgRing cmd_msg = { 0 };
@@ -529,7 +563,23 @@ static void pvscsi_setup_all_rings(const struct pvscsi_adapter *adapter)
 
 		pvscsi_write_cmd_desc(adapter, PVSCSI_CMD_SETUP_MSG_RING,
 				      &cmd_msg, sizeof(cmd_msg));
+		adapter->msgNumEntriesLog2 = s->msgNumEntriesLog2;
+		result = pvscsi_validate_cmdring_log2(adapter->msgNumEntriesLog2,
+						      adapter->msg_pages,
+						      PVSCSI_MAX_NUM_MSG_ENTRIES_PER_PAGE);
+		if (!result) {
+			dev_err(dev, "invalid msgNumEntriesLog2: %u\n",
+				adapter->msgNumEntriesLog2);
+			goto clear_ring_sizes;
+		}
 	}
+	return true;
+
+clear_ring_sizes:
+	adapter->cmpNumEntriesLog2 = 0;
+	adapter->reqNumEntriesLog2 = 0;
+	adapter->msgNumEntriesLog2 = 0;
+	return false;
 }
 
 static int pvscsi_change_queue_depth(struct scsi_device *sdev, int qdepth)
@@ -677,7 +727,7 @@ static void pvscsi_process_completion_ring(struct pvscsi_adapter *adapter)
 {
 	struct PVSCSIRingsState *s = adapter->rings_state;
 	struct PVSCSIRingCmpDesc *ring = adapter->cmp_ring;
-	u32 cmp_entries = s->cmpNumEntriesLog2;
+	u32 cmp_entries = adapter->cmpNumEntriesLog2;
 
 	while (s->cmpConsIdx != s->cmpProdIdx) {
 		struct PVSCSIRingCmpDesc *e = ring + (s->cmpConsIdx &
@@ -707,7 +757,7 @@ static int pvscsi_queue_ring(struct pvscsi_adapter *adapter,
 
 	s = adapter->rings_state;
 	sdev = cmd->device;
-	req_entries = s->reqNumEntriesLog2;
+	req_entries = adapter->reqNumEntriesLog2;
 
 	/*
 	 * If this condition holds, we might have room on the request ring, but
@@ -914,6 +964,7 @@ static int pvscsi_host_reset(struct scsi_cmnd *cmd)
 	struct pvscsi_adapter *adapter = shost_priv(host);
 	unsigned long flags;
 	bool use_msg;
+	bool rings_ready;
 
 	scmd_printk(KERN_INFO, cmd, "SCSI Host reset\n");
 
@@ -954,12 +1005,16 @@ static int pvscsi_host_reset(struct scsi_cmnd *cmd)
 
 	pvscsi_reset_all(adapter);
 	adapter->use_msg = use_msg;
-	pvscsi_setup_all_rings(adapter);
-	pvscsi_unmask_intr(adapter);
+	rings_ready = pvscsi_setup_all_rings(adapter);
+	if (rings_ready) {
+		pvscsi_unmask_intr(adapter);
+	} else {
+		pvscsi_mask_intr(adapter);
+	}
 
 	spin_unlock_irqrestore(&adapter->hw_lock, flags);
 
-	return SUCCESS;
+	return rings_ready ? SUCCESS : FAILED;
 }
 
 static int pvscsi_bus_reset(struct scsi_cmnd *cmd)
@@ -1052,7 +1107,7 @@ static void pvscsi_process_msg(const struct pvscsi_adapter *adapter,
 	struct scsi_device *sdev;
 
 	printk(KERN_INFO "vmw_pvscsi: msg type: 0x%x - MSG RING: %u/%u (%u) \n",
-	       e->type, s->msgProdIdx, s->msgConsIdx, s->msgNumEntriesLog2);
+	       e->type, s->msgProdIdx, s->msgConsIdx, adapter->msgNumEntriesLog2);
 
 	BUILD_BUG_ON(PVSCSI_MSG_LAST != 2);
 
@@ -1113,7 +1168,7 @@ static void pvscsi_process_msg_ring(const struct pvscsi_adapter *adapter)
 {
 	struct PVSCSIRingsState *s = adapter->rings_state;
 	struct PVSCSIRingMsgDesc *ring = adapter->msg_ring;
-	u32 msg_entries = s->msgNumEntriesLog2;
+	u32 msg_entries = adapter->msgNumEntriesLog2;
 
 	while (pvscsi_msg_pending(adapter)) {
 		struct PVSCSIRingMsgDesc *e = ring + (s->msgConsIdx &
@@ -1489,7 +1544,11 @@ static int pvscsi_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	 * From this point on we should reset the adapter if anything goes
 	 * wrong.
 	 */
-	pvscsi_setup_all_rings(adapter);
+	if (!pvscsi_setup_all_rings(adapter)) {
+		dev_err(&pdev->dev, "failed to initialize PVSCSI rings\n");
+		error = -EINVAL;
+		goto out_reset_adapter;
+	}
 
 	adapter->cmd_map = kzalloc_objs(struct pvscsi_ctx, adapter->req_depth);
 	if (!adapter->cmd_map) {
diff --git a/drivers/scsi/vmw_pvscsi.h b/drivers/scsi/vmw_pvscsi.h
index 9d16cf925..126b5b984 100644
--- a/drivers/scsi/vmw_pvscsi.h
+++ b/drivers/scsi/vmw_pvscsi.h
@@ -430,6 +430,10 @@ struct PVSCSIConfigPageController {
 
 #define PVSCSI_MAX_NUM_REQ_ENTRIES_PER_PAGE \
 				(PAGE_SIZE / sizeof(struct PVSCSIRingReqDesc))
+#define PVSCSI_MAX_NUM_CMP_ENTRIES_PER_PAGE \
+				(PAGE_SIZE / sizeof(struct PVSCSIRingCmpDesc))
+#define PVSCSI_MAX_NUM_MSG_ENTRIES_PER_PAGE \
+				(PAGE_SIZE / sizeof(struct PVSCSIRingMsgDesc))
 
 #define PVSCSI_MAX_REQ_QUEUE_DEPTH \
 	(PVSCSI_MAX_NUM_PAGES_REQ_RING * PVSCSI_MAX_NUM_REQ_ENTRIES_PER_PAGE)
-- 
2.47.3

