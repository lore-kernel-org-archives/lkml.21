Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533391;
	b=uL7JDnAuqBrYdgho9fGzmTp6AxSYX7j3w7GZxf+7g8ig6/+vkfSsKorDjylHUPa5b6I3
	 Vu7jlDJ3fqfwEh5HWPD0IrtphqT1BstF6qeSsdybHlZVtc8e8qWwzTXYgH9FOQOQEy6mi
	 OuNYtGfKPvy18sZL3epJeJ+8Ic/oUC44IHIfutosNqMIpwoDMsK76c7+Um3SsoZ8B/Eur
	 JwfM984Cuh/A7m3hVAYhnBfgDkSeMEDVyG1J4pz2y92xeudVNPnLtObU/lCCYTTPsXmX7
	 yoTyAjdRgqyNovLb8DVcFyzxM1yEuQ6yaNprGZpBOgmvocEG+VL7xPPgpNxn9m5rzOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bB6BI9RAI5dRwue+UTu89ShECAPmkGnH3zfPnhAiZIY=;
	b=WP5t7nYihziPynOdmU5YkfYYrLnwNY6SMiwBe3gTo5XLZOqkdNAdgSCxc2fwKYWaBZkI
	 JWIvnUIHpoEVWnDkNLNPxoWrCd3BHBVj6O8vVqrzAlZ12vBbHdArGOCKHjT3XA60xVSzo
	 uuLOy3Vth/66Yzgv7GPai4nLv3WDwfseGGP6C1Wo/NqgUE9ceLE5S8EPzQspgejWX4CR0
	 9V2npK6t3ta4MYP4quF171Ss4MEK2+wTxlSGXEYxP/hVXSQ9euWTxACYlwUd2uC9tIK8V
	 thjlsGC9k/AUFtYz01yQr0otjc9YXnbPKJaDRP9XZLY/ocWQxUr3LiBrF0tf47NsKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouEP0QQE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvNuotkY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B0C606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B0C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouEP0QQE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvNuotkY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Vgb2713775
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bB6BI9RAI5d
	Rwue+UTu89ShECAPmkGnH3zfPnhAiZIY=; b=ouEP0QQEUTOlOdZLpbELkVVSsyW
	CXbs9b3opKRyZcwRwQBAQINSeBzcXswP5YQGK4Mimg9oxPujN5tpMMZzAXeeS/JK
	mBBiWf8qGdC8ZV8yTy64b4vJVLkwGlLpwz0FZrGVP2wpqcKInlJfRFGIY28G2ZQm
	o1Q9RHO16t81Hqu9tP/kPOewoHGiciat7OiFxMbwBqQoPJroQ5UPM0HKqZ24Rq04
	orsDmqdJWi9M2ZBM2cRaNP/eTxeTOYMlOVq9c9QLYTdTh7COyGKCDUjP5KXkoZGw
	uAGnWGy0cjSny5vKETRM2r9EhRoKRfPlVSQi6nw1eLE7K4rhTPHFnNfOWcg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu6k9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:49:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20dc236b7so9735255ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533388; x=1798138188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bB6BI9RAI5dRwue+UTu89ShECAPmkGnH3zfPnhAiZIY=;
        b=EvNuotkYZmp8HCmdtXn4+RGq0zqruLXI3O2ec/U5YqUpm95FJgPyPdJ543RyJB3YWa
         9+phxOSEQDyJDtgvOXFxQ8k2I2DcOulpEXk+8kcSGxWlvi+IEKK+4sk1UwWmpOG7zPM4
         S1/0l3EmXxYzrH0KrA9WDh1DYHT8Z11UYVTUUqvbGJzKNoZmjExiE3qoX2YV2iBts3KQ
         y+p0FqWWBVTJ5Ef8VXnWsG76c3V/SmNQBkkstE8Z0V0MQFREnjQhAymQomk15xsX2eIh
         +ki03OM+qjcsY5Wpr0scid6/m/WKAredvm5ApGQfaMP/PtxlJVXZAGHUfozBr7VwiJhz
         oTkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533388; x=1798138188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bB6BI9RAI5dRwue+UTu89ShECAPmkGnH3zfPnhAiZIY=;
        b=U8i/cNgQBhxgTmfebyOUgJM5S7KBX03efKDjiCfRP/75y0GENnTsKfgGzBDXUU96Lf
         jtQkkt39MfH7BVHACl1Q9yIe2lDqeovO+mH0WCrekDkFARiFJnQZ5dxh8C2pqZrP2Mrq
         VFmtF03SKuQRoz6kQUkRVFX/vyUrzbVJNN4VuAnKLx4Brr1CaxFY5dfgBhbbpHLa+1/f
         k+/kJsWqoYylRYQevN++4bwQNdgywUILZV9nTZkcW3zn9z/A1MacwpVprWmsR7XptUed
         lJRr+7iOQf+5o6oktslFVrgbSxtM9LueZfS8h2iyPA8och5t0mz2jtLz3vz/QfazBA9I
         zB/g==
