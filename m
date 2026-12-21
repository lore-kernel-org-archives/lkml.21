Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859197;
	b=T7Bf8t7pJLj7K5Y59p/EYHCKX61v9nkDWreZFZeSQE+pyQwic3zv0549SLLZ9mhjb8WI
	 uhbegHAOcVCAnuABOfcFeykuoBOx0PGtVbqNCsvlnKG/hcBL1F+1QMp3unYsHMeKLb145
	 0KMWZv2lOusw4EawA689bhw7gdNqVs4vYxtKlX5WGALEnGWDA7BZV9LZup93GYm5QmUE1
	 3M5jURJiNd/+pE/XFwhmoIQVx2WvcsfptFHMriy2n1taFUcxTlnW3X2ymVlGZRXVmcNSj
	 oH8tZtF1RSWJ4UrSkaCQMyoKmAdmU7ljUX6HAR06gDlnl37+e+9ce07pxEmgMJhwm5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UzPcEwDxkrMkbl48B4Z6p8Eao+CwVUhPAshfz0EWMZ8=;
	b=n4N+YN7MHQT3dWieDUNDBtQ7d5esO+gw/OBN1KKMwEJ2sT4hHE0F1eRl5Rc5V+6kiTdu
	 wsdtM+/epj48BQzIQGVTc/pkY0oPEme2pNhmIh2Oh/hzFuo0+zK0HG1zCxEpwA0NkrjMD
	 H3vqUyifP2CxPpNFwy7K+x6JHnwol3wCDgLP17WiVp7sHWCfni0jnmOtzyacv6bgc3bzk
	 rhnke6cWaxx9s+QygktJOkUI4fJ8WEJ2o2F0mjFuQhZ53hIVyVuAxXh3koGuvtXSKAgoZ
	 B3GuJhZj7FF+rAXK9lSYW8gZQ+QPcRFLt8m1OFTFY8HSn4BTHtNmWacPZqjK0+muWpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5D6ao0b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WS71pWhg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35EA606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35EA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5D6ao0b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WS71pWhg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUqZK344863
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UzPcEwDxkrMkbl48B4Z6p8Eao+CwVUhPAshfz0EWMZ8=; b=b5D6ao0byClvh+Pi
	WMQylQA27sqS7AFHWGcrKYpYgy9ILFTjsVYKkdUe/9JpMhfIBxHDCcBnKU4ejRcY
	dJ8AZCoPxzKMxPeWGxLAIkEKvDNdZk2uYsh2OVK25MwBmYpnjp9PBpkojARg4Plm
	ae1o50cTKDJAgnnpQWbUWAcoaRMivxEtSnT7FcqPs0W672VnfvUkZyjgiTB4c4ak
	bg7WcX69DdtqAGPaqIAG10FyTF02P/HLtlRr93TG2xAArZ6f5+u77LD7s5mde/y4
	qy15XYdrf04/2F2ctbPpsOgJsRDreSA/FWPYHPFnCLAm189JcXKF4uAfNjk+V7UA
	QVu6qw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0f1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:55 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so537818a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859195; x=1798463995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UzPcEwDxkrMkbl48B4Z6p8Eao+CwVUhPAshfz0EWMZ8=;
        b=WS71pWhg2L8GFrGgPw2zD0SX5My28w1cmAWMavcbg8KSoy3AvSHVQ/2pz0esBq1/it
         CSI6bR8bfQDUA0Jvep6vHfUD/Ene3plB44Cx/3ihnZlPaAh4zYNJWjL7l5ypH/XXsJFY
         QYw5pTRPn/8OpBou22QmXjj+AmIFaA/6x96H/9oQ+LU3SHs+M915IIGguME8tDTjOgnb
         hgf2E6LUiHPFiZj6Qk41fnDRPQB8OgakVSuYSBkiiGJ7qDfTk4TSMSVc0cWiyvsMUTp5
         P5uOfNDDqCF5n/n9UjzGPdAhiqPt2q/vxgBkX5eexrFfipbbsAYfitpm0na6MmIg5WC4
         q+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859195; x=1798463995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UzPcEwDxkrMkbl48B4Z6p8Eao+CwVUhPAshfz0EWMZ8=;
        b=c836xVxr/AoHoYzqkbcxGE5q/dY5OTT6s9bvtHWUH6PSGjm5Wh1nFc1jwpUaZXavWs
         rvvzrSpt7eTaddIMy52seqBx/AiXr4jPOSs8mmFDPi1BUy9Bu+wWKy6ExdIeYvMovSQN
         KDmCs3Wn1NfSLidcvJFnyWMChO5nlpwmgstuyFI2S1cPCL/rnnTumfKn71ih1CnRGc0P
         nKEHAoRAitVS+Fq6vNJMEbS6OWxBB2G2tIhGBQp4xaeFCIU0aSH5Bn/8T7IbSsogT6Fx
         sGGDtvHZS8cXNutIGMkVkTtg/Hb0m7b4IbJy56G1rW9xASrq8SwC0jj6/prlAYrnkFJE
         Qerw==
X-Forwarded-Encrypted: i=1; AL+hErFVTGFQcBVrPtmh2e/sLPHEHC26tnRYhmv7feys39gLjIHsYzat8ztu4T8IRg21doUYnu363MXLGfBjU30=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAkH9gp2w+xmIZQI+eVZcT3+IRPEU7EqRpR3YX4VRQGciRH7et
	MasqijrBBjsgYFibFySAn4gNGCshUA0RsC0Nr8IECZFw8H4qm+9RKo+3H+4hIClyOjXGQXWe8Jk
	yJS83C+KPquWVn9FyEFXug3mQHkeLeLWwbjmRdw7Kwu04R6baZmYEQre9ZQvtDM26yFw=
X-Gm-Gg: AZFdTZcXL82di+U4ERNMIyVRXt8RhjBH/RyPp3TtSm6337ZuC23ZV986aTpVpDjX1kM
	kYVofaw2GkGYaMXR9pSAv/rVEpbRrKM3fp80+iRrw+Dip9l1l5reLWJDIYRcafYQN62DWXkkoK4
	fGjWaLoOova1CLDTg+gRkW9By0aAUvTpcivmp9LIxtNufG19RZiMLnWRCD9SKfvhFWGrekpfmlk
	6c9O8xWIdj3QS4TUQqQSgjjkanBVwAEMc3dYj2H1uliwDHMFobTezcOtuRwUqA6rUVCXS3ULfvQ
	lRoBnanslDGQuUng5CCRUcnuHoiInFUBhUvL9Az0vTfIHwEFrOb5Sz+0wGaAOe0U+njOUZMYpU/
	SyY3MDJ3oPvM22AYXFjmn31tRW8l4pboJm5xyCr80jxBds6OpoaA9cK4HuMhy1z0qNWDwOaw8j1
	o5+/EXQaSlDaej9Ks8TVqe
X-Received: by 2002:a17:90b:4fc4:b0:3bb:96e5:4cc5 with SMTP id 98e67ed59e1d1-3bb96e55997mr1583257a91.45.1797859194341;
        Mon, 21 Dec 2026 05:19:54 -0800 (PST)
X-Received: by 2002:a17:90b:4fc4:b0:3bb:96e5:4cc5 with SMTP id 98e67ed59e1d1-3bb96e55997mr1583218a91.45.1797859193541;
        Mon, 21 Dec 2026 05:19:53 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:53 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:49:30 +0530
Subject: [PATCH v8 2/3] i3c: master: Add Qualcomm I3C controller driver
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
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-2-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=39721;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=pFayirvqIo+iBVYABiI0Y29lekdc8b+GfJQTh1EWAH8=;
 b=+c6FN8Ni7kowSuW0ZnKH1nEdx1woX/kY/Q47k7nSUU/nuCJJgRN93fC0+IIq5ZY5NXPPXosM1
 nbMXy956OuHAyyTyO+GnqcXyKt8ks2UmmaHXR0gvAghGGnGBQQOrbcs
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX780V7nWeFM8w
 YMjQ7Pi/ME76Eif7/vd2FReSNh+SCcMgHfiy9oA60qX8G0zwJSZUTBaZsKK+bCCYpQr3vK0jD/E
 vawrhWbvUqcXsHEICHKg1k0hFSyrSxPkC9hAe6TLs+qWMdnAEuRonshcuYUT87pvsHHYc3Bau7L
 fO1Ty42UqBsfjOUOnaS53rcDbpqE21aHxrv/O2aenYt8N1yId0IVtXOHWKSjkkyjlodIpR2RQiV
 YxH42bt92pGeWHVrG51WAnj9RPRTO/kPhR63PcpbyHHIftmxlvnPWMv96YrWDH83FqzfvLN/2M8
 abssryXQEGd0AoifUn3fh1DRLUdBBNNDbBJ4AWWK5PQaTDjTlV+lmnPj8d696pHZzdreixVmPxk
 xahHFuuo8aEXOrG8XPp4RXHT3Typk1AjTCFG9fELxNMuJfABNZ2baSRKryM/VCBeFQ1CKHhSFkT
 HihtZrTJqLJsSPjSuyQ==
