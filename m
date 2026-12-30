Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611403;
	b=JnSOl/tDwvGDmNhJbEGzI+RLEDW8tURXNO5njP+7vN13vkNtjozyE3wdufivFKL5YTfJ
	 //rvwvfBVhyfQXr0YT8Gk9ZcDfhtS5Vm5YyTrV6NwkXuCLVfLyp/9PbL8KApZLdRTmh70
	 OH3ds0gEfBGwJcpreqhqWgXVoKZuNu5unNSpWJz/hkx9zm5r0YgKOD2pYaIPLHxkc8ITi
	 7nSJVphJLi3elgSNCpeVrWx6SZA1Qr3YQZHg0rPdzaqqZY2d32Jcvo5VtzolP+NrDK5Y4
	 vmsavyU/M9Ocra7UFPovEyiFP1S+m1tGzbMy5eCDuEw/bCcULh+CrGtrathwfr3s0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nTa7jBtKhDUVToVAoe3dQVq39GlDRABFvf/v46cLEPE=;
	b=vs9LGrcv+oGGsBqvqYETjyoQ89McBQ7QHkCcsa/d8szJnV8IUQGE6+TwoAQKWsQs6T2t
	 OUrm/1UtfJV6OAKCYYOjRTqo+dA3LyTnaHnqBeHmMex7+y+m9hCUo9SHsO9c74wyCWkyx
	 GlPd/Y42Lz0AWFn+OO++FtLLU4chKiLNOe4suvr6T2wxtXrTIrlmVbtya+F9vy6iUaZ8F
	 AzHOFLXNfgHs3Ouunu2BSelAuE05oS46A3r71XMjz9g58ykLJELNQ2kC6FrfU3LQooG3B
	 +ru6Ac/UM17O01i3qxgr9qWauw3onR/F2JQQ+xkz9O8ubhSrlmQC7L7IodH+M5XtfBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XHqtngD/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UzfFmhv0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761C8606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761C8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHqtngD/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UzfFmhv0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbOsP3608660
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nTa7jBtKhDUVToVAoe3dQVq39GlDRABFvf/v46cLEPE=; b=XHqtngD/rmmbstSp
	hJvWUg4XXs9ZFs7LbSiJ/TuWHDqKSHNm63Nn3fthRjagIfE+uWtjcuAEW8a1mM3S
	ndvLSHHHv6zYLaSj4XiXHIXM0e+uX6jUNuKfksfZZUuAQtywIVQHYuZTlm265SI2
	3asGhIcizJGW1SaBveUTRnK/yN42RDAJfyUUoi1SVXPRGHZlSefc6gYahWIYS8O5
	GIXn513MnaZxM0MSG3PZyYixdfoefDe4Whb0SG47hb/CkfK4cw0GYZU5AVSgxjAs
	NaBIU5dW9zgK4C5Eh1oWc3qERPmqEYwVuLhTjbchpfpAuz0/7Oa3ZPPwKGt4XaPj
	wzE4OA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9n72-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:16:42 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so7284952a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611402; x=1799216202; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTa7jBtKhDUVToVAoe3dQVq39GlDRABFvf/v46cLEPE=;
        b=UzfFmhv0j6oh4hXSMfAUlYLTV4iE0acH1eVu4x86e+2OqaB2++7B3G5VQrWTI2i2VI
         PGds770YqSah1iabCTdWBYkcS40OMH5XI+bwz87SBulUUcW7zbfImisuKnA9AkHoScWv
         1eV8KIy+dhp4CXZUanRcPfczCmGlvMtuUEN8rNCyu4kZZLLAjn+xDiUPuXBQ8MBjXnYg
         gzTfdfHZ9N+MLM46MsqcnL+SfC72NjZbl2bV8DiYjFUI/DTwGnRpfPTPfCI3phdYSv11
         bmGbeKTagpyMhCaFoMWtc81l/Mofj4kP7ZyN7DKXgCFi6GauRiW0xGulj5sOc8RmGT6l
         8vTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611402; x=1799216202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTa7jBtKhDUVToVAoe3dQVq39GlDRABFvf/v46cLEPE=;
        b=G7pcSluVVbAYVq3D37YB+goXaLgWsgYajSCTL+d2/W7hoZJIh7soGwCV92qslfv4M+
         gQYat+1mvDC/Yy0dEIPWQ2nUUzrJAN76gEWrppOj7B3BJs0tHifw3Pp8iWv1Mo/jIVvE
         XYzwXc1d8Kzq+GVixAUhLSVTectLpOkHD2I8d41mby607Vz684pA2Sa9rpnRK0JAp/RP
         /oaqf755thVgJili4Mn0AC2Ke/LQokplWi53wqJNho7RWhb2pcqKnkNuUrs5/lnhz1zN
         gw/M2ZyI6YWIxq+uZ8L8RbPr9JR/ZNlzUO+EFYVkg3t4nsO2vk6+HjGtyMr7WeW9qPay
         Dsrw==
