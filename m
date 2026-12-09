Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805064;
	b=KJHEb1KYQEcxh8VyVTSDvhm6v5bgenDeh1LIC/MeIJvVcebpKHFj1Z3qGCiuuWYBGWX6
	 PE6QcGd6TPa+y9p/s1Q7VVuxM9kCJ9NIQdyPeouHDzzk4mp34bdcFXa4Mu46f7BvIBjeq
	 k6EddvYP9BR/oqvIYykY5FTPb9V3RUIWgGjA4sdxD/xYm0xlC59bdQitk67/Sf/Wx80Wn
	 Gx84GFRjtOQ6vsOut8c8AMIUFG9tYDUTQD1bfNeluYISAWvaZNfcwO1mwYx2THBg4yBjQ
	 2T4umNWcrPmYSi2w3fxTu+p/UA2idPdAtFEFIFh3+piD9SdQmh0zVSV8Cua8v+A7l2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=0Ikkmaq81DgDOWzTgOEE4Yk07KNqrXfs+xITgamW1Bo=;
	b=Y0le/A0uTD0C61Bs8028Bux2PLLA4IEBNGKcOTFjasOh7UyMtZ5b04UHix16ukyFTh5C
	 yn9pUYEx1F3FC7lrR9P119ibNS/XfbxTuhZKNUuTmzg0l4xfyV7Ft2rUn0Fwqv1Xn3kgo
	 f9F+EMObfWaPOYtWsNZRZjWwO4xoEVTWm0WDCm8u1/MvVzlwLDaYD3SDM5CocjaLZrk+D
	 30vuxEtp7wuszr8DDtZlZKxPdaXQbZiDDi+18cVyHgnul1jGxVzcf3MQZaxrFVfbLWhg+
	 xr/wBIIe6SASf0PQZGsV8qd1pc1OZghHnGmCF8KKM6EaGG5pUcXsZuLLGTzi7MrNyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b="BSrKpf/5";
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BF9606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BF9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=BSrKpf/5
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B95Om8j763027;
	Wed, 9 Dec 2026 08:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=0
	Ikkmaq81DgDOWzTgOEE4Yk07KNqrXfs+xITgamW1Bo=; b=BSrKpf/5qs2WkxIvO
	MTLWHVisit3ZX42JXX3dze0nEpTJm0O800w7juViTxJTWkFWMxflVFF3aZ0ezZzQ
	zLga9E657Z6AdpUdrxwH293+1UDtB2o/5kAuYAMK6lbNkH600ilmcRxZwQhyHp3a
	o4JyG2J8QkZhAwI5XQvsSRWDu6U9XUHrovLNQ4zROa2IclUZ7W59r8jFj5528/C+
	q0O4V9Mqh3wGfFJHVTiAaOgpnh3fo+o64msR0hyLgHt8a9ubaLUJ5xmfP7uu9Tqy
	WuNt5eL715CxUTpwHF6WhfGC++siDekMe0LVTnhMINS0XSdm+T5NlaRYGU8uD7zn
	aKEeA==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff188k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Wed, 09 Dec 2026 08:30:46 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 08:30:45 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 9 Dec 2026 10:30:25 +0200
