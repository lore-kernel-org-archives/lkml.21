Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508107;
	b=ERgOeFrm9MfywR80+iSmiwxIwLMbWAwvaNNWS1UwicfSKvSFwrOIdLTHQpYFOx5cZa44
	 /1L8/59chlQ4Wycj+pqPi7Gcsn3ZoKAHV1nP1i+a/C5+m23w9DcmKJGf1ISxuhboDk5+5
	 sonuwiEbdug3mM0fjQCpvaPji+ghiMUBz19HYt8o6up/uFsFdtvSA+o1KOARi6tjFcgSd
	 DOyJE26BKcsgD8r4NMsOTdkj5UWyL8+xinKE9lZpmCOccg2JFmdwpjX9mN0cYG/1pwjLZ
	 qr08CVLneEbBDvDwn/avFpwEWz/rn9hTP/iDxHkbjbd2bHYR0qEp4Wvpq/Me1Ko+Ffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=4Q8rAyFclbCorPGVgkQcYhEwD+pt6WNJnMA3odoapk0=;
	b=VN+wLoQH3fDhmIZodjKYT5ENQaJZImNViRiu9UvuOFulm07d8uhrDmgUuAD6y7gwfp3/
	 EfZsoZDKY3bz63CFkhwxZrkln3G0LS7IyuXok7n1PtUlbybzBpIhED2XJqAjo4Tc5xtIl
	 LiqnNVRpz4+0PeZYIs9C6f2ulpAHbWSDx1eOLTojuH14BshR9gaw47JzVhy32gxJl1Apv
	 PuWrdVx0awSZfzIR8tQXzq7XDL33CVDg4DRKw4GwxR6GHE/hbJ8AA0joaolQ3yrFsevNP
	 UylNFNy0USsh4in1o3ClqSdYvAQL9W7Gj3KAZ7GXFIsBa5WoAqJJG8jo2bEJQxnxO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=h+Tynf3P;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333BC606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333BC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=h+Tynf3P
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BH8FKDt1437108;
	Thu, 17 Dec 2026 11:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=4
	Q8rAyFclbCorPGVgkQcYhEwD+pt6WNJnMA3odoapk0=; b=h+Tynf3PGpmrY31pv
	9wPBfjFH/3AFeQGrZ+BCAWOhzBEyMLGJiu+C9c4rHh4YfwFdYw9EL4uHUuvvlFb+
	qLQr9SmJaDFQDMAcKM0RHG8ZAuvs9ZJm5KsIcQoZE6jAgNQ8j/rMGwbRV/hHgyxF
	RD0HRoFxLHdYridG0HAXwv1gytTMvmkcnlRaDdKP0ihan9Z7jn3h/vrj5mnUy1/Y
	QVR0wNv1dFVOOj8gNci7DqRurKVKton7znriyJiHLq0KvrBVoMi2cL15rUNxjkCM
	N4Hy4nHcJ2k5PFKgoHgjJwsK/5OzN783gzV1HurfY9AgQA2h4ifrc89R3NDwZv3P
	sjdGw==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80ckq0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 17 Dec 2026 11:48:11 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 11:48:10 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 17 Dec 2026 13:47:54 +0200
Subject: [PATCH v2 5/7] drm/imagination: Drop remaining Rogue prefixes from
 firmware defines
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-5-41c2905cd75c@imgtec.com>
References: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com>
In-Reply-To: <20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
        Luigi Santivetti
	<luigi.santivetti@imgtec.com>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>,
        Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797508085; l=8575;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=k0csanOT1c4Xw2r2HO2+jmygqQ6MmSP+1CEkeL9zuLs=;
 b=C0tzC7uwT2+GzB1ojUudtacw6PHrR2QnBclPIjVQjGq78AJSqmF+0ntOaqH2aanzwNYnF5obG
 EQu5YcgaT7xCVRb5Wmuu7Le+6TbU7F7UkMpVrAJWrKjMG3SQnT2QrTv
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b23cbfb cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=VEESnxPEEExZjjYgq2wA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: 2zHpLTfiGRQzNv10A3c7uxOd6IyhW66q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX9JLHun/FAiav
 vDXkDGWc/4pMrVFt+ljtHEhqV1k9thJVWDDDnWysPB4EJ7qXn4uaACaDzUIxm9jLzx7Cq3fDuPo
 ZEFNOlK0Ct8h9bC0Y5FpGXmRCDTxZdWpQzuRWosmtVnTJGEQJylwS/emLmo2qZymJKaKsC3eMK6
 Kz3qIDIK5AVaNquUxMFffRzepQfBzliXFZsrVzitOb81DBRCxFhyFr9YSnZ2N3YF8QKRmkYC6bt
 bmBkWqtL3NtXMApjpKm0RxLKRwbFKYnOlSPLPdZTF7ohuxbonxjIl48imj7Pz1FjPGmujpNOEWf
 YxswefjdzA06yJyJSZq9uFxCBKmmDQXyj7DRKM3PwFQ+W3ZWsGhguKoqJjI++7dZVM2CRxaFyLD
 LdnLRyEtIIMA7pykxZRuZngv5IdemN89Ug9/sd9W29F33cs3B0dU5y4dHzM0/C+dLobJsYwNDBh
 skPz/5qA5SY1mrUHHNQ==
