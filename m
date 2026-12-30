Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655678;
	b=2gPYVbvu6VR9VpcGYxH6mBoaywxyv8HzGd7CxWQb4MiCJM2c6dWIg6gdSpekD/Z0qZch
	 fxyiA0rkUnrqA6NLt7wIcFaFcb0Ipixcyntxfn/XORwCBIcWHpD+EGHsaIkdl09WK7C/L
	 CWIAajm0000K1lzeqCD7YRe/8TqGq26i9j2PVjrzH5U9pHbdzHkx2/u8g1Qwhq+SM2DE8
	 9YHnbrPz7h0EIubVT2/bhuGrdRGIj3H+3LhZDVJEj+bJ4HP/lQGIIUkn3s9h4xvy/Wmce
	 h186s/MuplN5Asz+xPyiZdHZXrYgZOw527P9OJJqXfGTXhVCry/65pBSgk43M6IAY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=;
	b=4Ga7GHJtki66xCeyoDMd11hbfDLs1TCU7Ngl7sEc5rAXRtt8F5uQ2htPowqU1XBC8TCs
	 Wg8dCvPT3JloK+PeBFs8lNITNQoWUjXNIJKgrEIodo3gSSfIrX/8Rdqv3hGsLSNFYDEoz
	 fw/HBSYvkEZkQlTY1duo3lGlL4Dpf9XXasCKs5POS1re+yxhyGd4JZP7Fc1P1ulVTsoTO
	 MLAJrJzFQ1uXGSuiI5D13uwRfqfcokBAjT0wa3zQfLqZdaMuL5LXFIFggHJfxzvFn3q4x
	 ov560l0urRR/EbCBkPUY2UuJzgUliECImzVA3C7BtfNITdMDBXkzrJtjwf/sno3hdaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AgBtcQRi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GRfrt2tf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DE6606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DE6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AgBtcQRi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GRfrt2tf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQ3Ul3851913
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=; b=AgBtcQRiQ2LIPw6M
	ytr9FF9Pjxdt7sThrzq/UxrejZCvq44SvvBy66N/iiNWjvmLznXnNFceGfzK7a5/
	BlbDPfL9hbr8XASpw8f19DH4YzgU4GOIquqFXdLvnMG5kSPZ9h8nmiSIrzfHiNU3
	eTVNV6gtCblu7TxWEhlaI1IIH5wfjmOZ7BUdF/cI48w5u6qar6j1qI2YeO5MGYoX
	Wg4PMo9AsZNd0yo8fabBa/o2+Q52KR/Ow+0qC+jB5iXqlScwsuGl+6rjbbdxuDJ7
	EZjNPkeZzw4rekl/yVeXORxkXalFWr0uWrWpMma7EJSN3tom30WwlTqwfzykL3mE
	LevQyA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38n6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f59742e5d1so69248515ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655676; x=1799260476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=;
        b=GRfrt2tf/wBhRGwFmwJAXi73Vo/LrfHVO4HsW0ISfayaW1iXUDitxoTSrggwJoiCjV
         V0IBH+rlIpNJ38KNOQs2A3WWEK7vak16SFcNaCDJPhaW0Esbyf35VujWQ1g0cgpJkzor
         4OGoZl3ozKmlqAvRTsG/8/7NuYjL+CjI9aQLEIL8GBQrkpoiH4W1MDySqkQMnPTOjALU
         LchUYQaVhShR48sCimqm7XAYcP2gcj0m6wifAu53j/5CpUCP6Wo6/7sFu1W1VPoTpx2a
         03MZNIZS/YlXl1F7IH5e0SSbyaESmoOkBDkKP1HRaAr5FEzuLHrr65QC2YuoB/tQASxW
         6zmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655676; x=1799260476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=;
        b=26vsPg/9rQH6Vo5bxB3UKv0EpSCxbGJF6Aob9MSlJ7cDANJImlZjuCnv7ex8gHE68x
         0HY0OCCTr67keBOqh+Lqh3WXGWfQy5aSJ7bWIT2jKvWif0ci2OsBUE+c7rDP18rVHzR2
         nfYbt4rBsB2qb2V698sWf40S0VwnL6VtTuzzmgjle4pnWMOiWc5Do7Nh7o0QgrMJvQQd
         /ImwxUvvIDfm4UKVhUr/tP2MzrwDbOGYPqzUqju3M7VSEETXFbMDkSRrQZ+/+Vb6quQ5
         8f6Kgo2pnWtRX6W4SLiozrJm7mNjt3C+KDr/AVDVXZ5+Sf0Vllei1sr7f3baAQ1Idna8
         S69Q==
