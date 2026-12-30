Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611339;
	b=O8ErjIMPJt9ZbYZkj/jdc4BEnQRccWIqFUI4U+YMJ2RIRS+eyJrUGgqiQ2NmyErWa++r
	 gYiqSoK4tLNgihnJBoWKKoL9DMp4/doR2zFoarYviePL+Iq4kr6fU5dNDnNjTF64fNDjZ
	 KW7AVccrvRvgZXDQPVCz+F1AtF2HuOfubExIsvkOjvf9OrJBg2sND1MMHQR5xGQdpljHU
	 VhsLRisM0b4XRIra7Hsx9v+LcDh3bNA2kd8m4yVQKmBedb/SeULu9+J949zgUrrsBO9vO
	 BEzzn6zXzOwr730V3ikPdjJSLGT4+7JXgCq2tDnvHk8IUtlVXItZ/LBUGiS6ihzxj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
	b=g/Alnw7LoYBc5KotZ3Afaq9i4+n26W6Cxhe96KDF2xnEb6BS+UzT4DRp3IlmPdFN2paD
	 Gi/Sj8++Xht9uJ2yz9I3GC1TeITaIJIBICnbLznEpcFUomPqYajdnt2jN4HZHvPtGVmkB
	 DfwZyTk+22RiqDY6s7SG5KBsL5Tf+GH1O/PCAwuc1V+93IyHqIxG4R4xSDf9Qg9ZWrU+I
	 hxtelRCEvJSFAZN2EGQMWLjP3cfHjSzXctzf4tWj2vE7wkhaN0C0Ipmllzzv+y2DmzFPS
	 MB33EXKwid3XTOnJRLVPsEtk1lsjSL5h1iWXHMD0o2tSWWDrjZQPChot/5UzjP89Dmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P7aKbuMx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CAE606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CAE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P7aKbuMx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbtVi1367832
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=LzndK2x+PtnzTX1+
	bCIlBEgtpWH8IYc/Nyb35scOyF/U5MtlOs/aJnVH8YS2Ns/alu1TZxXS9BfvoPdz
	OQ/ukS6wnRR79mnmBfAeMegvVTfLjM4jpGUXeg47pBoDaHs8RYgHQdfXKpVRnAEv
	dSye6ZD2HYNOYOaNF9W3SVlvxzAv7NnLUiJRCwWPwIouxSJjFI0+CAfNSerzeyiO
	/Y8jbbaOpjRhvbWySyRMGSiU6IXPbalLjvHOtdFAahVsmPHvkvyjSpzoHPr1ahl+
	SvzZS9XNFwNpKykNCJXpOXdeORHMt1IEQ6YPC2y/I2DMHaypC7Lt0uxcYsxkEc9W
	PV2P3A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89j92r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso9192436a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611336; x=1799216136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=P7aKbuMx84hEUDICYK7D9ip/+GEA131+Ypdt/8gm7mslOQjoXj7YMPHVNi8UDscRBw
         TZS4LuTsAEKZl7rK39/CfLjkeIoeKZxTzXAnKgssfD3Fuj2wZUuoNA8nVBuTEqA1HuNE
         xT5dzTdMYif6xINWwApUi7go11B8es3OnmCBRsoYusXVPFF2bC+Ylfa2l2KH53SYpaFT
         Zpk3jvV7n0TjQjWbNORPaexHKuEGxXE9JvZliIrScqI8wZBuKV+o3wNXvvpE0UDfgCne
         9pMqeD+9adgKL9NxD6dQKmV4Jxh9SZCv4D70Q//dJk7fdPKvyfsHXS64mMV0g5dpu2tT
         u9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611336; x=1799216136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=2jeG7HKoRg2GfIjp1ML4XEz9gQy4tJe8c3DyiGs1oy46lGJ65kXSlfEouC5LdMXqA4
         7qhZ+YMw3HPGx2usVGU82XB17EdIuP8npupEwh839iRkfPaV4S9jtc4s/TnNsqAX9Pj5
         KN6XvX4N5+1K9u3YvCeLV/RkWl4HkzCAjayaGcmSz2E8sDvYwmV4K+56aAm6rO7E7fAP
         wLz2E0zf6qWsR2jBxyoahJbi09/l7HVj7LMVNUGGgTAAwcOvhwdEHT5Tp4JkxDpFGlQ4
         vQyCgQ6N5nTIhIvD9qCY7GvS4oW4vgeDwH5WJZ5tikpGJFO98Mzgno3r5H9y3RGKnyj+
         6nYA==
X-Forwarded-Encrypted: i=1; AL+hErGs0sAAX2fYMkyyZLgVYloLSuCB3PQ6zugVjUa1KEF98373sjHv+/mAVerXONGZSq6O3AfHzPq0vAUDFAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgPng3GEB7hgnOoMeVXxVB/z6APr305QuvAodGI3b1i8NkmQQk
	GZ9KO7apfgG91zvT6P+th6jodkd3hYjP2QQv1B3JGSuogy21S85d9GEERc6wqCqMpI374eBE+BO
	Ul1TEVYbWJLxt52nBIzO4mN3BgYrtueAo0nV06Vn0XspyUEpmr3Bmf9x/34K3UNEEKK0=
