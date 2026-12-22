Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944712;
	b=f7l7VKeUHTovE2KtVtgpr1DzzxdQcN3VLcba70VDhlrYyQxx7NqREWE1pq6r3w3Ducb2
	 0CeoaZkECPgFTw0gN2MrzbC95JW06umYQXbTci7xuf5miwN+Tr4pVensXTV1AiGXVCgQ0
	 9gG7DZ8t2+VSE07b2j5Fl508Sx4X+JEqgmbU5rmvoA01R0slstaU44HEX4QJyccTkSsHB
	 pmyC8E1pKwxkBa/EXiZtqYPpDOQ8GEq8iO/yIw6ElEkCLgieMHvNQARoVNtHr44sqmNsp
	 OkmRleLnAg3F0v785mJBu2uur/HngpJig7s+kQL4dzL+rBr3U0/RtDYsQqv/CcQXNsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID;
	bh=PE4fgo9XA8ZN7jc25Ztk5P3MCSwiBpKOVBmu6m/vy+A=;
	b=y0Xg2BvdUjgGKWxR0aiW+w8Ek9eNUBTJBPTWUKn0gcDnjnH+oRIClJ9HWHRqWKsBn2c0
	 O6Kbo3cMBGvK3UgiHB/VfymG0E3BnU/aTmzsFbRPAqtIfro01ALWqXW48OgKpQ3RIDSbx
	 iamaLpwhjiY9CG4MbyEU1EQrBgCV650gtWF5XxU562f+8AbLvO9v9Rlof+yTfjvFkMRr5
	 yyhMK6egL5Pbx4xV9Wgz3eA7eUssTiuSAg8ahmglEIEpOj5tqKUka3kjnQuSaAQdZlqSQ
	 nkqM4vjOmvE0iMqWQ2eYv1u4Xp9FRi/iYB8oHG0wToISq9FnqAG1OPSBjU7l+c809oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=IpRNd0Qn;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9198B606A685
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9198B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=IpRNd0Qn
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BMCeEoN2541968;
	Tue, 22 Dec 2026 13:04:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=P
	E4fgo9XA8ZN7jc25Ztk5P3MCSwiBpKOVBmu6m/vy+A=; b=IpRNd0QnZ5yRCed9q
	GqKBzJz6TOCMy0/PiIrSTzs9zwO2pXvQtotV6Q4eZr4WkpR4OxUZ5shIpaxBqcKM
	GM3H0c2MAcSqcYORdgWEVSUpaK9PXXj5lyHMt4EE/CP9MfzkY/uIHG6Fm+yq1wnp
	sDIsCncoI7oAk0YJIBB/vZYWS5wEOWz6ZuZCnOMBu5B3yzzm4Ay67I4RkGByzxx0
	NHB0KlKU7aisiatamTSzu6O7lHZsgOOhgtQ4w7OuhEvQs/hM9yldnfwQVRkgE/nG
	v18FCzEJR9upH10jyI6j3StucbA9jO2OUJ2CzrCtItyPoDsAuUDsa5wZf9hmmXd+
	u208Q==
Received: from hhmail01.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw129nk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Tue, 22 Dec 2026 13:04:53 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 13:04:51 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 15:04:37 +0200
Subject: [PATCH v4 2/7] drm/imagination: Make common firmware interface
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
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-2-cc32bb84806d@imgtec.com>
References: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
In-Reply-To: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v4-0-cc32bb84806d@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944687; l=2514;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=rHl3ltm3EhF4Nj5cv0aFDhx8psWw3qMGrFoEECp7JQk=;
 b=eLNydQVRlhR9XIZNoTbL0DG5ifHmdcWVTnblHcbsXYht8DsRtaoqyguScqbMwSvEbHNL7Stiw
 U+TgJfpkAK1B6AzhgmcljE03wF3fEtcerzstZRn0u3ciACgSgL+rJCa
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX51o3oGcZn7d9
 ZVDSvlELl84M6sJvuAYqeIcj74BLwXmJm12nGdc7sA5ullVGu3Wb1xlcb2pyMa2Ynjx6DW0fH7L
 hgozTmWQC0jgPQdxYFDX1WGgmgnWM5mWFMoGDwsIKbhrc3JUM8B4w6xTk5k3XQUAwHLXScWDpxu
 w8MjdAF4uuXZTrttLaGT4+IvZ/p/luvj15WBnDHcsgGw7bUHDp+F90phJW47+I02uKI3DNHjIOO
 vfi1X9GLbuXm6ltZFJ6WZWSgRa/RZ39dkv5UEL7HMduGe7oOqRWNcukApSAmbx+CoZ7lglPRTrX
 CK3+f6rtih6tzLNu5Qn5x4sqhQmnAXxPXqycKvBwlf3A+V50VLd87aL9o5rQmjBYFZT+JO8BMUU
 LG8hykrBup3KbklbSNtcqhI+tgJGwv+MnIrUv+8Zw7x9TkhC/GvC2uAksYQTbmwJ/sWc8UHPG0p
 TnwFnfY0FBOg5aJZtww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfXzWW3NNnxgYku
 sRr4VvsgpeJ1QGCiPRfpaXHTF/I3/oOmOjyMCvdhpqyYFHcxwBMa16J4lYAIrMOQzL3cTCHv/Rj
 6gpZI4shcgP9B13jCoHK/KLLoNZRhIk=
X-Proofpoint-GUID: bxPgdcqJLhN0mtiQNeYMgRv9i1zrdvkx
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b2a7575 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=dqRXL2eRIRetNl9ipnQA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: bxPgdcqJLhN0mtiQNeYMgRv9i1zrdvkx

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

