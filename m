Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408732;
	b=Vp+OjpPvRfjbB/c1rAJy4JppfEy7dtlUs2sVP8gkLxh1xHs2bnPHR1ldl0VNUp/fBR/6
	 THFJfS9rBUXPDC/Pg3faHtKyKJg3o2zLajiG4erLDw4vtRciWETGKeHCJx3fJrpgzJsaC
	 wi+wszppOST6FQ0CdjLHjdE8TDor0p44BAPzMN+wzxmFSR85jX6ImFEPiSK5ivWeaNHZY
	 tjoSpfpqZqLs/62utvqr7+11BqlRkWnJJeLrH26HlhpKfb5NJR7d3BLBWnJxaSEUMxrft
	 KUWHWI9E+Rd/tvPfsKH4I6B4LznLBw4cznjrUg6VxgRJL2dBST8gEemWqecFvS7Oagg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IC8FhbTguYEFWAlzLZrqKAmWFuNRyeLXIRC1tMFQwlg=;
	b=UeVcF1coOA7hj5ZLFBG1qODUOADlHdLG2L/Ji7HuCC4TB1ONtk8hmJz2sdP/0pxzlr4A
	 ORDFzDs7V3yimOpxIgEB111RhfY4ImrlQFimgYptpBQ042PC5SKr+P30p3JBnUAuFRUj1
	 nWEF8CzG0Beju2BUPeS8IBAcebvUJYBVN4Bnyk4iL1xDlbAgnsrR7LWT1yxPrwveMYylz
	 XGq5e2yMrVu63+Tt2HCHwk6XKdTce2PhhH2SAjzTxGykHXPNtl3SgHHnzyCjMm40FCDpQ
	 rQOGikHa1brYgsgojG77o5CkGRsxsItIIO/slU1o79I7L3RSitLnDj6BG7LHG7tKo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwkaDAPI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZiFJleiG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A715606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A715606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwkaDAPI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZiFJleiG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6qL4245737
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 18:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IC8FhbTguYEFWAlzLZrqKAmWFuNRyeLXIRC1tMFQwlg=; b=lwkaDAPIrnW6iere
	U2NgYLfQ3eXt1kZHcBY/dN2vCD3BddyKuayesljAy8F/HHEDum2oBwVkb863F4+M
	FlxJFZEcOGROZTm7U9DESWhC8KMchNlj12p2OR2L1lZQQSsRaJu/1UV2Us5i/tLr
	4Otx4yT2xDMmNpAynvr9hABAXHYpFV6YLRNMvmmHQ5U9UziX+hcLmtfV61LSHVZZ
	lrYojpjuOtkfFNR/VIiPdtAVipAOIBY3OsOxB7SWmv6WKu34otkXearsFoaFH/Wa
	d3fn9oCBB/kBTnKO5obK0TrIksM/HLhkFfzq557qO424XV2WcUxY0nrqeGH5zuRh
	j5IjyQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s2gm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 18:25:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f20addba1so189930785a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408731; x=1797013531; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IC8FhbTguYEFWAlzLZrqKAmWFuNRyeLXIRC1tMFQwlg=;
        b=ZiFJleiG8udBelgzDyBXr1O30sO93LLWWn5y/oSMMoBxXjgQHZNv1dYb5xlRGqntxc
         LH7rmAnrpm6fHH58OUBEQ9sRD8h5S9vJpbugMVC60thpdiTOqBvsIkvLenZRC7I+5QLu
         wd6yFh7D3y30sg/k5P+WUeLr7UlRHGLN2Fpzp7nJC0++cMb14lxSAE9ljLzniyv6YAg0
         gFr61xbhK9PLjSMV6/dGOtRcNWY3F5i9515ODmAG1wS8n6YQ6Br6u5QGc42xBc+reGxS
         Su4wecQhty7vif/8du6VcCvC/Y4h+GX3IIPddLUFYE379suTIm0wmJFqC8aQe4fmk87y
         h9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408731; x=1797013531;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IC8FhbTguYEFWAlzLZrqKAmWFuNRyeLXIRC1tMFQwlg=;
        b=c0d+tFOMrOM6J9lT/PGba5Epj5MRDTuQK4Cgg3wHL+tu1LJ3c4LATi9meOixSdGav2
         QyJup14JDEjbWpUbrugBSutdvY980gMKPZuR+jM2YUGG6DEDeYLl0TrIJ9r4/cgSYBI+
         NzY/uJswuaxWqGqkRPjSHjpmI50Hl4yv4zJL0Mz6uG/GAPktZVDrPMxukDbBhaUBl3ZM
         QHgzFZhOT14LmLvxnKaRuOkVL2jzdanTWv1DVaEdllSspTD334DDiG1NteyV0x6gMIO5
         eZPxYy+N2RDDdF58qNE6EMpvDtJDcIuz1hik30VDnkVzI9Xf6WU1quJyaomnMIx9+IbK
         XPKg==
