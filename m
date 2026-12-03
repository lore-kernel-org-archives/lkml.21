Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339779;
	b=whacamdJBX9eLbBAuIQyA3yaxDLf+WsGGMUzS2zTw5onl5w5AX8W5C89LyevpYwSL9pc
	 caEndkkJrXXIpl8HT1c1mSUBnsiPgeR547RpxzwoxyZiwuvWA/0x5jPrj1zLDQbrMD7UC
	 j8W70VNB7kfwkQlCv6GLv6HJycOiv9POChW8q+9IIl/iayySjQZc8ILbzTdHHT8JFQaRi
	 SyDLdH57VFp6LgNVvCy0uqVFPCzC98+9q7xXO4qa2A1Kz86XDPTlQZNc+lSkvJZTkldf9
	 NUT1KiG+U4UUxExKwwUT9PC7qoh7QJr3P2+IclbWwFJKBU6H6h5Azeh1YfNItTW3BIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
	b=x1OWDy2FwOBQsBUhhI0+i6q/vo0/8xPACPvjL9bRcxv+zpUB65tBmcwamZWsz5TM8Wt6
	 4BDSu4JKESzskkVwekJ2/nsB+g9ZIWzKsa7bZqy6bLeGwy9EFcrImX7xE49oKH6SH+5ri
	 dI7N/3B4cbwbdbdE1n7ZU0sIpKPeaDaHDjevIbJvZblfnIayezJe4i8Nleate9pRiFeW6
	 917zWCF8l2sfsJ2961twyR7dUZhoy4j7NVWr6swiA4T/zbj38HeC0KSd5t8onbF9cpxaG
	 p4jHtQjE98KfOwiCNqDasQeR6mart1DYH0HvNLWTikZdDV7k4bPRTdbDoqKSgdHlJaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UJILExgN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bs4H2b0U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8BF606A68E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8BF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UJILExgN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bs4H2b0U
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6U8W1683043
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 23:16:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=; b=UJILExgN2JUhis4b
	v1sRTkylkhFptx84L4ysfYin/F4oTDIJd8da0FhQGYC9uJJSGWi32mfRcegK4khB
	iSVUB8bbbrILGnS+M61Ld9PBtIxfygj1pap58WuYau3ShZNk4s5lTaM2V+rNY66H
	pu6Y9LMMqASPr2W2CEO5hYw6GBPXCDwBOotuUNgW0wdPDlbLf8/tv4KBoCB1J2kU
	gp1xK+gyGiTiKCR8uEIyX/lqdUhW938+nmY2MIku2TRALluxXN+5iB+JuEGZwIVO
	iVCeqJqw+np5R7hZziS5JDuUF2dmiPFkxbQPiZFWYXLVheBCrTuZJxcSs2UnnkDO
	XYqZBA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21rjrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:16:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-313c7315becso57550eec.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796339777; x=1796944577; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=bs4H2b0U4cVTSsEhqzhjMleZnXBPBZA2Fi4dD5UKPGCcefHAYV1eOA8xM3UUMZmdog
         aSajV32I93E0A9x/GY8UmIQohmUAF2mygoXloJW6EzgdpYe9S0ZtbEJHz3agvETeIfYj
         FftfphnzOK0x5QcTttuDLLPSu1zvYPWp33pV2fDzDPbXdO3lnD8t55kWlvA6klbzd/zb
         YVoQ2TH+o0tTZEeuvHzNf1tZyLTJhLL6IulBIovKQ22X05IpOvnyMvLOlt+XvwTpFr43
         zjndkS3H6MS/RbLBTqUgmgFYEsrFlhVwZWrZv0yQ+dP5sY7efGkKzCmUMyqPOZnywzMI
         T8Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339777; x=1796944577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=LUk73sznzF7LmOuu1iI3z/6ptv2Ri9AXrKjaHFxgWjAQjJw0gU/u3e51nmkbDhIMCU
         nkuKkNp0E6h+q7c65tS2H7Wcr2CtepmZOdGks86k6BGxct3jBSBAbOp1ri5wHmCAc3E/
         rmo39+Z7G0bp6ja4p+R1fjjhEqbqoPqWhHX32MEg1xrHTlhFGvsX9xY9dqDz2zxOcZRh
         nwExmLa2Ko9MkeZ9QAP7rPjwLxQbgPBDU+Mqwov+pm59/Py2JdSY8ChKkJJKtqXMVonD
         bvBQKdlk372syHhUFZAOJWu3z650Kr31MuoxdTCfIUQQp5c0pAKfdkvxZrhTjNLVODxV
         Vv6Q==
X-Forwarded-Encrypted: i=1; AL+hErFL4F+UaRUO3bk/S29gqH6nTWc2ar0B2iw1kEbLNf5ujVcrqJY/cBHOYEto8CzffhPXKb4SohQc+qhB/So=@vger.kernel.org
X-Gm-Message-State: APuU4Z87kg/NviFsOguaKYsdp0ehxyf/kCSedD7sywOH3r5d4FVigxKr
	3MH6GqPpSndsyJwrL5A1QPmaeBwQHwjcqXM3NPEbXQAoIx5XWOY3b43fOzAvfjbK9Q5pcub0ZzQ
	NTw1Bw5QxiVGHvywyrUy7mL4QLDPkCk7B7nMRwP8myy/ZplxGWIoiE2Zb5pF6iAPazdo=
