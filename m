Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728029;
	b=YyNFRuFGp8cyLiCihHWpiS+mgMLup8HIlCU8cVNovGsGsreG42fClVleJewAiGsJA2Ad
	 /wbipzTcYBuq8h11bePLtcyyllcYI7GmzScxOiBFf2iBGQjNfJKKOzkyCWT+kcvBbU0G/
	 d/3hpd1D8CsELTEXjrXT3+xsKP25Haq5sypegeq+XBTpWJns0CywT4975CIc6jgrgz5we
	 3xDTOpwKGe2zdOR2BhwbOUJOkJl+AqNKmgbUrd5kILBV8vZ0/Mo4IvMADchiZmcKjMTat
	 K0VHdZLScpBlNkxt+jg2+VqA80k1WBBZmkvQ81H3GPEtyCN6lwRCAMKmooZeOl4PXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=;
	b=p9ooDu2/0sGY0TqgytWu24FBJBbS9S95L06jUN44qKMJZMc8lBp6R/il6ikZ3cinzdEt
	 H6fU1lNSRhpQi5lyFYZFkeGE7NYV0PoIj6O30d+6o3EAY9aKLjwoeRuKezoebw53zdkoI
	 8fZKa9wS/o0cWQg0Ayf/wlJAnHedAwt63iP2qtwOTI9w4tqzuhmIroqF2B9kiJjuJE2cl
	 wGmMMhzQntCFAuUViBtejNM4UNZTSLcxsx5oXnqzX0nlLtNybK70zyhYKCy2OAf+1FnvM
	 n6ero9T3K9HRCexzy2tcP9sEAXfFAaIVFSH8dsCGNacBolwHwoHB5ISJzKt3hum4DRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ms7uG8oi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJS3yBzN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3B1606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ms7uG8oi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJS3yBzN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G9Wk226286
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=; b=ms7uG8oi03KBKiVA
	PbjSCiOvrLsHf6Ue9lCawR/zJkAhCYcWqmgcLDimckx5w2zE0tNo0Vjg1p9Mqsmk
	SP1Qqup2O5Juz7wrM8XPBYH8pMRtES5pt/Y7k//iH/vhjeEa6OrjZyoRUp/YyP2W
	BK6dZLbixGngbzesEDOqJnR2OXjUj1hxzF87w0IRrbk+sP35yuzzaNx0EGydfFgI
	UGoNqjOqOtTaH7ky2hQjRJzwIoutA5XXT3Serp/yISkafOkVh64wSamC1gugLkBx
	MEhxt8ZjcdX9sZZEyJRViA9GA7QBPSFqgcIvPOi0tH/Izy1/UdKigtVgBHdRjcuL
	0TuTjA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygjx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495dd0f07eso894338385a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728027; x=1797332827; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=;
        b=CJS3yBzNiL9iGFp8bem020hOqUr+1UVmOAdPoLkhjhFpmf68cNcby+qsmdCphJBGaM
         prUkZNQotkY1UxqKj1n8pze9QbEuqXCXNEIAwTssWmLKs2PZsXLUTsrqYjX5xWvvBoK4
         exvL0FC8crvg0b5fMVmqJghDSqVrHgxoZ0J6TgvIE8kJOFln+DyBXBDU+OaG1wb/Zg5D
         c7naDuyMSS0N3GZYVW/jbuxPEv4moM145U4t5faaRC2W9V9oQFgx4AedSiLLII28EsCs
         Evk9WbE9TMUB5/4AO+q5rhSSaZjFSsZ3fGQIFlRPGI5CSRzbM0aQQxq4g/YwTdSZOX/W
         7yfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728027; x=1797332827;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=;
        b=xUNKFbUyWS9ckcE3oPFiRYjxfLdCQJnVNzu8XSeKTreiIFjY0V5lciNzQ0YLi7Xpf2
         CADZzT9w+r7vfuAav2GsJpiLnxXFsQn+6dcnbxPZjRoSvxIyGGn3S47t95UtQL6pMOW/
         PuHFudKFP0NHn7N3FdTPfjTVGIrim/fUhMNYMO1Yw5Kbhm024LV4aCgXMLxL0QXuHu86
         s5z+LXmALJlzksB8vXbSc53m5nt+aoMJsRJ5HfGH2gu5CFb2znAhCqTX3LTefpk54vNX
         92vxqpEwcYLRj/Ejc8v4gYs9LxPrmpsJX92woGSF1wHIfKHNWy4wLNA5LEGTDWXOd1bL
         oKgA==