X-Proofpoint-ORIG-GUID: 2zHpLTfiGRQzNv10A3c7uxOd6IyhW66q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXxNsx/FCdHEOH
 oqOGpT5+2HjIRoNTKzhEyVNzWHkdoX8/mIdtJqa5lFwU8ZIb3oQ4qk83VdTJv3f1MbrCrQ5YTYH
 PSwIO1eLImK+OrmGnnLcBTAu2kOlTpw=

From: Alessio Belle <alessio.belle@imgtec.com>

These are all architecture independent.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_ccb.c         |  4 +--
 drivers/gpu/drm/imagination/pvr_fw.c          | 40 +++++++++++++--------------
 drivers/gpu/drm/imagination/pvr_fw.h          |  7 +++--
 drivers/gpu/drm/imagination/pvr_heap_config.h |  2 +-
 drivers/gpu/drm/imagination/pvr_vm_mips.c     |  8 +++---
 5 files changed, 32 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_ccb.c b/drivers/gpu/drm/imagination/pvr_ccb.c
index 7043b491fe54..3702d8d77901 100644
--- a/drivers/gpu/drm/imagination/pvr_ccb.c
+++ b/drivers/gpu/drm/imagination/pvr_ccb.c
@@ -540,7 +540,7 @@ void pvr_kccb_fini(struct pvr_device *pvr_dev)
 int
 pvr_kccb_init(struct pvr_device *pvr_dev)
 {
-	const u32 num_slots_log2 = ROGUE_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT;
+	const u32 num_slots_log2 = PVR_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT;
 	const u32 num_slots = 1 << num_slots_log2;
 	u32 rtn_size;
 	int err;
@@ -687,6 +687,6 @@ int
 pvr_fwccb_init(struct pvr_device *pvr_dev)
 {
 	return pvr_ccb_init(pvr_dev, &pvr_dev->fwccb,
-			    ROGUE_FWIF_FWCCB_NUMCMDS_LOG2,
+			    PVR_FWIF_FWCCB_NUMCMDS_LOG2,
 			    sizeof(struct rogue_fwif_fwccb_cmd));
 }
diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index c70dd5087e59..5a3dc0acd7f9 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -30,20 +30,20 @@
 #define FW_BOOT_TIMEOUT_USEC 5000000
 
 /* Config heap occupies top 192k of the firmware heap. */
-#define PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY SZ_64K
-#define PVR_ROGUE_FW_CONFIG_HEAP_SIZE (3 * PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY)
+#define PVR_FW_CONFIG_HEAP_GRANULARITY SZ_64K
+#define PVR_FW_CONFIG_HEAP_SIZE (3 * PVR_FW_CONFIG_HEAP_GRANULARITY)
 
 /* Main firmware allocations should come from the remainder of the heap. */
-#define PVR_ROGUE_FW_MAIN_HEAP_BASE ROGUE_FW_HEAP_BASE
+#define PVR_ROGUE_FW_MAIN_HEAP_BASE PVR_FW_HEAP_BASE
 
 /* Offsets from start of configuration area of FW heap. */
-#define PVR_ROGUE_FWIF_CONNECTION_CTL_OFFSET 0
-#define PVR_ROGUE_FWIF_OSINIT_OFFSET \
-	(PVR_ROGUE_FWIF_CONNECTION_CTL_OFFSET + PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY)
-#define PVR_ROGUE_FWIF_SYSINIT_OFFSET \
-	(PVR_ROGUE_FWIF_OSINIT_OFFSET + PVR_ROGUE_FW_CONFIG_HEAP_GRANULARITY)
+#define PVR_FWIF_CONNECTION_CTL_OFFSET 0
+#define PVR_FWIF_OSINIT_OFFSET \
+	(PVR_FWIF_CONNECTION_CTL_OFFSET + PVR_FW_CONFIG_HEAP_GRANULARITY)
+#define PVR_FWIF_SYSINIT_OFFSET \
+	(PVR_FWIF_OSINIT_OFFSET + PVR_FW_CONFIG_HEAP_GRANULARITY)
 
-#define PVR_ROGUE_FAULT_PAGE_SIZE SZ_4K
+#define PVR_FAULT_PAGE_SIZE SZ_4K
 
 #define PVR_SYNC_OBJ_SIZE sizeof(u32)
 
@@ -323,7 +323,7 @@ fw_fault_page_init(void *cpu_ptr, void *priv)
 {
 	u32 *fault_page = cpu_ptr;
 
-	for (int i = 0; i < PVR_ROGUE_FAULT_PAGE_SIZE / sizeof(*fault_page); i++)
+	for (int i = 0; i < PVR_FAULT_PAGE_SIZE / sizeof(*fault_page); i++)
 		fault_page[i] = 0xdeadbee0;
 }
 
@@ -376,7 +376,7 @@ fw_sysinit_init(void *cpu_ptr, void *priv)
 	       sizeof(fwif_sysinit->bvnc_km_feature_flags));
 }
 
