Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489421;
	b=BAP+8ZiXd3uPQKJrN6YO1vUey2wp+3e5/siMCnu9+BQQNNOxXSrW/JYlgXAOQt8z7/M/
	 KGld8wY0Hpk85Z1j0u3rjEPrF43D7n5anWJX8Hyd4qcuHaF/t6pw+Ep6DKrzFoSkK8RT2
	 g85XXBkoPG2Zza0TxgbAof2BXk5dMk5ZiqEjoN6N1znRzEye95EkRHpmoCrZFxQ4u7QlM
	 vD64h1YWFEf1oa+kkThkPh8xuCLbvQN56Xj1EA4T+9nXIwt1OFgsLQSQt5reuiPzd+AkI
	 eal8Dl0o4z+TWooCF6Z+cL7r5RmjwSB6CxJyd3aRBvSJ4zm35tq9/ZyXG3B9HFpVC0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
	b=YpgXTYvnWqAyr3STUT1rXuS6kVNjIZQ52BvmHI2YhN4dV3Y3/dfAUgrsjREc00tynxVY
	 dva+cQOamTvmmYDY5twW/0y8aNB0/xREUEUBAT3CSFdj6fJma5yfz3+e7t7bz6btfcMOJ
	 r8+L5xJyVJPZNERbWGpQ0ZzEv3va5J1n4HWofQt3hdwiZ5ssDv8ccxRK2tpHpQ6sSYiiy
	 RK8QfjXe8uXwOfF6/0nztcUd/b5OJNEo+07vqcw7c2+s9f8jMyU0EtRV07h7ulV/DLy9q
	 dG2g5r5SkpO5O9Po335YxbGUSB7Fif7Eukqm5rsjFNgZimZrLgHyXLpxixV+JL4U6Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W1I6Ser/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mh1v0hei;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A1A606A326
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A1A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1I6Ser/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mh1v0hei
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bgqx3585372
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=; b=W1I6Ser/mCJ7p0LE
	2gwcnIA0oX2wkHhdL3llgsuekAWnDSMdh2t+xCYA5d/8mZQLlHnK9cq1rUpwIEEU
	ImlwVY2kPASGu6iYRN+tPHPpDmj7e5f/l4tT/MIy3CqGlXensPwVSgSDjy52EofB
	Wm7VcA5B5ZvuPqs8cHCPOTfProRNjjyqvxq7XBkiZ3irJOkTMC0uu/aU/CQe2u95
	RfQrZdGcz1sYX0NFDyYO78paDl3tePmNcpnSSO1BNHmpCacmM2iVEJr62gQaGoN3
	DjiDvnsI8zcCfiik72Ye8dNwu2ST/Y3pyxATvB0Hte93Uo53rDMAjoIy1CpvxIUd
	y49jhQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse74bw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:37:00 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0717e54b0so4028615ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489419; x=1798094219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=Mh1v0heiwmKrHFRZBPwEelgJ4UU3iWtKN2+1a3CUvOUgOPXH/4axyKqpMl35o6I/ko
         +eFQEcjw/oDcw5jOoufF3yYat44k21kec1SPAcnkTWD8ZQe0B+oYvTYJPST8jwtA2/WE
         3KXCj/0GmVzZOCjdnT47LcV6LjOeJr/Js/tgOzoxLQEiXyOz1XRczbnjfgajFfQRTeko
         zGVaiFjtTohNdIxFxFvfTU0/rCKW79qSwB9exNk/rDGPrZQR6xXJE3Cgl4sgCu3Ja2Fa
         q0HhAnQyfySWHyBFYqSY4yQTOliWUcHMb3/Lo2rc1bh+s3L4PuQL+OG4auuGwYRCT6Cm
         qH7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489419; x=1798094219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=ukIg57IM0kCC3QeZluXrYARotN/q0XhdR4ns4fUa5/NAhki6/CGckrCJ1WJosBML1c
         /o92qd0eeLd9eE33r59AujE0RSJ9n7lkB1tNiwi+r5GC72p8D6ScETXP1OMd9VULHhL/
         BGXxToWK+lO11EnqUQqvUfS7d60Pc0nuznBjtbptl9ZtpMvj9ZePW74gcHATkuS2hl4O
         tmM3zCL07slLwt+2+6qo195ZiYwSKbUydvgS3+BHdUeDImOsGuhKR+Z0RgSdu3/j3nKX
         yE1H6frLz5W6A18+FtS/sEUmeU5r/VCm+B1nINYAvd5pQ118P1uZ8osCBr+5EpA/jEQg
         NV/g==
X-Forwarded-Encrypted: i=1; AL+hErGdx2Tmb19IQOjxYlIwPPMmnEWQxsuXxFIbrQzQVnMLXe1P++qRGoYNZDoRJRwxgDMZS/ZkD++NYGOQVME=@vger.kernel.org
X-Gm-Message-State: AB4q+uFObIy4a+fMvZnfpFHp8VK5Pg4cdMX+yvDZWyHHjA0LctIXEf3l
	0jOCMza3yiD2RhTttZg/nh1fJdn+eoXvvIGfBd99nf885xMFM1ILoBM45D19xQ8Svv3vcQmIHIX
	jNMbICus481hYY3od/bu3qMd5FjRQkYu6PU8AYoOGtoyazV+n4SMWsNK0LXd5fJlGoGA=
