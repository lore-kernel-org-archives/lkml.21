Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496064;
	b=drbhpMvX5V5K2AOHE6vJ+c9hXXbC/L+k5fDzZ+z919mL9aMXZVCWMn6imKjg36f0TjVF
	 gaeUBRq5mPvsoK0kzFCDD9ny30VZRdC+xqaY/5lxmqGnsTMvkPVWQpt2fb8hJd0/GSCbm
	 Hl0D0Ed1y1cPlcWrWVSDIaBs0AGe4Ploos4TPnjL8llSaOklk6QfO6z8Xr+QBMVa6Z2bq
	 bjdl4pAvH+oHevB80AIwdMYc99HnJsAhL4jtRWFkhOOYwJOdKO/4jic1CCpo2h4ofRgJ6
	 hCDzE5B5LmjDIjzJ98sXU/BTiQzkWR+HRUCS3LgyTYeR7BgKVdSEvyHNjyTGhxAJG6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t/9ARSCm7he4lsR2lhqf/gThMkBwhA20bHOL/9qxZII=;
	b=mXzQ0cWs9olbrblsZermFXa6MC4fUean3W34A2X1iUEGIsJMd79vk8FgAhSkT8xjVGls
	 I5KSFRiqzTcVN5/kMmJwV8ZQHU0/W+uaC4G2Op7e+u71aENlqRZ5iMReoPGwNWh5DD7KF
	 PR2v96bLvmboPUMgZKVX5G5t2Bgh5Y0v4pths+oa5Xu3k90NbPs3CE4NV56gElRtYNcuD
	 VZPNC2K6ORhXgqJSRdWu4WcWRcfXeP6XpTRyj/9qPs7RIOwzOQG66jonvQKqWzFJKwrxL
	 dd/UqCOX0rm7+/+Q2BMDqkDr2io5CL0oBWTpC22nQb2u52MN5cx99KL8kZ8ihqOiaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN3ab9kz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BeL9ktI5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724C7606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724C7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN3ab9kz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BeL9ktI5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cKWx1996891
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t/9ARSCm7he4lsR2lhqf/gThMkBwhA20bHOL/9qxZII=; b=EN3ab9kzTqvUwt8Q
	s/p6QI5ZdO1dU4xRmZ50prpmyA6TDD04ONPk79JrtAwERdHdex/M+hI7CGYYeZNt
	a1OduU2rRKwCF3z1zHqzjpRqErxvEMruclFCvTLiI+P/1EZ1t9506Dtr23RZ1SQs
	pgKBD1DYfUQ4ljl52U4X+9pCaR+nA7bsIlvJqjyLe8YYE863Eg8vMdFuIAB8TOlV
	CJUfOgBDJ1oF7LohUHmOWaxpvl7M03tm/t8cxWiILDX4/SdS2pv2K5WI/5pWWKis
	vWKxiHeR8w9KuWl5OxIBqyjtSExq+sVcap8mbCHs6hWEefwhiEThiUATIWCFrKPe
	Jgq2qg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbka5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:42 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso401459b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797496061; x=1798100861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/9ARSCm7he4lsR2lhqf/gThMkBwhA20bHOL/9qxZII=;
        b=BeL9ktI5gKnskhjaxEcZRy+S6gQ3iTDHLkGzIMkkCYzoIp3SPOUYCtwXl0f4ZfKlRg
         p9VzeM4Cziru6WKR4G9y53wGHBRvK0PNvvpU1v32oYShEtN0dJ6+jgw2yvZVKqMY9yRp
         MNpGXNWhGRL44DOrXJykiDpq0qY4snQx8EYfGTiDaF9aHZyL/bntq9z1lRrgD8ZF9hR9
         jgf2OnGrt60M872LIOREsVZ9uHb3+ryRgHArk4IC4X0Bp2L4OBAijlYfx/noBB8yafXZ
         azDDuKhziDAGXURy2bQjjNWW0prj+cGeC5EZj6huPcYYGK0aAurDrhq8PapPiXWFM2n8
         eD5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496061; x=1798100861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t/9ARSCm7he4lsR2lhqf/gThMkBwhA20bHOL/9qxZII=;
        b=xseAg3NWUvPpPhdQHr65QSzTzEy31btlPS5nIGiLQjEEJEKJ2C3p3iuSxlrBMeGvcm
         Hx5LQ9qRINLvDbANGkH6uC5GIldAMFUGgU4PBxdrKzFDqdZSh3RSbwzwYtygUgJtJQaL
         RzTqozW2KE6YrWq6TP3ZRVZQKEYfZO7JtmX1JGc7oJRvj+waVx81wND7ueSbBc4x5eZo
         xsiiKmx7xJVb7myIvctcQn6aT5f2109do5v/dnMBOEkt9ptGxVKuQP85ekt0+GyIOqcJ
         kw8SueZckQlU0X7geamVuxw2bchFM4DCJVsQvk9ZrsXoMCpA571kiLEzbkodbYOgX2jI
         nYqg==