X-Gm-Gg: AZFdTZePfpo3XbIt3ccMP1Hpdz/XtixmpSCHSFsXqbubkbdSA8zCWEansfa0o1uJyv9
	AmhX41NBnC3gXeSRx+m3Qh81hUbNv9IQchlXkUuQS+G66f+uW04FKWhIPH0/4OlISbZpmXflWz9
	ZZTI9bC3nSxTFs1mvfnAiquUX7uryZDKiHo06WWDc6XqnxaxKtkzv0wcAfRS2SOy95jVcnhaKmk
	9FRDgvKWdu5bX8h+TJOrRRlyZpLo105N5ojqO6A1TKste9E+pg099uCmQEQs+l/ji1kpk2Qn/ve
	Q3oSyJdGZcmQUVSV3q0Hlp+JctektkB/s16HVduLXBIQQlo2cpSTIO70SKrqR4RFQv3wjZObBsq
	TIBOva9PiQv4EPrR61MxpIKDJBRNnRuex+zo5T8Pl3rs9iUoRPv+LAblL6wzMDFax8Vskm+ogBQ
	o+x8aMNB/J3vBIltG5Y3RGtPZ4gjr6r8XI1g==
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr428315eec.1.1796339776665;
        Thu, 03 Dec 2026 15:16:16 -0800 (PST)
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr428268eec.1.1796339775898;
        Thu, 03 Dec 2026 15:16:15 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm756186eec.25.2026.12.03.15.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:16:15 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:16:10 -0800
Subject: [PATCH v12 2/6] media: uapi: Introduce new control for video
 encoder ROI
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
Message-Id: <20261203-enc_roi_enable-v12-2-ce5c12d9a6ec@oss.qualcomm.com>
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
        Hans Verkuil <hverkuil+cisco@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796339773; l=5949;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=sv026//BjLrrFT/a9FBRofcr2RzwFWoIJXG9YvN4haE=;
 b=4qfBhd04vczM/pAWyYgzRX6bCVTDsATUTSREUesI5BdvNdgz7Bog/EWVkHSPxtV5rh/GrQjrZ
 y2+dQZlTmhpBebzu/OcddPEqXDlFy7jQ//wqvXEGxfzCaQprvNyblXo
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfX01L7Mc7h3Eh+
 U9FHWeBtDIjqzWYfHyH6Fub0r+NSkJKHFdXOHwIgB5pjO3sAWsRwXqIYIqQWy69DC8o6tqVd72s
 vIGYhgrKwF/jz30bcYqQ2mNjZs9SCpZFOYzd8PNa606gADErVIZfXyFiyASChJ1lLYE6Ko/Q5nH
 SeYEuTW9Q0hOwK3VTuUbTF6y19emAsO6G6EfSgLll0Qyb2vGzD1Ax4+GEFrUPmc/lG2wbKHzMtb
 BDqmXLJ1y9gE09mqHBwI1cRNWsr+W5IzlS+iTWcFpTff6anoq40FCtq86ySnzxYTxhl6TlD1kMX
 RyCcSuPDvcxfSCSFa1u8cuyg+4Qq9OaMuiZccnS28N4Sl2tFnyp9qczpzDnnDZJ7m70jIEwiBPr
 /GqcidGsfk6Hmo75Wr97/CZyOSj/zDrTfKmBgru9ufHmizr5pxw4RIJJ0pG7+5MgHcwnpoaH/b5
 9b82eI/2F7DDTL+SEKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfXztC4sS1CFvn9
 keiVrKgkSeGY0jOXd7oWXNhcfY/UTTsqD3g+SF1bpyDqSgCsKSFaJxorZNUisq8RLKZ2XMIImEh
 dxWu6Mh6vxyJMZ+7N78V7dKyjwKEuAg=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b11f842 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Ap6q5WERqFDIfUOaLDQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: snfoiLszu-g1XaT6uawJd38FRpQaJHWw
X-Proofpoint-ORIG-GUID: snfoiLszu-g1XaT6uawJd38FRpQaJHWw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030092

Add array control, V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP for
video encoder Region of Interest to allow applications to specify
different quality levels for specific regions in video frames. Define
V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE to retrieve supported MB size based on
codec from the hardware encoder and set the corresponding ROI MB delta_qp
map that adjusts quantization relative to the frame QP's base value.

This enables use cases like prioritizing quality for faces in video
conferencing or important objects in surveillance footage while reducing
bitrate for less critical areas.

Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 .../userspace-api/media/v4l/ext-ctrls-codec.rst    | 27 ++++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |  3 +++
 drivers/media/v4l2-core/v4l2-ctrls-defs.c          | 10 ++++++++
 include/uapi/linux/v4l2-controls.h                 |  2 ++
 4 files changed, 42 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst b/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
