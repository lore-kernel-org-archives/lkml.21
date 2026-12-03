Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342155;
	b=s+C1WaRFbsfMjD2Q9JR6m4pY6Hji3FEnAZSarWBo1wOyKNek/Bx9ceWme+dosPsJtRY3
	 ErEpghjpP0YIe8Vf7hkrDH0PfLWE0vD8YN/UR4o3EBEcDObTM6x3Kf6il/w3kAJoqig6T
	 6egPaSriTPp+D+UcyxFdp49p23e+A83FEUzJCHOxQngS1OwA1VLsYba8kKdP8RnYVwJs7
	 lRx8Mprn7WoXgR1ckoMOpYoA5DEkMLKiJ0XPVi863Tb2ydaUwFnIzWkuP0i6IY5Hk3gxw
	 T7J0PjxXf2XMfbzEePl/zOr/HGGCIl40PNv4CKvPGbPtFIND0LK7vRUOMujoE8cqaDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
	b=MBVr38P4VC41loa9WhaAhu97KssQKPEVWRPFgWBv6bNn40VWDlBBPThxxQJJvkf1n99q
	 jpum0gyqZWht2NhTuXW+0kRtA3f8FgICZ7HvpUxEL+wHuAHLajZOoK+9Gta5yhP9haQZ1
	 OMSPxCcPPMPxUYDnV0135WZ2md9Lf/rZe6RBC9YrNnQXq7g9Kd/kz5uwD7ia1MxXI5hpo
	 HSWNIc5ilBkkY2l1bCg3sQScC1zGwuNFjLD618CVxPgceFOY9TtEfXl9iPmT1RZ1qTzCH
	 KfethP6Yi3L4QytxyFEAjvlxRH0E4PEfwp+g6UKh5V0QUzIkzk37qmGW8/6/1R4Bfgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCWKBcWB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y++ptPhD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF89606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF89606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCWKBcWB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y++ptPhD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6FKt3161630
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 23:55:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=; b=kCWKBcWBcwZ1CCFV
	Y7WqVv5ea3WcWNFwyhOEjWdubVPxbJkIpEjQHya+cah169qKKFDA1wDL8O77PQ+I
	l7FGH8DZLeQUzJoS0vDjRmFy/uO/vSGL2O+bzt8u7TmkbiyGVKwbdpkKnj51iOO4
	zVnduPOE+xFHjjSRRVROcuBKmJWJR5YOXXAxtCtjzSyT1+5BNJxmCTln5IYPgI9G
	pMmbFRCmK3mNGdsUu/NzrGlmGDkAYlYDsarxEqlMgyIqvl4Fc6n77aYIpsmO0wMp
	jpVQEPq2HukwoT5ZW1A3pyTBlQ5IGu4+ZvNvJMi0g1bgSetlgcBKPoFzTfUHhCfz
	oBHl6g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21gpd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:55:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-313c7315becso64682eec.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342153; x=1796946953; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=Y++ptPhDUTcP6FX6yJtpYNcbprrLdDFK+dcDpT+wcjx+PGtS7ooGdpksrRDRM8rCS7
         0U2SziwsdcB90to0WPxe/nQvkLyXvQIUTyjGYfvqpX/pzkYNRMa9cWGTUNpeXMunXSIX
         J2+CnrkfRw0yMyCZKA9xLygMTgb4TKOdVAkI9GDfI3CGfnKGvc0yB8Czxgq4XKG41qqS
         zbyRq72ZfbrNo/c7jTCuMPkHZDGSIhrJkNKyqwxtIYgXNiVI8zBR5ELOOBEVnjIRN2zT
         V74R0JVT0PFd5dxz7rqu2wxE+V23VLOLhKqMj2SNzwcN1BqDgNa6YSikudCatSyH9O7f
         C9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342153; x=1796946953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=UdZ7s3sDlyfOdbIHXBmyU93aajf6TJlbvDLnyb+nya6lkS9zY7CFegkPhYWqjj5akG
         bi+3FNrrwpcscLZASDVKPLDfEmue7SU7jMxv80oxjApahLoFQENiT3tsNEw1ZrfgnpFv
         ZkMh+XbkeCzX0ReW4+tG++Bbt6fkemGRVxbIAxGNHgBhsUIHXTc9K8FGjGOdHG0tPbRf
         lG0F/vh70p/TQ8Bn5ucfHjMhjGO8+2nlUupeBxbYIC2xuan7a9lWyIwQ+ta7IujVwIOG
         hk7dWu9/FeWiTkm/DVsgLrrPGYWoJw6TKPqe+27BT2uV/0OJkBxBF44CEGtWzIr4Wxfy
         JXpg==
