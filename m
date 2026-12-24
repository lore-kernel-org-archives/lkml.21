Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092007;
	b=fO+ZmpG8w6RaxJJcw8lQhoBrLnAI0hGJ9v1LZMAzAxoNbivMiwVXvHZEN4QvO2Bc74ij
	 mR3OaGt35rUVcZKZYdCCMCBDWbFY+jz94evcH7NnD870zvT8NkgCvcTe+VEIg1XwQD64i
	 WqBrGuyqvdGRglvfgZXZzYNRKuqgzc0wbitpihrjGGams7HXCGxpTgc3V4EuolqzhUZ1s
	 QPnMLSc1j7wRrXJ4YN+QhCotqnpbkZFFQJ8cYuPstH/UcTIgCFIpf2iiF8Zg0+BHIvG2l
	 nfiVjoTA7n8D4vhaVC9JIBTIzhOfs0yIcWjwnoz3/pHJUh9O4c9QpFdaSqBIOOGTo7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
	b=VxygBt3kVo6sI0KKHDNMP/UewHsPqyplCmY26zQw6Z7xPUWbrCqezVS8dcF1ydvd/mVc
	 HXKaEqIIUuWnoZhdOMYb8/AoUmWljrMzeVImWJB9ZkGvdh14MVZsvJq4fVAIZRh6/9lbw
	 kcAJkyfHwnBDhbsdRwJlFee6cRnh7ZVHHYAtL5t4QMsEEa/b4cCtP1X8sd5D155bzLxGi
	 VTgvOfnQPEIWplnRlO3/7HLAcvRATLUPyJMugwJjnGxNhOvEKMlXx3p02OdVUwRZloRDP
	 2QIzwvQpQ1kfZbGE5nh/wCLCF6zR2B6nUSKl45C/91+IoikJqTyi8cql7NTFO5l5Lrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bW18KE1c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTMxc+Iz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07BD606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07BD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bW18KE1c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTMxc+Iz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SX6V3860220
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=bW18KE1c1ILUIPU4
	k0+oHoIHmxJZInh9X3JNmqVqhC2twDVaHdmWw3jr7qXAIdR4yFyPZChLJ4tKv26e
	ACPlK6VIDkOsaijAqV2Eb5fraArsFaZT8lXy4XWaaVcg2NBQQFnO/BKE1jUvz6NA
	XJozFNf5BhFLAzha8Qjea0ovSjEdDWKf5zcR1Up6zGqn7r51/N34n6keHsQR410H
	JDzRbHl4vE2GcnJbGtL2gRK18RpNN+bAtYq8R8odcG2ezU2fmVuSYjPNrGcrBTz1
	TNLrXh+bcA8tEuyGew1u5K+viFA6+ZEgSCauKp91+eqpkrVc3pxsL4P31U9A4pbM
	UKuqjA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hfh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:00:05 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1465071b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092005; x=1798696805; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=PTMxc+IzNHfo71sWGAf9Qsg9ParYK2MS92KGlweP0N01AqAWBiNVMTDbvG6ZGhSM4q
         V6mln4SYU403Jt4XDBxql1lfOTgNzJ4Q4LDyHlHv1FzPTaPgXoxgDyG3ATd136PoGqTv
         tqWt9PEkViJ305WpOMB4iU4LSIiS2eSAVKuQxc6vWZr8c5fTrkzr7Dp1P5txsw8AW/qr
         pHSVwJ4NjNeAQb/+uJkXFp4eqk8xyJMHhgBsU1G/uA4ZuYcU3Gw3i6whipvHwmdeX0oE
         hKFk4VQv+RG8tJLU/qUyuzbbNu2YI+HHJEz/vh+xBOXyh/6OMAlMjhgIQFICXB60PfFT
         cWXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092005; x=1798696805;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=NKTQjQiSZtvAtk5aDteO11UhhikNEf8f76oH46g+bCZ6R+3aM0Qpgau+F0aFjfUFPu
         T9SrdBSq4nRt+cbS9Oni2hRghpuVH+yp5o7QLXvQvWE/5FNyTlv37PLTyzIFz8SnE0cl
         Bre8Qr1qVK4Ms9QinFLejqY/L0engmzO2QU/uOpF7e43HlvSGLMo0LSoJEmf+k0m2DIc
         lkJaY5NiqbHpk3Dlncj9RjAetnYqwROPIkixjZArPupHtcjWquYsNPpBXfKSSGMYexjl
         cPQZM7dDkv/ZT6vOmmji/mMP1rWfC1ACMWZ2rPOlKUqfU516AtsleBOeuJD1HiOitoz0
         TDVw==