X-Proofpoint-ORIG-GUID: 4AVQKw6lQOProBTeSiur9mU9L61Bbfvf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX75uT/d50iQ+Q
 ZJIp913j/sd4M+SXKt8a+7FMun/OqCC5VawUyRUiHINcYMfXdWyZM6v2qHy2pBEVVnSQsf94yF6
 61CmyavrWTBuDuf4NNBGqKOkQKzGt50=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b29277b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=znNNOHVkf0L1h7CUfe8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 4AVQKw6lQOProBTeSiur9mU9L61Bbfvf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

Add support for the Qualcomm I3C controller driver, which implements
I3C master functionality as defined in the MIPI Alliance Specification
for I3C, Version 1.0.

This driver supports master role in SDR mode. It initializes the IBI_C
block required by QUPv3 GENI firmware for I3C address-phase operation.

Unlike some other I3C master controllers, this implementation does not
support In-Band Interrupts (IBI) and Hot-join requests.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 drivers/i3c/master/Kconfig         |   12 +
 drivers/i3c/master/Makefile        |    1 +
 drivers/i3c/master/i3c-qcom-geni.c | 1267 ++++++++++++++++++++++++++++++++++++
 3 files changed, 1280 insertions(+)

diff --git a/drivers/i3c/master/Kconfig b/drivers/i3c/master/Kconfig
index ac7d246c2792..46a6881754ea 100644
--- a/drivers/i3c/master/Kconfig
+++ b/drivers/i3c/master/Kconfig
@@ -53,6 +53,18 @@ config SVC_I3C_MASTER
 	help
 	  Support for Silvaco I3C Dual-Role Master Controller.
 
+config I3C_QCOM_GENI
+	tristate "Qualcomm Technologies Inc's I3C controller driver"
+	depends on QCOM_GENI_SE
+	help
+	  This driver supports QUPV3 GENI based I3C controller in master
+	  mode on the Qualcomm Technologies Inc's SoCs. If you say yes to
+	  this option, support will be included for the built-in I3C interface
+	  on the Qualcomm Technologies Inc's SoCs.
+
+	  This driver can also be built as a module.  If so, the module
+	  will be called i3c-qcom-geni.
+
 config MIPI_I3C_HCI
 	tristate "MIPI I3C Host Controller Interface driver (EXPERIMENTAL)"
 	depends on HAS_IOMEM
diff --git a/drivers/i3c/master/Makefile b/drivers/i3c/master/Makefile
index 8d82196dcf83..5d02569f5051 100644
--- a/drivers/i3c/master/Makefile
+++ b/drivers/i3c/master/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_ADI_I3C_MASTER)		+= adi-i3c-master.o
 obj-$(CONFIG_CDNS_I3C_MASTER)		+= i3c-master-cdns.o
+obj-$(CONFIG_I3C_QCOM_GENI)		+= i3c-qcom-geni.o
 obj-$(CONFIG_DW_I3C_MASTER)		+= dw-i3c-master.o
 obj-$(CONFIG_AST2600_I3C_MASTER)	+= ast2600-i3c-master.o
 obj-$(CONFIG_SVC_I3C_MASTER)		+= svc-i3c-master.o
