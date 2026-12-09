Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806829;
	b=n5U6ndYlh1szq+/qrddlxaHutAB3PjW0XpAnAtJpJ7VVsYwEo4Su9FM9Ui5TUAfYA+QX
	 0//njftPD02UyR8jSKX+BIvUz/CnybPrzWnfKvnK0tcpFLmCGQph2qQ76PqPTwIzBf8SD
	 fx+btzia7SnQOOO9wlk4QurupWvFIUCZ9gpNeguWOUGT+yuukcL01Vw08ZA41bUZG0ERx
	 /bfoLbIv9Wxte+JRn2ZbaX2t0VPJkwB/2t6BlLCGuluozp8PXoENS73p8yW+PjvbvRA96
	 +VeJjd21HzcUhSbFL94c6NQ/ay/AHjOC4oe1TlmOmHgqNIsC1O61p1nOz0O76MtH65w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n6S9j0e8xz5AWXFRXSPUkyBnMZ2hZvKAe9C1riTDk8s=;
	b=CkHWG3S+Dvg2dkXYu0VCKnO9AJz8P7mpEoBqaRxtlyl2sh9M604j6ZTYDjTqs/4y9HSP
	 zpPACjT1Ux9aNBHbFzyPPFR8Bl1Q75k+v6uQO1bLfttAg6j8Iusocbsvm9Uwfy1v75qTY
	 1yqGkx95XTNWJnxXmW7cj+a433XP6SSh6k0R9Ugp4tVdHSsYENTZyLYeOctNK7DhopD22
	 B+TUvpajmfm//1ONWDAxA+e6QTHoc0FK4YzQ/H5IEM7NzoW2atZwBU5WrFKhFd2wpq9hd
	 LtiBxkpemcBuqKG+GH8MTWB3NYCtv1o6CBAF2BF4ID+7w9Ngpf1S51K+AH/BOkE8o4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmsBZLQ0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fn8BIMrg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7611606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7611606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmsBZLQ0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fn8BIMrg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6te3273183
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n6S9j0e8xz5AWXFRXSPUkyBnMZ2hZvKAe9C1riTDk8s=; b=EmsBZLQ0m/EC/ulb
	vEEeUmnSL7YVsinXQ8w9rvBiNq0S9GNeAGvecw5WrGcmaAXVUJsLBJw/C78ePmdC
	giI44y6ltZVGWBfUyzdbBKFXoRKAa+ddh9HiRs7qpsCu1I66BR2zLVLskdbBOgiK
	w/pbf3RwpT038U4oOfxmna/5P/r2TufvJ5EsEW7gvy5a+6OLnL5XMtMu7uXZ3VOZ
	Lt3KLv4KYfLPXIcXJBLFJ8XSpSHg4CNjGligtmZd+o3dFOd6xJSxzp1vUpPVKTps
	qfXILzwJc8+23afxgcHChXc63O52Rklvi1ZCaY5dsAw5nfezdu8j7Rs8T12IL3oT
	eVBy4w==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9p6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:27 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2273d58baso615448b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806827; x=1797411627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6S9j0e8xz5AWXFRXSPUkyBnMZ2hZvKAe9C1riTDk8s=;
        b=fn8BIMrgg0uK9yBUdHVexMupsIZ1fuCs1ECh3nFgZZ74YVWHzulF+zqSh6aldVvbYh
         WE/Rtknx5X+J6RarQRF49EhlVd5PKuqtyuGjomaT99spdhYRRABYgql89zlyLnY34mWC
         TUkvB6+xExlxYfL/AADMUXmLKOitXEBh2LZoct+NlZDYIL1D1dXB2MMIA54XSe3gvwO2
         0Xp4LV95YxclIjL4Pcd6W7hKzcZ5fk6jieZMe9M8lteAwdeGAbIkMVGlc7shLh4Ow4Mt
         dLoNaujKfEIiTg9ipYoSc0z/K/5BT51fNoXf6MBhKC8j2Ay+uClw1qyXNVplS3xzqoRZ
         N9uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806827; x=1797411627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6S9j0e8xz5AWXFRXSPUkyBnMZ2hZvKAe9C1riTDk8s=;
        b=lrm0saLTKiFU1xcAYqR+x9uw/ZBUnpm2ajnclPU6A/xTx/wX1r7C8zmUU1JFEDqg+l
         4fmukP9XK8jed1u5qP13HO6G62TJ5N7tXHYOilGnWbiq9DDzO27UBWY6CuAhbXHagay1
         teg4HiGJjFCywMwJaQZcct6uUj+xz8UUBoW6QEai5W7VqBy8yrC8+FxccRCvM5NBKZFB
         Oc+af8simwvUthhGKMR1b28VWwqdjB/ufWzol0pnWC7w9BnYczaUqK5C7stdpmo3yZKx
         iAaBAlvahVCzon8EsiNoc7EEYuCLrmXQqi4I6fUbf9ZUnZy4/bjxCfhSRpkKW/oRFBSq
         70ng==
