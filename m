Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908766;
	b=RtJWS8xyvP7JKfGodBDrKR+cYdvAYXDvQ/fHV6/wZ0VkKkOygd+lH2JSM29P7PH6M5bP
	 nYwfJlhJ5t+7iK2TVxD6RULHOTbbhOZJ3qtcH6UW8Ta3qRAFD6lzrdELuB5JERTSM9dzs
	 6ZRxx2IelGQlgs8SRrTjmwxwC35XXONX8pxE8xlWBJNwy/zCxVL07yLIz8Ro/SzQs1vjE
	 gPy+GB5R92cFXpENEyywOcLxu8CEGYG/2/VSNKShNb7uzNoT1ySScH0rag1qAO1jMa5lj
	 VSl6/xox709by2Z8hP/3S15ZZTji2GUMfQfAiuGj2e4IXVszoNZXiqox7O+ImayVZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
	b=yuFQdN672FQoZ0ysFhe5fGMhXFp8sUyIvy2jKAzbDqpfB971Kr0/Kofr/36nwuaop6aO
	 UOTIvf3yXf0yxV8THyvTTSO1W7ymQJpmzWLe5dCro3tFrgj3TuAOjjRL9JJx2TMwym5gl
	 bypWYfFfNS8O+v6DjI9WE05CQDk/mfdaPEPGrNKNFq9K4ye/YD7Swecg2D2FuSGYceXdD
	 3ZHq66TP8QDW5N/RwfOHJQzbDVDncCKQ+kxz+oQW5NCocxATWgGV8AVWVqLAqH09/P0Zp
	 FWIIg0gTAf01XnBTbmljAfRglOYpTulphbsXTrqAFtjHr91PxGEFAveJYYvhzCvLrCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JnAzy0Tu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GOw2mmY/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C56660A2619
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C56660A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JnAzy0Tu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOw2mmY/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k46H1880031
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=; b=JnAzy0TuP21dOjbK
	GS8QYbgP2hdTyD3167Ozd9x5dCSamacPaqfA10XqaK4nG16NLI/pB0K9jqKBFbM3
	tktXhwFrTLjT3Baca4jF7ARm9CyfIM/5KqXFhV8jEjXcRiFTBncD17lIGQRbv28V
	XqWgfLgk0V34Jx0XahJbgjcUcYgdxVxPplnfD77GvBd9Vaq36xAIrvOl+RIPVN3S
	MDbUl47hNhIHulRP5nP3c7//tRGpw5Rfh43z4j6R7IsigATZ5lGIX/ftNmejQxCe
	0Nqh9EpgBkVOc4rV1gnOK7FCT7hmWX5a3FqKxWfgMGHh1QTW/WL0JIRnkzrok/2q
	0pAfBA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2am2xx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9547fb7cacbso67938585a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908764; x=1798513564; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
        b=GOw2mmY/Wu5TgCUGMD7e851pbCS5amWjNUc+BFd+iSZj5iFEmkwFSs3o7NVxKwh4JK
         i/AOB1X6rheJFlYFmn5qoBsE8CtqSfF+06z2qnPPMjb7TqUsilwqnlKJoo0cx87lNejU
         0+j4bKj5G2z67pptyk6IwnD0i6H8YNkg613BlK5hTAAqTmWtaXZserfwTz7PLHw9taOj
         bR/mxAKDb7RryqvpHMs5PRMxTygR5hDnedPcDn3NXs55mejFInzprSR9+XkvqwI4GMdl
         gBebgfDOWJx7uvStx5DqM2VfQFHAybcDlHGLB2ryUOecE4SFwViTPzZdDH1SuCXNzIko
         Qcbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908764; x=1798513564;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBthHFphx+7kuHpjwigyYQMr7j3mSFFf4VrRY/pkEZY=;
        b=ClqWUBdbsRTuF2bDb+V8OizT2SSK4WUMOpgN6MrQKs7CmNLPfGHCXDE70e0x9KglYp
         1Xvq6Vxt06fILGdAcLalehCLndQXBbYVdan/ul1hVfc8uNNquhXPWRmUYVoNnbKnpEEW
         nuqHPBR8MF/uLu67YJT1AIczrSP6Bzd9aEQ8eLILEE55K9azmk+RN+N8QmI/FKGkI8RS
         Ll+ZQ62nh0kHAQJBQIOxHF0bOpjt+vIL2IO+y5qt8R5Fy5iCDxEe0D4wNxf7kb8LcYz3
         Ml6MSxj8dzbyKqInV5BiaRy3BVXFZnU+9SDszkGGGHWnLvJsz4NxPKBbpTzpYLjFUrwa
         bIaQ==