X-Forwarded-Encrypted: i=1; AL+hErEv8mvRxn2Wid+dZ/7q15/5vhoeeyeD/uM0dYA6N9eG3dOPMh8JyjxlYf92N5WzhO97oqL19ShBm+LuIZg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GmVWCqlzYmzJ5Lw38NND06x+VF36hMfcFi9Qs1pmxYR6BvBuw
	26YXa/g1jJjJd4WVe0RiVkhZjCW29Eu1NTwNwJ6ImrlbHPatqautQ9A55jS8GkUhyQcS9gwzqmc
	yiyQzibEQhgwFADJY7twNrZI5lzwUfUYdT3Hr5fmK4FbqpH+fOmrV6QH4aknpvd2rhsU6C1hTgd
	Q=
X-Gm-Gg: AZFdTZcoEx0XzPhkj7RzzlCUloaKZIovM5KWBvAen+r6KmiKUsdVyWVSC9MohmWcdWi
	G53F2o4XERk+FetXHg5V5FjdQHGB8sF35kEeB+WbIyP0M3vXm9ME5BQxxAQeQHXM818sOxXpKnr
	sUTzSn+iD5Nuw204kBdE0m5qsYffc/Q09osN31DD0Tg+7P1BW222rnmV0GgeGvw99xzeHBVck/Q
	RprYW+mDsyMsHc1VnDNYfDylx+IjRBMmgWKlxoEj/u84sfWW5ZUqmtrPhxdywHGe/ABLir9RGAU
	VXIfNtmHr/gfNBHNJeMZURTl8rxAIys1hwc+TKdP51p+z0X/wgtqfEcHIgu66/HGu5gNrUifTTr
	gp/A0ZZIE3g3IKrwQLpEPy3biyyNEMWDbq82piAHaExeKM8+bamxXzYaLlQPRCm7AFgwmQfbHgo
	+TVzcTq33w5rE4JrXstyeRZxwvXraCt5BG
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr544624eec.1.1796342153318;
        Thu, 03 Dec 2026 15:55:53 -0800 (PST)
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr544591eec.1.1796342152597;
        Thu, 03 Dec 2026 15:55:52 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:52 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:55:45 -0800
Subject: [PATCH v13 2/6] media: uapi: Introduce new control for video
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
Message-Id: <20261203-enc_roi_enable-v13-2-d10229418161@oss.qualcomm.com>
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
        Hans Verkuil <hverkuil+cisco@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=5949;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=sv026//BjLrrFT/a9FBRofcr2RzwFWoIJXG9YvN4haE=;
 b=v57Plk0q+TkBisAPu3jn6HG3fgLsEq5WM/73rS8ZXKbMFdhlKeyZEaUpu1TXGCk22WrJxNEqf
 YafDBL+d1HNCRTDDeKGsYEiHURr6NBBoejD6TnBD1ZsgKI7EJUPBM9K
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-GUID: dWD8TTJpN_NnIx79h4loU6doXAhm0xvT
X-Proofpoint-ORIG-GUID: dWD8TTJpN_NnIx79h4loU6doXAhm0xvT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX2062cwLCe4ZV
 KozjLzDg/3Cyo3zsF7gq6gNdIBk7sZxQdKgNkii1zY6fpx7gNjPPuVd52P4RBuqja41eubldpOa
 b4rdg6mxTmt6ew+rRoLOPOzbVHiBdXqRSzmcXygsdIxSvBQsYjd0G+OtaXi4T9cfaIvXuC7Te8u
 0uLeWJA7nAoW9T8aL24Vvymwry4D24g2+JdDnHP6Fg3dFxSMv/wJEEKLIn+iH4U8TZY7vLrIoG3
 2oq/aXqahV6A8kNX1GKsfxtS4ZZZ0h6/vRBQSFlRbbxIEUn4Iw9rI/Si+uxqVec3c1TpyPe9aSr
 kB9YDer1AasROXSv6wFTVmn7aLXGbS2BZiWaadjGtHxlS50IXpcSSFEoxM1iFiCk/h2RfPpqPvD
 E3YUpthQMbNNgspVQIrWYm828fqRFjq1bcDZQyZvIguZ7whp1p0CXm2DjGKZVO+g/7OtHd+wEWZ
 cy1BnxJaMh/skTOTu/Q==
X-Authority-Analysis: v=2.4 cv=ZbGIpcVA c=1 sm=1 tr=0 ts=6b12018a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Ap6q5WERqFDIfUOaLDQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX2oh0ohl8PVsN
 vQRidoj0556Uu3SpWWemzZe+E0KkSCh6t4Af2NL//OpO6V8QLzcakhgnO27u27BY8C0nlXLukZt
 pQHNO3k//lp5g3e7XSSj1MlV8+o3WH4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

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

