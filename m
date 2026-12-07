Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641138;
	b=O2zLaFv6Q8y2x52Z1586CQIjnSm241fNSV2s+HpyqRPEo4onwQ6uMTl5wZIrAKbGF4bK
	 QPwkc1USpfGxxM/jvcqFH1VDW4wZnJY1dUGixZbkq98KzWdoBa9HeaMMxw6DbBRAjg9wS
	 4KEB9GFZEA/yaVj4vI0/7iOKNPtCthVe5Ho05HCwbbPYh0ZueUlw+ge7yMTHB15mwHM63
	 UQfWEWY4uJZ50uUYwxC1xuSLps7tv/Ig8uku27ZPr7fll4uPi8VPzhaByKLiAPa2kn57T
	 Ggk/FX8p4ULmq5r2m+p6z4q4knVLw9iVmM4eWYB0ez9epheubosv//NXBOifOYjyyOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LP+DzyZqXt7OrWxihZ4ePNsrawW0fY64Bt3g6htd0JQ=;
	b=VoWyhZ4r88tZs9LzCfCb/L97XxOr3g6VtM17VcuUjox5Dsjn6lFBufpfYS3D3dT5wn99
	 yJbO6EjLawPJc3yOP1IflggVzw6AOtxC3ztlTugpFarVQW8/V7xHHkhXMdq3lUd3iKVAa
	 Dw/g/78i4OdaqwesafD4I0mOffp6fckUPzpGGuJYBEcYGftA7EO446LHzcA8uA/UeXPYl
	 MI54jQmkORW3qWpRj7FSk/nThtrVaU0K02Y6gJyig8hnrMQUOxHbmS66S/S+mSQvhZV69
	 A45YwD6ZbNFxI1PrCDsiJ6RCiDGf651nQ5tjDxo4Z+9RDDaWoeK3LTsJqC1q6MOe61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xuyrutc2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUylxD4i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199DD606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199DD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xuyrutc2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUylxD4i
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ7hk3437385
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LP+DzyZqXt7OrWxihZ4ePNsrawW0fY64Bt3g6htd0JQ=; b=Xuyrutc22mxMMhlj
	/ZVba+fhyYbTalRetfvV6KoRSvoo5QA65MtI6+N+CMD7atfX53I1DTTJUNeiivMF
	hZ8uzGuJXrfQP+Tx+8wTmZIhtCxCOiuYMcnwiR29zliZ5woV8RDT0zL4eilxnSYE
	Zb/3H5zrNQ2QywSyuEceYfaqTxq16+pJYupxjGpL6lheB3QLLHUIKau0w2gBXoDV
	D46k+8hxRDY4VnZnEouyTyKrl0GbyuXrw9NWfPlrVzmtboJeTgw/OrmqV4Tj2hJT
	xrczgGqCYHPneKXryeYKXfZwBALdmVNlbp3kJKFYgoud2nCWFyJPzuXNHc3RLN+5
	MWOlzA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc75sy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:58:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2958756a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641136; x=1797245936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LP+DzyZqXt7OrWxihZ4ePNsrawW0fY64Bt3g6htd0JQ=;
        b=YUylxD4iXOTVgLQMeKuHBlUfF90TIzyDXtn//iCX9YUz7UZr9VloQUlpvDSiAIkX0S
         uFgyUC6PY7plpRPKcvsekix5cOZkn684tHUV/FEI/0DtCxg5oO8qYAfSMieskRA6w9rC
         /QI11dDoNSM+qHufRSUf3iszFGiQqK2DbjwpX7sCMKERFnmdZ5NmQcActV7/boXvwOgS
         w8g/N31Vf3kHe+uIhGb/DJ0LuW0W7fGhX9uHdrxmP1O1clu4zxhKyJWbR8nXpBYppspP
         waCkJKWhKYFxjbF1sxYyqSM310l8J1lYK/Xh3R8XEmrybbV2jo/2JX0pe2Ew6Jxn90iD
         8XDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641136; x=1797245936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LP+DzyZqXt7OrWxihZ4ePNsrawW0fY64Bt3g6htd0JQ=;
        b=nlxZ5QNWy8YgHE/fqNlXJ9+Dh8KzphegYr822GRl98pBIjc4/JurEvz01vKEnRt8bV
         V60QcWmUHs8VmFxAxEp0nqsA7H3UJvE3E3pVQB4fJsxqFOAV7DwfDP1BCJGUhHsB0R0W
         mbx6oItsfBF+EjO1mH/M5kWuCae6CD2lYBuuL6uAUsgOWFPV97VNKKuholg5OJntpiJO
         zoNOg2vNSBaCJyzXaXyrDTIGHbbj6UFBUNKLlF5vVEpzpihIiSw/dnSc3wwlMgeJE9Nd
         BNfZ/Hgvvk5oJOZECAGMKeUMhLgwOh4+HeN1WAhPymyZuN08cJAm3WUqGr2W7M0zYPum
         6JMg==