X-Forwarded-Encrypted: i=1; AL+hErE+F251xMXvnST8AlkhGforCxud73IymWpIXFiCB4K1x3Ub4xdk7UM88smayGTrfkluX41bf+jIzel8XOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxaEgt9ZHaLSBZJHFF2H3iw5C9GCn2R8WbAecH792FkdQ7N3vo
	+mp9fuW1XVUocnsyulICIbI8Bl3ceqvS9cac3ViCpYjfddosMih7ndi2vPKon/gVwKEykyxYCfP
	fDouZPzMhx98OKUnjnwyEOSyWY37aRRGYOw30UpVhhbicN1KtYw5VeqxiucMN+oa35zM=
X-Gm-Gg: AZFdTZdFSqGcvlcbaJDW+xMvw9qjgLVk2Oq5Ys35C/4b7bXyDdDolbyA332CiHyCZss
	4qrH6EA7Vkq5K6lCYifroIQKfboPaUG6m5VVwAMQ4G9Xhz30JXUW7CQqLyZOCgzoy4drPAU7zlQ
	oK9ZOfC2BOj9ZNpBfWEkNRmdbujg+f5+SdXtD216i1tTSuTLikiBzR45ZoZVBvQF+i8aw/psHe3
	GDMqaQ11gyH7G2Yc75+nuKgwgCgTAK9U6F78iRi0eLMpuS4RCOi3pUODUBai2ljy1FooiYa0JOd
	Rfy+0FZO4OtT+ql1hiw/aIw+5cOAQ+one0Pm/MxoQ+/gt4CN9d0R623f5v3ZbViyFgi8jGHMeMw
	qurmzfHZwnke6fLN8xBJfFe4zA3f07aefLMF/VjMzFMMpcMhK3dcI4+brRTyrZqOMyBKlJ4Xkcl
	fNalslVT5JbbkAgNzADapXABMbY6UuQWy73mEexaoD2WyVqfZy6Eqpb+ThwE2eQRReVCODkIQX
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id af79cd13be357-9562a6c6051mr102732785a.26.1797908764282;
        Mon, 21 Dec 2026 19:06:04 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id af79cd13be357-9562a6c6051mr102728385a.26.1797908763720;
        Mon, 21 Dec 2026 19:06:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:06:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:38 +0200