X-Forwarded-Encrypted: i=1; AL+hErFygO7a3q9sP5OMMrDe5XnLTOENPqhcJ8mWgXfUpaTSeBm5JXyvJW6aOCNGJC40HcKcgI9uJ6UWpX9lYoI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NZyzMC1wR0i9W4Hz5xzMBW2SC9xhZ3p1//OzS+B8jB6lmjDPx
	wJsAvURL6jCNl2XDYiQHUzSw2rtYPn1uxMOkLIqHIZjuGA2PfI0HMLgOr+OkHSX+LocNgrHihcD
	GiABIcOWIMT0oH6x2y0huUC0njWBVk3/mjwvaq7xCdDuSramr5348Oz0AVLGR9xc0H3dVAlDWVL
	M=
X-Gm-Gg: AZFdTZfuBpVroTciUJQXWDgnqXIpODPVUeOkbCe+dgf/a33KF0bl6sxwqQh5YWMdePz
	dTy08AtOflHkhNmcz21XmzcyDbpr8R7xiXFEP4T8eWSotVZm1MTlAvCgT6GtP9hu86I0ZksWiWU
	wOfICOxus4rW4l13cD2epq6k0iSXUVFV8KWdzbsAN6QPFd1Tm5eSb4fv80pYjhry/RpeS54FOh0
	Q91aD0yfotImMq/ckDO/+2FZOeuvGOcdcMCHIRdfFWX2hVizWUoT3HjaJIDH60s0eJ9Z1drxgel
	3yB4fhFMaqxSjErFKlfIk7B+CbzjHi2yeIw6YD7xhZcIC+9U1WwaNP0AdzNwUUst62t8hQS6zN+
	rp9hcakdZ8RRc2j5D8FiSbF2wnsRqP44GXzaskrjz6lTSttPBo003uopwuSW7XZfv7ED6MZ5Zz6
	Rc7JAA3+qQR0bUq558OEX/wH/Y3LdLbuyzMpvd
X-Received: by 2002:a05:620a:4554:b0:94a:5241:41ff with SMTP id af79cd13be357-94a827b970fmr2038510185a.18.1796728026928;
        Tue, 08 Dec 2026 03:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:4554:b0:94a:5241:41ff with SMTP id af79cd13be357-94a827b970fmr2038501685a.18.1796728026190;
        Tue, 08 Dec 2026 03:07:06 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:05 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:40 +0800
Subject: [PATCH v10 16/31] drm/msm/dpu: add per-stream MST encoders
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
Message-Id: <20261208-msm-dp-mst-v10-16-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6047;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=LHFISln0XWlm2BWQrmbKHGmA5mT+j7f+tJmalHcWl5w=;
 b=bdJu1BrisfSK+EE5drIE9/E5hwoyHH7KoRqAf+BLukUcJEKLhSIfnv14PWwj8BS9eY/l83Ejf
 cIB6uPx7LXHBp31ihNJh0Q4Be6ivFDmNUjgr4lTyJsxWKPZabv0o1Tf
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+CdAtQJO6peb
 sO9N32oJ+Xg9OKf2B5S7vL4GolR8Q17J06R6eteRi4uO7WzfngqpanTEFZHx/wqKbFK43z+Rwi+
 SM/qMLJe5XErAwjVYP+ufIj93fa/JVdBm625PEesTb2AUHIOshZD/uqgp7CGm79GdRIONxeGlSt
 XY/+Z4Z9KRJdCyYW5LuAxxYJRfMYyNAIh+mUB5FTl+GmG6QtNRXm6WKndUiDhlE3LmnNJb0d40L
 B34bF8EQ+kkCyPTOR81rVzdxz7aZjdAtplR3hhYCCeHqfEYMWkn1i5n3Y1DsfYjM/5UqHEshF0y
 nenWaA8Poj6W/wkB0yCmJIynoYfqK4GDDXHq3/lTIqmy8xqJvOayjaF3WIH2JFS/DeRgl9r2CbD
 fO2zBeoS/jfSwBlWAroFU/FNOpLSc/yxmZnYSa3YQjG1TVcxOhEdp4pzbsGEN7E74rIHZ1yO6Js
 eICFDTk7bhfXHGUTBDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+2ue6MGMswvX
 R5vGl8rjBrqYRYRtB+xr4/IjzhY9/PO0wpBndov0lAZSYXxSaMyCwvSXMjg/x41rlBSwpSJcgRx
 jAs+Y85tKMUQ61TpS2np61Ao6DODm0o=
X-Proofpoint-GUID: -g-rWE977M4Ftlle1kvnBOSrTiDtjORG
X-Proofpoint-ORIG-GUID: -g-rWE977M4Ftlle1kvnBOSrTiDtjORG
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e4dc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=M5UlAMNw8M5HoqNq0W4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Unlike SST, where a DP controller is represented by a single encoder,
MST requires an encoder instance for each stream.

Create one DRM encoder per MST stream, associate it with a stream ID,
and initialize it with MST-specific encoder helper callbacks.