diff --git a/drivers/i3c/master/i3c-qcom-geni.c b/drivers/i3c/master/i3c-qcom-geni.c
new file mode 100644
index 000000000000..1f7dd41aea15
--- /dev/null
+++ b/drivers/i3c/master/i3c-qcom-geni.c
@@ -0,0 +1,1267 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
+ *
+ * Author: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/clk.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/i3c/master.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/slab.h>
+#include <linux/soc/qcom/geni-se.h>
+#include <linux/unaligned.h>
+#include <linux/units.h>
+
+#include "../internals.h"
+
+#define SE_I3C_SCL_HIGH                 0x268
+#define SE_I3C_TX_TRANS_LEN             0x26c
+#define SE_I3C_RX_TRANS_LEN             0x270
+#define SE_I2C_SCL_COUNTERS             0x278
+#define SE_I3C_SCL_CYCLE                0x27c
+#define SE_GENI_HW_IRQ_EN               0x920
+#define SE_GENI_HW_IRQ_IGNORE_ON_ACTIVE 0x924
+#define SE_GENI_HW_IRQ_CMD_PARAM_0      0x930
+
+/* IBI controller registers */
+#define IBI_GEN_CONFIG			0x0000
+#define IBI_SCL_OD_TYPE			0x0004
+#define IBI_SCL_PP_TIMING_CONFIG	0x0008
+#define IBI_GEN_IRQ_STATUS		0x0010
+#define IBI_GEN_IRQ_EN			0x0014
+#define IBI_GEN_IRQ_CLR			0x0018
+#define IBI_SCL_OD_TYPE_100KHZ		0x5fd74322
+#define IBI_SCL_PP_TIMING_CONFIG_DEFAULT	0x57
+
+/* HW I3C IBI interrupt enable */
+#define M_IBI_IRQ_EN			BIT(0)
+
+/* M_IBI_IRQ_IGNORE */
+#define M_IBI_IRQ_IGNORE		BIT(0)
+
+/* SE_GENI_M_CLK_CFG field shifts */
+#define	CLK_DIV_VALUE_MASK		GENMASK(23, 4)
+
+/* SE_GENI_HW_IRQ_CMD_PARAM_0 field bits */
+#define M_IBI_IRQ_PARAM_7E		BIT(0)
+#define M_IBI_IRQ_PARAM_STOP_STALL	BIT(1)
+
+/* SE_HW_PARAM_0 field bits */
+#define GEN_I3C_IBI_CTRL		BIT(7)
+
+/* IBI_GEN_IRQ_EN field bits */
+#define ENABLE_CHANGE_IRQ_EN		BIT(0)
+
+/* IBI_GEN_CONFIG field bits */
+#define IBI_C_ENABLE			BIT(0)
+
+/* SE_I2C_SCL_COUNTERS field shifts */
+#define I2C_SCL_HIGH_COUNTER_MASK	GENMASK(29, 20)
+#define I2C_SCL_LOW_COUNTER_MASK	GENMASK(19, 10)
+#define I2C_SCL_CYCLE_COUNTER_MASK	GENMASK(9, 0)
+
+#define SE_I3C_ERR  (M_CMD_OVERRUN_EN | M_ILLEGAL_CMD_EN | M_CMD_FAILURE_EN |\
+	M_CMD_ABORT_EN | M_GP_IRQ_1_EN | M_GP_IRQ_2_EN | \
+	M_GP_IRQ_3_EN | M_GP_IRQ_4_EN | M_GP_IRQ_5_EN)
+
+/* M_CMD OP codes for I2C/I3C */
+#define I2C_WRITE                1
+#define I2C_READ                 2
+#define I3C_PRIVATE_WRITE        9
+#define I3C_PRIVATE_READ         10
+#define I3C_DIRECT_CCC_ADDR_ONLY 13
+#define I3C_BCAST_CCC_ADDR_ONLY  14
+#define I3C_BCAST_CCC_WRITE      16
+#define I3C_DIRECT_CCC_WRITE     17
+#define I3C_DIRECT_CCC_READ      18
+
+/* M_CMD params for I3C */
+#define STOP_STRETCH		BIT(2)
+#define CONTINUOUS_MODE_DAA	BIT(8)
+
+#define SLAVE_ADDR_MASK		GENMASK(15, 9)
+
+#define CCC_HDR_CMD_MSK		GENMASK(23, 16)
+#define IBI_NACK_TBL_CTRL	BIT(24)
+#define USE_7E			BIT(25)
+#define BYPASS_ADDR_PHASE	BIT(26)
+
+#define DM_I3C_CB_ERR		GENMASK(10, 5)
+
+#define I3C_AUTO_SUSPEND_DELAY	250
+#define PACKING_BYTES_PER_WORD	4
+#define XFER_TIMEOUT		msecs_to_jiffies(250)
+
+enum geni_i3c_bus_phase {
+	GENI_I3C_OPEN_DRAIN,
+	GENI_I3C_PUSH_PULL,
+};
+
+struct geni_i3c_clk_config {
+	u32 clk_freq_out;
+	u32 clk_src_freq;
+	u8  clk_div;
+	u8  i2c_t_high_cnt;
+	u8  i2c_t_low_cnt;
+	u8  i3c_t_high_cnt;
+	u8  i3c_t_cycle_cnt;
+	u8  i2c_t_cycle_cnt;
+};
+
+struct geni_i3c_dev {
+	struct geni_se se;
+	unsigned int tx_wm;
+	unsigned int tx_depth;
+	int irq;
+	int err;
+	struct i3c_master_controller ctrlr;
+	struct completion done;
+	struct completion abort_done;
+	struct completion tx_reset_done;
+	struct completion rx_reset_done;
+	/* Serializes controller transfers and CCC commands. */
+	struct mutex lock;
+	/* Protects transfer state shared with the IRQ handler. */
+	spinlock_t irq_lock;
+	u8 *cur_buf;
+	u8 last_addr;
+	bool cur_is_write;
+	int cur_len;
+	int cur_idx;
+	DECLARE_BITMAP(new_addr_slots, I3C_MAX_ADDR + 1);
+
+	const struct geni_i3c_clk_config *clk_pp_cfg;
+	const struct geni_i3c_clk_config *clk_od_cfg;
+	void __iomem *ibi_base;
+	int ibi_mgr_irq;
+	struct completion ibi_enable_done;
+};
+
+struct geni_i3c_xfer {
+	enum geni_se_xfer_mode mode;
+	u32 m_cmd;
+	u32 m_param;
+};
+
+static struct geni_i3c_dev *to_geni_i3c_master(struct i3c_master_controller *master)
+{
+	return container_of(master, struct geni_i3c_dev, ctrlr);
+}
+
+/*
+ * SCL timing is derived from the source clock and serial-clock divider.
+ * Firmware adds cycles not represented by the counters below; the table
+ * values account for those cycles and meet the I2C/I3C timing limits.
+ *
+ * I2C tHIGH  = (i2c_t_high_cnt * clk_div) / source_clock
+ * I2C tLOW   = (i2c_t_low_cnt * clk_div) / source_clock
+ * I2C tSCL   = (i2c_t_cycle_cnt * clk_div) / source_clock
+ *
+ * I3C tHIGH  = (i3c_t_high_cnt * clk_div) / source_clock
+ * I3C tSCL   = (i3c_t_cycle_cnt * clk_div) / source_clock
+ */
+static const struct geni_i3c_clk_config geni_i3c_clk_map[] = {
+	{
+		.clk_freq_out = 100 * HZ_PER_KHZ,
+		.clk_src_freq = 19200 * HZ_PER_KHZ,
+		.clk_div = 1,
+		.i2c_t_high_cnt = 76,
+		.i2c_t_low_cnt = 90,
+		.i3c_t_high_cnt = 7,
+		.i3c_t_cycle_cnt = 8,
+		.i2c_t_cycle_cnt = 192,
+	},
+	{
+		.clk_freq_out = 400 * HZ_PER_KHZ,
+		.clk_src_freq = 19200 * HZ_PER_KHZ,
+		.clk_div = 1,
+		.i2c_t_high_cnt = 12,
+		.i2c_t_low_cnt = 24,
+		.i3c_t_high_cnt = 7,
+		.i3c_t_cycle_cnt = 8,
+		.i2c_t_cycle_cnt = 48
+	},
+	{
+		.clk_freq_out = 1000 * HZ_PER_KHZ,
+		.clk_src_freq = 19200 * HZ_PER_KHZ,
+		.clk_div = 1,
+		.i2c_t_high_cnt = 4,
+		.i2c_t_low_cnt = 9,
+		.i3c_t_high_cnt = 7,
+		.i3c_t_cycle_cnt = 0,
+		.i2c_t_cycle_cnt = 19
+	},
+	{
+		.clk_freq_out = 12500 * HZ_PER_KHZ,
+		.clk_src_freq = 100000 * HZ_PER_KHZ,
+		.clk_div = 1,
+		.i2c_t_high_cnt = 45,
+		.i2c_t_low_cnt = 63,
+		.i3c_t_high_cnt = 6,
+		.i3c_t_cycle_cnt = 7,
+		.i2c_t_cycle_cnt = 110
+	}
+};
+
+static int geni_i3c_init_clk_configs(struct geni_i3c_dev *gi3c)
+{
+	const struct geni_i3c_clk_config *clk_cfg = geni_i3c_clk_map;
+	struct i3c_bus *bus = i3c_master_get_bus(&gi3c->ctrlr);
+	unsigned long od_scl_rate = bus->scl_rate.i2c;
+
+	/* Use the default I2C FM+ rate for open-drain transfers on pure I3C buses. */
+	if (!od_scl_rate)
+		od_scl_rate = I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE;
+
+	gi3c->clk_pp_cfg = NULL;
+	gi3c->clk_od_cfg = NULL;
+
+	for (int i = 0; i < ARRAY_SIZE(geni_i3c_clk_map); i++, clk_cfg++) {
+		if (clk_cfg->clk_freq_out == bus->scl_rate.i3c)
+			gi3c->clk_pp_cfg = clk_cfg;
+
+		if (clk_cfg->clk_freq_out == od_scl_rate)
+			gi3c->clk_od_cfg = clk_cfg;
+	}
+
+	if (!gi3c->clk_pp_cfg || !gi3c->clk_od_cfg)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int qcom_geni_i3c_conf(struct geni_i3c_dev *gi3c,
+			      enum geni_i3c_bus_phase bus_phase)
+{
+	const struct geni_i3c_clk_config *clk_cfg = gi3c->clk_pp_cfg;
+	unsigned long freq;
+	u32 val, dfs_idx;
+	int ret;
+
+	if (bus_phase == GENI_I3C_OPEN_DRAIN)
+		clk_cfg = gi3c->clk_od_cfg;
+
+	ret = geni_se_clk_freq_match(&gi3c->se, clk_cfg->clk_src_freq, &dfs_idx, &freq, true);
+	if (ret) {
+		dev_err(gi3c->se.dev, "Failed to find SE source clock %u Hz: %d\n",
+			clk_cfg->clk_src_freq, ret);
+		return ret;
+}
+
+	if (freq != clk_cfg->clk_src_freq) {
+		dev_err(gi3c->se.dev,
+			"Unsupported SE source clock %lu Hz, expected %u Hz\n",
+			freq, clk_cfg->clk_src_freq);
+		return -EINVAL;
+}
+
+	writel_relaxed(dfs_idx, gi3c->se.base + SE_GENI_CLK_SEL);
+
+	val = FIELD_PREP(CLK_DIV_VALUE_MASK, clk_cfg->clk_div);
+	val |= SER_CLK_EN;
+	writel_relaxed(val, gi3c->se.base + GENI_SER_M_CLK_CFG);
+
+	val = FIELD_PREP(I2C_SCL_HIGH_COUNTER_MASK, clk_cfg->i2c_t_high_cnt);
+	val |= FIELD_PREP(I2C_SCL_LOW_COUNTER_MASK, clk_cfg->i2c_t_low_cnt);
+	val |= FIELD_PREP(I2C_SCL_CYCLE_COUNTER_MASK, clk_cfg->i2c_t_cycle_cnt);
+	writel_relaxed(val, gi3c->se.base + SE_I2C_SCL_COUNTERS);
+
+	writel_relaxed(clk_cfg->i3c_t_cycle_cnt, gi3c->se.base + SE_I3C_SCL_CYCLE);
+	writel_relaxed(clk_cfg->i3c_t_high_cnt, gi3c->se.base + SE_I3C_SCL_HIGH);
+
+	writel_relaxed(M_IBI_IRQ_IGNORE, gi3c->se.base + SE_GENI_HW_IRQ_IGNORE_ON_ACTIVE);
+
+	val = M_IBI_IRQ_PARAM_STOP_STALL | M_IBI_IRQ_PARAM_7E;
+	writel_relaxed(val, gi3c->se.base + SE_GENI_HW_IRQ_CMD_PARAM_0);
+
+	writel_relaxed(M_IBI_IRQ_EN, gi3c->se.base + SE_GENI_HW_IRQ_EN);
+
+	return 0;
+}
+
+static void geni_i3c_set_err(struct geni_i3c_dev *gi3c, int err, const char *msg)
+{
+	/* Preserve the first, most specific error. */
+	if (gi3c->err)
+		return;
+
+	gi3c->err = err;
+	dev_dbg(gi3c->se.dev, "%s\n", msg);
+}
+
+static void geni_i3c_set_timeout(struct geni_i3c_dev *gi3c)
+{
+	geni_i3c_set_err(gi3c, -ETIMEDOUT, "I3C transaction timed out");
+}
+
+static void geni_i3c_handle_err(struct geni_i3c_dev *gi3c, u32 status)
+{
+	dev_dbg(gi3c->se.dev, "%s transfer of %d bytes failed: status %#x\n",
+		gi3c->cur_is_write ? "write" : "read", gi3c->cur_len, status);
+
+	if (status & M_GP_IRQ_1_EN)
+		geni_i3c_set_err(gi3c, -ENOTCONN, "target NACK");
+
+	if (status & M_GP_IRQ_2_EN)
+		geni_i3c_set_err(gi3c, -EINVAL, "CRC or parity error");
+
+	if (status & M_GP_IRQ_3_EN)
+		geni_i3c_set_err(gi3c, -EPROTO, "bus protocol error");
+
+	if (status & M_GP_IRQ_4_EN)
+		geni_i3c_set_err(gi3c, -EBUSY, "7e address NACK");
+
+	if (status & M_GP_IRQ_5_EN)
+		geni_i3c_set_err(gi3c, -EINVAL, "IBI NACK");
+
+	if (status & M_CMD_OVERRUN_EN)
+		geni_i3c_set_err(gi3c, -EIO, "command overrun");
+
+	if (status & M_ILLEGAL_CMD_EN)
+		geni_i3c_set_err(gi3c, -EILSEQ, "illegal command");
+
+	if (status & M_CMD_FAILURE_EN)
+		geni_i3c_set_err(gi3c, -EIO, "I3C command failed");
+
+	if (status & M_CMD_ABORT_EN)
+		geni_i3c_set_timeout(gi3c);
+}
+
+static irqreturn_t geni_i3c_irq(int irq, void *dev)
+{
+	struct geni_i3c_dev *gi3c = dev;
+	u32 dm_tx_st, dm_rx_st;
+	u32 m_stat, rx_st, dma_mode;
+
+	m_stat = readl_relaxed(gi3c->se.base + SE_GENI_M_IRQ_STATUS);
+	rx_st = readl_relaxed(gi3c->se.base + SE_GENI_RX_FIFO_STATUS);
+	dm_tx_st = readl_relaxed(gi3c->se.base + SE_DMA_TX_IRQ_STAT);
+	dm_rx_st = readl_relaxed(gi3c->se.base + SE_DMA_RX_IRQ_STAT);
+	dma_mode = readl_relaxed(gi3c->se.base + SE_GENI_DMA_MODE_EN);
+
+	scoped_guard(spinlock, &gi3c->irq_lock) {
+		if (m_stat & SE_I3C_ERR || dm_rx_st & DM_I3C_CB_ERR) {
+			if (m_stat & SE_I3C_ERR)
+				geni_i3c_handle_err(gi3c, m_stat);
+			if (dm_rx_st & DM_I3C_CB_ERR)
+				geni_i3c_set_err(gi3c, -EIO, "DMA callback error");
+			/* Disable the TX Watermark interrupt to stop TX */
+			if (!dma_mode)
+				writel_relaxed(0, gi3c->se.base + SE_GENI_TX_WATERMARK_REG);
+		} else if (dma_mode) {
+			dev_dbg(gi3c->se.dev, "i3c dma tx:0x%x, dma rx:0x%x\n", dm_tx_st, dm_rx_st);
+		} else if ((m_stat & (M_RX_FIFO_WATERMARK_EN | M_RX_FIFO_LAST_EN |
+					 M_GP_IRQ_0_EN)) &&
+			    !gi3c->cur_is_write && gi3c->cur_buf) {
+			/* The T-bit may terminate an I3C read before cur_len is reached. */
+			/* FIFO RX handling */
+			u32 rxcnt = rx_st & RX_FIFO_WC_MSK;
+			u32 last = FIELD_GET(RX_LAST_BYTE_VALID_MSK, rx_st);
+			int avail = rxcnt * PACKING_BYTES_PER_WORD;
+			int need  = gi3c->cur_len - gi3c->cur_idx;
+			int n;
+
+			if ((rx_st & RX_LAST) && last)
+				avail -= PACKING_BYTES_PER_WORD - last;
+
+			n = min(need, avail);
+
+			if (n > 0) {
+				i3c_readl_fifo(gi3c->se.base + SE_GENI_RX_FIFOn,
+					       gi3c->cur_buf + gi3c->cur_idx, n);
+				gi3c->cur_idx += n;
+			}
+		} else if ((m_stat & M_TX_FIFO_WATERMARK_EN) &&
+			   gi3c->cur_is_write && gi3c->cur_buf) {
+			/* FIFO TX handling */
+			int avail = gi3c->tx_wm * 4;
+			int need  = gi3c->cur_len - gi3c->cur_idx;
+			int n     = min(need, avail);
+
+		if (n > 0) {
+			i3c_writel_fifo(gi3c->se.base + SE_GENI_TX_FIFOn,
+					gi3c->cur_buf + gi3c->cur_idx, n);
+			gi3c->cur_idx += n;
+		}
+		}
+
+		if (!dma_mode && gi3c->cur_idx == gi3c->cur_len)
+			writel_relaxed(0, gi3c->se.base + SE_GENI_TX_WATERMARK_REG);
+	}
+
+	if (m_stat)
+		writel_relaxed(m_stat, gi3c->se.base + SE_GENI_M_IRQ_CLEAR);
+
+	if (dm_tx_st)
+		writel_relaxed(dm_tx_st, gi3c->se.base + SE_DMA_TX_IRQ_CLR);
+	if (dm_rx_st)
+		writel_relaxed(dm_rx_st, gi3c->se.base + SE_DMA_RX_IRQ_CLR);
+
+	if (dm_tx_st & TX_RESET_DONE)
+		complete(&gi3c->tx_reset_done);
+	if (dm_rx_st & RX_RESET_DONE)
+		complete(&gi3c->rx_reset_done);
+
+	if (m_stat & M_CMD_ABORT_EN) {
+		writel_relaxed(0, gi3c->se.base + SE_GENI_TX_WATERMARK_REG);
+		complete(&gi3c->abort_done);
+	} else if ((m_stat & SE_I3C_ERR) || (dm_rx_st & DM_I3C_CB_ERR)) {
+		complete(&gi3c->done);
+	} else if (dma_mode) {
+		if ((gi3c->cur_is_write && (dm_tx_st & TX_DMA_DONE)) ||
+		    (!gi3c->cur_is_write && (dm_rx_st & RX_DMA_DONE)))
+			complete(&gi3c->done);
+	} else if (m_stat & M_CMD_DONE_EN) {
+		writel_relaxed(0, gi3c->se.base + SE_GENI_TX_WATERMARK_REG);
+		complete(&gi3c->done);
+	}
+
+	return IRQ_HANDLED;
+}
+
+static void geni_i3c_abort_xfer(struct geni_i3c_dev *gi3c)
+{
+	unsigned long time_remaining;
+	unsigned long flags;
+
+	reinit_completion(&gi3c->abort_done);
+	spin_lock_irqsave(&gi3c->irq_lock, flags);
+	geni_i3c_set_timeout(gi3c);
+	geni_se_abort_m_cmd(&gi3c->se);
+	spin_unlock_irqrestore(&gi3c->irq_lock, flags);
+	time_remaining = wait_for_completion_timeout(&gi3c->abort_done, XFER_TIMEOUT);
+	if (!time_remaining)
+		dev_err(gi3c->se.dev, "timed out waiting for command abort\n");
+}
+
+static void geni_i3c_reset_dma_fsm(struct geni_i3c_dev *gi3c, bool is_write)
+{
+	struct completion *reset_done;
+	unsigned long time_remaining;
+	u32 reset_reg;
+
+	if (is_write) {
+		reset_done = &gi3c->tx_reset_done;
+		reset_reg = SE_DMA_TX_FSM_RST;
+	} else {
+		reset_done = &gi3c->rx_reset_done;
+		reset_reg = SE_DMA_RX_FSM_RST;
+	}
+
+	reinit_completion(reset_done);
+	writel_relaxed(1, gi3c->se.base + reset_reg);
+	time_remaining = wait_for_completion_timeout(reset_done, XFER_TIMEOUT);
+	if (!time_remaining)
+		dev_err(gi3c->se.dev, "Timeout resetting DMA %s FSM\n",
+			is_write ? "TX" : "RX");
+}
+
+static int geni_i3c_execute_command(struct geni_i3c_dev *gi3c,
+				    const struct geni_i3c_xfer *xfer)
+{
+	enum geni_se_xfer_mode mode = xfer->mode;
+	bool is_write = gi3c->cur_is_write;
+	dma_addr_t tx_dma = 0, rx_dma = 0;
+	unsigned long time_remaining;
+	u32 len = gi3c->cur_len;
+	int ret;
+
+	geni_se_select_mode(&gi3c->se, mode);
+
+	reinit_completion(&gi3c->done);
+	gi3c->err = 0;
+	gi3c->cur_idx = 0;
+
+	if (is_write) {
+		dev_dbg(gi3c->se.dev, "I3C cmd: %#x param: %#x write len: %u\n",
+			xfer->m_cmd, xfer->m_param, len);
+
+		writel_relaxed(len, gi3c->se.base + SE_I3C_TX_TRANS_LEN);
+		if (mode == GENI_SE_DMA) {
+			ret = geni_se_tx_dma_prep(&gi3c->se, gi3c->cur_buf, len, &tx_dma);
+			if (ret) {
+				mode = GENI_SE_FIFO;
+				geni_se_select_mode(&gi3c->se, mode);
+			}
+		}
+	} else {
+		dev_dbg(gi3c->se.dev, "I3C cmd: %#x param: %#x read len: %u\n",
+			xfer->m_cmd, xfer->m_param, len);
+		writel_relaxed(len, gi3c->se.base + SE_I3C_RX_TRANS_LEN);
+		if (mode == GENI_SE_DMA) {
+			ret = geni_se_rx_dma_prep(&gi3c->se, gi3c->cur_buf, len, &rx_dma);
+			if (ret) {
+				mode = GENI_SE_FIFO;
+				geni_se_select_mode(&gi3c->se, mode);
+			}
+		}
+	}
+
+	/*
+	 * Start the command and enable the FIFO TX watermark atomically with
+	 * respect to the IRQ handler.  A command error can otherwise disable the
+	 * watermark before it is enabled here, leaving a stale interrupt enabled.
+	 */
+	spin_lock_irq(&gi3c->irq_lock);
+	geni_se_setup_m_cmd(&gi3c->se, xfer->m_cmd, xfer->m_param);
+	if (is_write && mode == GENI_SE_FIFO && len > 0)
+		writel_relaxed(1, gi3c->se.base + SE_GENI_TX_WATERMARK_REG);
+	spin_unlock_irq(&gi3c->irq_lock);
+
+	time_remaining = wait_for_completion_timeout(&gi3c->done, XFER_TIMEOUT);
+	if (!time_remaining || gi3c->err) {
+		unsigned long flags;
+
+		if (!time_remaining)
+			dev_dbg(gi3c->se.dev, "timed out waiting for transfer completion\n");
+		spin_lock_irqsave(&gi3c->irq_lock, flags);
+		if (!time_remaining)
+			geni_i3c_set_timeout(gi3c);
+		writel_relaxed(0, gi3c->se.base + SE_GENI_TX_WATERMARK_REG);
+		gi3c->cur_buf = NULL;
+		spin_unlock_irqrestore(&gi3c->irq_lock, flags);
+
+		if (readl_relaxed(gi3c->se.base + SE_GENI_STATUS) & M_GENI_CMD_ACTIVE)
+			geni_i3c_abort_xfer(gi3c);
+	}
+
+	if (mode == GENI_SE_DMA) {
+		if (gi3c->err)
+			geni_i3c_reset_dma_fsm(gi3c, is_write);
+
+		if (is_write)
+			geni_se_tx_dma_unprep(&gi3c->se, tx_dma, len);
+		else
+			geni_se_rx_dma_unprep(&gi3c->se, rx_dma, len);
+	}
+
+	ret = gi3c->err;
+	if (gi3c->err)
+		dev_dbg(gi3c->se.dev, "I3C transaction failed: %d\n", gi3c->err);
+
+	spin_lock_irq(&gi3c->irq_lock);
+	gi3c->cur_buf = NULL;
+	spin_unlock_irq(&gi3c->irq_lock);
+	gi3c->err = 0;
+
+	return ret;
+}
+
+static int geni_i3c_execute_read_command(struct geni_i3c_dev *gi3c,
+					 const struct geni_i3c_xfer *xfer, u8 *buf, u32 len)
+{
+	gi3c->cur_is_write = false;
+	gi3c->cur_buf = buf;
+	gi3c->cur_len = len;
+
+	return geni_i3c_execute_command(gi3c, xfer);
+}
+
+static int geni_i3c_execute_write_command(struct geni_i3c_dev *gi3c,
+					  const struct geni_i3c_xfer *xfer, u8 *buf, u32 len)
+{
+	gi3c->cur_is_write = true;
+	gi3c->cur_buf = buf;
+	gi3c->cur_len = len;
+
+	return geni_i3c_execute_command(gi3c, xfer);
+}
+
+static int geni_i3c_perform_daa(struct geni_i3c_dev *gi3c)
+{
+	struct geni_i3c_xfer xfer = { GENI_SE_FIFO };
+	bool first_device = true;
+	int ret;
+	int addr;
+
+	gi3c->last_addr = 0;
+	bitmap_zero(gi3c->new_addr_slots, I3C_MAX_ADDR + 1);
+
+	while (1) {
+		u8 rx_buf[8], tx_buf[1];
+		u64 pid;
+
+		/* Read PID[47:0], BCR, DCR during ENTDAA flow */
+		xfer.m_cmd = I2C_READ;
+		xfer.m_param = STOP_STRETCH | CONTINUOUS_MODE_DAA;
+
+		if (first_device) {
+			xfer.m_param |= USE_7E;
+			first_device = false;
+		}
+
+		ret = geni_i3c_execute_read_command(gi3c, &xfer, rx_buf, sizeof(rx_buf));
+		if (ret) {
+			if (ret != -ENOTCONN && ret != -EBUSY)
+				return ret;
+
+			dev_dbg(gi3c->se.dev, "DAA complete, no more targets\n");
+			return 0;
+		}
+
+		if (gi3c->cur_idx != sizeof(rx_buf)) {
+			dev_err(gi3c->se.dev, "incomplete DAA response: %d bytes\n",
+				gi3c->cur_idx);
+			return -EIO;
+		}
+
+		pid = get_unaligned_be48(rx_buf);
+
+		dev_dbg(gi3c->se.dev, "DAA device PID: 0x%012llx\n", pid);
+
+		addr = i3c_master_get_free_addr(&gi3c->ctrlr, gi3c->last_addr + 1);
+		if (addr < 0) {
+			geni_i3c_abort_xfer(gi3c);
+			return addr;
+		}
+
+		gi3c->last_addr = addr;
+
+		/* Dynamic address + odd parity bit */
+		tx_buf[0] = addr << 1;
+		tx_buf[0] |= !parity8(addr);
+
+		xfer.m_cmd = I2C_WRITE;
+		xfer.m_param = STOP_STRETCH | BYPASS_ADDR_PHASE;
+
+		ret = geni_i3c_execute_write_command(gi3c, &xfer, tx_buf, 1);
+		if (ret)
+			return ret;
+
+		set_bit(addr, gi3c->new_addr_slots);
+	}
+}
+
+static int geni_i3c_master_send_ccc_cmd(struct i3c_master_controller *m,
+					struct i3c_ccc_cmd *cmd)
+{
+	struct geni_i3c_dev *gi3c = to_geni_i3c_master(m);
+	int ret;
+
+	if (!(cmd->id & I3C_CCC_DIRECT) && cmd->ndests != 1)
+		return -EINVAL;
+
+	scoped_guard(mutex, &gi3c->lock) {
+		ret = pm_runtime_resume_and_get(gi3c->se.dev);
+		if (ret < 0) {
+			dev_err(gi3c->se.dev, "failed to resume controller: %d\n", ret);
+			return ret;
+		}
+
+		ret = qcom_geni_i3c_conf(gi3c, GENI_I3C_OPEN_DRAIN);
+		if (ret) {
+			pm_runtime_put_autosuspend(gi3c->se.dev);
+			return ret;
+		}
+
+		for (int i = 0; i < cmd->ndests; i++) {
+			bool stall = i < cmd->ndests - 1 || cmd->id == I3C_CCC_ENTDAA;
+			struct geni_i3c_xfer xfer = { GENI_SE_FIFO };
+
+			xfer.m_param  = (stall ? STOP_STRETCH : 0);
+			xfer.m_param |= FIELD_PREP(CCC_HDR_CMD_MSK, cmd->id);
+			xfer.m_param |= IBI_NACK_TBL_CTRL;
+			if (cmd->id & I3C_CCC_DIRECT) {
+				xfer.m_param |= FIELD_PREP(SLAVE_ADDR_MASK, cmd->dests[i].addr);
+				if (cmd->rnw) {
+					if (i == 0)
+						xfer.m_cmd = I3C_DIRECT_CCC_READ;
+					else
+						xfer.m_cmd = I3C_PRIVATE_READ;
+				} else {
+					if (i == 0)
+						xfer.m_cmd =
+						   (cmd->dests[i].payload.len > 0) ?
+							I3C_DIRECT_CCC_WRITE :
+							I3C_DIRECT_CCC_ADDR_ONLY;
+					else
+						xfer.m_cmd = I3C_PRIVATE_WRITE;
+				}
+			} else {
+				if (cmd->dests[i].payload.len > 0)
+					xfer.m_cmd = I3C_BCAST_CCC_WRITE;
+				else
+					xfer.m_cmd = I3C_BCAST_CCC_ADDR_ONLY;
+			}
+
+			if (i == 0)
+				xfer.m_param |= USE_7E;
+
+			if (cmd->rnw) {
+				ret = geni_i3c_execute_read_command(gi3c, &xfer,
+								    cmd->dests[i].payload.data,
+								    cmd->dests[i].payload.len);
+				/*
+				 * Report bytes actually received so the core's
+				 * i3c_ccc_validate_payload_len() doesn't mistake a
+				 * successful short/expected-length read for -EIO.
+				 */
+				if (!ret)
+					cmd->dests[i].payload.actual_len = gi3c->cur_idx;
+			} else {
+				ret = geni_i3c_execute_write_command(gi3c, &xfer,
+								     cmd->dests[i].payload.data,
+								     cmd->dests[i].payload.len);
+			}
+			if (ret)
+				break;
+
+			if (cmd->id == I3C_CCC_ENTDAA) {
+				ret = geni_i3c_perform_daa(gi3c);
+				if (ret)
+					break;
+			}
+		}
+
+		pm_runtime_mark_last_busy(gi3c->se.dev);
+		pm_runtime_put_autosuspend(gi3c->se.dev);
+		if (ret) {
+			/*
+			 * geni_i3c_handle_err() maps NACK conditions (7E NACK or an
+			 * unresponsive/absent target) to -EBUSY/-ENOTCONN. Report
+			 * those as I3C_ERROR_M2, matching how cdns/dw/svc/amd i3c
+			 * masters flag NACK/no-target errors: the core already
+			 * tolerates M2 for broadcast CCCs like ENTDAA/RSTDAA (see
+			 * i3c_master_entdaa_locked()/i3c_master_rstdaa_locked() in
+			 * master.c) instead of failing device/bus init outright.
+			 * Other error codes (timeout, protocol/CRC error, illegal
+			 * cmd, overrun) are left as I3C_ERROR_UNKNOWN so they still
+			 * propagate as real failures.
+			 */
+			if (ret == -ENOTCONN || ret == -EBUSY)
+				cmd->err = I3C_ERROR_M2;
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int geni_i3c_master_priv_xfers(struct i3c_dev_desc *dev, struct i3c_xfer *xfers,
+				      int nxfers, enum i3c_xfer_mode mode)
+{
+	struct i3c_master_controller *m = i3c_dev_get_master(dev);
+	struct geni_i3c_dev *gi3c = to_geni_i3c_master(m);
+	int ret;
+
+	if (nxfers < 1)
+		return 0;
+
+	if (mode != I3C_SDR)
+		return -EOPNOTSUPP;
+
+	scoped_guard(mutex, &gi3c->lock) {
+		ret = pm_runtime_resume_and_get(gi3c->se.dev);
+		if (ret < 0) {
+			dev_err(gi3c->se.dev, "failed to resume controller: %d\n", ret);
+			return ret;
+		}
+
+		ret = qcom_geni_i3c_conf(gi3c, GENI_I3C_PUSH_PULL);
+		if (ret) {
+			pm_runtime_put_autosuspend(gi3c->se.dev);
+			return ret;
+		}
+
+		for (int i = 0; i < nxfers; i++) {
+			bool stall = i < nxfers - 1;
+			struct geni_i3c_xfer xfer = { GENI_SE_FIFO };
+
+			xfer.m_param  = (stall ? STOP_STRETCH : 0);
+			xfer.m_param |= FIELD_PREP(SLAVE_ADDR_MASK, dev->info.dyn_addr);
+			if (i == 0)
+				xfer.m_param |= USE_7E;
+
+			if (xfers[i].rnw) {
+				xfer.m_cmd = I3C_PRIVATE_READ;
+				ret = geni_i3c_execute_read_command(gi3c, &xfer,
+								    (u8 *)xfers[i].data.in,
+								    xfers[i].len);
+			} else {
+				xfer.m_cmd = I3C_PRIVATE_WRITE;
+				ret = geni_i3c_execute_write_command(gi3c, &xfer,
+								     (u8 *)xfers[i].data.out,
+								     xfers[i].len);
+			}
+			if (!ret && xfers[i].rnw)
+				xfers[i].actual_len = gi3c->cur_idx;
+
+			if (ret)
+				break;
+		}
+
+		dev_dbg(gi3c->se.dev, "i3c priv: txn ret:%d\n", ret);
+		pm_runtime_mark_last_busy(gi3c->se.dev);
+		pm_runtime_put_autosuspend(gi3c->se.dev);
+	}
+
+	return ret;
+}
+
+static int geni_i3c_master_i2c_xfers(struct i2c_dev_desc *dev, struct i2c_msg *msgs, int num)
+{
+	struct i3c_master_controller *m = i2c_dev_get_master(dev);
+	struct geni_i3c_dev *gi3c = to_geni_i3c_master(m);
+	int ret;
+
+	guard(mutex)(&gi3c->lock);
+
+	ret = pm_runtime_resume_and_get(gi3c->se.dev);
+	if (ret < 0) {
+		dev_err(gi3c->se.dev, "failed to resume controller: %d\n", ret);
+		return ret;
+	}
+
+	ret = qcom_geni_i3c_conf(gi3c, GENI_I3C_OPEN_DRAIN);
+	if (ret) {
+		pm_runtime_put_autosuspend(gi3c->se.dev);
+		return ret;
+	}
+
+	for (int i = 0; i < num; i++) {
+		struct geni_i3c_xfer xfer;
+		u8 *buf;
+
+		xfer.m_cmd    = (msgs[i].flags & I2C_M_RD) ? I2C_READ : I2C_WRITE;
+		xfer.m_param  = i < num - 1 ? STOP_STRETCH : 0;
+		xfer.m_param |= FIELD_PREP(SLAVE_ADDR_MASK, msgs[i].addr);
+		buf = i2c_get_dma_safe_msg_buf(&msgs[i], gi3c->tx_depth / 2);
+		xfer.mode = buf ? GENI_SE_DMA : GENI_SE_FIFO;
+		if (msgs[i].flags & I2C_M_RD)
+			ret = geni_i3c_execute_read_command(gi3c, &xfer,
+							    buf ?: msgs[i].buf,
+							    msgs[i].len);
+		else
+			ret = geni_i3c_execute_write_command(gi3c, &xfer,
+							     buf ?: msgs[i].buf,
+							     msgs[i].len);
+		i2c_put_dma_safe_msg_buf(buf, &msgs[i], !ret);
+		if (ret)
+			break;
+	}
+
+	dev_dbg(gi3c->se.dev, "i2c: txn ret:%d\n", ret);
+	pm_runtime_mark_last_busy(gi3c->se.dev);
+	pm_runtime_put_autosuspend(gi3c->se.dev);
+
+	return ret;
+}
+
+static int geni_i3c_master_do_daa(struct i3c_master_controller *m)
+{
+	struct geni_i3c_dev *gi3c = to_geni_i3c_master(m);
+	int ret;
+
+	/*
+	 * i3c_master_entdaa_locked() already swallows I3C_ERROR_M2 (no
+	 * active devices needing an address) and returns 0 for that case,
+	 * so any non-zero ret here is a real error.
+	 */
+	ret = i3c_master_entdaa_locked(m);
+
+	/* Register targets that accepted an address before a later DAA error. */
+	for (int addr = 0; addr < I3C_MAX_ADDR; addr++) {
+		if (__test_and_clear_bit(addr, gi3c->new_addr_slots))
+			i3c_master_add_i3c_dev_locked(m, addr);
+	}
+
+	return ret;
+}
+
+static int geni_i3c_master_bus_init(struct i3c_master_controller *m)
+{
+	struct geni_i3c_dev *gi3c = to_geni_i3c_master(m);
+	struct i3c_bus *bus = i3c_master_get_bus(m);
+	struct i3c_device_info info = { };
+	int ret;
+
+	/* Get an address for the master. */
+	ret = i3c_master_get_free_addr(m, 0);
+	if (ret < 0)
+		return dev_err_probe(gi3c->se.dev, ret, "Failed to get master address\n");
+
+	info.dyn_addr = ret;
+	info.dcr = I3C_DCR_GENERIC_DEVICE;
+	info.bcr = I3C_BCR_I3C_MASTER;
+	info.pid = 0;
+
+	ret = geni_i3c_init_clk_configs(gi3c);
+	if (ret) {
+		dev_err(gi3c->se.dev,
+			"Unsupported SCL rates: I3C %ld Hz, I2C %ld Hz: %d\n",
+			bus->scl_rate.i3c, bus->scl_rate.i2c, ret);
+		return ret;
+	}
+
+	ret = geni_icc_set_bw_ab(&gi3c->se, GENI_DEFAULT_BW,
+				 GENI_DEFAULT_BW,
+				 Bps_to_icc(gi3c->clk_pp_cfg->clk_freq_out));
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &gi3c->lock) {
+		ret = pm_runtime_resume_and_get(gi3c->se.dev);
+		if (ret < 0)
+			return dev_err_probe(gi3c->se.dev, ret, "Failed to resume controller\n");
+
+		ret = qcom_geni_i3c_conf(gi3c, GENI_I3C_OPEN_DRAIN);
+		if (ret) {
+			pm_runtime_put_autosuspend(gi3c->se.dev);
+			return ret;
+		}
+
+		ret = i3c_master_set_info(m, &info);
+		pm_runtime_put_autosuspend(gi3c->se.dev);
+	}
+
+	return ret;
+}
+
+static bool geni_i3c_master_supports_ccc_cmd(struct i3c_master_controller *m,
+					     const struct i3c_ccc_cmd *cmd)
+{
+	switch (cmd->id) {
+	case I3C_CCC_ENEC(true):
+	case I3C_CCC_ENEC(false):
+	case I3C_CCC_DISEC(true):
+	case I3C_CCC_DISEC(false):
+	case I3C_CCC_ENTAS(0, true):
+	case I3C_CCC_ENTAS(0, false):
+	case I3C_CCC_RSTDAA(true):
+	case I3C_CCC_RSTDAA(false):
+	case I3C_CCC_ENTDAA:
+	case I3C_CCC_SETMWL(true):
+	case I3C_CCC_SETMWL(false):
+	case I3C_CCC_SETMRL(true):
+	case I3C_CCC_SETMRL(false):
+	case I3C_CCC_DEFSLVS:
+	case I3C_CCC_SETDASA:
+	case I3C_CCC_SETNEWDA:
+	case I3C_CCC_GETMWL:
+	case I3C_CCC_GETMRL:
+	case I3C_CCC_GETPID:
+	case I3C_CCC_GETBCR:
+	case I3C_CCC_GETDCR:
+	case I3C_CCC_GETSTATUS:
+	case I3C_CCC_GETACCMST:
+	case I3C_CCC_GETMXDS:
+	case I3C_CCC_GETHDRCAP:
+		return true;
+
+	default:
+		return false;
+	}
+}
+
+static const struct i3c_master_controller_ops geni_i3c_master_ops = {
+	.bus_init = geni_i3c_master_bus_init,
+	.do_daa = geni_i3c_master_do_daa,
+	.supports_ccc_cmd = geni_i3c_master_supports_ccc_cmd,
+	.send_ccc_cmd = geni_i3c_master_send_ccc_cmd,
+	.i3c_xfers = geni_i3c_master_priv_xfers,
+	.i2c_xfers = geni_i3c_master_i2c_xfers,
+};
+
+static irqreturn_t geni_i3c_ibi_mgr_irq(int irq, void *data)
+{
+	struct geni_i3c_dev *gi3c = data;
+	u32 status, enable;
+
+	enable = readl_relaxed(gi3c->ibi_base + IBI_GEN_IRQ_EN);
+	status = readl_relaxed(gi3c->ibi_base + IBI_GEN_IRQ_STATUS) & enable;
+	if (!status)
+		return IRQ_NONE;
+
+	writel_relaxed(status, gi3c->ibi_base + IBI_GEN_IRQ_CLR);
+	if (status & ENABLE_CHANGE_IRQ_EN)
+		complete(&gi3c->ibi_enable_done);
+
+	return IRQ_HANDLED;
+}
+
+static int geni_i3c_ibi_resources_init(struct geni_i3c_dev *gi3c,
+				       struct platform_device *pdev)
+{
+	int ret;
+
+	gi3c->ibi_base = devm_platform_ioremap_resource(pdev, 1);
+	if (IS_ERR(gi3c->ibi_base))
+		return PTR_ERR(gi3c->ibi_base);
+
+	if (!(readl_relaxed(gi3c->se.base + SE_HW_PARAM_0) & GEN_I3C_IBI_CTRL))
+		return dev_err_probe(&pdev->dev, -ENODEV, "IBI controller is not supported\n");
+
+	init_completion(&gi3c->ibi_enable_done);
+	gi3c->ibi_mgr_irq = platform_get_irq(pdev, 1);
+	if (gi3c->ibi_mgr_irq < 0)
+		return dev_err_probe(&pdev->dev, gi3c->ibi_mgr_irq,
+				     "Error getting IBI manager IRQ\n");
+
+	ret = devm_request_irq(&pdev->dev, gi3c->ibi_mgr_irq,
+			       geni_i3c_ibi_mgr_irq, 0,
+			       dev_name(&pdev->dev), gi3c);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Error registering IBI manager IRQ\n");
+
+	return 0;
+}
+
+static int geni_i3c_ibi_hw_init(struct geni_i3c_dev *gi3c)
+{
+	unsigned long timeout;
+	u32 val;
+
+	writel_relaxed(IBI_SCL_OD_TYPE_100KHZ,
+		       gi3c->ibi_base + IBI_SCL_OD_TYPE);
+	writel_relaxed(IBI_SCL_PP_TIMING_CONFIG_DEFAULT,
+		       gi3c->ibi_base + IBI_SCL_PP_TIMING_CONFIG);
+
+	val = readl_relaxed(gi3c->ibi_base + IBI_GEN_CONFIG);
+	if (val & IBI_C_ENABLE)
+		return 0;
+
+	reinit_completion(&gi3c->ibi_enable_done);
+	writel_relaxed(ENABLE_CHANGE_IRQ_EN, gi3c->ibi_base + IBI_GEN_IRQ_CLR);
+	writel_relaxed(ENABLE_CHANGE_IRQ_EN, gi3c->ibi_base + IBI_GEN_IRQ_EN);
+	writel_relaxed(val | IBI_C_ENABLE, gi3c->ibi_base + IBI_GEN_CONFIG);
+
+	timeout = wait_for_completion_timeout(&gi3c->ibi_enable_done, XFER_TIMEOUT);
+	if (!timeout)
+		return dev_err_probe(gi3c->se.dev, -ETIMEDOUT, "Timeout enabling IBI controller\n");
+
+	return 0;
+}
+
+static int geni_i3c_resources_init(struct geni_i3c_dev *gi3c,
+				   struct platform_device *pdev)
+{
+	int ret;
+
+	gi3c->se.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(gi3c->se.base))
+		return PTR_ERR(gi3c->se.base);
+
+	gi3c->se.clk = devm_clk_get(&pdev->dev, NULL);
+	if (IS_ERR(gi3c->se.clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(gi3c->se.clk),
+					     "unable to get serial engine core clock: %pe\n",
+					     gi3c->se.clk);
+
+	ret = geni_icc_get(&gi3c->se);
+	if (ret)
+		return ret;
+
+	return geni_icc_set_bw_ab(&gi3c->se, GENI_DEFAULT_BW,
+				  GENI_DEFAULT_BW, GENI_DEFAULT_BW);
+}
+
+static int geni_i3c_hw_init(struct geni_i3c_dev *gi3c)
+{
+	u32 proto;
+	bool fifo_disabled;
+	int ret;
+
+	proto = geni_se_read_proto(&gi3c->se);
+	if (proto != GENI_SE_I3C)
+		return dev_err_probe(gi3c->se.dev, -ENXIO, "invalid protocol %d\n", proto);
+
+	ret = geni_i3c_ibi_hw_init(gi3c);
+	if (ret)
+		return ret;
+
+	fifo_disabled = readl_relaxed(gi3c->se.base + GENI_IF_DISABLE_RO) & FIFO_IF_DISABLE;
+	if (fifo_disabled)
+		return dev_err_probe(gi3c->se.dev, -ENXIO, "GPI DMA mode not supported\n");
+
+	gi3c->tx_depth = geni_se_get_tx_fifo_depth(&gi3c->se);
+	if (!gi3c->tx_depth)
+		return dev_err_probe(gi3c->se.dev, -EINVAL, "invalid TX FIFO depth\n");
+
+	gi3c->tx_wm = gi3c->tx_depth - 1;
+	geni_se_init(&gi3c->se, gi3c->tx_wm, gi3c->tx_depth);
+	geni_se_config_packing(&gi3c->se, BITS_PER_BYTE,
+			       PACKING_BYTES_PER_WORD, true, true, true);
+
+	return 0;
+}
+
+static void geni_i3c_resources_off(void *data)
+{
+	struct geni_i3c_dev *gi3c = data;
+
+	if (!pm_runtime_active(gi3c->se.dev))
+		return;
+
+	disable_irq(gi3c->ibi_mgr_irq);
+	disable_irq(gi3c->irq);
+	geni_se_resources_deactivate(&gi3c->se);
+}
+
+static void geni_i3c_unregister(void *data)
+{
+	struct geni_i3c_dev *gi3c = data;
+
+	i3c_master_unregister(&gi3c->ctrlr);
+}
+
+static int geni_i3c_probe(struct platform_device *pdev)
+{
+	struct geni_i3c_dev *gi3c;
+	int ret;
+
+	gi3c = devm_kzalloc_obj(&pdev->dev, *gi3c);
+	if (!gi3c)
+		return -ENOMEM;
+
+	gi3c->se.dev = &pdev->dev;
+	gi3c->se.wrapper = dev_get_drvdata(pdev->dev.parent);
+
+	init_completion(&gi3c->done);
+	init_completion(&gi3c->abort_done);
+	init_completion(&gi3c->tx_reset_done);
+	init_completion(&gi3c->rx_reset_done);
+	ret = devm_mutex_init(&pdev->dev, &gi3c->lock);
+	if (ret)
+		return ret;
+
+	spin_lock_init(&gi3c->irq_lock);
+	platform_set_drvdata(pdev, gi3c);
+
+	ret = geni_i3c_resources_init(gi3c, pdev);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "failed to initialize GENI resources\n");
+
+	gi3c->irq = platform_get_irq(pdev, 0);
+	if (gi3c->irq < 0)
+		return dev_err_probe(&pdev->dev, gi3c->irq, "failed to get I3C IRQ\n");
+
+	ret = devm_request_irq(&pdev->dev, gi3c->irq, geni_i3c_irq,
+			       IRQF_NO_AUTOEN, dev_name(&pdev->dev), gi3c);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "failed to register core IRQ\n");
+
+	ret = geni_se_resources_activate(&gi3c->se);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "failed to enable GENI resources\n");
+
+	ret = geni_i3c_ibi_resources_init(gi3c, pdev);
+	if (ret) {
+		geni_se_resources_deactivate(&gi3c->se);
+		return ret;
+	}
+
+	ret = geni_i3c_hw_init(gi3c);
+	if (ret) {
+		disable_irq(gi3c->ibi_mgr_irq);
+		geni_se_resources_deactivate(&gi3c->se);
+		return ret;
+	}
+	dev_dbg(&pdev->dev, "i3c FIFO/SE-DMA mode, FIFO depth: %u\n", gi3c->tx_depth);
+
+	if (IS_ENABLED(CONFIG_PM)) {
+		disable_irq(gi3c->ibi_mgr_irq);
+		ret = geni_se_resources_deactivate(&gi3c->se);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "failed to deactivate GENI resources\n");
+	} else {
+		enable_irq(gi3c->irq);
+	}
+
+	pm_runtime_set_suspended(gi3c->se.dev);
+	pm_runtime_set_autosuspend_delay(gi3c->se.dev, I3C_AUTO_SUSPEND_DELAY);
+	pm_runtime_use_autosuspend(gi3c->se.dev);
+	ret = devm_pm_runtime_enable(gi3c->se.dev);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "failed to enable runtime PM\n");
+
+	ret = devm_add_action_or_reset(&pdev->dev, geni_i3c_resources_off, gi3c);
+	if (ret)
+		return ret;
+
+	ret = i3c_master_register(&gi3c->ctrlr, &pdev->dev, &geni_i3c_master_ops, false);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(&pdev->dev, geni_i3c_unregister, gi3c);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int geni_i3c_runtime_suspend(struct device *dev)
+{
+	struct geni_i3c_dev *gi3c = dev_get_drvdata(dev);
+	int ret;
+
+	disable_irq(gi3c->ibi_mgr_irq);
+	disable_irq(gi3c->irq);
+	ret = geni_se_resources_deactivate(&gi3c->se);
+	if (ret) {
+		enable_irq(gi3c->irq);
+		enable_irq(gi3c->ibi_mgr_irq);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int geni_i3c_runtime_resume(struct device *dev)
+{
+	int ret;
+	struct geni_i3c_dev *gi3c = dev_get_drvdata(dev);
+
+	ret = geni_se_resources_activate(&gi3c->se);
+	if (ret)
+		return ret;
+
+	enable_irq(gi3c->ibi_mgr_irq);
+	ret = geni_i3c_ibi_hw_init(gi3c);
+	if (ret) {
+		disable_irq(gi3c->ibi_mgr_irq);
+		geni_se_resources_deactivate(&gi3c->se);
+		return ret;
+	}
+
+	enable_irq(gi3c->irq);
+
+	return 0;
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(geni_i3c_pm_ops,
+			     geni_i3c_runtime_suspend,
+			     geni_i3c_runtime_resume,
+			     NULL);
+
+static const struct of_device_id geni_i3c_dt_match[] = {
+	{ .compatible = "qcom,geni-i3c" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, geni_i3c_dt_match);
+
+static struct platform_driver geni_i3c_master = {
+	.probe  = geni_i3c_probe,
+	.driver = {
+		.name = "geni_i3c",
+		.pm = pm_ptr(&geni_i3c_pm_ops),
+		.of_match_table = geni_i3c_dt_match,
+	},
+};
+
+module_platform_driver(geni_i3c_master);
+
+MODULE_AUTHOR("Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>");
+MODULE_DESCRIPTION("Qualcomm I3C Controller Driver for GENI based QUP cores");
+MODULE_LICENSE("GPL");

-- 
2.34.1