Subject: [PATCH 1/5] drm/imagination: pvr_rogue_fwif_dev_info.h rename to
 be more generic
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
Message-ID: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-1-29dcdbe2042b@imgtec.com>
References: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
In-Reply-To: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796805043; l=2307;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=mV0b4hL3vbluANt+sF7HRWB6LTvHGMx8SgT31MRvVHw=;
 b=w2S3vT24qq43RXaba8JRhLhAkjVRQEt32ZH7ZwCb33k0ilHJ2pmvkuTRbc7yPXiUuq6mrPyjL
 vRWft8LwX3cBMaRJ2XxrU/6VF7J9mS1dtAD7cYdRo/2tPzWXisTDN79
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b1911b6 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=n8fi8-xExHIqNjMGY7wA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX5go4g3aV5RRa
 HkIbRjMAce4dUldZHtk8/UlQ/VvhcraHzxZa7BtHf3AsZnmAYbScPTcw10S7y/IJk/+wYqJQxQx
 sUOyeXPkHJYAgPTom3Po7TvVLv7q1fkxXM6M9EzLko+8oOnX1wACuj3WHoRgIGvrRznFngU6mPg
 nHX7F3HKNPmdcqPaTCfnPDl7V69BCtEcFnWIEhEQvoMXFrmZVm56eYf7U5JRTohYzUrfLDSbU3c
 1L/FvCIjYKcYd2irZn/1srFUrxtffXhXUtKHiiDjYM26yFKkX8L8744Ab72+zFRhnSvH6Rf5wbj
 M2O94ktEXaebWwCunr9ZbeMocXRRbn7/xFQQ9y0tHNKbRX6XH8ZGwgDUrULUJgWyPt3am7zfzJ1
 aqHQBq+ud6DtrbQlCvJfY20mQvDMxbgAjBlU6mpo70mdZtR21i5B5PHiGU0vC40u1Ln+eERpcT9
 1ck9x0PnMAJqcQVKqYA==
X-Proofpoint-GUID: LqVhNaExZjLEbiqnHHg_2WCd6wY0SCVd
X-Proofpoint-ORIG-GUID: LqVhNaExZjLEbiqnHHg_2WCd6wY0SCVd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXxAGupfu/6usU
 ApabrPLeSkmuLu1Py0BVRJa2T84bqAt7nkiWRnR8ymsSYsL+BnYbtCOez7ElndjbGeXrXm86mLO
 W726kArXOwpwpSQHEXM9ECDO3y5/Bso=

Renaming pvr_rogue_fwif_dev_info.h to pvr_fwif_dev_info.h to prepare
it for multiple GPU architectures.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_device_info.c                       | 2 +-
 drivers/gpu/drm/imagination/pvr_fw.c                                | 2 +-
 .../imagination/{pvr_rogue_fwif_dev_info.h => pvr_fwif_dev_info.h}  | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device_info.c b/drivers/gpu/drm/imagination/pvr_device_info.c
index d3301cde7d11..caac937d0e1a 100644
--- a/drivers/gpu/drm/imagination/pvr_device_info.c
+++ b/drivers/gpu/drm/imagination/pvr_device_info.c
@@ -3,7 +3,7 @@
 
 #include "pvr_device.h"
 #include "pvr_device_info.h"
-#include "pvr_rogue_fwif_dev_info.h"
+#include "pvr_fwif_dev_info.h"
 
 #include <drm/drm_print.h>
 
diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index cbde54c7291c..212b96e043ca 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -9,9 +9,9 @@
 #include "pvr_fw_info.h"
 #include "pvr_fw_startstop.h"
 #include "pvr_fw_trace.h"
+#include "pvr_fwif_dev_info.h"
 #include "pvr_gem.h"
 #include "pvr_power.h"
-#include "pvr_rogue_fwif_dev_info.h"
 #include "pvr_rogue_heap_config.h"
 #include "pvr_vm.h"
 
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif_dev_info.h b/drivers/gpu/drm/imagination/pvr_fwif_dev_info.h
similarity index 96%
rename from drivers/gpu/drm/imagination/pvr_rogue_fwif_dev_info.h
rename to drivers/gpu/drm/imagination/pvr_fwif_dev_info.h
index 168277bce948..9349eb9c390a 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif_dev_info.h
+++ b/drivers/gpu/drm/imagination/pvr_fwif_dev_info.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
-#ifndef __PVR_ROGUE_FWIF_DEV_INFO_H__
-#define __PVR_ROGUE_FWIF_DEV_INFO_H__
+#ifndef __PVR_FWIF_DEV_INFO_H__
+#define __PVR_FWIF_DEV_INFO_H__
 
 enum {
 	PVR_FW_HAS_BRN_44079 = 0,
@@ -110,4 +110,4 @@ enum {
 	PVR_FW_HAS_FEATURE_MAX
 };
 
-#endif /* __PVR_ROGUE_FWIF_DEV_INFO_H__ */
+#endif /* __PVR_FWIF_DEV_INFO_H__ */

-- 
2.43.0