index ab865a1a6ba929f1725ce2ab0fd3aeee4a69329a..28a47ca7b14397d3b7358c6a105f13092c6770f7 100644
--- a/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
+++ b/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
@@ -1674,6 +1674,33 @@ enum v4l2_mpeg_video_h264_hierarchical_coding_type -
     Codecs need to always use the specified range, rather then a HW custom range.
     Applicable to encoders
 
+``V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP (__s8 array)``
+    This control is a dynamically sized 1-dimensional array,
+    V4L2_CTRL_FLAG_DYNAMIC_ARRAY flag must be set when using it.
+    This array control is used to set ROI MB map delta_Qp for the whole frame.
+    The frame is divided into a grid of MB Size by MB Size pixels (MB Size is
+    obtained from querying ``V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE``). Each block
+    is configured with delta_Qp in raster order. The valid range for delta_Qp
+    is encoder dependent. Driver can ignore the control if it is not set
+    along with the current frame.
+    Applicable to encoders.
+
+``V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE`` (integer)
+    A read-only control that reports the MB Size used for the ROI delta_QP map.
+    The supported MB Size depends on the encoder codec.
+    Only square MBs are supported. The value returned represents the
+    width and height of each block in pixels. The ROI delta_QP map provided
+    through the ROI control must use the MB Size reported by this control.
+    The number of entries in the ROI delta_QP array is determined by the
+    frame resolution and the reported MB Size. If frame_width or frame_height
+    is not MB Size aligned, they must be ceiled using ceil(frame_width/MB Size)
+    ceil(frame_height/MB Size) for calculating the array size.
+    For example, for a QCIF frame if reported MB Size is 16,
+    the delta_QP array must contain 99 entries, ceil(176/16) * ceil(144/16) = 99.
+    For frame resolutions that are not aligned to the MB size, for example
+    1920x1080, if the reported MB size is 32, the delta_qp array
+    must contain ceil(1920/32) * ceil(1080/32) = 2040 entries.
+
 .. raw:: latex
 
     \normalsize
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-core.c b/drivers/media/v4l2-core/v4l2-ctrls-core.c
index a34eb2a21abafe7b0f1e9509939edb9fbedf8030..7eeea60aeab174b89a621dd46375b5d6914dfaac 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-core.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-core.c
@@ -1442,6 +1442,9 @@ static int std_validate_compound(const struct v4l2_ctrl *ctrl, u32 idx,
 			return -EINVAL;
 		break;
 
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:
+		break;
+
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-defs.c b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
index e062f2088490470c42d6c579ff7675be454a29b0..8f895060799ea13443143edd398dfb97f4ba0085 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-defs.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
@@ -974,6 +974,8 @@ const char *v4l2_ctrl_get_name(u32 id)
 	case V4L2_CID_MPEG_VIDEO_AVERAGE_QP:			return "Average QP Value";
 	case V4L2_CID_FWHT_I_FRAME_QP:				return "FWHT I-Frame QP Value";
 	case V4L2_CID_FWHT_P_FRAME_QP:				return "FWHT P-Frame QP Value";
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:		return "Encoder ROI MB Delta QP";
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE:			return "Encoder ROI MB Size";
 
 	/* VPX controls */
 	case V4L2_CID_MPEG_VIDEO_VPX_NUM_PARTITIONS:		return "VPX Number of Partitions";
@@ -1622,6 +1624,14 @@ void v4l2_ctrl_fill(u32 id, const char **name, enum v4l2_ctrl_type *type,
 	case V4L2_CID_COLORIMETRY_HDR10_MASTERING_DISPLAY:
 		*type = V4L2_CTRL_TYPE_HDR10_MASTERING_DISPLAY;
 		break;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:
+		*type = V4L2_CTRL_TYPE_S8;
+		*flags |= V4L2_CTRL_FLAG_DYNAMIC_ARRAY;
+		break;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE:
+		*type = V4L2_CTRL_TYPE_U8;
+		*flags |= V4L2_CTRL_FLAG_READ_ONLY;
+		break;
 	default:
 		*type = V4L2_CTRL_TYPE_INTEGER;
 		break;
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index d17e41d51d2ec1ccb9e8ceb3ccc89ebc4381a4cd..be484156ed35a19229be23ad24fd224cb5a8a0cc 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -941,6 +941,8 @@ enum v4l2_mpeg_video_av1_level {
 };
 
 #define V4L2_CID_MPEG_VIDEO_AVERAGE_QP  (V4L2_CID_CODEC_BASE + 657)
+#define V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP  (V4L2_CID_CODEC_BASE + 658)
+#define V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE  (V4L2_CID_CODEC_BASE + 659)
 
 /*  MPEG-class control IDs specific to the CX2341x driver as defined by V4L2 */
 #define V4L2_CID_CODEC_CX2341X_BASE				(V4L2_CTRL_CLASS_CODEC | 0x1000)

-- 
2.34.1