X-Forwarded-Encrypted: i=1; AL+hErGcp6w8dWQrKohj4BAAM9ohHR2VIr0JmBCywNDnhYG9ehmDyStzyu4u1W1zyVSq+a3OYZdDJ4lfUuR5R6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKfhjR5pWDTk2V0dSZT2NgZ33uQqXj5NnYthPKe0PiHzoCBQJq
	p6ZUJ8rbVevA1BgChWGo9lPKh0LmTywk4vZkQvviJY89h1/k6RJtaWVSWiAqAdyEPVrrajnvxRH
	cnw7X+4iPC4bS9G7ORPkq3pXkFygkzbEhxNpdt3zcv+If0Pfzr53t79Agj3vRwop16FE=
X-Gm-Gg: AZFdTZdtkCtWLLsFOA3+V6WINPnjwZU2xrAdDrzAcC3kVsUqvABaJzFW1HqufnBpMPR
	UpALGcQAMQx3ydiByzltz55lGadFgk/3a/Gy0wIP4BiUXIZfGbQOJ+rbm92q6J7SY46FmogZSeb
	9UcXIyzeEvui0FBkJmEz55vS8NK9lX3CTDvyYa1f5ID4GZ/ql9niUgl46JpIAsc6UiJjcilpkdT
	o+Rj7IEfrBND0RKTCGV/50xXbI3FXR49/WteNxv1kfNmZ2wEBjKKyA868p852EecBfOn5sx6J5W
	LXZQxuB3pGxKgNzcgavaqIol7PcIjZTlg4ImcQHSOE5CnRvKpjdNQC7OAe3kFSHrtGR+TXN7N+Z
	maL4dyxhsosQhc93VsnoP98WQAscGNHi578YmhMaMaRfSZFbxnp4yqgSe6fP3VxKXtyifHgcMPW
	HSS36nS3ab+UkcOsTn
X-Received: by 2002:a05:6a00:4f8b:b0:8e3:ce80:8f38 with SMTP id d2e1a72fcca58-8f211eccf5amr862020b3a.39.1797496061096;
        Thu, 17 Dec 2026 00:27:41 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8b:b0:8e3:ce80:8f38 with SMTP id d2e1a72fcca58-8f211eccf5amr861993b3a.39.1797496060562;
        Thu, 17 Dec 2026 00:27:40 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm7529100b3a.22.2026.12.17.00.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:27:40 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:27:21 +0800