X-Gm-Gg: AZFdTZdfhDyEZToZ3SyuHNf+rIqWJIMTLCOVYZAx9jQKWdHPktWpThZMdc+NBEgzH9D
	qEQcpTxIPNBwlf+KVxLmYD+jPytoAM9L12mYjEJifKddH6spsw4Y7FaURFRrtrIzUENLy9U2NPh
	rZ6jAdIljHOehGdeGG4mMXEyyTIHCL6cDS+s7JD9vFbjir9AP0mV9yulXDVQLqapRF4is82THKT
	EC9OJZjNyLs8MHzS8jzmt08HqqikByt2bIvt/E/JoxxNT2twqVV+s5lUtYOk7RRH3FJjaNQ5nov
	AUKiu0W2ziO2iodUSvwXAWx2t2uxile1Nf0VOkAAa4Y+iiepY4F1G4Qh2aVdBHPHY6kJBJFHcwg
	1sPi3TAUhIrivq0EBALqYwTjxYer1uc+PbQMo/zxdcJ90D/j5WaMwBqNUFNy0wv5Aq71XRx3XWZ
	Sf2SplGOitkZFWjZHtmbk=
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id 98e67ed59e1d1-3bbf0479f2dmr17154004a91.59.1798611336093;
        Tue, 29 Dec 2026 22:15:36 -0800 (PST)
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id 98e67ed59e1d1-3bbf0479f2dmr17153971a91.59.1798611335615;
        Tue, 29 Dec 2026 22:15:35 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:35 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:49 +0530
Subject: [PATCH v5 15/25] drm/msm/dcp: Add DCP encoder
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-15-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=EoTzhNjsP0XqxLJrUGWDFRawNgzBC6r/BkEMu356vjj+sWDy2xyJy2CN3ag+T40xe30rtZE5g
 hYGSYFpDbRKAccKicmIsJSONMBsOmHOFsh3r0Mb/YOCTIHamzDsVeXy
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX8pB4gbXvrv9s
 5ZoBISYKi0r0nmdMz43JpcfIFhHEu1kcjtwcUjJ0FxLrF9LPGBGAsHfNoKWms0c6X+Q9wRT3KCD
 Rj7REiJVxCqflQcmroVN5Cwp124F+PaQGh5EdHAhHvc7MaZtKbmmcXMuljm6ivEdQeEiybsfOHR
 Cad9tYeseujxWyUpFm7+yu/kpW8bJsA3/ykZBZkPXpONsUxeNOMO5w8ElTh7SDzfdYg2f2Cjf1o
 Se1i4LXsML9D47I0w/Yl2q1p69qF1uAMzwzWwWPpTlksqYogyHJuKApAIp5rV8bUbSXkbyOcoRm
 IJlD1zhJNPJa7R2gEbZzCgUdlXMzfIclMPKdw0E+q1bvTv9KYeKVwc8WZnI6tsnstjN3kPecNbX
 f3v8bXJSa4ayzjvRWI+IGwJMm/pIt6ypkuKPnaj5w38T9TRp4QPSnU7iFHemkuUsOK713kL9ysI
 K6he9IlL0lEpBRjQJDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX3ex9GZjfkAA6
 CxQZu7VOeTxA8BLNS9w/TYusI6lc//DcKOilXDXC7tP8w1oy6ol/Jwh4XNS7hMmcg4hAZmr5lWa
 ezZTqizqcvdKJ3INfIeA+3eVOaE8v6A=
X-Proofpoint-GUID: 5FtOE6fZgZIoM6G1oYZj9AqqGZznhhax
X-Proofpoint-ORIG-GUID: 5FtOE6fZgZIoM6G1oYZj9AqqGZznhhax
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34a189 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Create the DRM encoder required to connect a DCP CRTC to its
firmware-backed output bridge. The encoder must fit the existing MSM
DRM object model while remaining independent of bridge discovery and
KMS registration.

Implement the DCP encoder wrapper, allocation, and DRM object
initialization.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |  1 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_encoder.h | 16 ++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 2c3fe86322e5..795f70f65b22 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -84,6 +84,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
new file mode 100644
index 000000000000..e7a64c960bdc
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder wrapper for the CRTC-to-bridge connection.
+ * Hardware programming and mode sequencing are handled by the bridge and HFI.
+ */
+
+#include <drm/drm_encoder.h>
+#include <drm/drm_managed.h>
+
+#include "dcp_encoder.h"
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type)
+{
+	struct drm_encoder *encoder;
+	int ret;
+
+	encoder = drmm_kzalloc(dev, sizeof(*encoder), GFP_KERNEL);
+	if (!encoder)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drmm_encoder_init(dev, encoder, NULL, enc_type, "encoder%d",
+				dev->mode_config.num_encoder);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return encoder;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.h b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
new file mode 100644
index 000000000000..de40c9bca4bb
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder interface between the CRTC and bridge chain.
+ * Hardware programming is delegated to DCP firmware.
+ */
+
+#ifndef __DCP_ENCODER_H__
+#define __DCP_ENCODER_H__
+
+#include <drm/drm_encoder.h>
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type);
+
+#endif /* __DCP_ENCODER_H__ */

-- 
2.43.0

