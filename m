Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899598;
	b=RD6VOqqWeRk1dW4Z1RZb+9aGd6M9CCprS6IBFuNSVGUzrxhdWrMZlpPOatkDTqDLbIT6
	 jx4qROnaGw14zeFxMEW00h5GeuJn8CiZPmdF8n3MscodsPx/RabbEi8Ynvt5vt9LGDMRu
	 cNWPOg+96TqKiwSTPovzc5P0+ELMM67s5vkDOzibKTFwthK9eIuX0tQW64mwEXFsRiOHd
	 jETunMhylHoociqc75yqdJpf63Bpkfs3u2zX5+fBIjZ70NkLX9dI//b6SGtArpBSbggxm
	 cmdttzNUFYeRQ2xJBXP4FGchTM+GDpdCQ6UK6naJc22pWA8H1t/3pr5Lk62Od2yraQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899598;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=stapNFCpeFD9WxIuHG77kxWKDPGywwEV86OahPkSU4E=;
	b=A0d5+nz5xvOAB27pXOn4lqOd37iCnU2rOm3P4lxI99FCOuqgpPD1Y7G1hmdbXQfTJL9H
	 h3O7xXZCBDTPFPb/VtT2FEqXd//n1ElAG78SURFR8Kol0x2RlA3vYvzT0mcrYXsY8yk/j
	 LBBd22LyVwxg3oHBSacAJXwA1++DwmIvdfOMgPPGGeJbgCskEqaeSI8UHmLrDuOh2R4g2
	 7lWDLE9Xo5rMT3E7n5yaUT2F9Sg+nICrAyI3PXAXNi6mc+pdx0Klx7TseS77kfzRgDjPV
	 Q+zVXn9Us3EzAD+6pnmps3gp3ZRjbUa7MBNOHMs9xVG2+fJuEiMEEctL9rPpAh+UdDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOG56FXn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHWHddFf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64ED4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64ED4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOG56FXn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHWHddFf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SDcU3900652
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:46:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=stapNFCpeFD9WxIuHG77kxWKDPGywwEV86O
	ahPkSU4E=; b=fOG56FXnvJpjIoIIWbZIN6tSo/IDu7GzNgRjtwFLgl+PgdHAMSl
	hEWhBc0Uw3E0mGBeeos0286Z6JDJVw0uhZMx1XYkEAggIFwvvFNGbr6Wz1gQJ7qD
	ZnncA55ZcY+MkOeCOhN2ltVfadeSOTwpLox7J6pu3NOi9PgzdbRgfRtgrN87v42J
	qO1qNa3ApwUKwrkQZa5SjttggR1w+G3GzLkdIvjSRqIGpKEJc3BATMiuZsI3TKHm
	syXJ6V7femWARqz+yFGylRyHK2YJbKbCNs3CYfWBLkBJI0As7nWs+PmDLwu9+kW6
	oPhm3ulEPx4ukamneFcGYE+E/EEhde57pgA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgr4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:46:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso18430575ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899596; x=1797504396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=stapNFCpeFD9WxIuHG77kxWKDPGywwEV86OahPkSU4E=;
        b=HHWHddFfG1Dl8iUSYyx3+C73rnbP4ODKYN89NRCjJalaSDMaDPxjI9klEW4vmGR9+B
         s049Og68wnho+K3iT28DtgEqffhjKc9tT/ItCYibsbQ6jULvqqF7C5gmxnkM0H6oXt4v
         ZQYm1JP6W1lnpm+LOexxOhtdM93U7OgPSKeygVgZm20rY2LMN+RnoZPY7UwhoS7kz5Ff
         CG/wI3s/fJEIuLrA+y34DN9gk3YxBio11mTIDnt2PGY6c6HW1msFFgnZVKLq9QtSVGOM
         O8Je1A4nFe2MmXbn8Hovh23GHKSlmV4QBbjgeIUr0CZrzjCr5JX9m/Bj2OhP7O87n1GH
         4s9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899596; x=1797504396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stapNFCpeFD9WxIuHG77kxWKDPGywwEV86OahPkSU4E=;
        b=v+vt/mIZh19cMT/h85qAigAFseAQWNIRVN83FfuX9MqZ8sWLjzluguDMD7Uz5vJ7rF
         8pM6+U/s8xXiwDAj8fOcikjdRzNzqUnJk0y8+k6LMISa/9UkZMwVQ54krHucBWh2HPNG
         zu32jQieucAivDEQaDotCqsbclz7XSt6L/D+R0PgKj8Gd2x6AKQWhInIPcRvMc/MldjD
         J1MmnqEBbbLrpB9s3MM2JdGitFyTUMr8NOrSfAPdgPF0vM7Yx04TXCFcEBhNLqwK0RMh
         BM6xgUF4X+fhbkeVVg+JTDe1NC6eK3e/g4Z/T0blyvjN7nAxpFXh5pZILzyZCQ2O9Xl7
         QDpg==
