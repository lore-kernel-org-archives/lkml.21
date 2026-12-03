Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339780;
	b=MK8Sve1+OLtJX6oyM7Dz+pWzDAAuihtxtB+FxnKw2/dy38BmhbswA/bBd3Z4eMtccmXx
	 zMDJR5DKtvpVskZWuNSNKYzXoSHR4ECrKzz+PKXxeg2olI3XL3C7RfGndFDQO+dnmFQz7
	 EWnElyUMjTfduxE67MhSvn1OP+wj7+ZWhtxZHPk+9WUvcNTo1Hp5YWd7b62N7MlCAgGo2
	 1YKf8NFENkfunfjAKyIoSMU/4zdfi6/9KD5BUe9ojIx6YnTcJ4ecMV8FHcCw+AMzBivVN
	 GSKhgBUA2iSS//yIsqVlMpBKjnr2mRFUhqnzOLtNUEP4wPSEq21TgerULVK3AeZLzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nkyE659lzmHmkedIaFTPtXRPbQd0UeH/8KjUFYs797g=;
	b=NExIPTfOb1Nz7oXknHkbE4gain8TYbm5ibPOLpeJ23lgFXj4MLLMH9Et9wlGJdBa3DRh
	 pEfhAEyAqu08GctZ1HFBnYDV2LYdydjcn/ySA7CGAKGx/SGpFTo8aUguBJX1I+ve6A4vl
	 1Wjn/eTiBusgpSU2IPvJd6BhgYZ6nTRThdYzMjesV0VRJPaSXzM8ceJN5S6cbT1Z8nFTC
	 lIoLjOkLkFT0RgqGn+P1nptectYqkFSq1TVUym2I9BWj2XkbAlbWl8QpCpovwZuRvlwwy
	 dDflOBx3iG5c4rIpuSKfht+cHiNB2xXS4GfsPmWvts17UPGa/kmW4dmMUFHCaAEUOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQMB+inG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XC3hiM66;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2767E606A6A4
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2767E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQMB+inG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XC3hiM66
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6M3b605789
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 23:16:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nkyE659lzmHmkedIaFTPtXRPbQd0UeH/8KjUFYs797g=; b=dQMB+inG5gv8nqvq
	qXVmAoVk4TrytuaAscm1wHpE6tGa0k8jyj3ZlY5Hdo6fI2urbCvxwU5a0H503Aa2
	djLRfuw34TNkezozqrhfk4SzbOSwvdPI3267EmyITTYPQH0WX2fD0SDvhytmIkDx
	rn041L6ENhewbe/uOODCjZUvCfThUUCE1pd35a6XDoAuj9Y1eTXAJT+ElxWo2uy9
	8z5X+yEHwqOi5PizRDvSogS00YixfF0sK+SzPuYfgpQchpMenXKwNPEZowdzZ7tK
	VBAfykfXOuGGo96+Q4RZqPZq2WPVoy4z8l+9OFFkNuut8v4tmWl0StPlyzii5u6p
	6tE/Jw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20gja1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:16:19 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3875074b532so29025eec.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796339778; x=1796944578; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nkyE659lzmHmkedIaFTPtXRPbQd0UeH/8KjUFYs797g=;
        b=XC3hiM668MrEcse5IJ5I3OpaiBrtPuy8jxBGYD1hBmIxQcEamR6Gw96PlEuwHTbkHU
         hlhXlqu8T7idS4fumczuzbItlHNJyfYgITQrmKzZgSRHBPlSRyhTFnjXR4GbkfkvEPnf
         jyo+YZov6JztQNpm1UtxjpAeg9fBbhTW2fuFbq5g5W90c0BkWYgKJXd0iN25A7j+7Qw9
         Zo0NlV4x+xVpMNjB9GUHQ/5g2o63J2Ekb78Tx6fBsT6YxegGuWTou8XlbiVhfaOXNi4K
         iAgO8tOydVdqsQCyil+KuxBGckafFW/f5jJnCjzvKHUWlQJd8/GBjP444JnXVHCuXs7r
         A7sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339778; x=1796944578;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nkyE659lzmHmkedIaFTPtXRPbQd0UeH/8KjUFYs797g=;
        b=t893+4qSxpKHkhKjE2of14uvK1p86U8uS0gG/MfhhlPVE+oNRfSpPDFryFvRpJeWAD
         ecD81ftl3v9UwWwWak4E3fBOjb8NoRfMgNnvv0PS9E1UYAJUxQXWio9bzOApNcMDpFNj
         BhyWB5PIRRMqXzaXU1L1FV+lSy1FmG0z/ooOceSZ94bhniJ9H8WqV0VqF4dilu4xUIDr
         BrA4MUjWyWMqb7zhJg0TK6Imvtkcl4A5zGOEE8tUEOayVrrDNRMXSrH9MDXixyqBGOun
         HDI0EtheepJHGdm4EIrDKRGQWhpRpJyUX+B32GrFGqdXzn+VUMGdKUAQ9aiwAxj1qsWh
         GFjQ==
