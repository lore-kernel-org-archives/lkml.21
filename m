Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921499;
	b=dhUviNB+8xb0t6UsA2fzvDLZ41vrFDhP9BZcfCqJYoBp4JT16/B9kdB7ithG6sD7pLxO
	 0uOq0shQ78+ftzHssBAiA5agfLd5ZnGy50WbVSaoM30KlJF3CStRE3xtpLo3STZnpv2+E
	 yUbsRCykr5rNwquuaFMhBk9/ugpyEe7Cnw054FBfoexlEbHQz1sySFmr/tPu2JmNHuaeT
	 0LZ1zl5jjft3lQWE1v6GjwbETMSCBIrYmBS+JebMjAhf3xaj2ho/np7AnwARVI3Hj/RJe
	 H82Ko5ao/zNE5qAKrEcP27mS6um84tEMkuuaqP6skp1FKirMg3b2pfKigGUSJAz2X0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921499;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3Ev26aZTko9Nvwzj6xD+FRdiikMxz457mMKdf/eCdgM=;
	b=g1cOMX/dO7IeLo77DupS7UfiujndDOm/fD1mWik0eX0nbsvCXBWWJmA2ergKXVv8E64x
	 Ajxiibcmlb2PCrM1ZcG81txHc9ikKEt0JtOp6wpwec9N5VyM8oB21oaKnAb2SjjHx0tWC
	 +l+rjjpGHvUqj9CJ95OrL5qK7qMARbcWB63PHlk1ZWnxKpNURBXGc2BwdDz82BIPGymTG
	 bhyBU3B1L6gtFXx0NCUiGpVtfaQGsZT5/XIskh9C5S1nYk/pay9/2px9BZa9J+eCRd/pt
	 ILjPw9W1XZU0zhBBO2QivnqtddL5SGk2Zp+Q8qbLVBwvQ4kq266swT+4zU4ZAZ+Ikyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pnvPhMn8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ye9ySZbz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89729606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89729606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pnvPhMn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ye9ySZbz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VAdW1464644
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3Ev26aZTko9Nvwzj6xD+FRdiikMxz457mMKdf/eCdgM=; b=pnvPhMn8ET/3+us1
	UcrKCx5mnpN+4QNP8scp/Up8eB/4SfkC5A6uVLRUyJc46VdIETuA0bjwwU2xRznx
	3sqR9yva+Y62QtmP34/SswQ8WPEym24XE60IB43Fmde+SfLd3afRVHx7xL8tuzMC
	aK9jA3jrXJbkRebvtcu1UV5AsHoU8WVpaHfIrJy+0IN3Amykc2rgVHjHpA2s1Q8J
	ERkC3VYUTPeyhpk5SRsskjmNyPWppkW8IJretEZ4H9TPR6QL9RbtE9HoPsE272ei
	TZMLLkgTUE7OFobWgbhoXEdWOr8UpegEzzpCa7eCbYQZN9wap4vKjDPdNVusE1r8
	4luRSg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s33by-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:38:17 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7779e3249so2168395ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921497; x=1798526297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Ev26aZTko9Nvwzj6xD+FRdiikMxz457mMKdf/eCdgM=;
        b=Ye9ySZbzVeNuk0mtWiDvZM9ubluQjgz9xAB4mV9hzNM7h9p6IPacTV7ob1fMTFfZJw
         6km44H+jcbiali4W6m6G7oER3ES5FBU3ZaAE3Ao250i6ughsKJkGyK1Pyxw9a8UNQIXN
         1nbrgWWZi1jdyEHPibxzTWHIFQJIp5TyU/YAUdZuPoHo4vI7fkc51WYCe0mNlFCXFGx9
         3qsCgBK7QTjuYqNEE3Wh0EdWZAmfcoX1Tm4IX7g3/AFcWVhQBQZSdKvZ6LihjN/e04Ij
         0CKvCjTYoQ2Y3vEc8/4q7Frtb39thMNmjLx/tmQcCMq3xniq8E7cqAMVVrhKM4oD8fUq
         TJCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921497; x=1798526297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Ev26aZTko9Nvwzj6xD+FRdiikMxz457mMKdf/eCdgM=;
        b=WIzwh3jNd/lQdpJCmlKMcTsWwilaP3FISrhx6cQNdpqRNAdj0YcwxBt3CBeMG4QCLT
         lecqB28vPhs8iljF3qO7j/PtkAfx3M9ZJfIlAFdQUZ0w7LwaYg79PP2EHbz6SVY6Czax
         ZOUvXRniIqecRQEIxn7/5447LH/HDyeUWa9NeCwqBfmzh24dHclWqDQ+K8QtaSI7+ura
         J9bkwc+hymvhdIF5uCLwMMuMu1a5x09XSTJVwSDTLNgMMnLb/SIcu9ArXXRs3utL4OQT
         H0nQ2rFe5KYvyCynGMsM33p2VtgQZD+uakBfIYuCTH86ru/QN+h/UuFxlQ9M6WRVpdC4
         5dew==