X-Forwarded-Encrypted: i=1; AL+hErGEKLM1s3BINTAuThcyLlnD1fjNMmjpVVjoSCnlf/ba7W9zVCWTKX5Rj1wUSIDv2kSfG9rh7cRyntJYofo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUCzjhHty2xnNQfv29gSq4w+0sZmPrOzl+IY2/6LzJN7Oo3f5B
	40nrr8Ww19/36xSPf2KjmzKP9z++LegbMK8zE4RJKMDK0tWOVYxseNAW9rTikxzn0DuBo98e/6t
	rC1my2+ezzLUQaJKGu9oscpJ6N6AZwvBJK7iZinONO22N4l6sWROE23LVpDmN5MdhFZA=
X-Gm-Gg: AZFdTZeIolhtxLwhuAGl1QJxRW4grgcZV0DpTFY71E1F3zbsWidPRvehPphrwWWalLG
	Dj5IFXFZ3HTGArj/ylKHkgoefklkcEkcw+Z/QAS5guZSYE0el0pgwD5rpu7BAo16u/tMMCs02Cy
	xb8cWg3BUmqu97yhG0NbQIF//SP/2x9Tjz5f+P+b9Q85oHJ1s1nQ3G+bLwEjLjzEnYhoiCy2qqa
	O33Liwi1W/Ck4nvHWg24tWp7gSmlS9JsHskiPKoXtcN14/CNMQ8ZAlszhKXZrHt45hLs4m/nN57
	4ubJaskIgPbo6Kl63SmCiuHUIuru67oeLPcgh5oyqUaO5vwmGtOniiNK0yQ8PWJtpFL6Yi33y/d
	13ug8vrX5xCcTYIdWzuD8wy55CUTVm+G8OpHmcx17xH2z0UXX7ZpSDLFpOeahhzRppVPM9t0bir
	OAmWsVulyjfxo5q/jqLhmEK3GH47QQ9QLF
X-Received: by 2002:a17:90b:274d:b0:3a8:cb54:e135 with SMTP id 98e67ed59e1d1-3b5e06579c8mr8659668a91.19.1796641135746;
        Mon, 07 Dec 2026 02:58:55 -0800 (PST)
X-Received: by 2002:a17:90b:274d:b0:3a8:cb54:e135 with SMTP id 98e67ed59e1d1-3b5e06579c8mr8659645a91.19.1796641135198;
        Mon, 07 Dec 2026 02:58:55 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:58:54 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:39 +0800
Subject: [PATCH v6 2/5] nvmem: layouts: add Qualcomm eFuse Ethernet MAC
 address layout driver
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-2-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=8996;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=7enn7lHNnhFY9EEqHHO+eKIDgUmtnar8JRFnX9tsjKU=;
 b=uUfemyoWdr8cIL7ZtRdEZSh8XH12bpQy7P+pZB2C/NkoDxdnkOl0eYlW8G+s5xt0ZDxoToIM2
 GNcsVexnbDRAFXsep0XFj7qABO4YBc7Csm7AR7a46HtGjtEem6coPD+
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX9CyCeIRV1EnH
 iXtti9Ia0VXGE/anuT5ARA4b1saZCSsJKBp6J3ckGR6wHS3QiypGeFthoFAljQeGniIlO3+/BR2
 yKI6DhBwBK5n2osRzDuxS9PshFqd+BQ=