X-Forwarded-Encrypted: i=1; AL+hErGI1i6GKJbnxMHn1FGz3GT9OpBO+OW6n6riIt0ZcWlfT8kKLFrergqPd5ztBe1KITRliDRfrTcn118jT0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkppg+WeedBK45Jk+j95wvtl7mQLHIb2HVpAVzHAiBMEoaN/s6
	Iycq5yIDAC5wcwnS779Rj3k2vI+RwYyTSEa1NdA6aCzyJ3lQ74ALFaW9rnFDjPGe26rooEUf60Z
	8w1tKzktxI9pdagGdS2lqLnmyPuyYizrNQSMwLyF7KfLrVQPgoADIndbPs0F/McB4QGw=
X-Gm-Gg: AZFdTZeeSBVyU1ILZAsw7AD02CwZoiaesn+mmnQbKBVMhqPYn6MCX/4YZ77NR2LNfVw
	cwh7V1rqaQi5Nb868EFedvQf4KYQdzdWL0MgQeRfqUPJny0xAfpFDSbM35+U8ZYzIxbV9KNkK48
	D479RFd8Z4QEC/jVlgW5E1JOqW3IL21gAbus3ZK/pvHVyJ26qIuf/WVw9EaabFLVlGuM52JUqMO
	acA3Vfan60rWq38L/VQ8TfCaeXYCQGnQLlB2yVcwXGQzterfZa6owa6Kufs+aFGtR+3nSNhks2X
	PpS96CtorUN82SkX7sCW+tj2tQfQCan5FuOLzj/W7TyCz2Ttr4wbbPpnjGYlgLudJ586C4ZuM44
	c+xCK0YAIwcJL6XPZEsZJvwl29B6BrptxcsYH6aI6s9L0EfbO/SiVNw470oM/ih7VPeFCVwTIA9
	j2uxk=
X-Received: by 2002:a17:903:2c8:b0:2ef:f432:3fab with SMTP id d9443c01a7336-2f42c438a90mr54856485ad.43.1796899595934;
        Thu, 10 Dec 2026 02:46:35 -0800 (PST)
X-Received: by 2002:a17:903:2c8:b0:2ef:f432:3fab with SMTP id d9443c01a7336-2f42c438a90mr54856275ad.43.1796899595380;
        Thu, 10 Dec 2026 02:46:35 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c7ba4sm37514435ad.41.2026.12.10.02.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:46:35 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH] phy: qcom: qmp-usb: fix X1E80100 PCS_AON mapping and SS-aware LFPS detect
Date: Thu, 10 Dec 2026 16:16:30 +0530
Message-ID: <20261210104630.3753196-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: kQm2qnrE8Eh1PavVh7SlncD8wr0xYUsi
X-Proofpoint-ORIG-GUID: kQm2qnrE8Eh1PavVh7SlncD8wr0xYUsi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX+7wJQZXOQu4w
 bCcTrqpyVvU55fA1o5L2py98Tfr+1AWbez0XOtO1Kn19pjb6lB80rB/LrEzDEz5LgToVFKDQh4R
 IDPKB4z8jEr6ZiFlISyzpnYWDV3HU+w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX2SwTVDnsLFXb
 QT1+YmcDNOYX5E87qTG6yHA4sZd3BB6719JwDB2bwQqlEo7ntab25zMMXarSI/p3+682BD76nu0
 Qt6q6IwnNT8nKND/hf9Tj4cpXh0GFPoSwX1Ct4xaLpAZ+5oIg6PxwU0jFtzSvRhxUl49C+o4R0T
 nGush0QxhE/qdYNDuhVIil+CiuWCzdt9phUTjYzxBkrx5R54+2EDqKOc0Hsm9Ke9pwjytHSWv6B
 +Cosf+IZYaGd4QZ7tBFRlB99vsNuu1cmwkl1VeLs6RINjPgAda+AGb+Ovew1AHqndHGinfV2FqP
 xXvRMTs9KFFO0jEQGbz/KRomUtVcUxttrd3czBkvpAXFsIo0pwyOyS+jvpXDhACXLjASX62VtTn
 mtTDJYN11FPsFkhTG833NqcZitb+DhpTtz5BjT2atKQ2wcZJxoRA9JfnAXjSKsSvHRzSdyM21hn
 /kTzW3g6TFXxWvPa5Aw==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a830d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RIkpi_SYsoIZQlR5YqcA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100042