X-Forwarded-Encrypted: i=1; AL+hErGwgOpuIFrqN3ttBilDtcIF/ygKekLE1EUWmqO509/m7PXnh7Q1lIPeY3UyLHQlrI5Ku4T86al8cMm6s8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgNn0vUpNsHo8iq4+Ax7GT/vS+OLS/gtz1u2Ssw2AUFITOVhDp
	vVABUUgsQOsmtkUN+yBiqRxaAP3cYyO1c6FCq5pXbBzW9ScbqsI0tsP1TO1ot4c+Qp9tchRf7HX
	PQLYtRVWEZV2Ujdk9eEIIaC7dGUlhoYJSqpNp53UEK2E6csKf+szDOE/jeAMX46YR5uk=
X-Gm-Gg: AZFdTZfsQM6JzOeXV9igcO3WbmG+KiCpnE6oxgQ/+NgVy269/XF8z2jj7bOnrFoOwyu
	zlSmki/4pSGa70hufVj3klYmchk/79C1Ly3PNarN4Q7zQ8URBHd51livLEt3LSHeX/uqjXO/Tdb
	0HraYDK6VGF3WaRg8nen6uvCwWa1SETY6ttgzt4gGuUC5ev41oK/KXrr5hURbRM8jBIlEJa4Bx+
	u8V3VmcySoemrzrP1+tjZmFB3f0s4YjRCpjxmMysXYqnAe7gMBOYEB2IjNcTFPnUpldMTozutRG
	liWOSPSbcI9biZ7sFrjOoWmknujPjVafRwsAbsQ26FwndGJxguQFsXqbTW3yS6IJIqMVFspH031
	E0kBHAUuFhsVxPzLXiex2UA9dqq2jo+3JPB7vL9esiK7lfJoL0b5yX4zkJXuXT/4m9EmXbYJlbm
	FfBHgAbMsG+BznaVp/UWiW
X-Received: by 2002:a17:903:2285:b0:2f1:6bb:55e3 with SMTP id d9443c01a7336-2f7722ebb6cmr222564575ad.46.1798655675752;
        Wed, 30 Dec 2026 10:34:35 -0800 (PST)
X-Received: by 2002:a17:903:2285:b0:2f1:6bb:55e3 with SMTP id d9443c01a7336-2f7722ebb6cmr222564275ad.46.1798655675239;
        Wed, 30 Dec 2026 10:34:35 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:34 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:46 +0530
Subject: [PATCH v3 10/15] drm/msm/dpu: program DP DSC compressed interface
 timing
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-10-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=5776;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=FymtDEogMz4TMd1VTy4VutgF9Q9Fu5SGCXAGDZ+2cw4=;
 b=8K8eEiEr3nsETVIbN41eq4V5b9ZvKKSYvmQl4PA34nGc+OWVLJLPavL+S2wPQGibnuXRoFdew
 jljpW09DcifAvEBJooA1BCPjUzjedL1w9Akiz8pkalHZbcvpD5t8wm1
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b354ebc cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=V02tk8DqIKndp1TTvKsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXzXeRLyqqz1Rb
 mBdc3YZH8zY0t5JjKKKOp2M/lYNvKZrS4NNGCsVNZltIc4lcnTQwTjF61GFI+dplJKJs4EDtDND
 uvpzBBL4H9nE+q357se9Z+g+MdA/hOg=
X-Proofpoint-ORIG-GUID: 9vZfkzbIzp38LR_Z729yD8n25uFMAiv9
X-Proofpoint-GUID: 9vZfkzbIzp38LR_Z729yD8n25uFMAiv9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX045/0nlj7Ezl
 9kOp2o6zLPJBhWPCS5wJ0LSdBiFqs3Bdb/eadxt9INXTvmwAHktz1VPlYsaNb2Ptj9EN4KvBBxi
 582x+n8YdCt8eEnvWsRkaf2Pusdl5xLE/WiRBs+8MBlesd8IhCn4nuaGdB/wwJhd8zTUrS5N+ex
 81/Itt1gWEF/CBajuwMUsnG6GQJbVnMJX2yukxrXZIwDlsEWeIUBQksrlLMnBhuAuLgPLIBF5K1
 qbGuD8rt9NcEsJvg0bJt4bKbl0bSEgu1nbYyi20oKfVMuog7V6ykumd1Aj9CN0kUOIMso/dmWl6
 pHfNCW4wCQL0E1fkDhCb/RlDLqgkDmKmE+d6yaJJdmpbrTmxZe7uIEfldYd/CdCqZPsLSbso2d9
 EQhDZgdStlbpcedz30zA5hNkJUmBVSTLMcKTymUhHwWzf4HSymVKZZBtkNZHWlnCDR6vpljYGFE
 1U0XypkGcVZ6Hm4U86A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300071

