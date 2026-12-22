Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.207.212.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927505;
	b=zj29KWIBsRQIKDGh3ezWxOCK/wm/TT8quFMi/uJH5kzVOxeuWbOxk5ySI5O7cpOu+21Z
	 zFdAzk8PC6Iy+qRVd24692i8ylwU6h5RmVxELP922qQvlZlMk7iKpGpw941mvqX6XcduK
	 LmtG3x91Y28XxgFUUzyP58fHi1sX+5BLAS4klUy95SnaAv8L5zy+kSBYa9zFObEwABaBc
	 grXKj5BPfeYmoBXgD+rd+qVC8f0o8Z8FQvQvdMIYQpjeyaJhxhRCmOgrZLtkuDDpnRZEG
	 39Xi97w7WLQzc5SyPfQMf+jwkyibVfHRSPiLWkhDg5WwZbFEAAykKdfKt307JWPVDIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info;
	bh=PE4fgo9XA8ZN7jc25Ztk5P3MCSwiBpKOVBmu6m/vy+A=;
	b=DAfxpw7Jyeu0DRy98NqdS5iYZeWIPxAWcA0bWjXBPVTY3DA12RHSQijnPeYi1NuuDV9j
	 l5smxO9jIZ2dnK8Sghez9Hi/QHxeRbG/eQAvHMOLW78/5WnAiGEfW+sWN5NJSxrrJ1G18
	 czzTwx24mDBTEwhn+1EYAE8ArUyhORNEd7Ry74aZ/f1gozrQvGMkHf9x98lQmYU6oq+Pu
	 p5MVOfiLljB269RGs6adQGJgWgC+QCND2KS2UGrYHgAYJ7zRvPlKW/wnGNWydMjhtJYFa
	 PeChX6/K6uiU9SsCc9BhXkizbitVxWp1JuU4fG8kIIR0LsD78h5+h2jgxiiQRBydj3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=J6sLmvW8;
	arc=none smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F249B606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F249B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=J6sLmvW8
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BM8BlEf1889011;
	Tue, 22 Dec 2026 08:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=P
	E4fgo9XA8ZN7jc25Ztk5P3MCSwiBpKOVBmu6m/vy+A=; b=J6sLmvW8mAvrBUR7B
	etFu9JyaQAi6VBTcGUIi5e3JuBiYGYp07aQ8ejFPyIq3VDReqnOx7KByhgwT92q8
	gzWJqlSBi+w45/rK62h65etvcvIvq6A/n26tBfSpTQZc3j8ygQazq4mzsKDRmgyh
	9vxnf4HQbEmE6uomwm8HMR/HDjGsKO03thnZZNRi56ajze5pgjlEY1oJIySfTvfZ
	tB9gmUYxvAgjS2Qt6Qex+GbSFzyJxJOW38o/WCwlqGTMgJ4ZQYCMoQ+Qz97pNmb9
	+d2TR0hRlHis4+woACvo9mWyifH25xMqebRWD37QHujC6y7n5pffIoJIV+0r+x05
	XEcCQ==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whva6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 22 Dec 2026 08:18:07 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 08:18:06 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 10:17:44 +0200
Subject: [PATCH v3 2/7] drm/imagination: Make common firmware interface
 header arch-independent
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
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-2-b62ef6c09a6d@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927483; l=2514;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=rHl3ltm3EhF4Nj5cv0aFDhx8psWw3qMGrFoEECp7JQk=;
 b=hmgIG46D+oXQIXufp41TFstwsx2UJ2st42YMhCYwiaswyYx6kWdkllTOSRypS17/q2q03DsUc
 wQhZ1JHUWDqDl/8PVOxEybjOCgIBDuhFMb1s/bHHOXL4tQZafFN4E5y
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: ZkLLiYhbDUGzKIpj3RH-lKHPBJOOHX-R
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a323f cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=dqRXL2eRIRetNl9ipnQA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX763GfDYBXAyG
 4XJgVFcFhXLQQv+6nQYDZNuYCnG/YmG5PJ1QOzoxOCPTngqrqIPFxs/zFOCXTHJhfWw98gekvAZ
 m+/T4Js3JOBFE5Z7fIpgqnkz1xtaO+Z2pwocRK7Id6ltRROdA2aMesuwCLOriBNOqQavM1hpZaT
 +dtoHXo277FgQFK0RQWUxVcCgP7Z6leWX5Tqt1BM4eC5pFcN7peTwARKRqttzQxgqeVJFxShZKp
 DBu0aGRM96GJZrOT6Hp3qXZ/5UE46PC2K9UK3355ij0ZQCc5kOUFAzodRWUDEXO6RB/9y4iL0Kx
 4sWW1PQBlz3nVB778eZZjx1G/iBHdr85mb/4Eu0v6gKe8ltCOWyTD/F6scPIHES8JW2Y1heqkHM
 nalDcKcOQyOXe/H5xMlnoAG3XQCaigQQrEgHRD1Gkg1EjDpPAr8NHcFbPpFgnUuhzGGc2zFqYxN
 6jab2itusP0ei6aYStA==