X-Forwarded-Encrypted: i=1; AL+hErFoRxyrRjfW0Eo6g+MZ4jUC9kG41N1nSeSvoX4eDLTmTtOChR/H3PEtYmBy48XhM/eSrtggODMEiIrGuOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uERV34R1oR7Ha0QOPVRPN39KRzs3vNE2Lzwpkn2SNEP0YHR7WAC
	FmvlCtnHHh2kJDHcMwr/cIyxGo3SIwyyNydGE/zbcHNmVURQGKANXLlXaO3sN71vjfEAknQX8rT
	yLYCr60zZSdrwD5iQhOFSkeCJIsILmk7Swfl1GvOc0U4ghWtB9yRnJ9KnhxATSCkcz/E=
X-Gm-Gg: AZFdTZeiKhVmrafAlz8AlOMmd5phMTT5lfL+fL23bbFXmnYaqJfX7xi94XFzJVI7+w6
	f7sppcCNQMcquKy0GMAmLly3/JlIrDKgmar1DZ/yMosc4OzslZGlMOOBgPrMdZyvuF9cnslI7BG
	zhKoAVY3ESXGfG43VkEBL1PvWYC4bWu4qcIMtgeCq5EuMHQ+6uc1K6/KmebY7DdR0qAWrHeo2ZO
	72Y0HYqZw0ZFweyXkYuO9l/BYJnbFutuaJi75+AKOy1CiWAPmJm2BWknstWGHB916BMLlAVqFZC
	eekdPfCFjbxtFkG7g/7tDMiFOBc1FuxGInNlmuRtgrVSZsqpu5VszFUzZV3XER+b2zvY67JTITQ
	eBLB6nqWfA5P5SpYsMfEY77pFjaAHdMO9ruA/uTSCqZoZyTwGsfzqiuDlU/QeHRLy1s415rkKOD
	Ad7oRi60ThmczsD3vSsPE=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr5919757b3a.47.1798092004425;
        Wed, 23 Dec 2026 22:00:04 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr5919707b3a.47.1798092003969;
        Wed, 23 Dec 2026 22:00:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:15 +0530
Subject: [PATCH v4 15/25] drm/msm/dcp: Add DCP encoder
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-15-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=KCESAFknFjb+sBN7akqDoxsPzSQ2d+AhdMeH79qh0AQcKXGqS7y60WE4PO5nasjXWvAFFb5O5
 lw3aSbXnbEADFpxLgR4+6d0gUeHMI2XCcsmrDNKkL+i2jd7LkWHxa29
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX7jd5R7nFPKSO
 MNWTTjYDLJ075SquI4RpG60TlCJOF9yJFq/UbrVNplA+3MTvfruuEE+txh1lSoOhN6xvmiUfNke
 +jz3xLiL0B12HOxJBr8p2LlHyzOiehMr5i0usTo9eb0vV29+zv4sjzTbYL4nNa3irXCha0LCAt3
 fH/5bLdxJWZSlMyOvshd5MY07+V+XXCLKJkn0gb9qShoA0tj4U9WOwo3RF5fynSH50FhazPvzun
 qVBszM6tWIX1hpu5venb4VBxEc8Knyo3Du888boVmLawZJ+CfvciwTa96xASE3mp63OHWqMS+s9
 Hu8JE91GD9kGEPkTzH0Tm5YOulu9jingXDgdZeeIPKWQ2gtBCulDFe/r+zRHAX9EeUpfTOyulVX
 nvFnweJYNrrpB25g1PV2PGzQ088rNVx9LnW7j3DfPsilhcwlDmovRCrbmxcpEpAmLQw3N9ie8fv
 SZL0iAkJYecgICXmbRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX022KOyzNtI8G
 853ewCjTEUWbaIelX3nTuV17ewAyOFBEd8AD29F1zt+x8pZr9oyrGg7+a3hQ0nPC1x6T89gGY5U
 qTTfJBYgvXtmTnURcKg2hoOtST6Gxtg=
X-Proofpoint-GUID: eIr-RIL9UW5wBMka-VPYA3s5l_2M9Feb
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb4e5 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: eIr-RIL9UW5wBMka-VPYA3s5l_2M9Feb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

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