X-Forwarded-Encrypted: i=1; AL+hErGR7RN8a6EHgYt4rusiWExUMev4ydsPRdWQIdDNL+CLGM5dtmWIIxUng4GunXQZa9MYhWVEZAUE4VMaUwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqRwvWO/rTdy41jCFIvrDR45sPueEWPqbEeKfENDQuJmeneCfj
	6u8rOU825LrW0Rzs7Tb3jbIwmOQquHN+66JB9noKMM58OJAPo3hCTbL++sFbf6YodIIbYwtYtLM
	gUst8MFQGcpCFWUoE1sM9A+W/ZwVh6Yojv5xTvrfYhoN70PHlss4zz1DfG62HLMGtuTc=
X-Gm-Gg: AZFdTZcbomaqJmIVlAeuhhfLajl0swyAIutbPKENlAmnqobZ80lTmtkXJ/wWhnobp9q
	Kr3g6+mWlPzxlmgvBgoifzZTea9+3zaSf2l2AMcXEPOzLxyiJEb6ODVeRGROD5fP4E8HZKeUPaU
	Emlzx58Pb0ZcodZIXwDsz3sY9PxKJVb9MAIevsFqWYcOcRKSDA0K0zYtx3Zhzkc15vE9Unpi4la
	kUyMo9Bey4gSdG8aSsfTorNTdkXHoGMje1oY1hltj9vKsvKb3HYAQvAp42an7BiLKfkCa03bRf9
	jXeUvlfP1M8w5Tm55zrs8CzvBc3nG9ehso04Cqunt60JL1mYQ+chLvv9+/D1A0yJT4GZgfddUt9
	9B+Uo+uQlDxopxwjIom73mdP5iFmF9rwDhd+vjNT/z87Ul26ddLUnbIOB2STwFlgFYQtQvul8wi
	i4MSMHgV3Svg==
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f77237b45cmr8216685ad.20.1797921496971;
        Mon, 21 Dec 2026 22:38:16 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f77237b45cmr8216465ad.20.1797921496355;
        Mon, 21 Dec 2026 22:38:16 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:16 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:44 +0530