X-Proofpoint-ORIG-GUID: 0WGbvw_frRqM5EAqgcfeXX0F7fpwa0vF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXyu9hGjZXYa03
 +ZaVjnlv3hvg6wImFT/DnY+pN9OnmOydPU2URUzUgj91Zh1BovfNn+/cxmId338e4VkFEwgF2mS
 aWxBob1DoNCmHx74Ng+rfcndVrmA8pMpSC40wzqFQ9qKFzMkmrkAgAGtnsfjJS5efF3+6vVuDj9
 FaS+TtOluEzuhQZzQXTc6tGXw4H4j6R/q9WM+YQmczXXOW5q/JWXWXs3WN94kgUF32r9fQG1K1c
 9KOxwMncVth6OkWeECSVIFLS3fnnc+ST50l+zkemL1EaNdxKQMF+ZODjMr2Y6MFscYi2sTDm/D5
 sN3Uyur3MwnJtnUXxTXLJVCovOA9H/6MVGOFFEmEoiUaKWr/B7AuqgUYMItL2loUUXn8C7maJRD
 3FEPswrNLGUIMHQde0UcyteSVp1+XGXPQ8PRsFXaCYh5o4uhNMW+SoeN/txMSDc4Kbea15JYXTS
 aYZ2FVEPTHEf0jrig2w==
X-Proofpoint-GUID: 0WGbvw_frRqM5EAqgcfeXX0F7fpwa0vF
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b169170 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=0V3uAlEoowdFN_9lglMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

Add an NVMEM layout driver for reading Ethernet MAC addresses from
Qualcomm eFuse (QFPROM). The driver supports two cell layouts:

- Contiguous: six consecutive eFuse bytes form the MAC directly.
- Non-contiguous: a byte-mask device tree property selects which
  physical bytes within the eFuse span contribute to the output MAC.
  Bit i set means byte i is included; selected bytes are compacted
  in ascending bit-index order into a 6-byte output.

QFPROM hardware requires 4-byte word-aligned reads. For non-contiguous
cells the actual read length is ALIGN(fls(byte_mask), 4); for
contiguous cells it is ALIGN(ETH_ALEN, 4). Both paths are validated
against the eFuse device size at layout probe time to prevent
out-of-bounds hardware accesses.

fw_devlink_purge_absent_suppliers() is called after all cells are
registered to close a rare but permanent probe-deferral race: if
fw_devlink evaluates a consumer's supplier links before add_cells()
completes, it marks the cell fwnode as permanently absent, blocking
the consumer driver without retry.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/nvmem/layouts/Kconfig        |  11 ++
 drivers/nvmem/layouts/Makefile       |   1 +
 drivers/nvmem/layouts/qcom-eth-mac.c | 205 +++++++++++++++++++++++++++++++++++
 3 files changed, 217 insertions(+)

diff --git a/drivers/nvmem/layouts/Kconfig b/drivers/nvmem/layouts/Kconfig
index 5e586dfebe47..d60bce199b8e 100644
--- a/drivers/nvmem/layouts/Kconfig
+++ b/drivers/nvmem/layouts/Kconfig
@@ -37,6 +37,17 @@ config NVMEM_LAYOUT_U_BOOT_ENV
 
 	  If unsure, say N.
 
+config NVMEM_LAYOUT_QCOM_ETH_MAC
+	tristate "Qualcomm Ethernet MAC address layout"
+	depends on OF
+	help
+	  Reads Ethernet MAC addresses from Qualcomm eFuse (QFPROM).
+	  Supports cells with non-contiguous byte layouts via an optional
+	  byte-mask property that selects and compacts physical eFuse bytes
+	  into the 6-byte output MAC address.
+
+	  Say Y if your Qualcomm SoC stores Ethernet MAC addresses in eFuse.
+
 endmenu
 
 endif