X-Forwarded-Encrypted: i=1; AL+hErF91AoKliv37OkothKv6VRywS5j8c6uFbk9cfX9Ri7zY8mo2mu3f9XaoEaC24VKelRSd4gJHQxYaHUkauI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXvHD+pMyaBTLNmYC+uU96f8HRLUn1RJ35a6/7yFzyu6MOdwpx
	28PJzf9N2CzBO9l2RLR9Vk4OAhXc3DKzyrwhAIO6bQxqRxcYXdScXsB7R84hvVPEgI182ScC0MQ
	v58zlpyc9EueCAl+SfLjYOC2g3ukzWkam2aQhDr9pKxd7Ux85WwcrZ58a9BxO0/5uYEY=
X-Gm-Gg: AZFdTZdt4MeTQFLUwQ6ajGnWG+LIC1D5+nFWGMblWmakjaxZ/R636aAa/g7YTn0xOlN
	fUAgT5Qx6EVj2BUtjXk1tN2SknGIBtXOfEeui2tUjvG1AejgnkmkN2c0pructNBEaelB1QS/mb3
	ESmMsv9ZF+BG8wNwyEYFgfXyhsPBKjJt0FWQEAN7pZYyGISqiTxDknGBsYuVGghXQRgZefUVhmt
	C5ZtviRZHPdfUrl564VDVCMW3GPTVKh5GxHiGP0rw7a1GG/46VeR5GVgOT4k+XwutTSkmAHo4e3
	a3yMhj51kQ+X9jkV++AlOk5RMGtmu6ncn+LuVNHi/knEDPFUsWfkE8uPH1loJEj3BBoRNOj547L
	GTEfkyMdUXjBpha7i3EULQdVH1Wnwa7kK88gOL79NfXoi8T9oQhFzGvgmfPncaB4OcJsY2BNtnE
	4XpEOp5fF22IDeGl692bU=
X-Received: by 2002:a17:90a:d353:b0:3bb:e9f4:c9c3 with SMTP id 98e67ed59e1d1-3bbe9f4cbffmr13136049a91.54.1798611401672;
        Tue, 29 Dec 2026 22:16:41 -0800 (PST)
X-Received: by 2002:a17:90a:d353:b0:3bb:e9f4:c9c3 with SMTP id 98e67ed59e1d1-3bbe9f4cbffmr13136001a91.54.1798611401143;
        Tue, 29 Dec 2026 22:16:41 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:40 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:55 +0530
Subject: [PATCH v5 21/25] drm/msm/dcp: Add DCP IPCC power notification
 driver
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-21-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=10283;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=x3A9NN9s8xZdWFSmO8QOPwon0nBbi7HdZ6pGGRaUYaY=;
 b=BemXDJtHaiznmvLVMk9/zwO6xSqjqVGxJL1xi4HEDOo8CY22PIP8UMtReh0sBuZ65yVnGwbnB
 tI/IJb3DKvLAjjcj8TNKKApUIcsZrZttkglHnsT8Nz+ilnshQXFUUTT
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4DH6n2elJkFp
 Tg8NPNHdl4XyoSTB89pJazub3KtP/9qmGwmSjp9SjTeYJvrbYY5ntCasC6rCAmxC+OH4jjWF4a1
 J42oewAnmX5dNPZFiGu4qFbNwDRAqeM=
