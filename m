Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489403;
	b=SlE1ZO00Mh5nv4JTY4u1sJAJnwHu1gzP/uM75caWOeKvTG6ki1oc16CLcL2O9NpdzZB2
	 FAJ94KuCh/iOBmNtUsWMdjpkbxo0M9tFZP4R2xNoF93vJgR9yDQCmFkuxPFIyBDM88qvr
	 qthjSqnCbUWG41TLsu7XqrLjr//6leXe4G7+AhNrKjV/doXCLNtIWIrdJ9fSmfRS8MIcU
	 6Ji3eJ04SGtf7qmJcUN88rHimc/itjXTOiPjPANYtYXb/4MErNDwa3+LiFFvl+hcGWB+Y
	 3rz2LD3XqqCp8emXmQXyUUS0GFQPaJ26r7Qbm/wjssZCsyBlMvLk0Mdta1Kt2jmOFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
	b=Qz0nzLGtjv/1jeM6FWznGPS+IG94+CHpT3OPwFckTA0YgRyYZHoQamwtDgXH1ts1Fk65
	 Xb/78XPSpdI9Z6vCEVwPnyJl1wm3ZfXPZ+8dK1N+cA7pWIy8RVBR523Kn8Kvf6RH1o1Y1
	 TXbqxep3Hu14xh0Q+5BtyYaefT6vGl+mONOxVAQnYA8kQdhOb6AZk6st5Y0RKYDHqY3TR
	 jdFNbHS1ikrdtKs4XLQya9s1ZKuBS+Aujw5K3E+cpU3yS83/RoyXlZwgsIu4+9YRcjenz
	 kcqQOM1V7k9sMcxYVLQRbtfZ3uIcFcyQPtM4utjVKVODLejCYQK+8FDxdJkHgyapfSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjpkTqny;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e8Gr6Igp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43247606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43247606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjpkTqny;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e8Gr6Igp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b2or1317874
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=; b=BjpkTqnyrnnAg1cO
	8WSrqrUyXycEPSVtAGLSxdZmpcX5Pee7eM7AY+xpIfAZn/BacloqhaDvYVsXB5dA
	sjtN/64D9vWC7pH+UCoXHB+KJzpYRS4PHF1eZhdTcC6d5KzwGMmUoqNwkChQJDv1
	CWBOiMBmUeVpVeaBq8mPR/+ZkmJvp1wKSd9x4fijNhLd3bWJMpYicX5EME6dKJZ1
	nYo3STGEy3xxv7AYsE0Urypg1L4HdsQFYyW0TAa+gv6to1/cmCtP2sWhb8Glqayh
	lzfrcbMAWv9DyMo1PeFyTLKCuRZWLPvfoAhwpd533stB9OjFDr8dbzaXI6MSMf6T
	Dz9GXA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cha0w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso5082175ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489402; x=1798094202; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=e8Gr6Igpv7cc6yQhHLw6uuQQTP6Jgio1pOLAVB08QaSoxpUMNMoKPi6RjnqF8zQtXT
         6lCjb7rZmJzXoeDkAHgRlhm2PQftcsLNjD1bWJSJ2FauXTu2uPYAEa+vIGJZH1rjSOfq
         E2oHeZtpKURCvoVqTXZEJf6BBK3mmfh59OnC3twi26daHYbtbmLVJ6aBy7mQL70o3uu2
         POKexILjmaSKF0Q3Ak16D9MaHrPea9RmjhlXqUXFy/vLK8itkVdofztj0dFEWrG6K3QA
         Xotg9pMPVswPzX1rab7Rv4oTt1ABTcANoI23RAFt+0P1uQl79x7jc0MI1GDZpyE25ur6
         9qBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489402; x=1798094202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=Ur0dr9wtmztR3hGtd7RJZ0lRky6sGuCjLcNgLf7lXWv70QZhLp8yIKrEtElNmMEXWt
         1T2fyjV+5Netbqjs4Nam3qkufiLjWeyZzmdSUkcOUB4SXEbyAqFZrIW1wujZRlKZLbz8
         ShFzPtc3JddRhf6gl9aftLvn4UxQG6EmL7AeGBJKjYgDxOfuH6BWLbyud68hDPKxfU40
         258fK2zJPVM0ujR1z/XOSD7GXUiz5YbqwX+FBAZQ7qtt79YUqJeHX1PIA4WI8ufWbR/X
         aR31L/Qe4ahConvG2oiJV++sIwV+6tZLNLUlLVzmblEe6vUZ8UW3NtTzucPCMJ5+EZ07
         2AMA==
