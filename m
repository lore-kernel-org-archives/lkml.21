Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927506;
	b=Sg3kVMrExkjaIDtU0Aml8wLpiz6TPp+wPwfDhBRf2rB2c2MNndAtVZYfQkNuvVz43Lef
	 7ZrLnvfnYfjDhFQQ2JyExv5PttY4m1f6wdertXLRso3pmqHF8PPu8kQBJZ73/x5xhrTuv
	 xEYok+Q2tRjY3Ig1DbOGhUm/asbbOtu1wmA5sUO86P5Yev5jtGysUIYQL3U4YMh45/fwn
	 Qu/TVZRSpcF33LFYaSpYuWuEJYbs0fV3o2KjWVWvulkXs7h9dOlm7pC67u2LbtBSCiLjK
	 wVDN+nW4byu6ffzXz4spgduFtfOUUukIU13lcc++wY+Ue2jLWvu9KCu8f2S1AqzwVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=fEzyui1QgG3kHH8RD/Uh1PJUiSu9jwti4G91anRFq5c=;
	b=bXn2hlHz1CaCqk2slINP7M07/KqAwMzuPPZuTrJg+pQBt6dEt9ua7ZMcNhvNaiyosqHt
	 0U1m8qCQu2Cm1s5hOhahQowidcL9oZzZcdW0rNSUSoyPBDSJfZQsmvYEFfzk6kxYgbZ6r
	 QCfJMIPD34wSoieH3/lEAxuWzL1+WircwQuhsRoudwtEI1KHtKz1wrPoeaHTOGW7H/cJG
	 jKTo3hw8O7YoAMAS9jESTO6fTWe+ZS6Hq2JdyqtiXfkwU9DbeJcQPoIBJMltiWExuS3nh
	 pq0OayKLamPNF0F42eVkKTHCPNcorQ3jQNqYuYBrL5H2itMsME8qMX9D6U0uOLMnODQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=F1puARzj;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23C6606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23C6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=F1puARzj
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BM7wI4u1864434;
	Tue, 22 Dec 2026 08:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=f
	Ezyui1QgG3kHH8RD/Uh1PJUiSu9jwti4G91anRFq5c=; b=F1puARzj+gxTisxRj
	WwKJ0jw/y0B2vz3+fkD96RsQ0sH8qiOqpZa+u50TKxMKTVKOsumPBEjLkH1pdg80
	DSUqmCJWLADAoDQ/hZmatho+VmS/e1OwX2H2SmJ00w2Z6iiJHg1vAtwwDw+yHkx+
	0iyTznAfZVe4FfoW+K427c9uAlw0oyTefKVnwzJGIyyp/eCg3E9zPWnrRc3reg8F
	A5xzSnvMkznYWuRuRBIvwulGEqCLegqKf6l5sZjAnUH9yVlsTJrjKVgZgqSLpnXD
	m9iCE+k95FblYzOgKdxODJ5w8DftPVAIV/EmUFTwVl4SHF7QlHa9qFeTS2VYHrot
	QCAiQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whva7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 22 Dec 2026 08:18:08 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 08:18:07 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 10:17:45 +0200
Subject: [PATCH v3 3/7] drm/imagination: Make reset framework header
 arch-independent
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
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-3-b62ef6c09a6d@imgtec.com>
References: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-0-b62ef6c09a6d@imgtec.com>
In-Reply-To: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-0-b62ef6c09a6d@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927483; l=2641;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=ED0FaOq1eayfJg/CFhd8imNyS0njrln984jqJUgxtY4=;
 b=5KD/Rb6vtIi7Qatxg98y0JUXf4ySZ8g1Xpbl1NkDOVQdDWtu3qEnZHb393NVRvIS+LxC1fO+G
 DlaDb5Y/RbPD42KodO+O1Z6Okr9o3UJLwWLdjwpB/9RUasMbaClawJW
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: Cu-EBI6CX-F9YIdEbbioH8Fhot36TvSc
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a3241 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=TZheWmTMPUmU5gFYX_UA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX96OQCDJoupbz
 qZGTkD3BkQAPyeOS5y5V0cSJOL88HPgUiqMJkHELO6+upr9sK4hWHFM/yzfnGjSlLyTNXZwmL95
 vd1VaWG+/cv9jw1T9J/dAvo5FXlnHpCiBE90UmbfZv+R9DcZxyaEoyGgf92Nz+EblJD6r2M3kv3
 xSfNCAYb1n++UZioqtWbnjNqAHZeGYlsvVgsJPjWvtvfhVVPkoHE31z+0VFk+NVclrxjjX9fh1N
 KhtgSyld6wFpi3BEbPtA7EDZbYyB9v7JF0Fvqzs6GnB2ILNUdm2YvdVBzx+C9gv4YsuRaam6XGS
 Nrc1pMu1dEEKOUMlCqvToMxM/le87amYWFN4/nCV5qArGtR/QhX9wx4raWbMv9GcYAxRf2pNpE5
 3vR3DtGTZivHq8C8iFOYnPbERniJrjgzfzDkcJXkt5+MY3FCGTBTbT0BrHCTweOGr55pwn3rsJF
 HuqrAPaeHhnuRZbZe6Q==