On x1e80100 the Type-A USB3 uniphy has a dedicated PCS_AON region at
offset 0x1400 whose clamp-enable register drives the PHY I/O clamp in
autonomous (wakeup) mode. The driver never described this region:
qmp_v7_usb3phy_regs_layout mapped no PCS_AON clamp-enable register and
qmp_usb_offsets_v7 had no pcs_aon member. The autonomous-mode clamp
toggle therefore fell back to PCS_MISC, the wrong region for this PHY,
so the I/O clamp was never driven correctly across suspend/resume.

Map the PCS_AON region and use it for the clamp: add
QPHY_PCS_AON_CLAMP_ENABLE (new phy-qcom-qmp-pcs-aon-v7.h) and a
pcs_aon member to struct qmp_usb_offsets and struct qmp_usb, set
qmp_usb_offsets_v7.pcs_aon = 0x1400, map it in qmp_usb_parse_dt(), and
prefer PCS_AON over PCS_MISC when present. The AON clamp bit is at
offset 0x0, so selection gates on the pcs_aon pointer alone; the
PCS_MISC fallback keeps its register-mapped guard, so other SoCs are
unaffected.

qmp_usb_enable_autonomous_mode() additionally takes the live SS-link
state via phy_set_mode_ext()'s submode argument (enum
qcom_usb_ss_state) to select the wake interrupt mask, matching
phy-qcom-qmp-combo.c. This relies on the submode plumbing in [1],
which must be applied first.

[1]: https://lore.kernel.org/all/20261106082716.128968-1-tapas.rana@oss.qualcomm.com/

prerequisite-change-id: 20261106-ss-link-state-submode-c9af82b028fb
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h    | 12 +++++
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c       | 52 ++++++++++++++++---
 2 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h b/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h
new file mode 100644
index 000000000..842c1f5ce
--- /dev/null
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcs-aon-v7.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) 2025, Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#ifndef QCOM_PHY_QMP_PCS_AON_V7_H_
+#define QCOM_PHY_QMP_PCS_AON_V7_H_
+
+/* Only for QMP V7 PHY - PCS_AON registers */
+#define QPHY_V7_PCS_AON_CLAMP_ENABLE			0x00
+
+#endif
diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index d0fb0ab61..5db118be1 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/phy/phy.h>
+#include <linux/phy/phy-qcom-qmp-usb-ss.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
@@ -22,6 +23,7 @@
 #include "phy-qcom-qmp-common.h"
 
 #include "phy-qcom-qmp.h"
+#include "phy-qcom-qmp-pcs-aon-v7.h"
 #include "phy-qcom-qmp-pcs-misc-v3.h"
 #include "phy-qcom-qmp-pcs-misc-v4.h"
 #include "phy-qcom-qmp-pcs-usb-v4.h"
@@ -42,6 +44,7 @@ enum qphy_reg_layout {
 	QPHY_PCS_LFPS_RXTERM_IRQ_CLEAR,
 	QPHY_PCS_POWER_DOWN_CONTROL,
 	QPHY_PCS_MISC_CLAMP_ENABLE,
+	QPHY_PCS_AON_CLAMP_ENABLE,
 	/* Keep last to ensure regs_layout arrays are properly initialized */
 	QPHY_LAYOUT_SIZE
 };