X-Proofpoint-ORIG-GUID: eshHbUAp7xagSvMmK9rXlPOYPbpjI5WR
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a1ca cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Y4mq0qd6agYeguAwTmwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX16kaI3lez7+z
 uceCAHOrvk42G16ZhkFIiH2wRuq6pCj3COcxnDstCUSB8dlUtd4Olt7eTKvWoEDYorZ6MrGO2Jk
 n4rrYgKJ3U7iktt7sjhuniVLbLd2tmYmj76VYE1QB1LMCxnkwXnRqRgi5PEVJXc2pxzZ0rlT0NG
 IwAH7QMGF2gljkef426CKj19xf+Y+G6Q3xYxAAPPk1qpketEAtc5nPJNX+uOd29as9BR3ob3GKT
 kxJCVNrcjd3S45x8obM5sgi6CMiNeO5TpgG/5qB8vH/SYyEoz4H6EKskCtvxxLMTHutPymiBdEg
 ddf3nW+NjN7LMSbvh2U2AlHQbxTFaFWCeWlUh5/GXNZxSd1SBEfwQv7fi2bKX+SMW41IoEL+I61
 fzZMaskOye5kKfQKEJrLZddTzhztjyU7p0VIh2G1xA/Bpw6inOUJsfeIgGENL+KYjyWNgNSMXPI
 DC6h1/3CFSxRRsfoO7w==
X-Proofpoint-GUID: eshHbUAp7xagSvMmK9rXlPOYPbpjI5WR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Add a platform driver for sending DCP power notifications over IPCC.
Wake DCP before registering the VirtIO-MMIO child and coordinate
notifications across system suspend and resume.

Build the driver under DRM_MSM_DCP with mailbox support. The VirtIO
function driver follows in a subsequent patch.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Kconfig         |   2 +-
 drivers/gpu/drm/msm/Makefile        |   1 +
 drivers/gpu/drm/msm/dcp/dcp_power.c | 300 ++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_power.h |  16 ++
 4 files changed, 318 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/Kconfig b/drivers/gpu/drm/msm/Kconfig
index 4d678a8074fc..8a320d0a30e2 100644
--- a/drivers/gpu/drm/msm/Kconfig
+++ b/drivers/gpu/drm/msm/Kconfig
@@ -117,7 +117,7 @@ config DRM_MSM_DPU
 config DRM_MSM_DCP
 	bool "Enable DCP firmware-delegated display support in MSM DRM driver"
 	depends on DRM_MSM
-	depends on VIRTIO_MMIO=y && QCOM_IPCC=y
+	depends on VIRTIO_MMIO=y && QCOM_IPCC=y && MAILBOX
 	select DRM_MSM_KMS
 	select DRM_BRIDGE_CONNECTOR
 	select DRM_MIPI_DSI
diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index ddda5f665462..b6b6368ea227 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -85,6 +85,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_power.o \
 	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.c b/drivers/gpu/drm/msm/dcp/dcp_power.c