X-Forwarded-Encrypted: i=1; AL+hErF+/8W7jTjUYUwZU8si14BDQqLo86IC5QkhYD22+StA1NVdE7Sp5/Js7YA81q8WuxJa9UoSbqeQCfOam6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF95RojgiKxzRbiHchPFaWHyZIfWKh1qCGVWDYTRbjFqEVnGU+0
	rhHYoRIj8QWLODIWeoMWC1aikcoJni8HVgaRsie8lZcE3ek19xNydtqHmKVakpwtwdaDev6xF0U
	1EXotorZcOd+xwm9k59od5npyAfC8fCCciD67kusd8yLr9of3Yn/ZLPSI2+4jUZ9Tm0Y=
X-Gm-Gg: AZFdTZfL5KUtGUWwuOebk+H1rspuErvHbORSHjSZaLpA4ONRkQ9m2ukhFzQ632gwcKP
	qKGZNyTFD8/Q5QdtUXFO4mHWjvQ1puIcGgbYc5c1DamH6WxEO7184bKqUG6VMP5VM+SXNOJp3G3
	tTSp4jTXfhKFK1kWJuJV1gf/iKzJ9x7DdC7rIs04HOiSs+84sGG3Ltj5PdwUd4wLiPgTR2UokPp
	WorduPf5PS+oMRfqNJg+8hRtVLk+eyWEvddSQs4M356QdBY+ZcGzxCKZHD9mSXoP2A8af/rLqmg
	HWYcg++OjU5vBwnUyJhMIL4L5eXKeBbss5BdGkmpWx07IKrHD7UyskNqrEzXldxJc6sixjQpEXi
	+dCGhMIdR4KT323z2AJY4DPLLIHb/CzjFIriErWB8fMphyoCa8cBJvQUvcRYXxe2ezrz8IEbCz+
	Yn
X-Received: by 2002:a17:902:ecc1:b0:2f2:f9e:3abf with SMTP id d9443c01a7336-2f42c427222mr19442915ad.13.1796806826432;
        Wed, 09 Dec 2026 01:00:26 -0800 (PST)
X-Received: by 2002:a17:902:ecc1:b0:2f2:f9e:3abf with SMTP id d9443c01a7336-2f42c427222mr19442685ad.13.1796806825993;
        Wed, 09 Dec 2026 01:00:25 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:25 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:28 +0530
Subject: [PATCH v7 05/11] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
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
Message-Id: <20261209-glymur-phy-v3-v7-5-f4fbde8755a0@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=7138;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=0qNuwG7Ga9QogxCdLgQSh5rSHlCo4YbC4QGmKUEvHPg=;
 b=pExbX30J9nLgwR07fSL1QXiZHYZZjs5FNfXbnvLTlRIQIPHR1tb0kcqRC691YFIVqYROC9lNt
 NOuK/MNm+jOBWw9weqZX98RSZ6v0S3BxrM/66Ez+BFW9FnpwRb3IVlq
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1918ab cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ewTIzfVZd68T06PS6vkA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: w_8VMGZ8CgAuvuQpq4l5X4YVFKCW7CFH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX7t1Zorpi5hTI
 aX6Z5SK/x3q3r38JZyPEEHhGgorLstl3qeBRa0SEFamzVrM/2t7ftWG/ZuGNcyHxmmp+sspBZWz
 SuHuRBwtFCfbJN/oArd/z1Sxh4zEQTTRLvyg199MnOEJtqbR+1BfcbEoWLiiGWUZRHK/QO2QkNo
 WvfOyxOxiSLo3ic9bzaFW3BRgEsNJbOVmznvaNdp4Q8/0gorJmiag7vEqsw5Mvo25HThcLuoPTZ
 YTskcXHrm7r+sYciyxv1kpfy8u6Tuci4tQrqVhJ68jbSXq0HfWI+0VE297gOpBmMWBUMEbgPiSr
 oqobUdykztbx4D4jVDFzWhj/8Dk98kQ251gyKpCZ3wufrKcmtNCL645G6xBr40OmEF5KIVKV6lH
 ccXk75dHP/Uh1gVWhQf1SZ/sP3GpHciX0kUfZbgZwD41XTrSGIve1Hb6PEtzJ4HMNQ/dOiYHE5m
 sfOBZ/jPLZyfwS+vvPg==