X-Forwarded-Encrypted: i=1; AL+hErG3q/jy4RuH71pUxfHbwHuWNfPQWcs/8ZQchqT3X5EDNZPhxFl+qjbJDN8f7jRS9db3ZXcVh4Ot3jKEm5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwPlBDiU+5BQGUx7Dv3xc3m5KS58U7fDLB4iIbiyJKe/U7cezl
	yDBbmT7XF98ZJCRFCz7HdTr+YYujE3TVAjyxijmyrKI+g68gl+hhS5wa8v+FNtxRlQY1jnupYDh
	uP95HEv4bdIDZ2bnnrrXe0HhvwuT1ChbAmDjcLD6oMpRQC+RIsp3XCeycCc0ysnzqaZw=
X-Gm-Gg: AZFdTZcsD8miccBWE2wSQ64D2SeNcqz2kNXglqn7hcVCgtw54NI0lZEEO1Pjpjoetft
	MnQ0vb3RaOtFC21sPiUhtCZXx1cPB6wlv0ecRf6Jj/sBlToBeCYlpCsoVDxMkxVnXjwMeLPAbNl
	Qi0tXqRDUD20RocBT3UrJaWLub+vV024aMvS2T3s7UIibcPSJHSnOL7frufrEGEa6UCpZcFKMqI
	w6gTy1KUKTXyoxnuAMKQsRObif20JOL58Zk+BIXF5+Da30U6zukdxEtV1ICewOl+Hewg7MQXEXv
	rinBv0CjWdIpZwBCv18j/T+O8ABIXK1J4zFhRs59Vvf0fG1BqIZYBRx/rbB7J2Ldb7QqUmrx7Xw
	rHDTrMgG8ckV5RlZ2RlrIU9uqmdDKr/iAPHLEIW3BHRWbwCdPd9GSV/boGOHKWBrbzJZKA5+8Ci
	i2iMhKJyfPA9I=
X-Received: by 2002:a17:903:198b:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f548fe73bfmr8663485ad.25.1797489401852;
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
X-Received: by 2002:a17:903:198b:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f548fe73bfmr8663305ad.25.1797489401372;
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:17 +0530
Subject: [PATCH v8 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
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
Message-Id: <20261217-glymur-phy-v3-v8-1-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=1983;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=c9//bfZr9Uow0a9Q0D7ijfwg9PxRpKF/OsD8HQahXZs=;
 b=4QDz13WJxpV4hYqNOvmrfV6vMDc1yrU7r32/bRlqBP4XvXZPmhLFnqD2EJstcFyJ3CDIl6pcr
 jgaJJ1FS+AlAmXze/k6noIC0EEjh34bK7ERhFXsSd8cQn+r5tUvTn2Y
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXyOkegWwr/o58
 Ju5nn6hANi4YvGNisFjjtr5kXyLH/L13zbAeB+RGWxGbw/V7fyYUwUBg43GNy/PdpAmJb0d5TXq
 giyJ7kUkwkRBe4zbMyE3cClLlShkoEw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX0y5J29ryLjJc
 5+iFhKBZLDuKiEbKnJm0quNPoXMIykEgzF5qoJJQ2Wg1NIwpfD2JVgUEG7esjeL4PsgsTnZkPgE
 WVX86WLy3LcyzKoYvOT+UsEnnd3SvjDfaxFheZ+Wre/O0d/CsDIXxBGPJbHgvIWuPzsm5YzdNh9
 jKTf8FnFvfhIQC4qJlGH715H0D5jKsuGqGYhng54yMlV+08mYQa3wDUUUHlDd4HwCAdVzbWwhsK
 RVwELAqJkGcbYl23RCqFTIpw6xbR6zgy+IU1nFPSAFbG8XO0ko3as87XRG0CuzgJTLKxCKjN0eL
 Zx39VZdy2J/lFfBRh9uJhvljPRhI3TMm7WAdxtir3qFjFHO8ti8itXOmVaAF4+x7+2TT4n3fSVd
 N9uWWhmNQ2tmvfyCHOQ+tjV0O+mlM6CmFdVlfHIeWLYFA0qhatlvqW7Y7GtNG9/2OEilBIA9Vwg
 2C+9szF0ao6RVvlgiZA==
X-Proofpoint-ORIG-GUID: 8S3fcQjvDHFcEmh2s83CJZGXdvk2g93H
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b2382fa cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: 8S3fcQjvDHFcEmh2s83CJZGXdvk2g93H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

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

