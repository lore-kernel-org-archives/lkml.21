Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908760;
	b=i6fhLeyIrnobf6Ty7PW/xkuht2BpinVXgS/xAkpkc8XvybsMeQcHt11EJdnNjrYNIgSb
	 uLksPDvObMSGqfPvLRCGylzejSfcCjM+GcN85/R/gjMtwNxgOxVTvqAPANS2q22ogZym8
	 GvH4aw/hI/82WhL4HhMxA0qiTcC/LK0knWNWrskneE9WjRnVXpWb7cVBExElHTPqbnZV9
	 YDujNLdjPzr33gsmkjc0ar71QjAMj3VOo0ch/OXou6niGgrONyTmkKJ76JF8xQFkhIUBJ
	 O8ocBpgKndiXPETXe0UolKcUNGcuN5vxkDfXVMq/6fc5gWiuSWPbmC3zj3QzhGs7rkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8bnqTC9069EC8eNnhnkN4pngRe8xQadqODaDuZAyy+8=;
	b=ubCcNH8qkh8XTIkRd91HHjIeVHf3qgCYVLu9fc7j5wofAjQjUaulXGn88BVKAukUbBAt
	 pS1QddfmSnMvDGX0/vKLECjGWtr4OCksT5y8wTnu0fZrSFXBHpHmmBvl6SrGJ/ms3wP7+
	 9b+9a4BDDjRf7g5WDXDE94/v4VOCUV7O8c1qRxr7dhVtTQgw+Vksh/Y7FzLjjZPj8CHyI
	 zY6/kNoE1sxAEfVu6a2shRFrKCcb4/tGUFtRMjT10bh/Dt18gq2l5tO3loVQYLKcp2qJF
	 fGVeSLw1JUxMyxGhNAcSv3VLnyjTPlCxl9d8vw6wjAZWo010YeWW2fVx2rLqjyD8W4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IVjRuWvd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KI7KdYoB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D60606A6B6
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D60606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IVjRuWvd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KI7KdYoB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k5FY2183715
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8bnqTC9069EC8eNnhnkN4pngRe8xQadqODaDuZAyy+8=; b=IVjRuWvd5fvkqGUx
	+Na6mHL21oOSYY3CbUWpDEuNSsXcb6jCzVaA/FOsl8h4CdybpyNfzyvkwEUiBmwE
	68PHGQaC5b634yiunizZq/5KU8WN1htXAF+Xv1F2FIdwvNEQC07OYl5B/DsJXSvg
	GYglS7L0jgv3iC2a8NzhdkNSzwZ2M9HceakbeSeTXLecSOVJWE3qDTBZn9Tx83RV
	v5yBp41K0sYkChZvRgC5qugun67fW6es1PfkMslnaN/AGAAzROmU21RXC+D+kAg6
	17U8wzYUYlb58pnvoAO1zjTgstOhva1z7r6kaCahrDWObw7cGM8xjz7AW4CT83EN
	wVha7g==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3geaysw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:58 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92492ac44faso4510866d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908758; x=1798513558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8bnqTC9069EC8eNnhnkN4pngRe8xQadqODaDuZAyy+8=;
        b=KI7KdYoBxJk0PLoyGv0/VfXR/EKrzk/HoNnKF3iUQOwkF3BPW7sda+h57gPWSZJWdH
         3tm4dzELdXAgqJniGc5u0PyXbHPd3hCU3j0FVTVYd1klWEwcPFUq4d1oi8R8ag71KTci
         HxH39ckBbffAgV2/0TEpPyEFUKeYM10DSF9EUuK4mrEzBZ4lvagU0a0oIDci7z2YBXMN
         1Ou+7o0N5ZKA0vLCxFrU3dWbWg4HtnV+H4U+4YEuVNwE2w/VNBmT7X1gTisz8jvRsUzm
         +y+2AP5/LVg7fbwb2N/3iGkB5QV1oGe4mSDpbW/Lw2SV/BRoYbrB5Hnse3WIUigsg42a
         Idow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908758; x=1798513558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bnqTC9069EC8eNnhnkN4pngRe8xQadqODaDuZAyy+8=;
        b=o1XfvW4G4HTmifZ5NYec3Cf+4ix8Fum3wX1d3Coose5fgoMTOZ6edLoXuqBYT9Dr8Q
         ImDv3oY3aScTZK+VjV1STlgism7d8H1vs1x3ZKUXZ+0N2tY0UmO8uHaWRhv104nABgV3
         us62ReK8KecG5eS0rTtYwNbGZcpCCwphXmTSJcsIAcY4sIw7777IoTEDGwOXn9+jmN9V
         qvbidKXybNoxRXzT4VbFOQPeYhOv22IZUNcIjGTCb5DZrjy2nJ2A/6qS1ex84kkYV5YP
         qPrw7/2NJ79GNBIQBMcGo3yxLjeCAbOQ5GVf/Qs7h2kcPmJXT1kdnguuw6EGTpuwe16q
         SFIA==