Subject: [PATCH v3 2/3] firmware: qcom: Add a TEE bus based ICE back-end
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
Message-Id: <20261222-ice-migrate-tee-svc-v3-2-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
To: Eric Biggers <ebiggers@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        op-tee@lists.trustedfirmware.org,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=14661;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=qrVdVeQ3pdwF7Ey7u0561//dtcU8leUk7ZLdsyxesSI=;
 b=tWw/j9+qyLpQcVYgu7Pcis6fwFQe/6iZRZYTZHPwBb4vxaEjhpIWxXkLFECHDGGUn5SX6IAKr
 LvC3GzgctIEBivH8k1uRH7gUfyDHJ3c/Ujg5cvUK2e54vV5VsjlyZDl
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXw+Qt66G42JwE
 QmxqMZE97dv086rA/x7anoxyFPOT4S0k6P9JxYmEIKewrJKXuTGFeN4C0GcRUX11iZwJKuXDrOF
 twMnDZAIfyJWYib8tTeaSd9/sFkGv3E2AlHXuC9fmGvGdKTu5U8Wv9x3afjMIDduuC9mJPHbAuX
 qxFnixINTDM2OoTHDJwzxvc2GeO61FTTWvneY0SvQ6olItZ3tonLQMQJ5Z/MraEtrFG7ZEB1TEb
 Dp0bFeIbpnCj7/oLmVt7mcidBqnnPt+Wk61pKP3FO6XnEH8hiWyF/NDpRgVQATxKCIDQRj/t/rb
 C0kB4wK5AmsQ+UJFm8L91vH6Uwt+adUyvSKCZwgDzTCfuyNoR+OZ++n50DdUaB3r1GCTNSugnHO
 nRjglKi/V/rmNwfwgIzH00Zv+m38Tj07Pbw3oALVWBr5vsoH+JMUFJAze3B1sx/gI0nuxjdSCpZ
 ClEAgYzS9IL6puHMhyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX9jlO8y+Ge8bD
 EUiqA2jBwISCxgSiEx1Dor9lCPqGqjpNIuZZlnBkxaCdwa2ne2QvyJKkr2KJQIIb/1hC1pFCtkK
 gcvhbt0D3Bp4nAXMJ0xNUG1ZYOq0F80=
X-Proofpoint-ORIG-GUID: L3tZXdQ0KOk8GOjZmlSw4QsrTL_4W7JQ
X-Proofpoint-GUID: L3tZXdQ0KOk8GOjZmlSw4QsrTL_4W7JQ
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a1ad9 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=sQpdbfJrBqkFURjV5EkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Add support for a TEE client driver which forwards calls from the Inline
Crypto Engine (ICE) driver to the OPTEE ICE Pseudo-TA.

The ICE PTA supports both ICE Legacy and Standard modes. In Standard mode
Hardware Key Manager v1 is supported.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 MAINTAINERS                                |   8 +
 drivers/firmware/qcom/Kconfig              |  10 +
 drivers/firmware/qcom/Makefile             |   1 +
 drivers/firmware/qcom/qcom_ice_tee.c       | 396 +++++++++++++++++++++++++++++
 include/linux/firmware/qcom/qcom_ice_tee.h |  32 +++
 5 files changed, 447 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f58a305de664..06dba76996b8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23007,6 +23007,14 @@ F:	Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
 F:	drivers/soc/qcom/ice.c
 F:	include/soc/qcom/ice.h
 
+QUALCOMM INLINE CRYPTO ENGINE TEE SERVICE
+M:	Harshal Dev <harshal.dev@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	drivers/firmware/qcom/qcom_ice_tee.c
+F:	include/linux/firmware/qcom/qcom_ice_tee.h
+
 QUALCOMM INTERCONNECT BWMON DRIVER
 M:	Krzysztof Kozlowski <krzk@kernel.org>
 L:	linux-arm-msm@vger.kernel.org
diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
index 3ad22f8fc3e5..e2b61a9a2a2f 100644
--- a/drivers/firmware/qcom/Kconfig
+++ b/drivers/firmware/qcom/Kconfig
@@ -25,6 +25,16 @@ config QCOM_PAS_TEE
 	  Enable the generic Peripheral Authentication Service (PAS) provided
 	  by the firmware TEE implementation as the backend.
 