-#define ROGUE_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB 4
+#define PVR_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB 4
 
 static void
 fw_sysdata_init(void *cpu_ptr, void *priv)
@@ -388,7 +388,7 @@ fw_sysdata_init(void *cpu_ptr, void *priv)
 
 	WARN_ON(PVR_FEATURE_VALUE(pvr_dev, slc_size_in_kilobytes, &slc_size_in_kilobytes));
 
-	if (slc_size_in_kilobytes < ROGUE_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB)
+	if (slc_size_in_kilobytes < PVR_FWIF_SLC_MIN_SIZE_FOR_DM_OVERLAP_KB)
 		config_flags |= ROGUE_FWIF_INICFG_DISABLE_DM_OVERLAP;
 
 	fwif_sysdata->config_flags = config_flags;
@@ -431,7 +431,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 
 	err = pvr_fw_object_create_offset(pvr_dev,
 					  fw_dev->fw_heap_info.config_offset +
-					  PVR_ROGUE_FWIF_CONNECTION_CTL_OFFSET,
+					  PVR_FWIF_CONNECTION_CTL_OFFSET,
 					  sizeof(struct rogue_fwif_connection_ctl),
 					  PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 					  NULL, NULL,
@@ -480,7 +480,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 		goto err_release_mmucache_sync_obj;
 	}
 