X-Proofpoint-GUID: Cu-EBI6CX-F9YIdEbbioH8Fhot36TvSc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX3hXfvkh5gGF9
 Yx9pNZSOtkxeZq641yO6e9/Sl6Bf7n4gCsMtRKYBV0o3Sd39JKEoEZl2RgG49MCBbaEUTgPvA0f
 offgFAbaC4fYr2VmK6cfBU/wWjleu6Y=

From: Alessio Belle <alessio.belle@imgtec.com>

This header file contains definitions common to all PowerVR
architectures starting from Rogue, so rename both the file and its
contents to reflect this.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_context.c                |  2 +-
 ...e_fwif_resetframework.h => pvr_fwif_resetframework.h} | 16 +++++++---------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_context.c b/drivers/gpu/drm/imagination/pvr_context.c
index 4ef1ef4744dd..db3fb0015f91 100644
--- a/drivers/gpu/drm/imagination/pvr_context.c
+++ b/drivers/gpu/drm/imagination/pvr_context.c
@@ -6,11 +6,11 @@
 #include "pvr_device.h"
 #include "pvr_drv.h"
 #include "pvr_fwif_common.h"
+#include "pvr_fwif_resetframework.h"
 #include "pvr_gem.h"
 #include "pvr_job.h"
 #include "pvr_power.h"
 #include "pvr_rogue_fwif.h"
-#include "pvr_rogue_fwif_resetframework.h"
 #include "pvr_stream.h"
 #include "pvr_stream_defs.h"
 #include "pvr_vm.h"
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif_resetframework.h b/drivers/gpu/drm/imagination/pvr_fwif_resetframework.h
similarity index 50%
rename from drivers/gpu/drm/imagination/pvr_rogue_fwif_resetframework.h
rename to drivers/gpu/drm/imagination/pvr_fwif_resetframework.h
index 1db1f4c532bc..f39a0632f2a6 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif_resetframework.h
+++ b/drivers/gpu/drm/imagination/pvr_fwif_resetframework.h
@@ -1,15 +1,13 @@
 /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
-#ifndef PVR_ROGUE_FWIF_RESETFRAMEWORK_H
-#define PVR_ROGUE_FWIF_RESETFRAMEWORK_H
+#ifndef PVR_FWIF_RESETFRAMEWORK_H
+#define PVR_FWIF_RESETFRAMEWORK_H
 
 #include <linux/bits.h>
 #include <linux/types.h>
 
-#include "pvr_rogue_fwif_shared.h"
-
-struct rogue_fwif_rf_registers {
+struct pvr_fwif_rf_registers {
 	union {
 		u64 cdmreg_cdm_cb_base;
 		u64 cdmreg_cdm_ctrl_stream_base;
@@ -18,11 +16,11 @@ struct rogue_fwif_rf_registers {
 	u64 cdmreg_cdm_cb;
 };
 
-struct rogue_fwif_rf_cmd {
+struct pvr_fwif_rf_cmd {
 	/* THIS MUST BE THE LAST MEMBER OF THE CONTAINING STRUCTURE */
-	struct rogue_fwif_rf_registers fw_registers __aligned(8);
+	struct pvr_fwif_rf_registers fw_registers __aligned(8);
 };
 
-#define ROGUE_FWIF_RF_CMD_SIZE sizeof(struct rogue_fwif_rf_cmd)
+#define PVR_FWIF_RF_CMD_SIZE sizeof(struct pvr_fwif_rf_cmd)
 
-#endif /* PVR_ROGUE_FWIF_RESETFRAMEWORK_H */
+#endif /* PVR_FWIF_RESETFRAMEWORK_H */

-- 
2.43.0