diff --git a/drivers/nvmem/layouts/Makefile b/drivers/nvmem/layouts/Makefile
index dd6c6c70b1a9..127a4aae420d 100644
--- a/drivers/nvmem/layouts/Makefile
+++ b/drivers/nvmem/layouts/Makefile
@@ -7,3 +7,4 @@ obj-$(CONFIG_NVMEM_LAYOUTS) += fixed-layout.o
 obj-$(CONFIG_NVMEM_LAYOUT_SL28_VPD) += sl28vpd.o
 obj-$(CONFIG_NVMEM_LAYOUT_ONIE_TLV) += onie-tlv.o
 obj-$(CONFIG_NVMEM_LAYOUT_U_BOOT_ENV) += u-boot-env.o
+obj-$(CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC) += qcom-eth-mac.o
diff --git a/drivers/nvmem/layouts/qcom-eth-mac.c b/drivers/nvmem/layouts/qcom-eth-mac.c
new file mode 100644
index 000000000000..91ec5b513a52
--- /dev/null
+++ b/drivers/nvmem/layouts/qcom-eth-mac.c
@@ -0,0 +1,205 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+/*
+ * Qualcomm Ethernet MAC address nvmem layout driver
+ *
+ * Each cell node carries an optional "byte-mask" — a bitmask where bit i
+ * means physical byte i in the eFuse span contributes to the output MAC.
+ * Valid bytes are compacted in ascending bit-index order into output
+ * positions 0..hweight(byte-mask)-1; remaining output bytes are zeroed.
+ * Without "byte-mask" the cell is read as a plain contiguous ETH_ALEN block.
+ *
+ * Example (SA8797P eth1 — physical bytes 0-4,6 are the MAC, byte 5 belongs
+ * to eth0 and must be skipped):
+ *   reg       = <0x0 0x7>;   // physical span: bytes 0-6
+ *   byte-mask = <0x5f>;      // bits 0,1,2,3,4,6 → output[0..5]
+ *
+ * QFPROM reads are 4-byte word-aligned; raw_len is rounded up accordingly.
+ */
+#include <linux/bitops.h>
+#include <linux/etherdevice.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/nvmem-consumer.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+
+/* QFPROM register reads are 4-byte word aligned */
+#define QCOM_QFPROM_WORD_SIZE    4U
+
+struct qcom_eth_mac_priv {
+	u32 byte_mask;
+	u32 raw_len;
+	struct device *dev;
+};
+
+static int qcom_eth_mac_post_process(void *priv, const char *id, int index,
+				     unsigned int offset, void *buf, size_t bytes)
+{
+	struct qcom_eth_mac_priv *p = priv;
+	u8 *out = buf;
+	u32 out_idx = 0;
+	u32 i;
+
+	/* out_idx <= i always holds, so reading out[i] before writing out[out_idx] is safe */
+	for (i = 0; i < p->raw_len && out_idx < bytes; i++) {
+		if (p->byte_mask & BIT(i))
+			out[out_idx++] = out[i];
+	}
+	memset(out + out_idx, 0, bytes - out_idx);
+
+	dev_dbg(p->dev, "post_process %s: mask=0x%02x out=%pM\n",
+		id, p->byte_mask, out);
+	return 0;
+}
+
+static int qcom_eth_mac_add_cells(struct nvmem_layout *layout)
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
+	for_each_child_of_node(layout_node, child) {
+		struct nvmem_cell_info info = {};
+		struct qcom_eth_mac_priv *priv;
+		u32 reg[2];
+		u32 byte_mask = 0;
+		u32 raw_len;
+		int mask_ret;
+
+		if (of_property_read_u32_array(child, "reg", reg, 2)) {
+			dev_err(dev, "missing reg in %pOF\n", child);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		info.name   = child->name;
+		info.bytes  = ETH_ALEN;
+		info.np     = of_node_get(child);
+
+		if (reg[0] % QCOM_QFPROM_WORD_SIZE) {
+			dev_err(dev, "%pOF: offset 0x%x is not %u-byte aligned\n",
+				child, reg[0], QCOM_QFPROM_WORD_SIZE);
+			of_node_put(info.np);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		info.offset = reg[0];
+
+		mask_ret = of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
+		if (!mask_ret && byte_mask == 0) {
+			dev_err(dev, "%pOF: byte-mask must not be zero\n", child);
+			of_node_put(info.np);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		if (byte_mask) {
+			if (hweight32(byte_mask) > ETH_ALEN) {
+				dev_err(dev, "%pOF: byte-mask 0x%x has more than %d bits set\n",
+					child, byte_mask, ETH_ALEN);
+				of_node_put(info.np);
+				ret = -EINVAL;
+				goto out;
+			}
+			if ((u32)fls(byte_mask) > reg[1]) {
+				dev_err(dev, "%pOF: byte-mask 0x%x references bytes beyond reg size %u\n",
+					child, byte_mask, reg[1]);
+				of_node_put(info.np);
+				ret = -EINVAL;
+				goto out;
+			}
+			raw_len = ALIGN((u32)fls(byte_mask), QCOM_QFPROM_WORD_SIZE);
+		} else {
+			/* contiguous: use a full consecutive mask */
+			byte_mask = (1U << ETH_ALEN) - 1U;
+			raw_len = ALIGN(ETH_ALEN, QCOM_QFPROM_WORD_SIZE);
+		}
+
+		dev_dbg(dev, "%pOF: byte_mask=0x%x raw_len=%u\n",
+			 child, byte_mask, raw_len);
+
+		if ((size_t)info.offset + (size_t)raw_len > nvmem_dev_size(nvmem)) {
+			dev_err(dev, "%pOF: offset %u + raw_len %u exceeds device size %zu\n",
+				child, info.offset, raw_len, nvmem_dev_size(nvmem));
+			of_node_put(info.np);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		/* allocate against nvmem parent so priv outlives layout unbind */
+		priv = devm_kzalloc(layout->dev.parent, sizeof(*priv), GFP_KERNEL);
+		if (!priv) {
+			of_node_put(info.np);
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		priv->byte_mask        = byte_mask;
+		priv->raw_len          = raw_len;
+		priv->dev              = layout->dev.parent;
+		info.raw_len           = raw_len;
+		info.read_post_process = qcom_eth_mac_post_process;
+		info.priv              = priv;
+
+		ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			dev_err(dev, "failed to add cell %s: %d\n", info.name, ret);
+			goto out;
+		}
+
+		dev_dbg(dev, "%pOF: added cell '%s' offset=%u bytes=%u raw_len=%zu\n",
+			 child, info.name, info.offset, info.bytes, info.raw_len);
+	}
+
+	if (!ret) {
+		for_each_child_of_node(layout_node, child)
+			fw_devlink_purge_absent_suppliers(of_fwnode_handle(child));
+	}
+
+out:
+	of_node_put(child);
+	of_node_put(layout_node);
+	return ret;
+}
+
+static int qcom_eth_mac_probe(struct nvmem_layout *layout)
+{
+	layout->add_cells = qcom_eth_mac_add_cells;
+
+	return nvmem_layout_register(layout);
+}
+
+static void qcom_eth_mac_remove(struct nvmem_layout *layout)
+{
+	nvmem_layout_unregister(layout);
+}
+
+static const struct of_device_id qcom_eth_mac_of_match[] = {
+	{ .compatible = "qcom,efuse-eth-mac" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_eth_mac_of_match);
+
+static struct nvmem_layout_driver qcom_eth_mac_layout = {
+	.driver = {
+		.name           = "qcom-eth-mac-layout",
+		.of_match_table = qcom_eth_mac_of_match,
+	},
+	.probe  = qcom_eth_mac_probe,
+	.remove = qcom_eth_mac_remove,
+};
+module_nvmem_layout_driver(qcom_eth_mac_layout);
+
+MODULE_DESCRIPTION("Qualcomm Ethernet MAC nvmem layout driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1