X-Gm-Gg: AZFdTZd6CunCKzC61AFpIkdCOyG7FekSijvM2Z6XwlJxsUHNsk2O/AaoDedWsshcMV9
	uY8FjLVG09I+a+ZyPcq3rsJrsvi4cm6knKR0flItBfdSiUmWponhShIDjDhfQyvWsv3BXqCk7cU
	0cDh7zbLt4WfbQ2OdSCD3YmjVxJF96NfmIiwwZDrwNo/C9ELSM85KqQNCd0+vmHXTNSMTtfoUR8
	v9GNOJQk8Jk32Rd27qygKN4lcom7K0hgN9rd7Bfe7j1v9xD4WLg+mP6x4Lr2rxLjVIw0AMTglC1
	JSRic4zgjDgQTS0HYaliXNP83TJDBoja2hTvtx0Y8kpatJhpR9qeR+vEByDBVgw35hGvszBbozT
	N38pb4bOHD9WJymhUIbC/LqlfN/Zy2R+ue33aezk8IUjRXR4JBIJHKyMtxnf6wIXGALwMH9binQ
	s+4UwA4BDwdsA=
X-Received: by 2002:a17:902:ea09:b0:2f1:8e40:72bd with SMTP id d9443c01a7336-2f54926b2c0mr10553235ad.53.1797489418868;
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
X-Received: by 2002:a17:902:ea09:b0:2f1:8e40:72bd with SMTP id d9443c01a7336-2f54926b2c0mr10552945ad.53.1797489418367;
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:20 +0530
Subject: [PATCH v8 04/10] phy: qualcomm: qmp-combo: Ignore Type-C
 orientation for Glymur DP mode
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
Message-Id: <20261217-glymur-phy-v3-v8-4-404b959b4d03@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=2527;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=7KJulz2p/JqCOtwpDpVUAq+rwYAPQMh4IuAgsxDCUV0=;
 b=Y8ytyOpyXTlnvG0zwtbMTZr8fGFOBUfBT6qd1iXavQKE7HPRmxAqXi9cNmbWHXBu7yd15V70r
 rEiahMwqXrRCDNACwGjxg3rblHgdVqAzC6kSpRqqq+Y0kJfWoRWQ753
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX4T35fGru5hyW
 kieJF4+MYT3NCLIbQgNDR7gcrUDNRvyWBrZfs3GIzscDgYHIf44AeclMs+gMEqDFGht1hQ1g92J
 MPjp2j/LR6Id9dWP+bb78EZAyHisGog=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX/uaasrMnIyRf
 kXOHvJSKkTeIY9hT0ZgtfA/R+H+L1JK9NKphJ29PZj0AYSlXqL7OFNYyIN+XJfVjr0tdSLSRluo
 mS3F0v+ZCs8+K6JUwGgumzxJ8RvWE7V7O03abcmNDCptQc39RdVupIp6jLCzRoqTjZfwnBi0ztJ
 rXMyHrSh7i0YcHTwAJrs/9X6sV5P3KTOMUsmKiFDxH7m+As/2wbbqFgRApPvtaBU7E5lhDLGo5r
 u00zURVe7G7Opq20nu9ghb8NBDLntEZC7I70yn/+AcshX7WKJMaQmehzcZ1CBPEOw3Wc+FVnpRY
 RZZuOTwnXZzeo3wUrq6yBp03bYsD8l4oJ1OINoBPw39zBclLS/Dhk2IXCxk/cy+r2o6Zmuh7/93
 fIckSMWqNPj/uIyQ5VTT1KAzRXzC+SB0h3MGbNFohR4MB8O/npBEg4EUOtVSPCXl3bvx4cPycx2
 V2U1wBLvsQubYO1GxOQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b23830c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=I9iHhWb_IStLGF-kurEA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: rX2qGLLBLJtxpFQMB01KipUcG0cFQGT9
X-Proofpoint-GUID: rX2qGLLBLJtxpFQMB01KipUcG0cFQGT9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Glymur platforms use a fixed DP lane mapping and do not support DP PHY
mode reversal based on Type-C orientation. Add a configuration flag to
ignore reverse orientation during DP mode setup and enable it for Glymur,
ensuring that QSERDES_DP_PHY_MODE is always programmed with the
fix mode value (0x5c).

Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index a51e5d6fe832..916bf07e9aa8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2568,6 +2568,9 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* Set if DP mode configuration should ignore TypeC orientation */
+	bool dp_mode_ignore_reverse;
+
 	/* USB4 specifics */
 	const struct qmp_phy_init_tbl *usb4_serdes_tbl;
 	int usb4_serdes_tbl_num;
@@ -3432,6 +3435,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 
+	.dp_mode_ignore_reverse	= true,
+
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3625,6 +3630,7 @@ static void qmp_v3_configure_dp_tx(struct qmp_combo *qmp)
 static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 {
 	bool reverse = (qmp->orientation == TYPEC_ORIENTATION_REVERSE);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	u32 val;
 
@@ -3638,7 +3644,7 @@ static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 
 	writel(val, qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
-	if (reverse)
+	if (reverse && !cfg->dp_mode_ignore_reverse)
 		writel(0x4c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);
 	else
 		writel(0x5c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);

-- 
2.34.1

