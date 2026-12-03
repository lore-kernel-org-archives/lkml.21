Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342157;
	b=kNlFjAarEeR3ji0CndHiEiVZ1WB/PFxH0yYqcmIMi3xlE3SKxrvRVKjljqVRrpb+IO80
	 6HuCHgQtMaRShutbtzrwkXfwANuGBC8yPDFRIqV3E+67UIfjm66t1+TTZlhrqFc/xCP3j
	 wUGSF2b0wOMS4saMlKwmSQ2Obd/rHZaZ48q/GAu1rYjAsf67iRgGXqHuwjqs/htgbFwYu
	 dGMsweF18dT5NfgNTgOoV2nwxCq9IImp6x1ri/mvzKVCOChA+zFUuf5XTe3oa1wO0tbNl
	 BL2UAOrFHAnDJSEYUzpnPzQd5HItTvoPtoZoWvZo4yT0ylAOPfO0RfbevEJcT7O2sYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MDvUQ7kTCp5GW+ZHnufbGpjVy2iR/Lv+ZdeOT8VRQh4=;
	b=DNR59/jiWe5KHCj5tpQIlKssoBInW/GSHI3a7gpB2KMIkHpLmyLCqwyKidPD40qY8Spe
	 dD12wECnRS09rVnhBKLTDXBdG7xtPkdxhVbTk6XQg08a0AA33QOnqlwrjVn6azkp0ydWq
	 r9OQjvf0tVytE5mpdIyM3BIRiXo7NBgcJ7a4uUMOp80xzcLdS0vQVwlFkClPCv5Id2Ayy
	 aSDDtoTWoAhZYFWL+d2Xr1mscIWIvObLdT0T2MI2eUR5ck8CwdfgJLdk+4oDTnXWS8jek
	 qH7lvui6I/5HoSlNHFQigMmjvKFXmn9fjiNzbWYwApYIe/MaKbrI94tmUGONQRniRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIHieNDd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST2UiK2t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEBA606A68C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFEBA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIHieNDd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ST2UiK2t
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6G2r605739
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 23:55:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MDvUQ7kTCp5GW+ZHnufbGpjVy2iR/Lv+ZdeOT8VRQh4=; b=IIHieNDdFjhhFV3s
	VmATMqfqqJ2znhVyAnXYxetOsmltQaHb99U/1jsOvNxR072aYh654154czckeyej
	n48Do4GPINDtnNvA3s/vStVHCWqnCElFLT2uXYhdclNTiwpoaV72l+hg8+hXRnN+
	yXQQbzyOJKJUrh2hK9nckpz3SvwxF1u7dgcA0O5DqiRyI7oniTfJaAYgWRJb7Aak
	cDeOxaiu4oCUK4EhLbGPMCX6FOwdYpYilM6UY03w5JDqnSQMly+FVxuMv3dEUAIq
	9DQg8RZOlhOcKxgiNiwjOstNVutESnOYWjW/A0ardJxnn84z5zJly5hduEkjtc3+
	i9Nq9Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20gnwp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:55:55 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a603517dso59671eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342155; x=1796946955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDvUQ7kTCp5GW+ZHnufbGpjVy2iR/Lv+ZdeOT8VRQh4=;
        b=ST2UiK2t1F9GbEmtau3IKjIsNKLKe3InruaoS00AE1s2CcB/BaB+tSt6H9gxO9+nKJ
         aOF4K5Kh9KHU9QEIKMhuiopDwZEoD/mU03/K7/9ebrym2BAOCiF6fBbSSEYnjd3nHWuJ
         ZpiQSydBHjDeOPeaRdWfLTyXwYi8J0Of11gZXM5GTLRp0tAVisDTYQLwHK539nGJsZyu
         n6nYfkksc0SYfTGb2lrcddofRkQe0PGW/Ip40sOaDfav8xvZ8hnmddGZlAl2VgEc03iI
         yijeS52yaEWKkIFEv9wJ1sjHDMp++GHlMVUg43ZMP//3UT9DRkR+2iOfiCHD9ve6WAq1
         NcgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342155; x=1796946955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDvUQ7kTCp5GW+ZHnufbGpjVy2iR/Lv+ZdeOT8VRQh4=;
        b=UTtI5veNOkMay1xW1EUoSSjnYGwypE7qRDMSr6PAG4OpgX7Vou1HCPw2AVCw5xCboc
         AdksQmIHjDWKD5Uwa1+NwYfE9W9gaG6bXQi4D4UCl3UwStz+cD9NT6IsMkjRAW2vOd3J
         /7yXS6lUfeBwsQWusQ2FFcz+bEU8gOJ83X8LLtz7gZx9pP3+L2s9yzKUC9/g4K2ujPN9
         mnx/V17xsBx9IwPGp4SN4a0Q8ljx3V/lBgJpJQGfsXi+6Gh6lgbyzexIC92E6+4/8BIF
         6tlLYwSbUEeaSHqdl3kmy9qFtxM0kDP86q4RHTr2IsqJfgXohWEaYj0qRqcuDbiwdweI
         Ihyw==
