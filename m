Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806806;
	b=u8Bp7ZuqoPbRwTEiHnczEqPRgt8f9Y+Gu3TG5UptZgQvmXHvHkD32cj0Y4AlENtAcySy
	 rSLhcbGlLPYhiW4XJGraub9gOrtrArdU4SZysq9tuNNoKjtrFi41sytXHdgMuQlkdz92H
	 RVA5bSweK5NpNmPncdZu6IqL2BWoKnFsqHJV+EQG9gteGDdQjqeKG9WUy3dJJGOovKRj0
	 YV6R32Ng8HD2moTS8A+zj54P25mvmuKTo6b4PNadw6ZNXBjvlYOjFG6JUvKx/Rq1/lZWc
	 qHrDB8Q043tsrQRnohoA/pNQHMRJ1YtQ1rjbhI885nbjYWkjSpfSYkLpQiYXuQTeiBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
	b=U0ka2N/XUwX1rcKJJPvadka9bQX+KWEVlA6WOrnXXboJ65qk7//wURpM10ALiR4nYRu9
	 sEUy3K8be2xcNrqWleBiTVfMZJ76NWUYAN6nyK1hY21qZ7NSrJaiwGJ5Ju1AoZHuOjZ/k
	 GO+HXzVF7GjhhhQc7Dk3zP2WdsFRTNwOfvSsxObmZOlI2hJI9V/6kBRrLhZ/8YRuMsLpP
	 XKSrlLyc5CjxZBwp5wjdIo3LDdkzNoy/z/y6KxGpjdWx0AY92qwOBHTxZSY+V07NS5wg0
	 O30L1cH0tLPwcen50zlC1wv9z8XejwJNnm19GOkVWY3AqL80OnLXeMSez3bEgPWWv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMvrpoMG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIaquAs+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B95606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B95606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMvrpoMG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIaquAs+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97as1J2697878
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=; b=BMvrpoMGyfOS6vgd
	adNAhm8n3xVzw0LG+I6w/Ai/PoSt+nl9Jk5S1j2/bRxjyKhwmMiWiryfwa32qmTo
	dOg0QMbLG4UyC6O7ViYt7ki+7N4XzHuLfu5xuXh6i/MDDlavJuBLLe4Ulsq3NZuD
	lcqPZaTLgjqa0HHsQWLmRpgOL/cLDf6EfL9yBfFK/SYqOGQcUvWB+YoXhhb7NYk6
	bKiQgs7n6E5LI/T1nAEpOAD/4PcPXEERbE1U5K0vYKKoMGZQnktmC9pT7lXiC+3W
	HcOzzK3pRilBxmVp1sagtmNCzZsJFrpOTjWkcFjqLeIN0x/kmDMEdHtJW6AF0jGY
	P+4Z/g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rn65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:04 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so7513345ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806803; x=1797411603; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=bIaquAs+Fekgre1FgkRG/WpfFlKqnyH70wPXXWOJ7V6unc/EfdvdeJcUdKgUzEUWKj
         T+h2P+VligTv3KUCwvV1x25nepUID+mDCBEXJv9o1gWnnOhhlIQ2DVPKhnj9tOL69vcT
         eT18JiIU086BwdRLF7rOSBWk0g/F8MRywfdzVo6kDQADonJgz0qTAbOvDEwEF0VFtH+p
         faQOJsLfznSfE6gKt5+zuXB6IfQWcKD1ZuXR64cJ5wh6NS7eD1PUO3SR4ztepmS2ncPC
         tH/Z+B0KaBVcnq+hDKA7aWfPfKe+meSLjB0fk+BZPdXp65qWX2ZsfnTZkmzYUA0J2v2m
         oVGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806803; x=1797411603;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=2Wo6qOX4aieksnIXyMzRZcUWVR+eWaigulTZVL2FbtjU9zz9qWBsyeWOhzPX5YgXZN
         xX2LdUAw26GThrq5Fvd3KlxamTeBS70xYvlRRVxdjZLOP3kQpw+r1HocORGUwGhNy1tS
         la+oJvC+ER7vv4tpbl59q2C8ujjhAIMgatd9Nt4wYTl7OLeBe07pIDT5Q/U7JgFqYdyd
         fsD2HjF4Ts5BSs/Hh6cZXNjOdPoiHWGY+jRH7I6nr2sLX70ubWU+OxFi4ntWl+PR5DCx
         UMYF0+kYdUDVYduaXxlQ+7c2eKGJMrww7bJ1rheDGCH2sTvbYOuhTDlPc/1HqknQZw+W
         mssQ==
X-Forwarded-Encrypted: i=1; AL+hErGOkg21nFa/cx3CZD7yAp/h+GeO7E4j5bd3aMVwR5VC9vlKeNQu4TEBY9PZNRFzGuezj/AC1dP+XsOyUs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUmvSiLK1TJjZ16uRxQKu9xuHXNqism3KsfiPW+GROUpMnQj0A
	m0dUUO5I0fOB5CMHK5QKE3jHwFyfa49H1kqQ2eExvLx9T2uz/R26IzHDTcXsH1rsp7dD+1a7PY+
	rDZRi5N6L0iZiEqR6MqxnTre9faPLAjlDnjGl+wA+79jK21k2jOWwJntsnld8G6NFjZU=