Subject: [PATCH v2 6/7] media: venus: report the frame size of the codec
 being enumerated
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
Message-Id: <20261222-venus-8996-v2-6-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9245;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lK4hQraArrrmOH3UwGI2mVLw6Pz1Jmrz/yXNzw7r9AE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekFiibgGzSII52VqWSB0KjTmA3bYrEy8zZoE
 JHbKWIHiCuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpBQAKCRCLPIo+Aiko
 1baOB/9BiwvN3av2NNLXN2nTBWRb7xG7tpDOpV0up0HATctBGLdfWIRmgtNcU0guBqBXkKmakGU
 aZOvIQN6KRTLLlRRq/ymDanM6beORYsU/5B9Y7Vn08tCx4SMtKZ1ur+WVUlSEziAjovsJcDDweD
 cfCP+GjxYEvNusozwLL/eK2K5k7Qc6n4OgsC3iULHJr2nTsgMyMFshMSZVn/BlTMvYIt21QteMY
 i2BoAwJTVWJwKUXsQY+aQLtI40PhvFit34YNcPiXRosRo1Up03oueI8ATgw8Ui8M4SpV+rmCt/2
 juY6WvwUTBOY5mSxBy+S7GfFoNJwBN42dBvRYdlG9wJOIXlR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXz73eHoFoiqZw
 fAV2kBsEfBeT/8Sk8ZszuU3ippmPKYnZ2PcuB/RmFYSx8gY+vk+wL3mUZI92s8D7kty3+1zPqBE
 VMW5H+KaJOPvURXTMvYqyljUxKUHj9k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX0wE/mwN1awuE
 dZf5JV29DXwxzIa1vxai9NKisJfSZw3jtlaPtStEtidgIFB9XGMX7GWzkcPV/0k1UK3Yi/q/2UU
 s+zpCrl60BMRy1jYWxSfQ/cE9nFhVYZeT+4M9OZgkmxxT3n13gda8Ey66MbueoIjSEBdXO5V/0F
 +9J9Z1dVSRjpLVtjBD1nty47kAaPwR/lQvPyuW88CmLWruSZmQlpIsLPxe7jK0Yq5ipXE//gleJ
 O6JJMpA4vg/1wPnL+qk6jpEZTDD6y1zyGRSYUUXYOIDqJBNBncU3ALlLMNsj/DY/Te2GR4iXvGc
 WmhP31ZgArnfH5kiQHRpaiGrwbaeIS4UAKjZS0AtOH07yf7gee9V27nGswxLPuR2XKwzxbR5CK5
 mlRVEJ058Pk5MtAX3RDCWVkyQOAWaQstxlYwwqOnvHMLHqgSXCF/VmwiFEF749kUOI/IlZYyGJ/
 fOcVug8M4hD2bpX7teQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29e91d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=0qfY_6jyO9bWhK6D_-EA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: jBx1V23mFsxppk-j2Taw47kt6lGcl9uQ
X-Proofpoint-ORIG-GUID: jBx1V23mFsxppk-j2Taw47kt6lGcl9uQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220009

VIDIOC_ENUM_FRAMESIZES takes the pixel format to describe from
userspace, but both vdec and venc answer it out of frame_width_min() and
friends, which resolve the capabilities through inst->hfi_codec, the
codec the instance is currently set to. Enumerating any format other
than that one therefore returns the limits of an unrelated codec: on a
freshly opened decoder, which starts out as H.264, asking about MPEG-2
reports the H.264 limits rather than the MPEG-2 ones the firmware
describes.

Resolve the capabilities through the format being enumerated instead,
falling back to the codec in use for the raw formats, which have no
codec of their own. Both drivers now share one helper, and
venus_helper_check_codec() uses the pixel format to codec mapping that
hfi.c already has instead of carrying a copy of it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/helpers.c    | 64 ++++++++++++--------------
 drivers/media/platform/qcom/venus/helpers.h    |  2 +
 drivers/media/platform/qcom/venus/hfi.c        |  4 +-
 drivers/media/platform/qcom/venus/hfi.h        |  1 +
 drivers/media/platform/qcom/venus/hfi_parser.h | 12 +++--
 drivers/media/platform/qcom/venus/vdec.c       |  7 +--
 drivers/media/platform/qcom/venus/venc.c       |  7 +--
 7 files changed, 45 insertions(+), 52 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index f09abdac68a8..7a2023883b74 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -42,43 +42,10 @@ bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt)
 {
 	struct venus_core *core = inst->core;
 	u32 session_type = inst->session_type;
-	u32 codec;
+	u32 codec = hfi_to_codec_type(v4l2_pixfmt);
 
-	switch (v4l2_pixfmt) {
-	case V4L2_PIX_FMT_H264:
-		codec = HFI_VIDEO_CODEC_H264;
-		break;
-	case V4L2_PIX_FMT_H263:
-		codec = HFI_VIDEO_CODEC_H263;
-		break;
-	case V4L2_PIX_FMT_MPEG1:
-		codec = HFI_VIDEO_CODEC_MPEG1;
-		break;
-	case V4L2_PIX_FMT_MPEG2:
-		codec = HFI_VIDEO_CODEC_MPEG2;
-		break;
-	case V4L2_PIX_FMT_MPEG4:
-		codec = HFI_VIDEO_CODEC_MPEG4;
-		break;
-	case V4L2_PIX_FMT_VC1_ANNEX_G:
-	case V4L2_PIX_FMT_VC1_ANNEX_L:
-		codec = HFI_VIDEO_CODEC_VC1;
-		break;
-	case V4L2_PIX_FMT_VP8:
-		codec = HFI_VIDEO_CODEC_VP8;
-		break;
-	case V4L2_PIX_FMT_VP9:
-		codec = HFI_VIDEO_CODEC_VP9;
-		break;
-	case V4L2_PIX_FMT_XVID:
-		codec = HFI_VIDEO_CODEC_DIVX;
-		break;
-	case V4L2_PIX_FMT_HEVC:
-		codec = HFI_VIDEO_CODEC_HEVC;
-		break;
-	default:
+	if (!codec)
 		return false;
-	}
 
 	if (session_type == VIDC_SESSION_TYPE_ENC && core->enc_codecs & codec)
 		return true;
@@ -90,6 +57,33 @@ bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt)
 }
 EXPORT_SYMBOL_GPL(venus_helper_check_codec);
 