+config QCOM_ICE_TEE
+	tristate
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on TEE
+	depends on !CPU_BIG_ENDIAN
+	default m if ARCH_QCOM
+	help
+	  Enable the generic Inline Crypto Engine (ICE) firmware service with
+	  TEE implementation as a backend.
+
 config QCOM_SCM
 	tristate "Qualcomm PAS SCM interface driver" if ARCH_QCOM || COMPILE_TEST
 	select QCOM_PAS
diff --git a/drivers/firmware/qcom/Makefile b/drivers/firmware/qcom/Makefile
index 88ce74d74c3e..5ef64f17e6e5 100644
--- a/drivers/firmware/qcom/Makefile
+++ b/drivers/firmware/qcom/Makefile
@@ -11,3 +11,4 @@ obj-$(CONFIG_QCOM_QSEECOM)	+= qcom_qseecom.o
 obj-$(CONFIG_QCOM_QSEECOM_UEFISECAPP) += qcom_qseecom_uefisecapp.o
 obj-$(CONFIG_QCOM_PAS)		+= qcom_pas.o
 obj-$(CONFIG_QCOM_PAS_TEE)	+= qcom_pas_tee.o
+obj-$(CONFIG_QCOM_ICE_TEE)     += qcom_ice_tee.o
diff --git a/drivers/firmware/qcom/qcom_ice_tee.c b/drivers/firmware/qcom/qcom_ice_tee.c
new file mode 100644
index 000000000000..ef71dca58833
--- /dev/null
+++ b/drivers/firmware/qcom/qcom_ice_tee.c
@@ -0,0 +1,396 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/slab.h>
+#include <linux/tee_core.h>
+#include <linux/uuid.h>
+
+#include <linux/firmware/qcom/qcom_ice_tee.h>
+
+#define PTA_QCOM_ICE_INVALIDATE_KEY		0
+#define PTA_QCOM_ICE_SET_CONFIG_KEY		1
+#define PTA_QCOM_ICE_GENERATE_KEY		2
+#define PTA_QCOM_ICE_IMPORT_KEY			3
+#define PTA_QCOM_ICE_EXPORT_KEY			4
+#define PTA_QCOM_ICE_GET_RAW_SECRET		5
+#define PTA_QCOM_ICE_HAS_WRAPPED_KEY_SUPPORT	6
+
+#define TEE_NUM_PARAMS				4
+
+struct qcom_ice_tee {
+	struct device *dev;
+	struct tee_context *ctx;
+	u32 session_id;
+};
+
+static struct qcom_ice_tee *__ice_tee;
+
+int qcom_ice_tee_invalidate_key(u32 index)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = PTA_QCOM_ICE_INVALIDATE_KEY,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = {
+		[0] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
+			.u.value.a = index,
+			.u.value.b = 0,
+		}
+	};
+	int ret;
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	if (ret < 0 || inv_arg.ret != 0)
+		ret = ret ?: -EINVAL;
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_invalidate_key);
+
+int qcom_ice_tee_set_key(u32 index, const u8 *key, u32 key_size,
+			 enum qcom_ice_cipher cipher, u32 data_unit_size)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = PTA_QCOM_ICE_SET_CONFIG_KEY,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = {
+		[0] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
+			.u.value.a = index,
+			.u.value.b = cipher,
+		},
+		[1] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
+			.u.value.a = data_unit_size,
+		},
+		[2] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT,
+		}
+	};
+	struct tee_shm *key_shm;
+	u8 *key_buf;
+	int ret;
+
+	key_shm = tee_shm_alloc_kernel_buf(__ice_tee->ctx, key_size);
+	if (IS_ERR(key_shm))
+		return PTR_ERR(key_shm);
+
+	key_buf = tee_shm_get_va(key_shm, 0);
+	if (IS_ERR(key_buf)) {
+		ret = PTR_ERR(key_buf);
+		goto exit;
+	}
+
+	memcpy(key_buf, key, key_size);
+	param[2].u.memref.shm = key_shm;
+	param[2].u.memref.size = key_size;
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	memzero_explicit(key_buf, key_size);
+	if (ret < 0 || inv_arg.ret != 0) {
+		dev_err(__ice_tee->dev,
+			"ICE set_key failed, idx=%u, ret=%d, err=0x%x\n",
+			index, ret, inv_arg.ret);
+		ret = ret ?: -EINVAL;
+	}
+exit:
+	tee_shm_free(key_shm);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_set_key);
+
+int qcom_ice_tee_generate_key(u8 *lt_key, size_t lt_key_size)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = PTA_QCOM_ICE_GENERATE_KEY,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = { };
+	struct tee_shm *key_shm;
+	u8 *buf;
+	size_t out_size;
+	int ret;
+
+	key_shm = tee_shm_alloc_kernel_buf(__ice_tee->ctx, lt_key_size);
+	if (IS_ERR(key_shm))
+		return PTR_ERR(key_shm);
+
+	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_OUTPUT;
+	param[0].u.memref.shm = key_shm;
+	param[0].u.memref.shm_offs = 0;
+	param[0].u.memref.size = lt_key_size;
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	if (ret < 0 || inv_arg.ret != 0) {
+		dev_err(__ice_tee->dev,
+			"ICE generate_key failed, ret=%d, err=0x%x\n",
+			ret, inv_arg.ret);
+		ret = ret ?: -EINVAL;
+		goto exit;
+	}
+
+	buf = tee_shm_get_va(key_shm, 0);
+	if (IS_ERR(buf)) {
+		ret = PTR_ERR(buf);
+		goto exit;
+	}
+
+	out_size = param[0].u.memref.size;
+	if (out_size != lt_key_size) {
+		ret = -EINVAL;
+		goto clear;
+	}
+
+	memcpy(lt_key, buf, out_size);
+clear:
+	memzero_explicit(buf, lt_key_size);
+exit:
+	tee_shm_free(key_shm);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_generate_key);
+
+static int qcom_ice_tee_wrapped_key_call(u32 cmd, const u8 *in, size_t in_size,
+					 u8 *out, size_t out_size)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = cmd,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = { };
+	struct tee_shm *in_shm = NULL;
+	struct tee_shm *out_shm = NULL;
+	size_t out_buf_size;
+	u8 *in_buf;
+	u8 *out_buf;
+	int ret;
+
+	if (in && in_size) {
+		in_shm = tee_shm_alloc_kernel_buf(__ice_tee->ctx, in_size);
+		if (IS_ERR(in_shm))
+			return PTR_ERR(in_shm);
+
+		in_buf = tee_shm_get_va(in_shm, 0);
+		if (IS_ERR(in_buf)) {
+			ret = PTR_ERR(in_buf);
+			goto exit;
+		}
+		memcpy(in_buf, in, in_size);
+
+		param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT;
+		param[0].u.memref.shm = in_shm;
+		param[0].u.memref.size = in_size;
+	}
+
+	if (out && out_size) {
+		out_shm = tee_shm_alloc_kernel_buf(__ice_tee->ctx, out_size);
+		if (IS_ERR(out_shm)) {
+			ret = PTR_ERR(out_shm);
+			goto exit;
+		}
+
+		param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_OUTPUT;
+		param[1].u.memref.shm = out_shm;
+		param[1].u.memref.size = out_size;
+	}
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	if (ret < 0 || inv_arg.ret != 0) {
+		dev_err(__ice_tee->dev,
+			"ICE cmd %u failed, ret=%d, err=0x%x\n",
+			cmd, ret, inv_arg.ret);
+		ret = ret ?: -EINVAL;
+		goto exit;
+	}
+
+	if (out && out_size) {
+		out_buf_size = param[1].u.memref.size;
+		if (out_size != out_buf_size) {
+			ret = -EINVAL;
+			goto exit;
+		}
+
+		out_buf = tee_shm_get_va(out_shm, 0);
+		if (IS_ERR(out_buf)) {
+			ret = PTR_ERR(out_buf);
+			goto exit;
+		}
+		memcpy(out, out_buf, out_buf_size);
+	}
+exit:
+	if (in_shm && !IS_ERR(in_shm)) {
+		if (in_buf && !IS_ERR(in_buf))
+			memzero_explicit(in_buf, in_size);
+		tee_shm_free(in_shm);
+	}
+	if (out_shm && !IS_ERR(out_shm)) {
+		if (out_buf && !IS_ERR(out_buf))
+			memzero_explicit(out_buf, out_size);
+		tee_shm_free(out_shm);
+	}
+
+	return ret;
+}
+
+int qcom_ice_tee_import_key(const u8 *raw_key, size_t raw_key_size,
+			    u8 *lt_key, size_t lt_key_size)
+{
+	return qcom_ice_tee_wrapped_key_call(PTA_QCOM_ICE_IMPORT_KEY,
+					     raw_key, raw_key_size,
+					     lt_key, lt_key_size);
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_import_key);
+
+int qcom_ice_tee_prepare_key(const u8 *lt_key, size_t lt_key_size,
+			     u8 *eph_key, size_t eph_key_size)
+{
+	return qcom_ice_tee_wrapped_key_call(PTA_QCOM_ICE_EXPORT_KEY,
+					     lt_key, lt_key_size,
+					     eph_key, eph_key_size);
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_prepare_key);
+
+int qcom_ice_tee_derive_sw_secret(const u8 *eph_key, size_t eph_key_size,
+				  u8 *sw_secret, size_t sw_secret_size)
+{
+	return qcom_ice_tee_wrapped_key_call(PTA_QCOM_ICE_GET_RAW_SECRET,
+					     eph_key, eph_key_size,
+					     sw_secret, sw_secret_size);
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_derive_sw_secret);
+
+bool qcom_ice_tee_has_wrapped_key_support(void)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = PTA_QCOM_ICE_HAS_WRAPPED_KEY_SUPPORT,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = {
+		[0] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT,
+			.u.value.a = 0,
+		}
+	};
+	int ret;
+	bool has_support = false;
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	if (ret < 0 || inv_arg.ret != 0) {
+		dev_err(__ice_tee->dev,
+			"ICE wrapped_key_support failed, ret=%d, err=0x%x\n",
+			ret, inv_arg.ret);
+		goto exit;
+	}
+
+	has_support = param[0].u.value.a;
+exit:
+	return has_support;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_has_wrapped_key_support);
+
+bool qcom_ice_tee_svc_available(void)
+{
+	/* Paired with smp_store_release() in qcom_ice_tee_probe */
+	return !!smp_load_acquire(&__ice_tee);
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_svc_available);
+
+static int optee_ctx_match(struct tee_ioctl_version_data *ver, const void *data)
+{
+	return ver->impl_id == TEE_IMPL_ID_OPTEE;
+}
+
+bool qcom_ice_tee_is_available(void)
+{
+	struct tee_device *tee = tee_find_device(optee_ctx_match);
+
+	if (tee) {
+		put_device(&tee->dev);
+		return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_is_available);
+
+static int qcom_ice_tee_probe(struct tee_client_device *teedev)
+{
+	struct qcom_ice_tee *ice_tee;
+	struct tee_ioctl_open_session_arg sess_arg = {
+		.clnt_login = TEE_IOCTL_LOGIN_REE_KERNEL,
+	};
+	int ret;
+
+	ice_tee = devm_kzalloc(&teedev->dev, sizeof(*ice_tee), GFP_KERNEL);
+	if (!ice_tee)
+		return -ENOMEM;
+
+	ice_tee->dev = &teedev->dev;
+	ice_tee->ctx = tee_client_open_context(NULL, optee_ctx_match, NULL,
+					       NULL);
+	if (IS_ERR(ice_tee->ctx))
+		return -ENODEV;
+
+	export_uuid(sess_arg.uuid, &teedev->id.uuid);
+	ret = tee_client_open_session(ice_tee->ctx, &sess_arg, NULL);
+	if (ret < 0 || sess_arg.ret != 0) {
+		dev_err(ice_tee->dev,
+			"tee_client_open_session failed, ret=%d, err=0x%x\n",
+			ret, sess_arg.ret);
+		ret = ret ?: -EINVAL;
+		goto err_sess;
+	}
+
+	ice_tee->session_id = sess_arg.session;
+	/*
+	 * Paired with smp_load_acquire() in qcom_ice_tee_svc_available().
+	 *
+	 * This informs that OPTEE supports an ICE service which is now ready to
+	 * accept user calls.
+	 */
+	smp_store_release(&__ice_tee, ice_tee);
+
+	return 0;
+
+err_sess:
+	tee_client_close_context(ice_tee->ctx);
+	return ret;
+}
+
+static void qcom_ice_tee_remove(struct tee_client_device *teedev)
+{
+	tee_client_close_session(__ice_tee->ctx, __ice_tee->session_id);
+	tee_client_close_context(__ice_tee->ctx);
+}
+
+static const struct tee_client_device_id qcom_ice_tee_id_table[] = {
+	{UUID_INIT(0x29e87b9e, 0x012a, 0x4878,
+		   0xa1, 0xe1, 0xa1, 0xb9, 0x0a, 0x21, 0x5b, 0x16)},
+	{}
+};
+MODULE_DEVICE_TABLE(tee, qcom_ice_tee_id_table);
+
+static struct tee_client_driver qcom_ice_tee_driver = {
+	.probe		= qcom_ice_tee_probe,
+	.remove		= qcom_ice_tee_remove,
+	.id_table	= qcom_ice_tee_id_table,
+	.driver		= {
+		.name = "qcom-ice-tee",
+	},
+};
+
+module_tee_client_driver(qcom_ice_tee_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Qualcomm ICE TEE driver");
diff --git a/include/linux/firmware/qcom/qcom_ice_tee.h b/include/linux/firmware/qcom/qcom_ice_tee.h
new file mode 100644
index 000000000000..08afa23eb9d0
--- /dev/null
+++ b/include/linux/firmware/qcom/qcom_ice_tee.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QCOM_ICE_TEE_H__
+#define __QCOM_ICE_TEE_H__
+
+#include <linux/types.h>
+
+enum qcom_ice_cipher {
+	QCOM_ICE_CIPHER_AES_128_XTS = 0,
+	QCOM_ICE_CIPHER_AES_128_CBC = 1,
+	QCOM_ICE_CIPHER_AES_256_XTS = 3,
+	QCOM_ICE_CIPHER_AES_256_CBC = 4,
+};
+
+int qcom_ice_tee_invalidate_key(u32 index);
+int qcom_ice_tee_set_key(u32 index, const u8 *key, u32 key_size,
+			 enum qcom_ice_cipher cipher, u32 data_unit_size);
+int qcom_ice_tee_generate_key(u8 *lt_key, size_t lt_key_size);
+int qcom_ice_tee_import_key(const u8 *raw_key, size_t raw_key_size,
+			    u8 *lt_key, size_t lt_key_size);
+int qcom_ice_tee_prepare_key(const u8 *lt_key, size_t lt_key_size,
+			     u8 *eph_key, size_t eph_key_size);
+int qcom_ice_tee_derive_sw_secret(const u8 *eph_key, size_t eph_key_size,
+				  u8 *sw_secret, size_t sw_secret_size);
+bool qcom_ice_tee_has_wrapped_key_support(void);
+bool qcom_ice_tee_svc_available(void);
+bool qcom_ice_tee_is_available(void);
+
+#endif /* __QCOM_ICE_TEE_H__ */

-- 
2.34.1