X-Forwarded-Encrypted: i=1; AL+hErHsexCv462EmYsX37x0YgCmTZ73e+oWBBbHHM4BnuH3DVbEUBilhDKrVaxtlD6Y1vgXXa/hEAm76CSPRPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hQofJKoetTSrLuaHD3h+5Wcmoi0K7TSW+UIhfjow1iGKGZDIp
	TBNik5hvIqAv9mXBJ0CfGAhOVRbuNIULkdq3XDeZiFrzfrUVrIIQYDgNRXsmnhu5PWN7S8VPlES
	RdfmGb6Pgcku6R7Txo8T0AaEpysyBfbvRKAvy1tfiT0wTHMND3uAaHPlJ9CAdLZZW7TuXqBYiQy
	0=
X-Gm-Gg: AZFdTZeDoSZ2ZoFeEnVHbDUhB7OnF7Nj2TvCNLqQt2XLef2BwonNIveY7CgTk7QZyjX
	Wd7gHDwsuuAkpRBFuBtcAkiAyEb36JZPTidK9OAiS8tzpweBBJub5UAfLJaTw7FGBEKGS6Uylaj
	8jSaoGZXTy+LiD6oGgh/ONDLCniqDGP0A1eDcg2p8gpjePnFxp3HSUyvO4LRNPGmdCEz7knKbWp
	LoNhj8+1DRXOgLsAnSu7+u/IXtoS7JWia4G2UJkpV5LlkAfc9kxxXz7OflQfG9CNR4nygxqS4o0
	hmmZI4X92Ua2s8ZGNaZrlz9ur947nIHBeWy6iXv57o9X1+yRyVgldqvBoeR4trTeAWdveTZd4py
	8m9KKRjuC3VqaHlE4TdW8nAO9iQQFXuMbTmTDKsn92xI3hGxgwypuCHHSAakAOm2l9W6zs9V8/g
	tTawNqbW0OziIywh8QnVPPBl0vz0P1LVJm8g==
X-Received: by 2002:a05:693c:65c4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-3875209c343mr412280eec.2.1796339777719;
        Thu, 03 Dec 2026 15:16:17 -0800 (PST)
X-Received: by 2002:a05:693c:65c4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-3875209c343mr412237eec.2.1796339776964;
        Thu, 03 Dec 2026 15:16:16 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm756186eec.25.2026.12.03.15.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:16:16 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:16:11 -0800
Subject: [PATCH v12 3/6] media: iris: Add ROI delta QP control support for
 HFI Gen2 encoders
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
Message-Id: <20261203-enc_roi_enable-v12-3-ce5c12d9a6ec@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796339773; l=7490;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=8cliKGujAsEvjvsrbUuExzfZuUK3fVzZza838R+xj44=;
 b=AERfxExMiWjHFZMTBuzbuO6XR0qWRCaPHwGgmueO3dy1jhsxpLO3M9fZ/F7cF7HKkhfLoeJLE
 4dc1dI2KxSiBB2WZC8AGiFfLLedkov2hWFOtji/RDZfopxi2KeyKUGO
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b11f843 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=uxVkaJQCnwIzyWVbueAA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: PVqzTKTyVEFWxv6r3rN1T9ovGz8oHyQC
X-Proofpoint-GUID: PVqzTKTyVEFWxv6r3rN1T9ovGz8oHyQC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfX02I7opWc0bnx
 pO8wxki6NZfG2BHiY9mjelLqwGl47VToz3rcREyANeRl6EmOHiH4vZMspOv9BhFR1FXtXWnXn5J
 zfjM7qFl0FQ8+4QxQhq7KzVTmPQppmA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfX2ar1mDAzbEDt
 nhRxlSrX1TbsYwB6kIoGY9Bfvk/pWeZ4VK/Ki+PBk/0Y4leglS50f8FrFF1BavlSbop/mj3CR4v
 uC0PDxLzLaDq282MxhD2K1kMD9X4eDXcBo28OmVjfYNfXb5z7U12Rwyx8lTVRap1DJoNl9RA8Oa
 0yBBL7kcqOYrymUkyQrAwjpTZx5Eigs3tiRUQjBAsTDVFbbeYACMKO5gRXWaAt6ckrXPxEifbjX
 XHM6Oz0rc0XZsQDVdg0LDUWforeiPeIT2gREbuJub1nvRGuHqhR6I9VWm/d3xvNKkGcf69lzTX6
 bSFkTostlBFXRmfGn/Km4k4o9i/vvnCEoQVm/kLDB6J5IV87gODEhjVvQ2F3OlECeY1cFxF/sn4
 NtuaxuHqcm/7nVSbQfoMLxdo5p4DNn49G5cyFJbpruxuCEIY09z1+VRKnJZcWxozk2dCN5dO8uh
 g/PmGDQin3rn35WbTdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030092

