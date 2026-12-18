Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568015;
	b=jD3SJQ+ykc6dKkOd+JY3asFYTEqxLgiS1lvRhJZU1YmuGCFQdgxROMacYJdNM9LQQW8j
	 SkEP127WOjmojAPhlbvgwsntI09vy7gx7qKNRbw1hCEgHmaxW7bWABOG7AcwmeJgqKhIB
	 mgflTEkIPhhlYycX4nTkTGISkRLzBcVFFMSSmE3UF6OVA/gAcsVdKw17PmKn+nLcEUGwv
	 aXQbBteSr7p5w0o86rBCUEdyVi3+WnzoYtp51yYRXi4nJmQapz2vVRK0Cpr0fCaY2yhNn
	 yEjZHm+o/IPl5dLK8iBlesVmqbBanDfMI1AH2SXHVfK73qXIQTiVI++4Ot4dGnpn3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DUJ5FoDzlFctG5NATLwZ/MWQgshoJPRcwl8p54GFD6Y=;
	b=I9XGHXbowjEyy1Onr0zTYaMx6fvxYZM4xYh93XepzoPcdyZTsYIs5g1Z3wmFqlD+KjFm
	 QCYt/yDdqFkaVgm1IlJQ0wF20j/YcuEt9netu4sH/+mj3sq0XoZQp+sl2aSwnvusBFPPv
	 0srmj4BEQNvpLa6Vmy4h+8ug/iHaaZ7UbSk8gcRB+Iu/IKN5hv2Z/WUxVhy8hVwchT/8/
	 mrGtI1Z37BhkhvvyckCmFET3mK4Y3IqGsP/euuIvaS+49gNkWuJ9/jf/MsqPg6x47FVEs
	 tHS2NOCp1l4nkiEODjI7iQD9GnbpqYFeuc4SUd+2GxeqoTfGw9H1Vwy2s63/IrhsHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFXw5Tj+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4lCGNFu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842C7606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842C7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFXw5Tj+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4lCGNFu
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b95H391936
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUJ5FoDzlFctG5NATLwZ/MWQgshoJPRcwl8p54GFD6Y=; b=KFXw5Tj+fiB86lo3
	PoOOxfYYyHTpouyiMs9e2STSRVQ1lOu2Hi0VDKQhO/vBbhlJmarwv7qSO32SKVE0
	AKb/0LDzPogO+GF+yuUCb0r07il+fQUleuPC6fVdQlaTIOIKxOvuI1i7nRzALG++
	jR2NW5tUrawk/WFzEBabLNSpLS3mkinQUly9TOFMOnyfUYGfPvihaUMzGMQNIZM6
	qrbG9v0iOpTiUZjXgbgrAg2iQa+2vmPgo2+06VFbj+suWAldefb/2aoe35l25Pum
	xhDX1HG0ycMsDxf0vhFM4X6N28kmaTsYBBMcAkQV7u+FyEC1dN5YTGD7EwlDc/30
	Y5P6IA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hsqsa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:54 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so1141231a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568014; x=1798172814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUJ5FoDzlFctG5NATLwZ/MWQgshoJPRcwl8p54GFD6Y=;
        b=S4lCGNFuv2AM2wtkVnyFFcSLQonbza80JkiEqeh3bp40h290uW4Ag8WCTcwQv9J19H
         0dlc7iwibjpjJVjhE1JPSKEBl1neSoxCMshInpXuyaGb9zIRpWHuSyYmPnspDezRo5DX
         juQLGge0pcz/YZJ6IwjssAnKreH6jP+/jdVFSpsjaJq8ApMStBzXUck4OnURlDdZRO2S
         XTo/1L6bS4+w/n6P3KDhCkQEfuCKH+lXR2TWPy1HWewQEw/3vK2iTrQ38R3RxPQ2OuJq
         ZiRAbZ/cogGPJ5GCFTj4ewbqCRK+O5AfSSDAkhHdgY3TxeIrRldnS9MrwGGnIANxAbf4
         M5Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568014; x=1798172814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUJ5FoDzlFctG5NATLwZ/MWQgshoJPRcwl8p54GFD6Y=;
        b=TUtOVQmbebQny6s/01EUdtuuoVcdJKdkHS3bOTIoXwXglXwVF/K0bkRdOWf+Q9sfTN
         VeHryW803ZNCuCn5PUJyT3bK3wRnvUAukH3vOSOpWcqA+hAiqTKL737u+o97F/rPjoaT
         N08SYiu5xcW1lCFO3FQeJX6XgS9E9xWaAtdvgPnOEWMx9mdAh1ur9B0rielAYfHHRmSi
         sntA2jxCzXMIDdOR3Z3/8xgi2eJO8Sq9P8qgqrbtmSuC8ELZQzmNyeUId8Yuh7YoOGg1
         KSuVJx+10PtZ3L+LAFqCNwWry0cKNmuEsZOfOlzWOYpCI3aSyaoFwShHbSYgoCeiUUIz
         Z9fA==