X-Forwarded-Encrypted: i=1; AL+hErGloVPUWQdfvIRtgjbXUtd2L48VqDi9ypmAXQ3xLU9mc1++OL7iE+MxFUHzaM/CnGyxX21dJk5bJpwakX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1XCixml70gcZxx9iwR6JNFW9giuyEWEl6cQNTIP+C/LyJruix
	KzSU+TV/K5Of69DPQ+VlLo2jV7R/H5xcoQnovlOLVZYFbu0LdqYhMXH2ctlVEfyeBLD53+Vd9NQ
	4Q1vTQz+gKqY6v19S+mpf4GxQCaVshe3A4/uEaJTL2mlRybWFVdMycz6D7cJnzzrfe6rA7Nv0Kz
	U=
X-Gm-Gg: AZFdTZdprR8yHv8un6K/Sa4eKQ7Al+CgJHcZqwUlHRqPHlIN5z93bJKMzOcpKxpJmAU
	Yr/rYeFurS27ELzp/yGsuyQGisxHHv6AH87ZpKUSmRoonuoW1zkZfVfdWDSravoMjDXSukcbuiD
	xzjrYRivyku2CG+/LF5BkdsnwtSNwGTaGutWMCu+YUVnyoHiBYMDUg68KeeAJhHdkVHK1dbT+8L
	m+Jq4UCxw16cKxqPjfpg6WoY6AKM707pFmEvqc5ihIq6ZMC1UnolkFdCDZSYSvHmFT5X8YBY8Zi
	EpXTXG6omuwZ36DX4nOsJ8fG86L6hz9vlAk0PZDHu/bQRp+DQk4pm/G9gTGXbD59kU7FMyr5TM1
	Hm40HxjPGI5s4EoFDuzE5Zsajem5x2WFuR7X4zOaGvzbpPkRqLohoCR3rArKyCkhLTcQWUd0Tqw
	JR8GYupKq8st2iQ1YsbwaJCLrXpR+xjFdq
X-Received: by 2002:a05:7301:d80e:10b0:385:1a45:47b3 with SMTP id 5a478bee46e88-3875206638bmr550987eec.1.1796342154608;
        Thu, 03 Dec 2026 15:55:54 -0800 (PST)
X-Received: by 2002:a05:7301:d80e:10b0:385:1a45:47b3 with SMTP id 5a478bee46e88-3875206638bmr550941eec.1.1796342153858;
        Thu, 03 Dec 2026 15:55:53 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:53 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:55:46 -0800
Subject: [PATCH v13 3/6] media: iris: Add ROI delta QP control support for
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
Message-Id: <20261203-enc_roi_enable-v13-3-d10229418161@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=7553;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=hyDkmqnsjtw+B5+GYZdm+ebAePj3TBH1KSBJ4qdRNus=;
 b=wQzjcu0X1RWE1ALaRqu5Ess5hN+xrX2wm0JsUjdKQRXhXEPqQuv60bQme1qg3T9bEkNXPv4c1
 Re/WuRGjoLHDxxpO9/jKj6SifxrDfqe3u4Hd9iIyhmTWgr7pPr4lpCL
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b12018b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=uxVkaJQCnwIzyWVbueAA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: TKm0qhVQfArpLd4RWIvnkw0UmAadAhDV
X-Proofpoint-GUID: TKm0qhVQfArpLd4RWIvnkw0UmAadAhDV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX1fE/90sHMnfq
 eWqK1H0gQbJ4zJ3rrVlfqYhYbSmZuAGjTFbMvl8iZ+HN8a2yTsE/WWb261Rqd1Br5tQoJuZs682
 g/gnkENfBNxVn8KM6vynYYWwwYoxE6w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX25fXD+RDGP23
 V+pDSeT4McZNMALVR7ifp09YJ9QxwRrfsA65KbOZNW40AJf1oTZZnW/VbZadqa2Vg9tDtk0QH/r
 t59622YSfiQ8VLytwuNM+dev5e3NEyCw7AclvRzda4tDVrU0hWIFNzX7sTaap7Pjvl8cGL4Vmr7
 EecjQ0mAnToPsxgTOYPXCOycxQgC4RN21QRx9OSN90WCz8cqMzoiYuh2RkpZt5nsMiivcAioLAu
 TTaegHtVdpXoY/yVLjacrcyu3gVCJEMcmPo+m9qcon1i70ktxl9v3/CKUlmxAlgbJxSE7TeADwj
 X1hkJ4nwanK1H34krhhINd+12JMlaC/RAuZkJUKSI1qy6ZOHXoXOKFaPPON5XJc9gqeMnTQpe3P
 yDDW5hwYOZd92djQQLd4gDT+0UXxellBHK8+B6XcVZ8B4fDDlOMaPtjd3MdfL5ZYE8u9Qzd+r/+
 frNeRGCFlKtrflXEcfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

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
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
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