Add ROI support to the Iris encoder driver for HFI Gen2 based targets.

- Add control infrastructure, ROI_PARAMS and MB_SIZE capability IDs to
  platform_inst_fw_cap_type. Extend struct platform_inst_fw_cap with
  p_array and elems fields to hold a pointer to the per-frame
  delta QP array and its element count, set during s_ctrl.
- Register V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP as a dynamic S8
  array control (max dims = 139264 entries, supporting resolution of
  8192x4352 at 16x16 MB granularity).
  Register V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE as a read-only U8
  control; g_volatile_ctrl returns 32 for HEVC and 16 for H.264.
- Define HFI_PROP_ROI_INFO and hook ROI_PARAMS to iris_set_roi_params().

Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      | 70 +++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 13 ++++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
 .../platform/qcom/iris/iris_platform_common.h      |  5 ++
 4 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f81f080ffbe91569d38e954ad15a1..d97fe50d48860b0f26b71d328a704f3804b1d93d 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -163,6 +163,10 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return SLICE_MAX_BYTES;
 	case V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB:
 		return SLICE_MAX_MB;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:
+		return ROI_PARAMS;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE:
+		return MB_SIZE;
 	default:
 		return INST_FW_CAP_MAX;
 	}
@@ -314,6 +318,10 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_BYTES;
 	case SLICE_MAX_MB:
 		return V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB;
+	case ROI_PARAMS:
+		return V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP;
+	case MB_SIZE:
+		return V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE;
 	default:
 		return 0;
 	}
@@ -340,6 +348,14 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
 
 	inst->fw_caps[cap_id].value = ctrl->val;
 
+	if (inst->fw_caps[cap_id].flags & CAP_FLAG_CUSTOM) {
+		if (cap_id == ROI_PARAMS) {
+			inst->fw_caps[cap_id].p_array =
+				(const void *)ctrl->p_new.p;
+			inst->fw_caps[cap_id].elems = ctrl->new_elems;
+		}
+	}
+
 	if (vb2_is_streaming(q)) {
 		if (cap[cap_id].set)
 			cap[cap_id].set(inst, cap_id);
@@ -348,8 +364,53 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
 	return 0;
 }
 
+static int iris_get_roi_mb_size(struct iris_inst *inst)
+{
+	return inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
+}
+
+static int iris_op_g_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct iris_inst *inst = container_of(ctrl->handler, struct iris_inst, ctrl_handler);
+	enum platform_inst_fw_cap_type cap_id;
+
+	cap_id = iris_get_cap_id(ctrl->id);
+	if (!iris_valid_cap_id(cap_id))
+		return -EINVAL;
+
+	if (cap_id == MB_SIZE)
+		ctrl->val = iris_get_roi_mb_size(inst);
+
+	return 0;
+}
+
 static const struct v4l2_ctrl_ops iris_ctrl_ops = {
 	.s_ctrl = iris_op_s_ctrl,
+	.g_volatile_ctrl = iris_op_g_ctrl,
+};
+
+static const struct v4l2_ctrl_config roi_mbqp_cfg = {
+	.ops = &iris_ctrl_ops,
+	.id = V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP,
+	.name = "Enc Mb ROI Delta QP",
+	.type = V4L2_CTRL_TYPE_S8,
+	.dims = {139264}, /* Max MBPF = 8192 * 4352 / 256 */
+	.min = -31,
+	.max = 30,
+	.def = 0,
+	.step = 1,
+	.flags = V4L2_CTRL_FLAG_DYNAMIC_ARRAY,
+};
+
+static const struct v4l2_ctrl_config roi_mbqp_size = {
+	.ops = &iris_ctrl_ops,
+	.id = V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE,
+	.name = "ROI Mb size",
+	.type = V4L2_CTRL_TYPE_U8,
+	.min = 16,
+	.max = 32,
+	.def = 16,
+	.step = 1,
 };
 
 int iris_ctrls_init(struct iris_inst *inst)