This establishes the per-stream encoder infrastructure required for DP
MST support.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 23 ++++++++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c     | 15 +++++++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.c         | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h         |  2 ++
 drivers/gpu/drm/msm/msm_drv.h               |  9 +++++++++
 5 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index a8dcc8c684eb..802cb62fc010 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -2742,6 +2742,24 @@ static const struct drm_encoder_helper_funcs dpu_encoder_helper_funcs = {
 	.atomic_enable = dpu_encoder_virt_atomic_enable,
 };
 
+static void dpu_encoder_mst_atomic_enable(struct drm_encoder *enc,
+				      struct drm_atomic_commit *state)
+{
+	dpu_encoder_virt_atomic_enable(enc, state);
+}
+
+static void dpu_encoder_mst_atomic_disable(struct drm_encoder *enc,
+				       struct drm_atomic_commit *state)
+{
+	dpu_encoder_virt_atomic_disable(enc, state);
+}
+
+static const struct drm_encoder_helper_funcs dpu_mst_encoder_helper_funcs = {
+	.atomic_mode_set = dpu_encoder_virt_atomic_mode_set,
+	.atomic_enable   = dpu_encoder_mst_atomic_enable,
+	.atomic_disable  = dpu_encoder_mst_atomic_disable,
+};
+
 static const struct drm_encoder_funcs dpu_encoder_funcs = {
 	.debugfs_init = dpu_encoder_debugfs_init,
 };
@@ -2767,7 +2785,10 @@ struct drm_encoder *dpu_encoder_init(struct drm_device *dev,
 	if (IS_ERR(dpu_enc))
 		return ERR_CAST(dpu_enc);
 
-	drm_encoder_helper_add(&dpu_enc->base, &dpu_encoder_helper_funcs);
+	if (drm_enc_mode == DRM_MODE_ENCODER_DPMST)
+		drm_encoder_helper_add(&dpu_enc->base, &dpu_mst_encoder_helper_funcs);
+	else
+		drm_encoder_helper_add(&dpu_enc->base, &dpu_encoder_helper_funcs);
 
 	spin_lock_init(&dpu_enc->enc_spinlock);
 	dpu_enc->enabled = false;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 554c61597a50..f8175319c2db 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -707,6 +707,21 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 				return rc;
 			}
 		}
+
+		for (int stream_id = 0; stream_cnt > 1 && stream_id < stream_cnt; stream_id++) {
+			info.stream_id = stream_id;
+			encoder = dpu_encoder_init(dev, DRM_MODE_ENCODER_DPMST, &info);
+			if (IS_ERR(encoder)) {
+				DPU_ERROR("encoder init failed for dp mst display\n");
+				return PTR_ERR(encoder);
+			}
+
+			rc = msm_dp_mst_attach_encoder(priv->kms->dp[i], stream_id, encoder);
+			if (rc) {
+				DPU_ERROR("dp_mst attach_encoder failed, rc = %d\n", rc);
+				return rc;
+			}
+		}
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 94f1382b09af..41ac73c38d20 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -147,6 +147,26 @@ static int msm_dp_mst_encoder_stream_id(struct msm_dp_mst *mst,
 	return -1;
 }
 
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+	struct msm_dp_panel *dp_panel;
+
+	dp_panel = msm_dp_display_get_panel(dp_display, stream_id);
+	if (!dp_panel) {
+		drm_err(dp_display->drm_dev,
+			"[MST] failed to allocate panel for stream %d\n", stream_id);
+		return -ENOMEM;
+	}
+
+	mst->mst_encoders[stream_id].enc = encoder;
+	mst->mst_encoders[stream_id].stream_id = stream_id;
+	mst->mst_encoders[stream_id].dp_panel = dp_panel;
+
+	return 0;
+}
+
 /* Whether @conn is an MST connector of @mst that is enabled in @state. */
 static bool msm_dp_mst_conn_enabled(struct drm_connector *conn,
 				    struct msm_dp_mst *mst,
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index d8fc04855f9d..1a4608e33092 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -9,6 +9,8 @@
 
 int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_dp_aux *drm_aux);
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 
 #endif /* _DP_MST_DRM_H_ */
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 5a82664d6a90..b4f4e8dd6114 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -360,6 +360,8 @@ bool msm_dp_wide_bus_available(const struct msm_dp *dp_display);
 int msm_dp_get_dt_stream_cnt(struct msm_dp *dp_display);
 int msm_dp_mst_register(struct msm_dp *dp_display, unsigned int max_streams);
 void msm_dp_mst_unregister(struct msm_dp *dp_display);
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder);
 
 #else
 static inline int __init msm_dp_register(void)
@@ -407,6 +409,13 @@ static inline void msm_dp_mst_unregister(struct msm_dp *dp_display)
 {
 }
 
+static inline int msm_dp_mst_attach_encoder(struct msm_dp *dp_display,
+					    unsigned int stream_id,
+					    struct drm_encoder *encoder)
+{
+	return -EINVAL;
+}
+
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP4

-- 
2.43.0

