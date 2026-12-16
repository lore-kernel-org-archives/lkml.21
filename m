Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399786;
	b=K6asgMjdM3/Gq1aJniu7EZKPyyJp6wX+8RwJAqCpfLbJS3+uzbpxgZA7kWdvfNzwbfKo
	 0xzRVNCWZvWhg9V027lw5H9OUZASXkFsycd8kHQV6vpBzIaYU1R5XqxNXVzrzON3GsBdy
	 zbJdY/Sx0M5DTYVnM5S6MhfS3c18znZX+1GePXk1/FAUeT05enGam3TeW26BVmpYmpVO0
	 zfw5fHpwf7ojZNGZLDL5WlHjAGNGzmC3272ZQb7uPSXoKPI/ysDckbqnKfl0WVcMyE1dZ
	 AMFXukW1HwR95aE2RDmCR9bVEJ1mHOpS5GuqavxuAcsnLSw3s0AP0Z3YeX1nxap5PVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xEMtlmYvH/U7AavBMX/JL85r8vzFGCsAbL6b7sD9K7w=;
	b=DS5lCLRctUfG0yINlyT9SvZzZFeZV685C5r/dhDmD+/iDPn389DlOsMh+WwKKWUkl4af
	 BvpphnpZcp1EiN/4A87su1jt5ygyOI5OZuYHoq3SfRcH5oQeDPhl4XGL+C4fZHK3CURjU
	 RS8r3PldS/Zk6k6u3mhAgFUaDYrozlQ+JuLYtdFS53quY8pVkTVyUmJD7ErrDldd64ICX
	 +0b6i6MQJ5kU51avYhYURymvxfFyzJA+TuYaOoym5lHUUr8YUvulNZuen1QOODfrurfVN
	 slFvZgFMdqm2bOH0fNmr9KjXkq4S78I18k2p2KMWlN2JWHAOUU9zz0nj1YGYhY3ZP+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4SiW7Fc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oyqt0nzr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E97606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E97606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4SiW7Fc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oyqt0nzr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG2U01p1861654
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xEMtlmYvH/U7AavBMX/JL85r8vzFGCsAbL6b7sD9K7w=; b=T4SiW7FcgvhEUBqQ
	reJCfFvnzZSq9aeepNY1od/Rw9JbjOxZIGqAdMm9M3lbt8yobSGM7mJ/LyUgtAgj
	dAAhiu5uMMGnIvRW57zjLPPZCMuHIj31iLkGX8h9z0wYmsJU+zBCGSUSwrVmEVPl
	fPmLiX++ySyj6yy8VUCqBudspDX3hDJUnURzjQDpxl3ZlFIKE6w2YXwGiU7DFzny
	rKVFWNVlLHcb/HgxYkcF1ueHswLF6yXVb471P891zNLHsyfglGsBv+xd7K8bIk3s
	ju+3Y9EY3y4gRUPIhchz9SQ2jXDmENEtwjU+XEgQmQu7HyAJfxNnL/spIYpVdOuD
	fKwIhQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcft2wc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:05 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8ea828e2415so945458b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797399784; x=1798004584; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEMtlmYvH/U7AavBMX/JL85r8vzFGCsAbL6b7sD9K7w=;
        b=Oyqt0nzr4hKVFZhr0S+vCWKRd0EBGAGxagOrhkX87oxyuEm2gksX5eA9a+OmT3tGQt
         +wnmtCqnqOcyEI2q+GwnobGBgLWRPNi3P0geFnShuVD4aIIQhniazIdEqKKy7Gdfov3H
         tCAaVAuUI8iWCxBBelsO6KcAj/YFHSs2THReReedLmRMotUtyVTJVAvAoky1EcrCx/c1
         w1NHx7tDu57p6MNe0aY4eSBkLkCHtzAVa+3Ws35yF6hiS4p59ifTsA57ep/LnsmJ51/0
         bUEeFO8qmEvPY9JXJKqDJu68B6a40bPbWLX2bpQaPbspHBH6FlSkNkMqSiBwLvSb7sba
         EHvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399784; x=1798004584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEMtlmYvH/U7AavBMX/JL85r8vzFGCsAbL6b7sD9K7w=;
        b=wTnPa4QJOGwrYLrLdzmTxwqYuiaMl8BWKYDOZdGECVFFA9//rFfl+w5nJOXBG9+1LI
         +Z5OfJZIoGPIPfOVAiW/opWdP6sgxoXsOZxc+jerIs9osegRnRJTxB+1nH6cgKKt7GDg
         O9T1McRKW5eR46UgY7oEI22meoEsRpBheLqQGN8+aP8D0uXgKumv5fX8VUstRjLzZaIP
         CzsOIDrzvL7oGu7cXKlde/W2A5T9p5/jPQPtsxHHeO5eZgdYDXdVPgplwSI2HfBmEUu2
         CmSDbJrCgT/aDGhsq4FzLoGzOd1tdi0aQzdFcU/fchk+/4q3xphuA287FdKao+ya13F2
         M6mg==