X-Forwarded-Encrypted: i=1; AL+hErEOXEmGiHv3R2pKRBPd7AgHvY6FEZqXL61QIWq9zCwSL2U87xZVyUQf9EGbK03abf7LQo/LoSsNGBIoEGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/l7K5fL3R33WCZklYliVThkb98zRJdFUUbQo7DIy70PRLTqlBv
	wjvU8DtIKjNwlA7OlLhxe2esZkh8hWEc3LTRT2nGEHzu4YKVHJMerrcRvwOSYrwmCv9C36z09Uy
	MhjgjImB9m25hT0JB046DvEg2mVf+CsF6qsMOASmaGDhZUKUCSyUYE8zO5pU+ocPNR/E=
X-Gm-Gg: AZFdTZfeYWKotGtNpRd9HMqLNGII5ZGOp+DbVUYtNx6VOCi45MtMcfQWpLuWJqql3OJ
	V3vyEZKIMHiSbV2Fwj7pjI1DgnQPmLb1It88hS/HSYQ/LFYHcgheSM+RmB2S5pTbNYAbwJ9v3/Y
	sNIYx7ptV8QfQ96DYotBbpHClm3tFqFuyJ0Jmt6RuKr7UazYcguOOQ95gt+10USzQs9q6mmtnjp
	1rvyTPz/JjtHyBkaCdlW4zvoE0NUIfDna4nhEbspv+2edAVzk5T/UaOO5L5V1xoWVt0oKGogdlr
	V/KKASfdI/IK0iCsauxfsxykAjT5ygwzz7aijuYmuIFMrDLCKa7RP0A0vKSRmFpv8N8n8t8Yh00
	3CulDnkiCwgzVbcLrHFsS0QEpFdT5vF5lKWI0cXafnsPjKyXPm8d6vfJci+qHLOQph59Cv3WDtl
	MctrsrYCwmGx8s4JM/wE3tfpgREPvFuUyhwysTODxgg1TiJr8fZfb2lfvQxSfCww==
X-Received: by 2002:a05:620a:130f:b0:949:7b40:5678 with SMTP id af79cd13be357-94a82ae8372mr440191485a.53.1796408730571;
        Fri, 04 Dec 2026 10:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:130f:b0:949:7b40:5678 with SMTP id af79cd13be357-94a82ae8372mr440185485a.53.1796408730005;
        Fri, 04 Dec 2026 10:25:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:52 +0200
Subject: [PATCH v2 11/13] media: iris: move the encode format list into the
 firmware data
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
Message-Id: <20261204-iris-vp8-v2-11-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7190;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wjnFGnh5QlW2VeWPDXboc4yfvHVy40UehKCfHmYGwHM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwV3IbbHSKWOpoFoTdDyMyYfQRHjUOTfX0T+7
 4WnhaIbLUiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFdwAKCRCLPIo+Aiko
 1Vd1CACxbh7whl/LDhsdM6zALGrsXtDl/CWqjB9hq8GpxECyi4ErgzMTHlIzihleGwDjQlqn1PD
 H/XUieMGQHGecmBPkVyjdiLvrr7VUqNs7gFAvj/PPNHKogtMtsErlltCwa3M8vuEtJIILONgJN/
 Tv8ZXvRKma1P6PuialprkgH32SfM4vpFrsYHQwpCCQdLQFOO7A4Eg2wHjBXY5tpQ1sjBqC/lpf3
 sIrmIregJ5oAfFPDWtIB5dwO4TbQmE/gPMCHwWqsxKBGkooRI3lDaYxaLynTey87q5oX6T2ONY4
 dPhsnSpj84hptA82NVvcXX9MbYYLqLhoHP4FvDM9hdPOKbUf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX62ud+AZWD16m
 BtF2vIrTFrpauGH8Y1yzpkRWZnuCn2gbVEouIsp2na9iF0nx2ox9ufpQjWa3i/SxOaJWP0I+Ad/
 Cvw9MoaXS2/qKkoeW9Oe7hMvvw9ob82dlZx6ThuMVHP3EOYKCWpCcj5lS1QCni4ZXybjIJw3bkk
 MpMifBxRRwIoLycXUMhVVURQEyXsyGmq4wHiaj17gJl9gX+CEP0hhJH/GIudG/SYP5983OB30z1
 RxdEpJBo2rux38/Bbiaj7WtgYCtbJ3XHSgesOUUpAAy33vjcY5uBIAvF1Kv4sFOeZNb89VJsCVU
 weAiKiQ4PSx4nsnnAI3cJwEg+pXvi5969+pClBTI7i+Hy3TjHSo+XJ/ub109k7nkVsXhTpIGQs1
 3bPLphr7jBkTJsZw3ajMD3GiPG4FS++7iH4tJPWF7QTde2tncdpqJOR77GlL83eAsRh76ZJvWJg
 Bn5yCYPiePR1lcj8U/w==
X-Proofpoint-ORIG-GUID: _BujXxz9CslaIAHdfrk5gfyeGixdbyef
X-Proofpoint-GUID: _BujXxz9CslaIAHdfrk5gfyeGixdbyef
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b13059b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=HL6VEwRMo4r7e0D8wfkA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX9JWvyZC5BJwd
 215O5BAr/nj9pgr0AN2OOWmD0sdkRSl7KUdMQYuvAnivfnq1QKeDzSptUgb/u22MSVDi6vbk6XA
 OQO93WWvr+JBaQXEB0bFKTb+pKZvLLc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