Subject: [PATCH v8 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-nvmem-byte-mask-for-split-macaddr-v8-2-fe594aaa9653@oss.qualcomm.com>
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
In-Reply-To: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496049; l=10192;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=kli/iAF0V/+36mToxyHZdOtYNH7DG+9jJBtpcDxQ+fg=;
 b=TAVHbGvWy5stJ+1d6dVOpk0uFxbrtBaHjrW7SIPC30UEzp+VdT+xHP6YJoqOcs2er43+TrQTe
 ZmBL8yZVf0fD9MwQPZ+CCFBMOgR8130Wf1I2k3WE84t9/kqMON0KHzj
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: LK5OYLqlEAy-l9n0zJuphEmU1VaMDjyq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX8B3DqlgCHVvi
 gfzqvNjGYdHP4V3+0V7NR9rrlU3oMPkAKl5miTu7SIdRfzSYBy9qifd0Z984xytwf6Pa7a0K3/x
 w074kzwbLFTS/I+G//W1oAmcM1xQNwA=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b239cfe cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ryQR_IISMLT5PO7ZSUgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: LK5OYLqlEAy-l9n0zJuphEmU1VaMDjyq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX82r0Op72H2hJ
 nAYsblf1E/G0LyEXTDraJfdxK57EHSj0BN8qGLcBX+C2pxGPst0cSpv4b2yuC7j0Pim0VLh8gX+
 HY5dj6DpjEjev9yRYEwykJF/lxeXbrAaRwH1v5pSr88aMn/uqlpag0oAKxBlUSkr/w2lVIASNV/
 j13BOsZXO7i415Q4i3dLu2MjSLhv8p+lugII2KbV2TtPI+MGGNXyXe5iHXymTO5ixGSIV2srnLS
 WzgQi6dObb69r/S3WW2eJL+L1O99SFz3D35dNVoZcz1yn5QVXXr0j80b73MZy7/6aw1J0XBcUTk
 RtG9TWVDohfiywsmTmvhRMmgLUlRBdejCA5XRvLO2dI2PdiAg2CemCy1y3Vb3PrN41UtI7bU9Lc
 d9dhCIpVHKLGp/Yr7X4NoVNaNZKmwm0CrRvry1W5Jj+0c2JprywpVf9FTgGIwqlJ/ZK/PVQNZVr
 zfmC7t6/DdxtGBbt3VA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170033

Add an NVMEM layout driver for reading 6-byte EUI-48 addresses
(Ethernet, Wi-Fi, Bluetooth) from Qualcomm QFPROM.

Each cell node must carry qcom,byte-mask to select which physical bytes
within the eFuse span contribute to the 6-byte output. Bit i set means
byte i is included; selected bytes are compacted in ascending bit-index
order.

QFPROM hardware requires 4-byte word-aligned reads. Both the mask span
and the read length are validated against the device size at probe time
to prevent out-of-bounds hardware accesses.

A two-pass approach validates all cells before registering any. This
avoids partial registration when a DT error is detected mid-loop, since
the nvmem core does not clean up already-registered cells on
add_cells() failure.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/nvmem/layouts/Kconfig           |  11 ++
 drivers/nvmem/layouts/Makefile          |   1 +
 drivers/nvmem/layouts/qcom-eui48-addr.c | 233 ++++++++++++++++++++++++++++++++
 3 files changed, 245 insertions(+)

diff --git a/drivers/nvmem/layouts/Kconfig b/drivers/nvmem/layouts/Kconfig
index 5e586dfebe47..75b068e9f4bb 100644
--- a/drivers/nvmem/layouts/Kconfig
+++ b/drivers/nvmem/layouts/Kconfig
@@ -37,6 +37,17 @@ config NVMEM_LAYOUT_U_BOOT_ENV
 
 	  If unsure, say N.
 
+config NVMEM_LAYOUT_QCOM_EUI48_ADDR
+	tristate "Qualcomm EUI-48 address layout"
+	depends on OF
+	help
+	  Reads 6-byte EUI-48 addresses (Ethernet MAC, Wi-Fi MAC, Bluetooth
+	  BD) from Qualcomm QFPROM. Supports cells with non-contiguous byte
+	  layouts via a mandatory qcom,byte-mask property that selects and
+	  compacts physical bytes into the 6-byte output address.
+
+	  Say Y if your Qualcomm SoC stores EUI-48 addresses in QFPROM.
+
 endmenu
 
 endif
diff --git a/drivers/nvmem/layouts/Makefile b/drivers/nvmem/layouts/Makefile
index dd6c6c70b1a9..9ffaea6aac85 100644
--- a/drivers/nvmem/layouts/Makefile
+++ b/drivers/nvmem/layouts/Makefile
@@ -7,3 +7,4 @@ obj-$(CONFIG_NVMEM_LAYOUTS) += fixed-layout.o
 obj-$(CONFIG_NVMEM_LAYOUT_SL28_VPD) += sl28vpd.o
 obj-$(CONFIG_NVMEM_LAYOUT_ONIE_TLV) += onie-tlv.o
 obj-$(CONFIG_NVMEM_LAYOUT_U_BOOT_ENV) += u-boot-env.o
+obj-$(CONFIG_NVMEM_LAYOUT_QCOM_EUI48_ADDR) += qcom-eui48-addr.o
diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/layouts/qcom-eui48-addr.c
new file mode 100644
index 000000000000..56dd8d3ee440
--- /dev/null
+++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
@@ -0,0 +1,233 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+/*
+ * Qualcomm EUI-48 address nvmem layout driver
+ *
+ * Every cell node under this layout must carry qcom,byte-mask: bit i set means
+ * physical byte i in the eFuse span contributes to the 6-byte output address.
+ * Valid bytes are compacted in ascending bit-index order; remaining output bytes
+ * are zeroed.  Even cells whose bytes are contiguous must set qcom,byte-mask
+ * explicitly (e.g. <0x3f> to select all six bytes in order).
+ *
+ * Plain fixed cells (chip IDs, calibration data, etc.) that do not need
+ * byte-selection belong directly under the NVMEM device node alongside the
+ * nvmem-layout node; the NVMEM core handles them via add_legacy_fixed_of_cells.
+ *
+ * Example (SA8797P eth1 — physical bytes 0-4,6 are selected, skipping byte 5
+ * which belongs to eth0):
+ *   reg            = <0x0 0x7>;   // physical span: bytes 0-6
+ *   qcom,byte-mask = <0x5f>;      // bits 0,1,2,3,4,6 → output[0..5]
+ *
+ * QFPROM reads are 4-byte word-aligned; the driver aligns the read offset
+ * down and uses byte_shift to skip the leading padding bytes during extraction.
+ */
+#include <linux/bitops.h>
+#include <linux/etherdevice.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/nvmem-consumer.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+#include <linux/overflow.h>
+
+/* QFPROM register reads are 4-byte word aligned */
+#define QCOM_QFPROM_WORD_SIZE    4U
+
+/*
+ * Cell parameters are packed into the priv pointer — no heap allocation,
+ * no use-after-free risk if nvmem_unregister() races with nvmem_cell_read().
+ * Bits [PRIV_SHIFT_BITS-1:0] hold byte_shift (0–3).
+ * Bits [PRIV_SHIFT_BITS+31:PRIV_SHIFT_BITS] hold byte_mask (u32).
+ * On 64-bit kernels this always fits (fls(u32) + 2 ≤ 34 ≤ 64).
+ * On 32-bit kernels the driver rejects byte_mask values where
+ * fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS would exceed 32.
+ */
+#define QCOM_EUI48_PRIV_SHIFT_BITS	2U
+#define QCOM_EUI48_PRIV_SHIFT_MASK	GENMASK(QCOM_EUI48_PRIV_SHIFT_BITS - 1, 0)
+
+static int qcom_eui48_post_process(void *priv, const char *id, int index,
+				   unsigned int offset, void *buf, size_t bytes)
+{
+	uintptr_t packed  = (uintptr_t)priv;
+	u32 byte_shift    = packed & QCOM_EUI48_PRIV_SHIFT_MASK;
+	u32 byte_mask     = packed >> QCOM_EUI48_PRIV_SHIFT_BITS;
+	u32 nbits         = fls(byte_mask);
+	u8 *out           = buf;
+	u32 out_idx       = 0;
+	u32 i;
+
+	for (i = 0; i < nbits && out_idx < ETH_ALEN; i++) {
+		if (byte_mask & BIT(i))
+			out[out_idx++] = out[i + byte_shift];
+	}
+	memset(out + out_idx, 0, ETH_ALEN - out_idx);
+
+	return 0;
+}
+
+static int qcom_eui48_validate_child(struct device *dev,
+				     struct nvmem_device *nvmem,
+				     struct device_node *child)
+{
+	u32 reg[2];
+	u32 byte_mask = 0;
+	u32 byte_shift;
+	u32 raw_len;
+	u32 offset;
+	int mask_ret;
+
+	if (of_property_read_u32_array(child, "reg", reg, 2)) {
+		dev_err(dev, "missing reg in %pOF\n", child);
+		return -EINVAL;
+	}
+
+	byte_shift = reg[0] % QCOM_QFPROM_WORD_SIZE;
+	offset     = reg[0] - byte_shift;
+
+	mask_ret = of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
+	if (mask_ret) {
+		if (mask_ret == -EINVAL)
+			dev_err(dev, "%pOF: missing qcom,byte-mask property\n",
+				child);
+		else
+			dev_err(dev, "%pOF: malformed qcom,byte-mask: %d\n",
+				child, mask_ret);
+		return -EINVAL;
+	}
+	if (byte_mask == 0) {
+		dev_err(dev, "%pOF: byte-mask must not be zero\n", child);
+		return -EINVAL;
+	}
+	if (of_property_present(child, "bits")) {
+		dev_err(dev, "%pOF: bits and qcom,byte-mask are mutually exclusive\n", child);
+		return -EINVAL;
+	}
+
+	if (hweight32(byte_mask) > ETH_ALEN) {
+		dev_err(dev, "%pOF: byte-mask 0x%x has more than %d bits set\n",
+			child, byte_mask, ETH_ALEN);
+		return -EINVAL;
+	}
+	if ((u32)fls(byte_mask) > reg[1]) {
+		dev_err(dev, "%pOF: byte-mask 0x%x references bytes beyond reg size %u\n",
+			child, byte_mask, reg[1]);
+		return -EINVAL;
+	}
+	if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_LONG) {
+		dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer packing on %u-bit kernel\n",
+			child, byte_mask, BITS_PER_LONG);
+		return -EINVAL;
+	}
+	raw_len = ALIGN((u32)fls(byte_mask) + byte_shift, QCOM_QFPROM_WORD_SIZE);
+
+	if (size_add(offset, raw_len) > nvmem_dev_size(nvmem)) {
+		dev_err(dev, "%pOF: offset %u + raw_len %u exceeds device size %zu\n",
+			child, offset, raw_len, nvmem_dev_size(nvmem));
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static void qcom_eui48_parse_child(struct device_node *child,
+				   struct nvmem_cell_info *info)
+{
+	const char *label;
+	u32 reg[2];
+	u32 byte_mask;
+	u32 byte_shift;
+
+	of_property_read_u32_array(child, "reg", reg, 2);
+	of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
+
+	info->np = of_node_get(child);
+	if (!of_property_read_string(child, "label", &label))
+		info->name = label;
+	else
+		info->name = kbasename(of_node_full_name(child));
+
+	byte_shift              = reg[0] % QCOM_QFPROM_WORD_SIZE;
+	info->offset            = reg[0] - byte_shift;
+	info->bytes             = ETH_ALEN;
+	info->raw_len           = ALIGN((u32)fls(byte_mask) + byte_shift,
+					QCOM_QFPROM_WORD_SIZE);
+	info->read_post_process = qcom_eui48_post_process;
+	info->priv              = (void *)((uintptr_t)byte_mask <<
+				 QCOM_EUI48_PRIV_SHIFT_BITS | byte_shift);
+}
+
+static int qcom_eui48_add_cells(struct nvmem_layout *layout)
+{
+	struct nvmem_device *nvmem = layout->nvmem;
+	struct device *dev = &layout->dev;
+	struct device_node *layout_node;
+	struct device_node *child;
+	int ret = 0;
+
+	layout_node = of_nvmem_layout_get_container(nvmem);
+	if (!layout_node) {
+		dev_err(dev, "add_cells: no nvmem-layout container node\n");
+		return -ENOENT;
+	}
+
+	/* 1: validate all cells before registering any */
+	for_each_child_of_node(layout_node, child) {
+		ret = qcom_eui48_validate_child(dev, nvmem, child);
+		if (ret) {
+			of_node_put(child);
+			goto out;
+		}
+	}
+
+	/* 2: register cells */
+	for_each_child_of_node(layout_node, child) {
+		struct nvmem_cell_info info = {};
+
+		qcom_eui48_parse_child(child, &info);
+		ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			dev_err(dev, "failed to add cell %s: %d\n", info.name, ret);
+			of_node_put(child);
+			goto out;
+		}
+
+		dev_dbg(dev, "%pOF: added EUI-48 cell '%s' offset=%u bytes=%u raw_len=%zu\n",
+			child, info.name, info.offset, info.bytes, info.raw_len);
+	}
+
+out:
+	of_node_put(layout_node);
+	return ret;
+}
+
+static int qcom_eui48_probe(struct nvmem_layout *layout)
+{
+	layout->add_cells = qcom_eui48_add_cells;
+
+	return nvmem_layout_register(layout);
+}
+
+static void qcom_eui48_remove(struct nvmem_layout *layout)
+{
+	nvmem_layout_unregister(layout);
+}
+
+static const struct of_device_id qcom_eui48_of_match[] = {
+	{ .compatible = "qcom,eui-48-addr" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_eui48_of_match);
+
+static struct nvmem_layout_driver qcom_eui48_layout = {
+	.driver = {
+		.name           = "qcom-eui48-addr-layout",
+		.of_match_table = qcom_eui48_of_match,
+	},
+	.probe  = qcom_eui48_probe,
+	.remove = qcom_eui48_remove,
+};
+module_nvmem_layout_driver(qcom_eui48_layout);
+
+MODULE_DESCRIPTION("Qualcomm EUI-48 address nvmem layout driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1