X-Forwarded-Encrypted: i=1; AL+hErHlq9WtBSIK1RKD5ONVH9B6LPQbqfVa3WLoIs6+/Zqle6OpRz7yyCCaw4+8f8vrwllphRnTtSqkN+3QvgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJz9JcyZaKnsM3NJsU+IMFFWAgmhK2Zqdp/HbuK8/OFn637Qit
	v+6oNywj9wTb0DGubj09gY72yimIyOwFboYy0J3dZC4kT7ejbrcg8l7hTM+W+CxeNlm/GDT0EaA
	fYbaqXywYU8LXDTKMPvcFZ2VWLa0C3l5w1leVELKe5lNi6bgdDBEMQHF4KYVbKA6zL7A=
X-Gm-Gg: AZFdTZeWUI5vtLyvRVTtyiyLhCNzm7L85T4QhBjO/XhYQ+Zc81j8kf7Re4hvK7+8tzF
	ad6qTerJUXnAgR0XQCLIAOOnXXlLcDQmgYalSRqg2DkNKIP5SsnKECwisICc4ENP+Zrt5+Gwi9c
	91qjqV0443Psi5uv4d7osEklHkLfhJpPyWz4kv9Joli3XTpQIu+XeDdYtXs4JdaOuOb9xHErggr
	wZpNyaOJqZNNseVC2hknuJ43OEhns8bfKrceYPGjuf2sLRxy90+eRapBmH6w6Dog5G7566reGcd
	0kk006Ep9MzDmBbJtf2tdDdOHAOfrDbOkeAqxWPXB0mXvYe9G0iI5HtJ/VEMhW+07ac0OouZ2Pg
	KrNF7I7eWvGDr8CZemU3bCiDj4w/kVAgy+IrnuLsxzkhN73lCAkYRv1fMzclrCjm+fwinNlyHn+
	ZgbGS/+m1VLWOeiQEZ
X-Received: by 2002:a05:6a00:3d44:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f09f022e26mr1040917b3a.1.1797399783894;
        Tue, 15 Dec 2026 21:43:03 -0800 (PST)
X-Received: by 2002:a05:6a00:3d44:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f09f022e26mr1040899b3a.1.1797399783378;
        Tue, 15 Dec 2026 21:43:03 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm3924415b3a.35.2026.12.15.21.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:43:03 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:42:45 +0800