Like the decode format list, the set of supported encode formats depends
on the firmware generation, but it was kept in the encoder's built-in
iris_venc_formats_cap[] array. A single static array cannot describe the
different format sets the same SoC exposes depending on which firmware it
booted.

Move the encode format list into struct iris_firmware_data next to the
decode list, and drop the static iris_venc_formats_cap[] array. Each
firmware data instance now carries the exact set of encode formats its
generation supports, so the formats advertised to userspace always match
the running firmware.

No functional change: every SoC advertises the same encode formats as
before.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c        |  9 +++++++++
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c        | 13 +++++++++++++
 drivers/media/platform/qcom/iris/iris_platform_common.h | 12 +++++++-----
 drivers/media/platform/qcom/iris/iris_venc.c            | 13 ++++---------
 4 files changed, 33 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 613ca0497716..d3f579f43153 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -467,6 +467,11 @@ static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
 	V4L2_PIX_FMT_VP9,
 };
 
+static const u32 iris_hfi_gen1_enc_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+};
+
 const struct iris_firmware_data iris_hfi_gen1_data = {
 	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
 
@@ -477,6 +482,8 @@ const struct iris_firmware_data iris_hfi_gen1_data = {
 
 	.dec_fmts = iris_hfi_gen1_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
+	.enc_fmts = iris_hfi_gen1_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
@@ -884,6 +891,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 
 	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
+	.enc_fmts = iris_hfi_gen1_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 539e5352763d..604f172797a9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -2126,6 +2126,11 @@ static const u32 iris_hfi_gen2_vpu2_dec_fmts[] = {
 	V4L2_PIX_FMT_VP9,
 };
 
+static const u32 iris_hfi_gen2_enc_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+};
+
 const struct iris_firmware_data iris_hfi_gen2_data = {
 	.init_hfi_ops = iris_hfi_gen2_sys_ops_init,
 
@@ -2138,6 +2143,8 @@ const struct iris_firmware_data iris_hfi_gen2_data = {
 
 	.dec_fmts = iris_hfi_gen2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -2207,6 +2214,8 @@ const struct iris_firmware_data iris_hfi_milos_data = {
 
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -2274,6 +2283,8 @@ const struct iris_firmware_data iris_hfi_gen2_vpu2_data = {
 
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -3165,6 +3176,8 @@ const struct iris_firmware_data iris_hfi_gen2_ar50lt_data = {
 	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen2_ar50lt_enc),
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
 	.dec_input_config_params_default_size =
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 5709f6dc2996..a949feb6202f 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -283,14 +283,16 @@ struct iris_firmware_data {
 	u32 inst_fw_caps_enc_size;
 
 	/*
-	 * List of coded formats supported by this firmware generation, used to
-	 * advertise decode (bitstream) formats to userspace. This lives in the
-	 * firmware data because a single SoC can boot either firmware
-	 * generation, and some codecs (e.g. VP8, MPEG2, AV1) are only supported
-	 * by one generation.
+	 * Lists of coded formats supported by this firmware generation, used
+	 * to advertise decode (bitstream) and encode (capture) formats to
+	 * userspace. These live in the firmware data because a single SoC can
+	 * boot either firmware generation, and some codecs (e.g. VP8, MPEG2,
+	 * AV1) are only supported by one generation.
 	 */
 	const u32 *dec_fmts;
 	unsigned int dec_fmts_size;
+	const u32 *enc_fmts;
+	unsigned int enc_fmts_size;
 
 	const u32 *dec_input_config_params_default;
 	unsigned int dec_input_config_params_default_size;
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122..91749e580d5b 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -80,11 +80,6 @@ int iris_venc_inst_init(struct iris_inst *inst)
 	return iris_ctrls_init(inst);
 }
 
-static const u32 iris_venc_formats_cap[] = {
-	V4L2_PIX_FMT_H264,
-	V4L2_PIX_FMT_HEVC,
-};
-
 static const u32 iris_venc_formats_out[] = {
 	V4L2_PIX_FMT_NV12,
 	V4L2_PIX_FMT_QC08C,
@@ -111,8 +106,8 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 		}
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt = iris_venc_formats_cap;
-		size = ARRAY_SIZE(iris_venc_formats_cap);
+		fmt = inst->core->iris_firmware_data->enc_fmts;
+		size = inst->core->iris_firmware_data->enc_fmts_size;
 		break;
 	default:
 		return false;
@@ -143,8 +138,8 @@ static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
 		}
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt = iris_venc_formats_cap;
-		size = ARRAY_SIZE(iris_venc_formats_cap);
+		fmt = inst->core->iris_firmware_data->enc_fmts;
+		size = inst->core->iris_firmware_data->enc_fmts_size;
 		break;
 	default:
 		return 0;

-- 
2.47.3