@@ -374,7 +435,7 @@ int iris_ctrls_init(struct iris_inst *inst)
 		return ret;
 
 	for (idx = 1; idx < INST_FW_CAP_MAX; idx++) {
-		struct v4l2_ctrl *ctrl;
+		struct v4l2_ctrl *ctrl = NULL;
 
 		v4l2_id = iris_get_v4l2_id(cap[idx].cap_id);
 		if (!v4l2_id)
@@ -392,6 +453,13 @@ int iris_ctrls_init(struct iris_inst *inst)
 						      cap[idx].max,
 						      ~(cap[idx].step_or_mask),
 						      cap[idx].value);
+		} else if (cap[idx].flags & CAP_FLAG_CUSTOM) {
+			if (cap[idx].cap_id == ROI_PARAMS)
+				ctrl = v4l2_ctrl_new_custom(&inst->ctrl_handler,
+							    &roi_mbqp_cfg, NULL);
+			if (cap[idx].cap_id == MB_SIZE)
+				ctrl = v4l2_ctrl_new_custom(&inst->ctrl_handler,
+							    &roi_mbqp_size, NULL);
 		} else {
 			ctrl = v4l2_ctrl_new_std(&inst->ctrl_handler,
 						 &iris_ctrl_ops,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2be11582a6b81da3104b6273f7250..0f4c6f955f4f408c45c50796332b47c116f52982 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -1815,6 +1815,19 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_enc[] = {
 		.hfi_id = HFI_PROP_MULTI_SLICE_MB_COUNT,
 		.flags = CAP_FLAG_OUTPUT_PORT,
 	},
+	{
+		.cap_id = ROI_PARAMS,
+		.step_or_mask = 1,
+		.p_array = NULL,
+		.hfi_id = HFI_PROP_ROI_INFO,
+		.flags = CAP_FLAG_INPUT_PORT | CAP_FLAG_CUSTOM |
+			 CAP_FLAG_DYNAMIC_ALLOWED,
+	},
+	{
+		.cap_id = MB_SIZE,
+		.step_or_mask = 1,
+		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_CUSTOM,
+	},
 };
 
 static const u32 sm8550_vdec_input_config_params_default[] = {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
index 2b8b057d35a9bc4d611fc9251c95762316a21062..2394213d8272b53bf6a1cff9574dc93f6830fc8c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
@@ -135,6 +135,7 @@ enum hfi_flip {
 #define HFI_PROP_DEC_START_FROM_RAP_FRAME	0x03000169
 #define HFI_PROP_NO_OUTPUT			0x0300016a
 #define HFI_PROP_BUFFER_MARK			0x0300016c
+#define HFI_PROP_ROI_INFO			0x03000173
 #define HFI_PROP_WORST_COMPRESSION_RATIO	0x03000174
 #define HFI_PROP_WORST_COMPLEXITY_FACTOR	0x03000175
 #define HFI_PROP_RAW_RESOLUTION		0x03000178
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375abc6f803f98272619ecde8ea7873..72a7bd5a7570f53a73037d49736e95664af180a5 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -211,6 +211,8 @@ enum platform_inst_fw_cap_type {
 	SLICE_MODE,
 	SLICE_MAX_BYTES,
 	SLICE_MAX_MB,
+	ROI_PARAMS,
+	MB_SIZE,
 	INST_FW_CAP_MAX,
 };
 
@@ -222,6 +224,7 @@ enum platform_inst_fw_cap_flags {
 	CAP_FLAG_CLIENT_SET		= BIT(4),
 	CAP_FLAG_BITMASK		= BIT(5),
 	CAP_FLAG_VOLATILE		= BIT(6),
+	CAP_FLAG_CUSTOM			= BIT(7),
 };
 
 struct platform_inst_fw_cap {
@@ -231,6 +234,8 @@ struct platform_inst_fw_cap {
 	s64 step_or_mask;
 	s64 value;
 	u32 hfi_id;
+	const void *p_array;
+	u32 elems;
 	enum platform_inst_fw_cap_flags flags;
 	int (*set)(struct iris_inst *inst,
 		   enum platform_inst_fw_cap_type cap_id);

-- 
2.34.1