@@ -108,6 +111,9 @@ static const unsigned int qmp_v7_usb3phy_regs_layout[QPHY_LAYOUT_SIZE] = {
 	/* In PCS_USB */
 	[QPHY_PCS_AUTONOMOUS_MODE_CTRL]	= QPHY_V7_PCS_USB3_AUTONOMOUS_MODE_CTRL,
 	[QPHY_PCS_LFPS_RXTERM_IRQ_CLEAR] = QPHY_V7_PCS_USB3_LFPS_RXTERM_IRQ_CLEAR,
+
+	/* In PCS_AON, when present */
+	[QPHY_PCS_AON_CLAMP_ENABLE]	= QPHY_V7_PCS_AON_CLAMP_ENABLE,
 };
 
 static const struct qmp_phy_init_tbl glymur_usb3_uniphy_serdes_tbl[] = {
@@ -1379,6 +1385,7 @@ struct qmp_usb_offsets {
 	u16 pcs;
 	u16 pcs_misc;
 	u16 pcs_usb;
+	u16 pcs_aon;
 	u16 tx;
 	u16 rx;
 };
@@ -1422,6 +1429,7 @@ struct qmp_usb {
 	void __iomem *pcs;
 	void __iomem *pcs_misc;
 	void __iomem *pcs_usb;
+	void __iomem *pcs_aon;
 	void __iomem *tx;
 	void __iomem *rx;
 
@@ -1433,6 +1441,7 @@ struct qmp_usb {
 	struct regulator_bulk_data *vregs;
 
 	enum phy_mode mode;
+	enum qcom_usb_ss_state ss_state;
 
 	bool phy_initialized;
 
@@ -1536,6 +1545,7 @@ static const struct qmp_usb_offsets qmp_usb_offsets_v7 = {
 	.serdes		= 0,
 	.pcs		= 0x0200,
 	.pcs_usb	= 0x1200,
+	.pcs_aon	= 0x1400,
 	.tx		= 0x0e00,
 	.rx		= 0x1000,
 };
@@ -2046,6 +2056,16 @@ static int qmp_usb_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 
 	qmp->mode = mode;
 
+	switch (submode) {
+	case QCOM_USB_SS_PRESENT:
+	case QCOM_USB_SS_ABSENT:
+		qmp->ss_state = submode;
+		break;
+	default:
+		qmp->ss_state = QCOM_USB_SS_UNKNOWN;
+		break;
+	}
+
 	return 0;
 }
 
@@ -2061,13 +2081,23 @@ static void qmp_usb_enable_autonomous_mode(struct qmp_usb *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *pcs_usb = qmp->pcs_usb ?: qmp->pcs;
 	void __iomem *pcs_misc = qmp->pcs_misc;
+	void __iomem *pcs_aon = qmp->pcs_aon;
 	u32 intr_mask;
 
-	if (qmp->mode == PHY_MODE_USB_HOST_SS ||
-	    qmp->mode == PHY_MODE_USB_DEVICE_SS)
+	/*
+	 * Use LFPS detection only when a SuperSpeed device is known to be
+	 * present. For absent or unknown state, use receiver detection.
+	 */
+	switch (qmp->ss_state) {
+	case QCOM_USB_SS_PRESENT:
 		intr_mask = ARCVR_DTCT_EN | ALFPS_DTCT_EN;
-	else
+		break;
+	case QCOM_USB_SS_ABSENT:
+	case QCOM_USB_SS_UNKNOWN:
+	default:
 		intr_mask = ARCVR_DTCT_EN | ARCVR_DTCT_EVENT_SEL;
+		break;
+	}
 
 	/* Clear any pending interrupts status */
 	qphy_setbits(pcs_usb, cfg->regs[QPHY_PCS_LFPS_RXTERM_IRQ_CLEAR], IRQ_CLEAR);
@@ -2080,8 +2110,13 @@ static void qmp_usb_enable_autonomous_mode(struct qmp_usb *qmp)
 	/* Enable required PHY autonomous mode interrupts */
 	qphy_setbits(pcs_usb, cfg->regs[QPHY_PCS_AUTONOMOUS_MODE_CTRL], intr_mask);
 
-	/* Enable i/o clamp_n for autonomous mode */
-	if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
+	/*
+	 * Enable i/o clamp_n for autonomous mode.
+	 * PHYs with a PCS_AON region use the AON clamp register.
+	 */
+	if (pcs_aon)
+		qphy_clrbits(pcs_aon, cfg->regs[QPHY_PCS_AON_CLAMP_ENABLE], CLAMP_EN);
+	else if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
 		qphy_clrbits(pcs_misc, cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE], CLAMP_EN);
 }
 
@@ -2090,9 +2125,12 @@ static void qmp_usb_disable_autonomous_mode(struct qmp_usb *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *pcs_usb = qmp->pcs_usb ?: qmp->pcs;
 	void __iomem *pcs_misc = qmp->pcs_misc;
+	void __iomem *pcs_aon = qmp->pcs_aon;
 
 	/* Disable i/o clamp_n on resume for normal mode */
-	if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
+	if (pcs_aon)
+		qphy_setbits(pcs_aon, cfg->regs[QPHY_PCS_AON_CLAMP_ENABLE], CLAMP_EN);
+	else if (pcs_misc && cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE])
 		qphy_setbits(pcs_misc, cfg->regs[QPHY_PCS_MISC_CLAMP_ENABLE], CLAMP_EN);
 
 	qphy_clrbits(pcs_usb, cfg->regs[QPHY_PCS_AUTONOMOUS_MODE_CTRL],
@@ -2380,6 +2418,8 @@ static int qmp_usb_parse_dt(struct qmp_usb *qmp)
 		qmp->pcs_usb = base + offs->pcs_usb;
 	if (offs->pcs_misc)
 		qmp->pcs_misc = base + offs->pcs_misc;
+	if (offs->pcs_aon)
+		qmp->pcs_aon = base + offs->pcs_aon;
 	qmp->tx = base + offs->tx;
 	qmp->rx = base + offs->rx;
 
-- 
2.43.0