X-Proofpoint-GUID: ZkLLiYhbDUGzKIpj3RH-lKHPBJOOHX-R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXzQwcrKcvEU2t
 ZNvZH2g3McXinQSvrw6T6+6DsmmrYwT/+Q+ltu02nG5gbmZTrCby67d3/4e0QBk6jnbss3nZgWN
 ISEu/1FkiCvI5Qym3Y0buWzaJek9iIs=

From: Alessio Belle <alessio.belle@imgtec.com>

This header file contains definitions common to all PowerVR
architectures starting from Rogue, so rename both the file and its
contents to reflect this.

Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_context.c                           | 2 +-
 .../drm/imagination/{pvr_rogue_fwif_common.h => pvr_fwif_common.h}  | 6 +++---
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h                        | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_context.c b/drivers/gpu/drm/imagination/pvr_context.c
index 406e0758e860..4ef1ef4744dd 100644
--- a/drivers/gpu/drm/imagination/pvr_context.c
+++ b/drivers/gpu/drm/imagination/pvr_context.c
@@ -5,11 +5,11 @@
 #include "pvr_context.h"
 #include "pvr_device.h"
 #include "pvr_drv.h"
+#include "pvr_fwif_common.h"
 #include "pvr_gem.h"
 #include "pvr_job.h"
 #include "pvr_power.h"
 #include "pvr_rogue_fwif.h"
-#include "pvr_rogue_fwif_common.h"
 #include "pvr_rogue_fwif_resetframework.h"
 #include "pvr_stream.h"
 #include "pvr_stream_defs.h"
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif_common.h b/drivers/gpu/drm/imagination/pvr_fwif_common.h
similarity index 94%
rename from drivers/gpu/drm/imagination/pvr_rogue_fwif_common.h
rename to drivers/gpu/drm/imagination/pvr_fwif_common.h
index 6ebb95ba98a6..ef3d60f04b20 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif_common.h
+++ b/drivers/gpu/drm/imagination/pvr_fwif_common.h
@@ -1,8 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0-only OR MIT */
 /* Copyright (c) 2023 Imagination Technologies Ltd. */
 
-#ifndef PVR_ROGUE_FWIF_COMMON_H
-#define PVR_ROGUE_FWIF_COMMON_H
+#ifndef PVR_FWIF_COMMON_H
+#define PVR_FWIF_COMMON_H
 
 #include <linux/build_bug.h>
 
@@ -57,4 +57,4 @@
  */
 #define PVR_MAX_NUM_REGISTER_PROGRAMMER_WRITES 128U
 
-#endif /* PVR_ROGUE_FWIF_COMMON_H */
+#endif /* PVR_FWIF_COMMON_H */
diff --git a/drivers/gpu/drm/imagination/pvr_rogue_fwif.h b/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
index 2f8daa93c9e6..b8cb34403568 100644
--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
+++ b/drivers/gpu/drm/imagination/pvr_rogue_fwif.h
@@ -10,8 +10,8 @@
 #include <linux/kernel.h>
 #include <linux/types.h>
 
+#include "pvr_fwif_common.h"
 #include "pvr_rogue_defs.h"
-#include "pvr_rogue_fwif_common.h"
 #include "pvr_rogue_fwif_shared.h"
 
 /*

-- 
2.43.0