X-Forwarded-Encrypted: i=1; AL+hErGl0OpuGSm3b+XlS0PBefs0FcGUJuE8Skg9PEXGtpLI90dURwP7Hxo6t++jNs6NWbkbCRo3ECQkbMEFABA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOBCDNytVqeO6NhIQnrOKBWFXe1/N8iXonLFZodE22WsyXmj5s
	ug60du4zwflxQT8SwSrLiKByldIdInMO13qwvx9LBQf+G0nHzuUd/+p2jP6UWKrM3cwzVGlcaNz
	hNkjo3UC9Ghm3Q9/qKK5BgzZxvSFWpfDl1IPCiAb75JJX15p32zhIOVfxhmzmXZwiXY0=
X-Gm-Gg: AZFdTZfKiZUCPI7eCAmeGiO/UQrGoN8Oe3SJrRkkdc/T5gFaQJokRxKOJeKDN8hnkfY
	c9C/xDBqeaAFRdR9SbqIC7UBXIBFHSRxLXzM6kj7fwJAVE5mvDAsZeK/MynO6T74x945q20Zp8r
	S/aRn2Co/U1MEy7gU+F81NBB3tfq9DoSf9u53kghcIl4vK5061PA+LOZIqVxuthlhgpTLesYtZn
	PIaqB26ZJJja0ywqKhBiaBqZWBfr0JXG8XBV+xo/W1rzX+n1cBKV4PrX8GD4txALL6zgz0Uju9U
	oQH8utD62KHmVLKdLeYOIii0f44jbXsVUhfx5niV4PTcjXQM5Mji55puLubmk99bT72YvOzjX7y
	+tFDKHTRfJs6+Q/onz/9inEfjjG0fH0g2xprjqQ16V6qVUmej+GjUMizGpkbVS0wAOXk9nNhguj
	0MEzBzkmZmG+0NxnwZp0/PVwo0Ir12zVmTjGkWx+XVEWYFBOqB4XfAICxc5rpFABd3b4n/6VnP
X-Received: by 2002:a05:6214:3f8f:b0:924:88a1:e7eb with SMTP id 6a1803df08f44-9249fb6d64cmr16511776d6.4.1797908757614;
        Mon, 21 Dec 2026 19:05:57 -0800 (PST)
X-Received: by 2002:a05:6214:3f8f:b0:924:88a1:e7eb with SMTP id 6a1803df08f44-9249fb6d64cmr16511416d6.4.1797908757129;
        Mon, 21 Dec 2026 19:05:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:36 +0200
Subject: [PATCH v2 4/7] media: venus: vdec: use the coded resolution for
 the secondary output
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
Message-Id: <20261222-venus-8996-v2-4-08c60b614b83@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2098;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sWgw0oPWwfXKVrG6OyJS2vS8xj4m79lTbQUMwjgpK1o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekEjc83RCGgHwO6HFpJolxYjU/dq0SWYj018
 P++UqthXQuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpBAAKCRCLPIo+Aiko
 1SFmB/9IP0Ii8UZxnSMA35f/HPy97SarYnrD7Xy2G0GwLvn62JAKYAmJJ12Ee52HSAXQrlkeGG+
 5dhVpa6+1X8+rFpY9PpZvCjtQFDQjiBeU21fEwsgCBEY/GXTJ3HHFxiAeaAjkkPzQEzzDITfnQ3
 qqScht/2znOahCCcQNcA+VBJcO4Wz0qLuQYpnmibSVVGbDcvLUKLqokFRK0fsBlo9br3KPrja0x
 LVZikumIx8A2McMB0lZA+AhGdu+aGzlr381DsDRG4W+pqNNdPCyAF0XJFRCJCHYqTXAVq3LUKhM
 eZnVYKgCZHYCHEojn0G/wNp4OjnhpCDLZ0VgDCWqDktQ1EnK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: z0zrASZ0LuwtSSX3D2lVkAiRCeaCtb8T