X-Proofpoint-GUID: w_8VMGZ8CgAuvuQpq4l5X4YVFKCW7CFH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX+UaXiS6D2wt6
 NYMhVnIn+o1SMwo4A7B5zaxn/MuDNcuYFyw0fbZUFmwg1R00aDO8QGpgO56T61kXhaOdoKiWOVw
 S5WIYwdq/3n9eZDo3iMF8DFpjKiepbY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add dp_aux_cfg2 and dp_phy_cfg1 fields to qmp_phy_cfg to allow
hardware-specific DP PHY register values to be specified per-platform
rather than hardcoded in the configure functions.

Define named constants QSERDES_DP_PHY_AUX_CFG2_V456/V8 and
QSERDES_DP_PHY_CFG1_V456/V8 for better readability and maintainability.

Populate the new fields in all existing DP PHY cfg structures:
- V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
  sm8350, sm8475, sm8550, sm8650, sm8750) use V456 constants
- Glymur (V8) uses V8 constants

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 39 ++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 916bf07e9aa8..56c5a7022bc0 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2503,6 +2503,14 @@ static const struct qmp_combo_lane_mapping dp_data_lanes[] = {
 
 struct qmp_combo;
 
+/* DP PHY AUX_CFG2 register values for different hardware versions */
+#define QSERDES_DP_PHY_AUX_CFG2_V456		0xa4
+#define QSERDES_DP_PHY_AUX_CFG2_V8		0x06
+
+/* DP PHY CFG_1 register values for different hardware versions */
+#define QSERDES_DP_PHY_CFG1_V456		0x0f
+#define QSERDES_DP_PHY_CFG1_V8			0x2f
+
 struct qmp_combo_offsets {
 	u16 com;
 	u16 txa;
@@ -2568,6 +2576,12 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* DP PHY AUX_CFG2 register value (hardware-specific) */
+	unsigned int dp_aux_cfg2;
+
+	/* DP PHY CFG_1 register value (hardware-specific) */
+	unsigned int dp_phy_cfg1;
+
 	/* Set if DP mode configuration should ignore TypeC orientation */
 	bool dp_mode_ignore_reverse;
 
@@ -2823,6 +2837,8 @@ static const struct qmp_phy_cfg sar2130p_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -2959,6 +2975,8 @@ static const struct qmp_phy_cfg sc8180x_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3005,6 +3023,8 @@ static const struct qmp_phy_cfg sc8280xp_usb43dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3050,6 +3070,8 @@ static const struct qmp_phy_cfg x1e80100_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3159,6 +3181,8 @@ static const struct qmp_phy_cfg sm8250_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3207,6 +3231,8 @@ static const struct qmp_phy_cfg sm8350_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3254,6 +3280,8 @@ static const struct qmp_phy_cfg sm8475_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3299,6 +3327,8 @@ static const struct qmp_phy_cfg sm8550_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3344,6 +3374,8 @@ static const struct qmp_phy_cfg sm8650_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3389,6 +3421,8 @@ static const struct qmp_phy_cfg sm8750_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v8_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3434,7 +3468,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
-
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V8,
 	.dp_mode_ignore_reverse	= true,
 
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
@@ -3481,6 +3516,8 @@ static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,

-- 
2.34.1