X-Forwarded-Encrypted: i=1; AL+hErHgUUHgL2BTT9SduPnBHhzRnjuXhoAHwEPl7FWmcOte5ec0Br3PxGyfLg22erELqFfGRWrtMkAcWaql7V8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFaIN8C39MC/1a3/Mea7kSK6hvByEulaXOM95y4uH94PDvDu/S
	Y8ud1t+UwCw9DrHGaRSMt9Tfrz8Y38JuhOJ+eJT2curczqnMAT9WY9YbSqzBlS8isDAUfw5Yc3L
	9PJehUDKjnspfj0l1NGs4LbuCkVa79YOSVL6DTEw4/Yg8j/ch32gv8Hscel671wq45M4=
X-Gm-Gg: AZFdTZdOorXV0fqcfML0lDqnGJQIsKD05Obu2oxwVjDFrR8UrbTUjmRlRzXhiqX4El7
	KPoQMNUGqWSIEH2o7NeEFntQfgmd5uRMOV5O/pOhmHIpr1fG9k3joMU+M/g22WIFl0keIHY9cqn
	8aUaPDUPSqt6ZLyL1DMlY3wl0qf7AVeTZU4+AlPgB313dphEesrQdKKA6mCDizNJ9HI/Dn/2YGG
	dZPA+bx3tg73yDbDFQ1FVaqr08p3JpK62qNhKswNRUf+BoTRK3UND7TllmjlKYdtvhyypmEm+pq
	oi+SBnYAP170JS+g4xiPiRjn4kGJjLxkYB0JfhQqPppjOdL00lO5d7M+avwWqBKfBUFMpP8pxTT
	bU1/MfBmv4j9/eGPDxOqTF0O+b7VzAE/iP1baQpK94Fb40ljD2cwGI6qitp/z0zcLoloZDLIgNf
	+Hx3yf5WUZNDjC
X-Received: by 2002:a17:903:2a8e:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f54871f14cmr24253445ad.0.1797533388416;
        Thu, 17 Dec 2026 10:49:48 -0800 (PST)
X-Received: by 2002:a17:903:2a8e:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f54871f14cmr24253245ad.0.1797533387895;
        Thu, 17 Dec 2026 10:49:47 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:47 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 27/36] media: qcom: av1e: Add crop and frame rate setting
Date: Fri, 18 Dec 2026 00:16:15 +0530
Message-ID: <20261217184700.2460913-28-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242ecd cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=quTAxaJA8hW8urJSp8AA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: S2n12lALSBcIosaR5enRxRu0TMveS1Pa
X-Proofpoint-GUID: S2n12lALSBcIosaR5enRxRu0TMveS1Pa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX13P7LmB0HZxL
 b3gGRLvjjF9FXnGXDbqVkiTGoS5GewmhBLaCPYiw4obgnnjM7N9oDeVODMVsML+K+KyGJTxK1pa
 4aoXtFlPNcaj5qFASvmd5N1B2hmZ/3xbRzEGbJAy7WUovm93atKlCPvt565p73GUEuv6pxdRXCi
 hIwIx3kqfD+LLFf982HUlGwLiShv/6Ip8vmwrnoBtTjdqKuuTlpvIMUF4AE7qSeayzHC9ZOM52B
 Ul74Hfwy4cB7nljCMQGLzfxsiJWWriI2tDTkVA3iTvS9LKTKoKthzqheJbjuZLNA+2i5dwwkKCQ
 9NZkQ476T/NE1C0FJMpjGp+xnb2ig8XglPGdiobkJKIhHEII18EyrygOvv098MeSOHZ8omVUz+Z
 cMiRXSoBbO0T1xLpLwcPqAABEzTmiIYl2nilajyFSOJFC8MfHKsMqwfDYj3KlkLF0DF4xv+tOTS
 iICaROj/eWWqzGadJbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX6yHnvCIDAL3z
 22NPIP2n5ckquoGtVELCGQqg9HIGD7lwSPYpX1ls+F8qRKOW3A+VDI7XYQDrVdimGRLArXuU0qY
 ACdtoI9VTF+ucHTHCsxwlU9Vj9mb15E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Support VIDIOC_G/S_SELECTION on the OUTPUT queue for the crop rectangle,
which is what gets encoded inside the source frame, and VIDIOC_G/S_PARM
for the frame rate. Both are sent to the firmware when the session is
configured on STREAMON. A frame rate set while streaming goes to the
firmware with the next frame as HFI_PROP_FRAME_RATE. S_PARM reports
back the rate the firmware gets, from 1 fps up to the firmware limit.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_vidc.c | 124 +++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index 551cd35a989f..c52ed5774292 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -1466,6 +1466,126 @@ static int av1e_s_fmt_vid_cap(struct file *filp, void *fh, struct v4l2_format *f
 	return ret;
 }
 