-	err = pvr_fw_object_create(pvr_dev, PVR_ROGUE_FAULT_PAGE_SIZE,
+	err = pvr_fw_object_create(pvr_dev, PVR_FAULT_PAGE_SIZE,
 				   PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 				   fw_fault_page_init, NULL, &fw_mem->fault_page_obj);
 	if (err) {
@@ -521,7 +521,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 
 	err = pvr_fw_object_create_offset(pvr_dev,
 					  fw_dev->fw_heap_info.config_offset +
-					  PVR_ROGUE_FWIF_OSINIT_OFFSET,
+					  PVR_FWIF_OSINIT_OFFSET,
 					  sizeof(struct rogue_fwif_osinit),
 					  PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 					  fw_osinit_init, pvr_dev, &fw_mem->osinit_obj);
@@ -533,7 +533,7 @@ pvr_fw_create_structures(struct pvr_device *pvr_dev)
 	fw_dev->fwif_sysinit =
 		pvr_fw_object_create_and_map_offset(pvr_dev,
 						    fw_dev->fw_heap_info.config_offset +
-						    PVR_ROGUE_FWIF_SYSINIT_OFFSET,
+						    PVR_FWIF_SYSINIT_OFFSET,
 						    sizeof(*fw_dev->fwif_sysinit),
 						    PVR_BO_FW_FLAGS_DEVICE_UNCACHED,
 						    fw_sysinit_init, pvr_dev, &fw_mem->sysinit_obj);
@@ -875,9 +875,9 @@ pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_si
 	fw_dev->fw_heap_info.raw_size = 1 << fw_dev->fw_heap_info.log2_size;
 	fw_dev->fw_heap_info.offset_mask = fw_dev->fw_heap_info.raw_size - 1;
 	fw_dev->fw_heap_info.config_offset = fw_dev->fw_heap_info.raw_size -
-					     PVR_ROGUE_FW_CONFIG_HEAP_SIZE;
+					     PVR_FW_CONFIG_HEAP_SIZE;
 	fw_dev->fw_heap_info.size = fw_dev->fw_heap_info.raw_size -
-				    (PVR_ROGUE_FW_CONFIG_HEAP_SIZE + reserved_size);
+				    (PVR_FW_CONFIG_HEAP_SIZE + reserved_size);
 }
 
 /**
@@ -936,8 +936,8 @@ pvr_fw_init(struct pvr_device *pvr_dev)
 	if (err)
 		return err;
 
-	drm_mm_init(&fw_dev->fw_mm, ROGUE_FW_HEAP_BASE, fw_dev->fw_heap_info.raw_size);
-	fw_dev->fw_mm_base = ROGUE_FW_HEAP_BASE;
+	drm_mm_init(&fw_dev->fw_mm, PVR_FW_HEAP_BASE, fw_dev->fw_heap_info.raw_size);
+	fw_dev->fw_mm_base = PVR_FW_HEAP_BASE;
 	spin_lock_init(&fw_dev->fw_mm_lock);
 
 	INIT_LIST_HEAD(&fw_dev->fw_objs.list);
diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
index e9a802be45b2..5df9ea9c7704 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.h
+++ b/drivers/gpu/drm/imagination/pvr_fw.h
@@ -19,9 +19,12 @@ struct pvr_file;
 /* Forward declaration from "pvr_vm.h". */
 struct pvr_vm_context;
 
-#define ROGUE_FWIF_FWCCB_NUMCMDS_LOG2 5
+/* Forward declaration from <linux/firmware.h> */
+struct firmware;
 
-#define ROGUE_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT 7
+#define PVR_FWIF_FWCCB_NUMCMDS_LOG2 5
+
+#define PVR_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT 7
 
 /**
  * struct pvr_fw_object - container for firmware memory allocations
diff --git a/drivers/gpu/drm/imagination/pvr_heap_config.h b/drivers/gpu/drm/imagination/pvr_heap_config.h
index 280bf1ed523b..5d9690514432 100644
--- a/drivers/gpu/drm/imagination/pvr_heap_config.h
+++ b/drivers/gpu/drm/imagination/pvr_heap_config.h
@@ -84,7 +84,7 @@
 
 /* 0xE1_C000_0000 - 0xE1_FFFF_FFFF */
 /* 903 GiB to 904 GiB, reserved 1 GiB, : FIRMWARE_HEAP */
-#define ROGUE_FW_HEAP_BASE 0xE1C0000000ull
+#define PVR_FW_HEAP_BASE 0xE1C0000000ull
 
 /* 0xE2_0000_0000 - 0xE3_FFFF_FFFF */
 /* 904 GiB to 912 GiB, size of 8 GiB : FREE */
diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/imagination/pvr_vm_mips.c
index 5847a1c92bea..b9356f3390ce 100644
--- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
+++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c
@@ -160,10 +160,10 @@ pvr_vm_mips_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 	if (check_add_overflow(start, size - 1, &end))
 		return -EINVAL;
 
-	if (start < ROGUE_FW_HEAP_BASE ||
-	    start >= ROGUE_FW_HEAP_BASE + fw_dev->fw_heap_info.raw_size ||
-	    end < ROGUE_FW_HEAP_BASE ||
-	    end >= ROGUE_FW_HEAP_BASE + fw_dev->fw_heap_info.raw_size ||
+	if (start < PVR_FW_HEAP_BASE ||
+	    start >= PVR_FW_HEAP_BASE + fw_dev->fw_heap_info.raw_size ||
+	    end < PVR_FW_HEAP_BASE ||
+	    end >= PVR_FW_HEAP_BASE + fw_dev->fw_heap_info.raw_size ||
 	    (start & ROGUE_MIPSFW_PAGE_MASK_4K) ||
 	    ((end + 1) & ROGUE_MIPSFW_PAGE_MASK_4K))
 		return -EINVAL;

-- 
2.43.0