Subject: [PATCH v7 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout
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
Message-Id: <20261216-nvmem-byte-mask-for-split-macaddr-v7-2-4dfa1b4e15d3@oss.qualcomm.com>
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
In-Reply-To: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        loic.poulain@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        mohd.anwar@oss.qualcomm.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797399772; l=10356;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=e/Kap1HnqFF/RSQ1Q1zWtRQ56aODsTT+uSbrsymc/5c=;
 b=2t8CGv0Wl0hAxClRT6Nu+ynfGOvWFyzTprkZMoQ2uxKwsF9z6ws45Lid8Uv+Sg7jLmOhgPJCC
 GgVLy5AdHrOB4hFLeYUAHGmmJg9vahZ7dLVVipU0eTCvkiH4FiEzx30
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2224e9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=9Q5gkXDiMP3QVfUS2h4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: RJjASf_uw3J6bRrseCaeQS66NIPic2SU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfXwH5ra2YRPDEn
 OUL1fgCKt91gVqOqTLxrQJ2Gf539l1WJce8PYFK6ekb3dEMf7GEBfj3g2+l+cMIBl2pM5t7YUfQ
 ExVH/xLwoRf0ZG7rsw7LKqFk4urDL0OSEjsk4uzhklcCSZ5pYea6BAC4L3wpBC2C/9RT25RyNUd
 4pO2xwx5ICiXUGNchSmpI0WekHtJ/u8cLeQInhDYklrWJCHsLTTxUtlJOrbs4sCxqq+90XSB8OK
 Bwi+23QtV+o+etUVWRJblE1PQ5jfMG1FiPqz0f9T3GXha4ZmxxTkYUjBE9rUX7aon4PxykwDg5r
 y2AbGj7mdkMxV5D39h7gWDhD1paQwn9Dpg3WNbRAn11zOo2Fwq0YwJtdRyriaUqOMShQPuS1k1T
 WQcXiqR9OwPZ8HnQIQpBNL5nbzfMHE0fRsin3e1PVauc84K2fPRga/NI7xyN3G3ARnPDTOxR6x8
 iS5mlTC5oxb/li1BMYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfX0jHzLYw4fN1N
 8ngSEz6eGjNlZuicT3YRW1iuM6ufkRAmZJ43SA98DmQoo0dj5bhoIMYVJquPpqxA4l61mKnhlKh
 O84bUh1uAycCfJzcB1uRAa35m0GZNoI=
X-Proofpoint-ORIG-GUID: RJjASf_uw3J6bRrseCaeQS66NIPic2SU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160022

Add an NVMEM layout driver for reading 6-byte EUI-48 addresses
(Ethernet, Wi-Fi, Bluetooth) from Qualcomm QFPROM. The driver supports
two cell layouts:

- Contiguous: consecutive bytes form the EUI-48 address directly.
- Non-contiguous: a qcom,byte-mask device tree property selects which
  physical bytes within the QFPROM span contribute to the output address.
  Bit i set means byte i is included; selected bytes are compacted
  in ascending bit-index order into a 6-byte output.

QFPROM hardware requires 4-byte word-aligned reads. The aligned read
length is ALIGN(fls(byte_mask) + byte_shift, 4) for non-contiguous
cells and ALIGN(reg[1] + byte_shift, 4) for contiguous cells, where
byte_shift is the offset of reg[0] within the aligned word. Both paths
are validated against the device size at layout probe time to prevent
out-of-bounds hardware accesses. On 32-bit kernels, byte_mask values
whose fls exceeds BITS_PER_LONG - 2 are rejected to prevent pointer
packing overflow.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/nvmem/layouts/Kconfig           |  11 ++
 drivers/nvmem/layouts/Makefile          |   1 +
 drivers/nvmem/layouts/qcom-eui48-addr.c | 234 ++++++++++++++++++++++++++++++++
 3 files changed, 246 insertions(+)

diff --git a/drivers/nvmem/layouts/Kconfig b/drivers/nvmem/layouts/Kconfig
index 5e586dfebe47..68d7043c54f0 100644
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
+	  layouts via an optional qcom,byte-mask property that selects and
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
index 000000000000..a0330fdd0015
--- /dev/null
+++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
@@ -0,0 +1,234 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+/*
+ * Qualcomm EUI-48 address nvmem layout driver
+ *
+ * Each cell node carries an optional qcom,byte-mask — a bitmask where bit i
+ * means physical byte i in the eFuse span contributes to the output address.
+ * Valid bytes are compacted in ascending bit-index order into output
+ * positions 0..hweight(byte-mask)-1; remaining output bytes are zeroed.
+ * Without qcom,byte-mask the cell reads reg[1] contiguous bytes; the remaining
+ * output bytes (up to ETH_ALEN) are zero-filled.
+ *
+ * Example (SA8797P eth1 — physical bytes 0-4,6 are selected, skipping byte 5
+ * which belongs to eth0):
+ *   reg            = <0x0 0x7>;   // physical span: bytes 0-6
+ *   qcom,byte-mask = <0x5f>;      // bits 0,1,2,3,4,6 → output[0..5]
+ *
+ * QFPROM reads is 4-byte word-aligned; the driver aligns the read offset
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
+	if (mask_ret && mask_ret != -EINVAL) {
+		dev_err(dev, "%pOF: malformed qcom,byte-mask property: %d\n",
+			child, mask_ret);
+		return -EINVAL;
+	}
+	if (!mask_ret && byte_mask == 0) {
+		dev_err(dev, "%pOF: byte-mask must not be zero\n", child);
+		return -EINVAL;
+	}
+
+	if (byte_mask) {
+		if (hweight32(byte_mask) > ETH_ALEN) {
+			dev_err(dev, "%pOF: byte-mask 0x%x has more than %d bits set\n",
+				child, byte_mask, ETH_ALEN);
+			return -EINVAL;
+		}
+		if ((u32)fls(byte_mask) > reg[1]) {
+			dev_err(dev, "%pOF: byte-mask 0x%x references bytes beyond reg size %u\n",
+				child, byte_mask, reg[1]);
+			return -EINVAL;
+		}
+		if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_LONG) {
+			dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer packing on %u-bit kernel\n",
+				child, byte_mask, BITS_PER_LONG);
+			return -EINVAL;
+		}
+		raw_len = ALIGN((u32)fls(byte_mask) + byte_shift, QCOM_QFPROM_WORD_SIZE);
+	} else {
+		if (!reg[1] || reg[1] > ETH_ALEN) {
+			dev_err(dev, "%pOF: reg size %u must be 1..%d for contiguous cell\n",
+				child, reg[1], ETH_ALEN);
+			return -EINVAL;
+		}
+		raw_len = ALIGN(reg[1] + byte_shift, QCOM_QFPROM_WORD_SIZE);
+	}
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
+	u32 reg[2];
+	u32 byte_mask = 0;
+	u32 byte_shift;
+	u32 raw_len;
+
+	of_property_read_u32_array(child, "reg", reg, 2);
+
+	info->np     = of_node_get(child);
+	info->name   = child->name;
+	info->bytes  = ETH_ALEN;
+
+	byte_shift   = reg[0] % QCOM_QFPROM_WORD_SIZE;
+	info->offset = reg[0] - byte_shift;
+
+	if (!of_property_read_u32(child, "qcom,byte-mask", &byte_mask)) {
+		raw_len = ALIGN((u32)fls(byte_mask) + byte_shift, QCOM_QFPROM_WORD_SIZE);
+	} else {
+		byte_mask = (1U << reg[1]) - 1U;
+		raw_len   = ALIGN(reg[1] + byte_shift, QCOM_QFPROM_WORD_SIZE);
+	}
+
+	info->raw_len           = raw_len;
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
+	/* 1: validate all child nodes before registering any cell */
+	for_each_child_of_node(layout_node, child) {
+		ret = qcom_eui48_validate_child(dev, nvmem, child);
+		if (ret) {
+			of_node_put(child);
+			goto out;
+		}
+	}
+
+	/* 2: register cells — all nodes already validated above */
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
+		dev_dbg(dev, "%pOF: added cell '%s' offset=%u bytes=%u raw_len=%zu\n",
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