Pass the selected compressed bytes per line and DTO tail clocks from the
encoder-owned DP configuration to the DPU interface timing block.

The values use different units. The data-valid window is derived from the
slice chunk size and count, then converted to interface clocks by the
wide-bus rule. The DTO tail is already in source wide-bus pixel clocks, so
add it to the width and back porch without byte conversion. Use the
adjusted width when calculating the horizontal total.

Enable DCE compression data-window programming for DP on supported DPU 7+
hardware. DP DSC has no border, so program the active-data window from the
same byte-derived value as the display-data window. This keeps both windows
consistent with the DP DTO count.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c          |  5 +++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h     |  1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c | 18 +++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c          | 12 +++++++-----
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 6b78f9e9763e..0862fe6f277c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -659,6 +659,11 @@ struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc)
 	return NULL;
 }
 
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc)
+{
+	return to_dpu_encoder_virt(drm_enc)->dp_dsc_extra_pclk;
+}
+
 void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
 				 struct msm_display_topology *topology,
 				 struct drm_atomic_commit *state,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
index 61b22d949454..845e456fed8f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
@@ -314,6 +314,7 @@ unsigned int dpu_encoder_helper_get_cwb_mask(struct dpu_encoder_phys *phys_enc);
 unsigned int dpu_encoder_helper_get_dsc(struct dpu_encoder_phys *phys_enc);
 
 struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc);
 
 u32 dpu_encoder_get_drm_fmt(struct dpu_encoder_phys *phys_enc);
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index 2ac517db50fc..32bc83488704 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
@@ -122,6 +122,22 @@ static void drm_mode_to_intf_timing_params(
 		timing->hsync_pulse_width = timing->hsync_pulse_width >> 1;
 	}
 
+	if (phys_enc->hw_intf->cap->type == INTF_DP && timing->compression_en) {
+		struct drm_dsc_config *dsc = dpu_encoder_get_dsc_config(phys_enc->parent);
+		u32 extra_pclk = dpu_encoder_get_dsc_extra_pclk(phys_enc->parent);
+
+		/*
+		 * The tail is in source wide-bus clocks, not compressed bytes.
+		 * Grow xres along with width so the active window covers the
+		 * tail, and borrow the same clocks from h_back_porch rather
+		 * than adding them so hsync_period stays at drm_mode->htotal / 2.
+		 */
+		timing->width += extra_pclk;
+		timing->xres += extra_pclk;
+		timing->h_back_porch -= min(timing->h_back_porch, extra_pclk);
+		timing->dce_bytes_per_line = msm_dsc_get_bytes_per_line(dsc);
+	}
+
 	/*
 	 * for DSI, if compression is enabled, then divide the horizonal active
 	 * timing parameters by compression ratio. bits of 3 components(R/G/B)
@@ -143,7 +159,7 @@ static void drm_mode_to_intf_timing_params(
 
 static u32 get_horizontal_total(const struct dpu_hw_intf_timing_params *timing)
 {
-	u32 active = timing->xres;
+	u32 active = timing->width;
 	u32 inactive =
 	    timing->h_back_porch + timing->h_front_porch +
 	    timing->hsync_pulse_width;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
index ac82b69aedf6..d9b4f37c27dc 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
@@ -185,10 +185,10 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 	 * For compressed stream, data validity window needs to be adjusted for
 	 * compression ratio and then further halved.
 	 *
-	 * For the compression mode in DP case, the p->width is already
-	 * adjusted in drm_mode_to_intf_timing_params().
+	 * DP horizontal timings are already in wide-bus clocks. Compressed
+	 * data still occupies only the byte-count window within that period.
 	 */
-	if (p->compression_en && !dp_intf) {
+	if (p->compression_en) {
 		if (p->wide_bus_en)
 			data_width = DIV_ROUND_UP(p->dce_bytes_per_line, 6);
 		else
@@ -197,8 +197,7 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 		data_width = p->width >> 1;
 	}
 
-	/* TODO: handle DSC+DP case, we only handle DSC+DSI case so far */
-	if (p->compression_en && !dp_intf &&
+	if (p->compression_en &&
 	    intf->mdss_ver->core_major_ver >= 7)
 		intf_cfg2 |= INTF_CFG2_DCE_DATA_COMPRESS;
 
@@ -219,6 +218,9 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 
 		active_hctl = (active_h_end << 16) | active_h_start;
 		display_hctl = active_hctl;
+		/* DP DSC has no border; both data windows carry the DTO count. */
+		if (p->compression_en)
+			active_data_hctl = display_data_hctl;
 
 		intf_cfg |= INTF_CFG_ACTIVE_H_EN | INTF_CFG_ACTIVE_V_EN;
 	}

-- 
2.34.1