+static int av1e_g_selection(struct file *filp, void *fh, struct v4l2_selection *s)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+
+	if (s->type != V4L2_BUF_TYPE_VIDEO_OUTPUT)
+		return -EINVAL;
+
+	mutex_lock(&inst->lock);
+	switch (s->target) {
+	case V4L2_SEL_TGT_CROP:
+		s->r = inst->crop;
+		break;
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+		s->r.left = 0;
+		s->r.top = 0;
+		s->r.width = inst->in_width;
+		s->r.height = inst->in_height;
+		break;
+	default:
+		mutex_unlock(&inst->lock);
+		return -EINVAL;
+	}
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
+static int av1e_s_selection(struct file *filp, void *fh, struct v4l2_selection *s)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	u32 min_w, max_w, min_h, max_h;
+	int ret = 0;
+
+	if (s->type != V4L2_BUF_TYPE_VIDEO_OUTPUT || s->target != V4L2_SEL_TGT_CROP)
+		return -EINVAL;
+
+	av1e_dim_limits(inst->core, &min_w, &max_w, &min_h, &max_h);
+
+	mutex_lock(&inst->lock);
+	/* The crop sets the CAPTURE size, as S_FMT it waits for the CAPTURE buffers to go */
+	if (vb2_is_streaming(v4l2_m2m_get_src_vq(inst->fh.m2m_ctx)) ||
+	    vb2_is_busy(v4l2_m2m_get_dst_vq(inst->fh.m2m_ctx))) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
+	/* The FW encodes from the top left corner of the input */
+	s->r.left = 0;
+	s->r.top = 0;
+	/* Clamp first, ALIGN() of a huge size wraps. The input size is even */
+	s->r.width = ALIGN(clamp(s->r.width, min(min_w, inst->in_width), inst->in_width), 2);
+	s->r.height = ALIGN(clamp(s->r.height, min(min_h, inst->in_height), inst->in_height), 2);
+	inst->crop = s->r;
+	inst->fmt_dst.width = s->r.width;
+	inst->fmt_dst.height = s->r.height;
+unlock:
+	mutex_unlock(&inst->lock);
+
+	return ret;
+}
+
+static int av1e_g_parm(struct file *filp, void *fh, struct v4l2_streamparm *a)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+
+	if (a->type != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return -EINVAL;
+
+	mutex_lock(&inst->lock);
+	a->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
+	a->parm.output.timeperframe = inst->timeperframe;
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
+static int av1e_s_parm(struct file *filp, void *fh, struct v4l2_streamparm *a)
+{
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	struct v4l2_fract *tpf = &a->parm.output.timeperframe;
+	u32 max_q16 = inst->core->caps.max_frame_rate;
+	unsigned long flags;
+	u32 q16;
+
+	if (a->type != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return -EINVAL;
+
+	if (!tpf->numerator || !tpf->denominator) {
+		tpf->numerator = 1;
+		tpf->denominator = AV1E_DEF_FPS;
+	}
+
+	/* Report back the rate the FW gets, 1 fps up to the FW limit */
+	q16 = av1e_fps_q16(tpf);
+	if (q16 < 1 << 16) {
+		tpf->numerator = 1;
+		tpf->denominator = 1;
+		q16 = 1 << 16;
+	} else if (max_q16 && q16 > max_q16) {
+		tpf->numerator = 1 << 16;
+		tpf->denominator = max_q16;
+		q16 = max_q16;
+	}
+
+	mutex_lock(&inst->lock);
+	inst->timeperframe = *tpf;
+	a->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
+
+	spin_lock_irqsave(&inst->buf_lock, flags);
+	if (inst->started) {
+		inst->dyn.frame_rate = q16;
+		inst->dyn.frame_rate_chng = true;
+	}
+	spin_unlock_irqrestore(&inst->buf_lock, flags);
+	mutex_unlock(&inst->lock);
+
+	return 0;
+}
+
 static int av1e_enum_framesizes(struct file *filp, void *fh, struct v4l2_frmsizeenum *fsize)
 {
 	struct av1e_inst *inst = av1e_file_to_inst(filp);
@@ -1666,6 +1786,10 @@ const struct v4l2_ioctl_ops av1e_v4l2_ioctl_ops_enc = {
 	.vidioc_try_fmt_vid_cap_mplane = av1e_try_fmt_vid_cap,
 	.vidioc_s_fmt_vid_out_mplane = av1e_s_fmt_vid_out,
 	.vidioc_s_fmt_vid_cap_mplane = av1e_s_fmt_vid_cap,
+	.vidioc_g_selection = av1e_g_selection,
+	.vidioc_s_selection = av1e_s_selection,
+	.vidioc_g_parm = av1e_g_parm,
+	.vidioc_s_parm = av1e_s_parm,
 	.vidioc_enum_framesizes = av1e_enum_framesizes,
 	.vidioc_reqbufs = v4l2_m2m_ioctl_reqbufs,
 	.vidioc_querybuf = v4l2_m2m_ioctl_querybuf,
-- 
2.43.0