X-Gm-Gg: AZFdTZcLLb1RyVv7AsYSJwl/Ij/RcVm8+aO6OQCYAYO9FnOfAEB/jr+ZrF1FRpHNZbO
	SqYhkHXqjNM4FbQWzR97bmPcaQdB2qAlvLVc263+LiLMNYEvuTHTCVun9PVlylUfbqocAiAtWYF
	imALxvLXtLCiBQw8x52WqeyPG/CokAAYhZPcWyJCEci7PS660ccP9PoO5w+69KohG9TxtuL0pcW
	Zi4t747SJiG6hO8+CDcotrrk85wdno6/udRhOzTHjwkLuKYdNVcyqbypoeWW4K/NLA06Y6A57Ct
	C11h2QdwULKE18eFtCmEIpVEmTOL9+Og7MbFO2S4zJL4XOyiMvN+FDN/ZCPGtcJal6w6IcoqKQS
	E2xPe06RJT7D/k5gYpAvBg/ZRjF0H5DMOfeNuHVKLFBkkJ7h+ZVMiO/Rz8wgH49l0pJj5NRLoei
	qJ
X-Received: by 2002:a17:903:3c23:b0:2ea:10e9:7db6 with SMTP id d9443c01a7336-2f3fdf495a6mr40325405ad.3.1796806803515;
        Wed, 09 Dec 2026 01:00:03 -0800 (PST)
X-Received: by 2002:a17:903:3c23:b0:2ea:10e9:7db6 with SMTP id d9443c01a7336-2f3fdf495a6mr40325105ad.3.1796806803060;
        Wed, 09 Dec 2026 01:00:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.00.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:24 +0530
Subject: [PATCH v7 01/11] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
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
Message-Id: <20261209-glymur-phy-v3-v7-1-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806790; l=1983;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=c9//bfZr9Uow0a9Q0D7ijfwg9PxRpKF/OsD8HQahXZs=;
 b=5r7hDqOm623btC5PT9w14oWuBiq2DpoPYikDqNNPEpcI55nhICQ5SoTWC+0JpfUty3Rb/FKv2
 to8stT9GCgBCXrDLEuFZ531gTs6z9cLAWKaV0sCzwrHVDxqSvoeq22m
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: CbnT9SRNpmDxBLvZe6X4DxW6JX5FGEXm
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b191894 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX6jDIugqz/BNv
 HUpNrtYE3RjZfCngZf30ftIm2sSzhi9Mxyi6X8NNvQ4TPcORnWV1KZyr3GsorpFRa42LNDaI5Bu
 2MP/MnT6/L+TZfwEVZL5Y5byo+VX/1s=
X-Proofpoint-ORIG-GUID: CbnT9SRNpmDxBLvZe6X4DxW6JX5FGEXm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX6C7voRKrlPYJ
 SzlOgT0/kTME/z5VqeT2V+3vqPa3RY1zabH85i6MiKbwq8U+fEVepG+XvBCz9IQp26bvq+YVyhG
 k7YTJMFA2iQ9Ci/rxS4ocvRv9mMzCtDFJn6XSKT2e5XSZrB5lcu8PEhbh5iAWBQIm2pW9nSfcaK
 sBZUxvN2Ski66yo8dhMmrQQBdtHUtz4kNQEuxlyjxmiwxMNIgIY04jf+KRRYxapb+/xWLZ6MZSR
 ZBCwIAGL3zU+NucDvX6VGGHrles7/les9rjkCL3Kdiy2OOhnbUjzHhAYdqHcnr25muKoseqNaN5
 bpy141oS0bl5oYUnldnoLW1qBdKYKMjoZbAQxpUDLkGQbtzUH1WwBJkx7UK9pVw7VzERySekPpv
 EcOx+hgzsmRpLTcCadgNEL/7kHy5xHV85K0EHPnHG4UC0HLQYh8Dgb/4iv6xCEmhdyy8Xub9i5p
 1sjGrAwjHOyo4fVA8EA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add the new DP-specific QSERDES COM v8 header file and update the
register layout to use DP-specific status register offsets for
C_READY_STATUS and CMN_STATUS registers.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..80a909fcef8e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -52,6 +52,7 @@
 #include "phy-qcom-qmp-dp-phy-v5.h"
 #include "phy-qcom-qmp-dp-phy-v6.h"
 #include "phy-qcom-qmp-dp-phy-v8.h"
+#include "phy-qcom-qmp-qserdes-dp-com-v8.h"
 #include "phy-qcom-qmp-dp-phy-v10.h"
 
 #include "phy-qcom-qmp-usb43-pcs-v8.h"
@@ -328,8 +329,8 @@ static const unsigned int qmp_v8_n3_usb43dpphy_regs_layout[QPHY_LAYOUT_SIZE] = {
 	[QPHY_DP_AON_TOGGLE_ENABLE]		= QPHY_V8_PCS_AON_DP_AON_TOGGLE_ENABLE,
 
 	[QPHY_COM_RESETSM_CNTRL]		= QSERDES_V8_COM_RESETSM_CNTRL,
-	[QPHY_COM_C_READY_STATUS]		= QSERDES_V8_COM_C_READY_STATUS,
-	[QPHY_COM_CMN_STATUS]			= QSERDES_V8_COM_CMN_STATUS,
+	[QPHY_COM_C_READY_STATUS]		= DP_QSERDES_V8_COM_C_READY_STATUS,
+	[QPHY_COM_CMN_STATUS]			= DP_QSERDES_V8_COM_CMN_STATUS,
 	[QPHY_COM_BIAS_EN_CLKBUFLR_EN]	= QSERDES_V8_COM_BIAS_EN_CLKBUFLR_EN,
 
 	[QPHY_DP_PHY_STATUS]			= QSERDES_V8_DP_PHY_STATUS,

-- 
2.34.1