X-Forwarded-Encrypted: i=1; AL+hErEL5Yvsv0w+0f/pje+7u2Y+pvJcRUbpxFfA7x5RbqCpf5B4nq0NFraW96n0w2JNIkQ0FtR5AUY1taYCSK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmoLSEOtPZkuagM5Mx8t+zW0frCDk/UXpzfkC3MAIw+2gwqlkJ
	s4RObL0TZnYPIz3e4EYwqf/e5IwnpNC6BVA/9zzFHa6XH4CptxRrSMSszWz6CY6I+OvPKHcQsk3
	BfCS+6DOEKO2Sk1KQJmJE28kMzVV9DSrHd8JeoITZtDYKhqnWylgUH2PO5SPPoGGeAmU=
X-Gm-Gg: AZFdTZfPt5ZH9x2l9TluE84mGuVXoNoxNrJkCJ0wGWzVhkC8gOk6WijInPP9lqUb75w
	jBjqBWnd06nuIaxdr+4+fZi9BD5ZWNZOqBzH3VewXjAcD8Jw7dEjCvsgupTdylQm/T+CQTWNvSh
	p2hTjda7iJ4yx7b5wzdgydX8Q4/jzMIJ/nIcqzGmd+VbD6nexy0eftcm3sePcHmAumJ1MZhZnHe
	ocUyBZ2NTqmOAV20NqHtr9uVi96tp9xUFUqCvP3YtukyN8kYhtWvBD/VkRQRX3WxAHifKlM0o+Y
	S6jmpYxNG14ZzQIyNh5kSdp8oqwbr/WrSzLe8mmBwy1UwGA3R2/0s+A3Ghb9jC/550KF8zQ4Xtl
	ucjH/y16xZ9TrN5R3sievHrEppF640dDtdiAp7VtFJRBLIIcsEjqDIvIcvD8FvOyVrsmcIB4uis
	OKwH1d8WyaOF/2wulJ
X-Received: by 2002:a05:6a20:c701:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-429ea19f369mr3925628637.43.1797568013903;
        Thu, 17 Dec 2026 20:26:53 -0800 (PST)
X-Received: by 2002:a05:6a20:c701:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-429ea19f369mr3925595637.43.1797568013291;
        Thu, 17 Dec 2026 20:26:53 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm7249657a12.10.2026.12.17.20.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:26:53 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:26:40 +0800
Subject: [PATCH v9 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout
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
Message-Id: <20261218-nvmem-byte-mask-for-split-macaddr-v9-2-9529640df916@oss.qualcomm.com>
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
In-Reply-To: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797568002; l=9817;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=752cvPIaPgCrSBnXwe8QFSTS6ep7Rq8soEN9olEHTh4=;
 b=3JSEZKaJMLfmCj7aRsBc0BPW216kiXDXvwRZqHz3BcGhxtx+1P5w/4oihNOn5szepVTQoNjqx
 wLu7IzlvCV3ABzOVfGModV1P+gsuMLsIbhqrqe7JO4mv69XiHDPg0nG
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24b60e cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ryQR_IISMLT5PO7ZSUgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: lYgPJ78FzEfBJiUKIwKYCGX_Wsjg7tzr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX/wOXI8E2/ajv
 5FSrBysKHLmIvWc9DH4VSMwGoZgYp8f38agmOXjhKbYQO3J/tm1YpXfg2zeu3MrQErkZwR220ra
 R3/jdaVz1Nz7EqaIKVib0ChDzcMdDnsSG0Sak96+1XWm1nRA3y3dC3LzXo8SC4gvgRJQB0Nkkgv
 e0ndG/+55tqXj1rVMThhWuPrv3pdTZTh5TsVT4ib6ZGWxhjhKoHcYXnJVLD3mGI4W7Ys6AKe6II
 slBjo2hWFHkzDKSR6r9X4fBtHrEU8p+OBaCf1w1WRwbsF3luY3iTjpLLpSnl3xooGLeQwAMmQFe
 RODVtJHIz0ahixtX0UuaOnNraWBERqpDomIwql8DS8/bUNI2Ia9OIWcjeP4iM/lH4HtwvASvP8C
 akD2O5AuAaTQ6jVTu/VmiA22y1tdSWZcJegH72q6jyKDEP+HC3DGiKEXPADTM63T5w2SdTL2lfB
 zdknPzim4vLRTkCWVWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX81hHm9zAgQQV
 kUaq5w0YIKGG+JgfHiP6BpHW5JuzJYzfxLJ2gUpeGBBs6IGmuZhSSSOKdIhF7MlTFpGNBTIaWI7
 ptwagPAcnsT2hZkS98F2cIyjTr3pTdI=
X-Proofpoint-GUID: lYgPJ78FzEfBJiUKIwKYCGX_Wsjg7tzr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017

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
 drivers/nvmem/layouts/qcom-eui48-addr.c | 225 ++++++++++++++++++++++++++++++++
 3 files changed, 237 insertions(+)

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
index 000000000000..d563193ec6b4
--- /dev/null
+++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
@@ -0,0 +1,225 @@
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
+	u32 reg[2];
+	u32 byte_mask;
+	u32 byte_shift;
+
+	of_property_read_u32_array(child, "reg", reg, 2);
+	of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
+
+	info->np   = of_node_get(child);
+	info->name = child->name;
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