new file mode 100644
index 000000000000..bd012b88c483
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_power.c
@@ -0,0 +1,300 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Qualcomm DCP power and IPCC notification support.
+ */
+
+#include <linux/completion.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/jiffies.h>
+#include <linux/mailbox_client.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/virtio.h>
+#include <linux/virtio_ring.h>
+
+#include "dcp_power.h"
+
+#define DCP_POWER_NOTIFY_TIMEOUT_MS	10000
+
+struct dcp_power {
+	struct device *dev;
+	struct platform_device *virtio_pdev;
+	struct mbox_client client;
+	struct mbox_chan *power_chan;
+	struct completion power_notify_done;
+	/* Serializes power notifications and their completion waits. */
+	struct mutex power_notify_lock;
+	/* Protects shutdown and response-queue state shared with IRQ callbacks. */
+	spinlock_t irq_lock;
+	struct virtqueue *resp_vq;
+	int power_notify_irq;
+	bool irq_wake_enabled;
+	bool shutting_down;
+};
+
+static void dcp_power_mbox_release(void *data)
+{
+	mbox_free_channel(data);
+}
+
+static void dcp_power_handle_rx(struct dcp_power *power)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	if (!power->shutting_down) {
+		complete(&power->power_notify_done);
+		if (power->resp_vq)
+			vring_interrupt(0, power->resp_vq);
+	}
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+}
+
+static irqreturn_t dcp_power_irq(int irq, void *data)
+{
+	struct dcp_power *power = data;
+
+	dcp_power_handle_rx(power);
+
+	return IRQ_HANDLED;
+}
+
+static int dcp_power_send_notify(struct dcp_power *power)
+{
+	unsigned long timeout;
+	int ret;
+
+	mutex_lock(&power->power_notify_lock);
+	reinit_completion(&power->power_notify_done);
+
+	ret = mbox_send_message(power->power_chan, NULL);
+	if (ret < 0) {
+		dev_err(power->dev, "IPCC power notification failed: %d\n", ret);
+		goto out_unlock;
+	}
+
+	mbox_client_txdone(power->power_chan, ret);
+	timeout = wait_for_completion_timeout(&power->power_notify_done,
+					      msecs_to_jiffies(DCP_POWER_NOTIFY_TIMEOUT_MS));
+	if (!timeout) {
+		dev_err(power->dev, "IPCC power notification timed out\n");
+		ret = -ETIMEDOUT;
+	} else {
+		ret = 0;
+	}
+
+out_unlock:
+	mutex_unlock(&power->power_notify_lock);
+	return ret;
+}
+
+static struct dcp_power *dcp_power_get_from_vdev(struct device *dev)
+{
+	struct device *power_dev;
+	struct dcp_power *power;
+
+	if (!dev->parent || !dev->parent->parent)
+		return ERR_PTR(-ENODEV);
+
+	power_dev = dev->parent->parent;
+	power = dev_get_drvdata(power_dev);
+	if (!power)
+		return ERR_PTR(-EPROBE_DEFER);
+
+	return power;
+}
+
+int dcp_power_set_resp_vq(struct device *dev, struct virtqueue *vq)
+{
+	struct dcp_power *power = dcp_power_get_from_vdev(dev);
+	unsigned long flags;
+
+	if (IS_ERR(power))
+		return PTR_ERR(power);
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	if (power->shutting_down) {
+		spin_unlock_irqrestore(&power->irq_lock, flags);
+		return -ESHUTDOWN;
+	}
+	power->resp_vq = vq;
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+
+	return 0;
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int dcp_power_suspend(struct device *dev)
+{
+	struct dcp_power *power = dev_get_drvdata(dev);
+	int ret;
+
+	ret = enable_irq_wake(power->power_notify_irq);
+	if (ret)
+		return ret;
+	power->irq_wake_enabled = true;
+
+	ret = dcp_power_send_notify(power);
+	if (ret) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	return ret;
+}
+
+static int dcp_power_resume(struct device *dev)
+{
+	struct dcp_power *power = dev_get_drvdata(dev);
+	int ret;
+
+	ret = dcp_power_send_notify(power);
+	if (power->irq_wake_enabled) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	return ret;
+}
+#endif
+
+static const struct dev_pm_ops dcp_power_pm_ops = {
+	SET_SYSTEM_SLEEP_PM_OPS(dcp_power_suspend, dcp_power_resume)
+};
+
+static int dcp_power_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *virtio_np;
+	struct dcp_power *power;
+	int ret;
+
+	power = devm_kzalloc(dev, sizeof(*power), GFP_KERNEL);
+	if (!power)
+		return -ENOMEM;
+
+	power->dev = dev;
+	init_completion(&power->power_notify_done);
+	mutex_init(&power->power_notify_lock);
+	spin_lock_init(&power->irq_lock);
+
+	power->client.dev = dev;
+	power->client.tx_block = false;
+	power->client.tx_tout = 0;
+	power->client.knows_txdone = true;
+
+	power->power_chan = mbox_request_channel(&power->client, 0);
+	if (IS_ERR(power->power_chan))
+		return dev_err_probe(dev, PTR_ERR(power->power_chan),
+				     "failed to get DCP power mailbox\n");
+
+	ret = devm_add_action_or_reset(dev, dcp_power_mbox_release,
+				       power->power_chan);
+	if (ret)
+		return ret;
+
+	power->power_notify_irq = platform_get_irq(pdev, 0);
+	if (power->power_notify_irq < 0)
+		return dev_err_probe(dev, power->power_notify_irq,
+				     "failed to get DCP power notification IRQ\n");
+
+	ret = devm_request_irq(dev, power->power_notify_irq, dcp_power_irq, 0,
+			       dev_name(dev), power);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to request DCP power notification IRQ\n");
+
+	if (of_get_available_child_count(dev->of_node) != 1) {
+		dev_err(dev, "expected exactly one VirtIO-MMIO child\n");
+		return -EINVAL;
+	}
+
+	virtio_np = of_get_next_available_child(dev->of_node, NULL);
+	if (!virtio_np)
+		return -ENODEV;
+
+	if (!of_device_is_compatible(virtio_np, "virtio,mmio")) {
+		dev_err(dev, "DCP child must be compatible with virtio,mmio\n");
+		ret = -EINVAL;
+		goto err_put_node;
+	}
+
+	/*
+	 * Wake DCP before registering the VirtIO-MMIO child, whose probe reads
+	 * the device registers.
+	 */
+	ret = dcp_power_send_notify(power);
+	if (ret)
+		goto err_put_node;
+
+	platform_set_drvdata(pdev, power);
+	power->virtio_pdev = of_platform_device_create(virtio_np, NULL, dev);
+	of_node_put(virtio_np);
+	if (!power->virtio_pdev) {
+		dev_err(dev, "failed to create VirtIO-MMIO child device\n");
+		platform_set_drvdata(pdev, NULL);
+		return -ENODEV;
+	}
+
+	return 0;
+
+err_put_node:
+	of_node_put(virtio_np);
+	return ret;
+}
+
+static void dcp_power_remove(struct platform_device *pdev)
+{
+	struct dcp_power *power = platform_get_drvdata(pdev);
+	unsigned long flags;
+
+	/* Unbind VirtIO and its function driver while IPCC is still available. */
+	if (power->virtio_pdev)
+		of_platform_device_destroy(&power->virtio_pdev->dev, NULL);
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	power->shutting_down = true;
+	power->resp_vq = NULL;
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+
+	if (power->irq_wake_enabled) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+}
+
+static const struct of_device_id dcp_power_of_match[] = {
+	{ .compatible = "qcom,dcp-power" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, dcp_power_of_match);
+
+static struct platform_driver dcp_power_driver = {
+	.probe = dcp_power_probe,
+	.remove = dcp_power_remove,
+	.driver = {
+		.name = "qcom-dcp-power",
+		.of_match_table = dcp_power_of_match,
+		.pm = pm_sleep_ptr(&dcp_power_pm_ops),
+	},
+};
+
+int dcp_power_register(void)
+{
+	return platform_driver_register(&dcp_power_driver);
+}
+
+void dcp_power_unregister(void)
+{
+	platform_driver_unregister(&dcp_power_driver);
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.h b/drivers/gpu/drm/msm/dcp/dcp_power.h
new file mode 100644
index 000000000000..791e401c3144
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_power.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DCP_POWER_H__
+#define __DCP_POWER_H__
+
+struct device;
+struct virtqueue;
+
+int dcp_power_register(void);
+void dcp_power_unregister(void);
+int dcp_power_set_resp_vq(struct device *dev, struct virtqueue *vq);
+
+#endif /* __DCP_POWER_H__ */

-- 
2.43.0