X-Proofpoint-GUID: z0zrASZ0LuwtSSX3D2lVkAiRCeaCtb8T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX238muNBnelMF
 o7FP9OYxqWtzhBxzHcxKLINhqRFG3r3LlNmbFAmsnUgwAz7oecgbnAz7xoLn9x+BTAIS4tHF4Rv
 rSvQNrjuNIuc085h3xet3c4F6pa4pmIyzZziQUYa+t+Jz9xbc4VEeToriMhf/WkH8SNTL8dulBQ
 Efs0LJOxc3BB4SWR15pauie6GEa+rUY1pYt50ybMJ+hqohQSWadhSeZvscTa5a+YuSO3wxzf+ap
 Qng/ZNsw/5qhxhKk62yBKQOOZRqjDs9/U2QRenxQ9rpzl57KfFCWGuUBOKoXG0c8E84SPI87YPu
 /PVD+hdUrXiExqnho4yMZp8xs9B/shOoEHYvwfQMNHCBP7th53FVNDgxboosi6z/loUeXwBwxYL
 jhUHQM5ZOmbMXAdU0+FT4oy2/BqCsCEksf7Hg/jnGvvqIAC4H1yPDQylnQaAkS3pbAQk2f1bQo2
 5unhtdVzdHZuz5Kpxjg==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b29e916 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=FludtBC_P7Z5dz49KRMA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX6m7cnS+kJkRY
 WckzyPWJWvmDnd389pmdc99ryYQs87EEX33NpL0MTFKXamXFiVDh+vvlyt2n9JP4SR6ejRQgQkq
 fztiHi3FVQ0lECAIhNq0X7dJ2e2aIfM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220009

Decoding above 1080p makes the firmware report
HFI_ERR_SESSION_UPSCALE_NOT_SUPPORTED (0x1013) on every resolution
change, e.g. for a 3840x2160 H.264 stream on MSM8996.

When the secondary output is in use, vdec_output_conf() programs
HFI_PROPERTY_PARAM_FRAME_SIZE for HFI_BUFFER_OUTPUT2 with inst->width
and inst->height. Those have been through vdec_try_fmt_common(), which
aligns the height of a CAPTURE format to 32, so a 2160 line picture is
advertised to the firmware as 2176 lines. The firmware decodes 2160
lines, sees a larger secondary output requested, and rejects it as an
upscale. Downstream passes the raw dimensions from the resolution
change event instead, and never triggers this.

Pass inst->out_width and inst->out_height, which hold the unaligned
dimensions from the event, so the firmware is told the coded
resolution. Buffer sizing keeps using the aligned values, so the
allocation stays large enough.

Note that both this driver and downstream classify 0x1013 as a
non fatal session error and swallow it, so this only removes a
spurious rejection - it is not known to change decoding behaviour.

Fixes: f012b23d64e9 ("media: venus: implementing multi-stream support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index c1d508c3525f..c012f550cd31 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -842,7 +842,12 @@ static int vdec_output_conf(struct venus_inst *inst)
 		if (ret)
 			return ret;
 
-		ret = venus_helper_set_output_resolution(inst, width, height,
+		/*
+		 * The OPB carries the decoded picture, not the aligned
+		 * buffer, so use the coded resolution here.
+		 */
+		ret = venus_helper_set_output_resolution(inst, inst->out_width,
+							 inst->out_height,
 							 HFI_BUFFER_OUTPUT2);
 		if (ret)
 			return ret;

-- 
2.47.3