+/*
+ * Report the frame size of the codec being enumerated, which is not
+ * necessarily the one the instance is currently set to.  A raw format maps to
+ * no codec of its own and is described by the coded format in use.
+ */
+void venus_helper_get_frame_sizes(struct venus_inst *inst, u32 v4l2_pixfmt,
+				  struct v4l2_frmsize_stepwise *fsize)
+{
+	struct venus_core *core = inst->core;
+	u32 dom = inst->session_type;
+	u32 codec = hfi_to_codec_type(v4l2_pixfmt) ?: inst->hfi_codec;
+
+	fsize->min_width = get_codec_cap(core, codec, dom,
+					 HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_MIN);
+	fsize->max_width = get_codec_cap(core, codec, dom,
+					 HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_MAX);
+	fsize->step_width = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_WIDTH, WHICH_CAP_STEP);
+	fsize->min_height = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_MIN);
+	fsize->max_height = get_codec_cap(core, codec, dom,
+					  HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_MAX);
+	fsize->step_height = get_codec_cap(core, codec, dom,
+					   HFI_CAPABILITY_FRAME_HEIGHT, WHICH_CAP_STEP);
+}
+EXPORT_SYMBOL_GPL(venus_helper_get_frame_sizes);
+
 static void free_dpb_buf(struct venus_inst *inst, struct intbuf *buf)
 {
 	ida_free(&inst->dpb_ids, buf->dpb_out_tag);
diff --git a/drivers/media/platform/qcom/venus/helpers.h b/drivers/media/platform/qcom/venus/helpers.h
index 358e4f39c9c0..80d623db106c 100644
--- a/drivers/media/platform/qcom/venus/helpers.h
+++ b/drivers/media/platform/qcom/venus/helpers.h
@@ -12,6 +12,8 @@ struct venus_inst;
 struct venus_core;
 
 bool venus_helper_check_codec(struct venus_inst *inst, u32 v4l2_pixfmt);
+void venus_helper_get_frame_sizes(struct venus_inst *inst, u32 v4l2_pixfmt,
+				  struct v4l2_frmsize_stepwise *fsize);
 struct vb2_v4l2_buffer *venus_helper_find_buf(struct venus_inst *inst,
 					      unsigned int type, u32 idx);
 void venus_helper_change_dpb_owner(struct venus_inst *inst,
diff --git a/drivers/media/platform/qcom/venus/hfi.c b/drivers/media/platform/qcom/venus/hfi.c
index 675e6fd1e9fa..76640545688a 100644
--- a/drivers/media/platform/qcom/venus/hfi.c
+++ b/drivers/media/platform/qcom/venus/hfi.c
@@ -17,7 +17,7 @@
 
 #define TIMEOUT		msecs_to_jiffies(1000)
 
-static u32 to_codec_type(u32 pixfmt)
+u32 hfi_to_codec_type(u32 pixfmt)
 {
 	switch (pixfmt) {
 	case V4L2_PIX_FMT_H264:
@@ -209,7 +209,7 @@ int hfi_session_init(struct venus_inst *inst, u32 pixfmt)
 	if (inst->state != INST_UNINIT)
 		return -EALREADY;
 
-	inst->hfi_codec = to_codec_type(pixfmt);
+	inst->hfi_codec = hfi_to_codec_type(pixfmt);
 	reinit_completion(&inst->done);
 
 	ret = ops->session_init(inst, inst->session_type, inst->hfi_codec);
diff --git a/drivers/media/platform/qcom/venus/hfi.h b/drivers/media/platform/qcom/venus/hfi.h
index 0338841d5992..e1228c6af5f2 100644
--- a/drivers/media/platform/qcom/venus/hfi.h
+++ b/drivers/media/platform/qcom/venus/hfi.h
@@ -146,6 +146,7 @@ int hfi_create(struct venus_core *core, const struct hfi_core_ops *ops);
 void hfi_destroy(struct venus_core *core);
 void hfi_reinit(struct venus_core *core);
 
+u32 hfi_to_codec_type(u32 pixfmt);
 int hfi_core_init(struct venus_core *core);
 int hfi_core_deinit(struct venus_core *core, bool blocking);
 int hfi_core_suspend(struct venus_core *core);
diff --git a/drivers/media/platform/qcom/venus/hfi_parser.h b/drivers/media/platform/qcom/venus/hfi_parser.h
index 5751d0140700..bcd11e7a9c1c 100644
--- a/drivers/media/platform/qcom/venus/hfi_parser.h
+++ b/drivers/media/platform/qcom/venus/hfi_parser.h
@@ -12,14 +12,14 @@ u32 hfi_parser(struct venus_core *core, struct venus_inst *inst,
 #define WHICH_CAP_MAX	1
 #define WHICH_CAP_STEP	2
 
-static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
+static inline u32 get_codec_cap(struct venus_core *core, u32 codec, u32 domain,
+				u32 type, u32 which)
 {
-	struct venus_core *core = inst->core;
 	struct hfi_capability *cap = NULL;
 	struct hfi_plat_caps *caps;
 	unsigned int i;
 
-	caps = venus_caps_by_codec(core, inst->hfi_codec, inst->session_type);
+	caps = venus_caps_by_codec(core, codec, domain);
 	if (!caps)
 		return 0;
 
@@ -47,6 +47,12 @@ static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
 	return 0;
 }
 
+static inline u32 get_cap(struct venus_inst *inst, u32 type, u32 which)
+{
+	return get_codec_cap(inst->core, inst->hfi_codec, inst->session_type,
+			     type, which);
+}
+
 static inline u32 cap_min(struct venus_inst *inst, u32 type)
 {
 	return get_cap(inst, type, WHICH_CAP_MIN);
diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 5116eecc8573..d2f4767fe976 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -536,12 +536,7 @@ static int vdec_enum_framesizes(struct file *file, void *fh,
 
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
 
-	fsize->stepwise.min_width = frame_width_min(inst);
-	fsize->stepwise.max_width = frame_width_max(inst);
-	fsize->stepwise.step_width = frame_width_step(inst);
-	fsize->stepwise.min_height = frame_height_min(inst);
-	fsize->stepwise.max_height = frame_height_max(inst);
-	fsize->stepwise.step_height = frame_height_step(inst);
+	venus_helper_get_frame_sizes(inst, fsize->pixel_format, &fsize->stepwise);
 
 	return 0;
 }
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 3c7c24dd7159..5830b8c5a813 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -456,12 +456,7 @@ static int venc_enum_framesizes(struct file *file, void *fh,
 	if (fsize->index)
 		return -EINVAL;
 
-	fsize->stepwise.min_width = frame_width_min(inst);
-	fsize->stepwise.max_width = frame_width_max(inst);
-	fsize->stepwise.step_width = frame_width_step(inst);
-	fsize->stepwise.min_height = frame_height_min(inst);
-	fsize->stepwise.max_height = frame_height_max(inst);
-	fsize->stepwise.step_height = frame_height_step(inst);
+	venus_helper_get_frame_sizes(inst, fsize->pixel_format, &fsize->stepwise);
 
 	return 0;
 }

-- 
2.47.3

