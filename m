Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126901;
	b=E0dWiyk6DEfVrmShRIgHwB2dtJFnCz/TsMqkd7Q1adoFl1AEXneID/aI/xKe/6M/WQPc
	 7b+SigrI5lKywDc5hvBFEVLrZQKSyJUuPZXU5FhD6aMryGitCxMsICV/XLSKLpIHAhhER
	 WrDlD+jlSiy5o66m83v6nRKqwWOq0fWnDXN0z1akh68wS8alzWdvCqjEC4koIPlq0dAx3
	 cWJJkRZbV0SX3N9siYRZzxuNn894P77Z4nvNId+H2HxjK86MCsCT7hTyB7pb0l9UheYXr
	 v+7UNg4Bc3R5z57Jhx4504n1ltuHhSZYmUcXpljVpQSwQdr4p7+oRzD6Mu2JQfSJVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=91KbB1kd5wmZ1/JFppW795divKtuxC38EOw3QeI6ESs=;
	b=N+M2FFuDIAtP+a89CkINHCWLTXtFgHItZiBu0PS6pW+KSQa4aDanv5HSrO02pNbx01Ey
	 rtlluXytal6duOlbkvhzjr2yGoLJNEd2/jAS+oQtPUGfLB3U6FWkKdxqsFJlcVhbTU3fj
	 7KrC0dcFu/yfsUX4LgoKC7uwZAOJefhvnNW5+GTB+JEYB0OvAr7rcDa3peieUovUVopO5
	 IsIIZSXTwKyeUTyJsAKb7vRwD3qjCSZHdI/fRfnrWhRMYEJsFj2AQUFWOfeJZL5mTvgzJ
	 RYbn8mMO+2n3khNvJpoMJEcvAXMNMKpCWwr8ke8gFm1Hs6y6uBec7rIXOU6T8eKedJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ozn/dpxA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BiKkN/vO";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787C8606A33E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787C8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ozn/dpxA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BiKkN/vO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD186TV649619
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	91KbB1kd5wmZ1/JFppW795divKtuxC38EOw3QeI6ESs=; b=Ozn/dpxAiT/W7EOp
	VmEoEAX/hkAE8VJl6D+J0Q2MeE/fs+jZuZ/S1vMrHQJtEP8YBLR6dF0Q4nCfExvc
	Kr4pdgpL/KTDlcdXVAHAjggkrXly1Qbc5cAKXOM/JRfKtG2+J4hWqnk/kUJFHdbH
	j+dG+3+EjGdn6l9BwI0LTkaB+xbXSnhk3cfpSj02RwZIhqqEMtCRfQV35ji19QyJ
	oFLxviY2nxXFPuyBoWvakRGEotG0CAfOj+ge9YQ+DPM8Kzx0247stIGP65sKmK0g
	qJhxNmX9KNxnMSkhXUM+qX0WDj5o/rgS+u90jWWAlH8vz/UdZ60G4Up3XGGecxRB
	zgptvQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9sxn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-948d83322f6so366848485a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126899; x=1797731699; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91KbB1kd5wmZ1/JFppW795divKtuxC38EOw3QeI6ESs=;
        b=BiKkN/vOVqiDV8DsLJqHNdMs2tX+mV008VTzENxw6r0k5nEosZGiJjKa0CVLWPaaZ4
         /OMePqW6SC+HZyCohDTW5rPndOoepoplt9YVthih6BJtpkw3HIy0JBYjYJvbczANMmk4
         cPDaQmsNyATob7Jgt12cHinL0SEX+KH2FQBuhnmxc0Zz+5ccgulZYO8P05GxHpuy7CBu
         jWU+A/7LhMPv2rWedHFKTUyNgdiohm6Y4bR8Irx7wqQzXRBeEFhNKzR4S0/dODqtRwga
         dIguu6Du1Unj/EoTC1W7C2hjS1PrInJSQrEqOODpWMOS2Rkhlox33cry27uZmTozHuil
         qdTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126899; x=1797731699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91KbB1kd5wmZ1/JFppW795divKtuxC38EOw3QeI6ESs=;
        b=0M7JZHBFjOYsaRM2U2VoZkwDFbIJo212MIJUEgmqmbaXBeFZl+1h9m48BwWW31Hkn5
         KihL+Pr3Ti58juncgw+jRN9zACr5xxOhaNAkC4aWHKLfYtJASQ3OD+T1eNVkTPFeMwyJ
         mdfKxa9o2ojgNfT4YnDvI1DGXxY88H3+xvFNjgkdBG/Qc0oQY1prnDwksIvsmYUUg4R5
         WMEwA0j3ybhSVXrWSiR9Kgs1d4MXwDsq9EatyfDScJZqTiUkCFqYHEhYC1oryp50X4PH
         XJSG3hhQW9bL9k6O7axlftSK4XcRXJCLu1yA1J4qCnk3WJUH3ytUqfCfL2HlN2/qz6sY
         oYOw==
X-Forwarded-Encrypted: i=1; AL+hErGsMmO7etCnDHv+HMnKoeHsZPqzWQMiwlOKln/lolHEZoQBQXeuMq+ZzLm3uTww2FTlyu000JKXTsrG+k8=@vger.kernel.org
X-Gm-Message-State: APuU4Z92L90iB2I93QauV3mvg5wewUqlL4dPGaW05h5LxbItbCHuUa+3
	nucq0/KSwkXljZKc0dnXRXLQdwlYLiuKMHLgHb8wvmWbhEGlQRGUyv65wAq+rxISsQSd+KCIGNn
	2LrUM7JmFkWXZZ9BhjZaWScD8tuSVNQSYWc7BK2BiKzbbBR5ns26X1naiCPKXWhL13Wc=
X-Gm-Gg: AZFdTZcCVtIGJ5UoqwjF2lTDdCC+wTBB98xrHb1/VezBRiR1/PUm8t5lWUv/m202L2H
	nCa7Z8ugnvIevrSDx7e+geZwoUIYUqFqYzrTbD61RpdRyqteErfMUqpxub5RnRDFuat4hVJqTao
	YqGaap+uRHjy3dHvbKXty/ayPXmMzEwhxL5qqs44EFOgL4VIn/JK0sUloc+2xGQPUjeLoFhJusl
	I9SigxigBZ9xV4IY24d8IcA/q6eSPkPMgSkLV5UWe2GouegArbSVK4gQa51m3IVPc6aTemtSaEL
	xZNAi1p5PeZvD+YNrZULJNmX2uBlWyB4eq4GdPQI6FF20x6t8SD7gF+IwRXIGB6NcFqQJHDA80z
	PJj2CxADoSbpWbXGU8fWefSczQKHXUe4tmtLqkWh2T+ZIsbHlbOIkr8n3B6C4zLr78p01/KM/mx
	CzOwygMc9i0Jz5+TNMpR1itWr6Ub0g82icaKuavqnyuBx476hh4KctUwykn7YO1w==
X-Received: by 2002:a05:620a:410b:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-94b003f48afmr400776285a.60.1797126898788;
        Sat, 12 Dec 2026 17:54:58 -0800 (PST)
X-Received: by 2002:a05:620a:410b:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-94b003f48afmr400774285a.60.1797126898360;
        Sat, 12 Dec 2026 17:54:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:06 +0200
Subject: [PATCH v3 13/15] media: iris: add VP8 encode support on Gen1
 firmware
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
Message-Id: <20261213-iris-vp8-v3-13-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6203;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/5V/ipXOncMq7/4X2F2ECdnMQJt89Vuj3RQlrAEdW9E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq7ZmdIG7taO9rqWONk2gcUbSd44cO2gP0b9
 3rcBGIs4z6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36uwAKCRCLPIo+Aiko
 1ashB/4q2tKqDbDmoTVuKpfABzWrF1e+sU5neudklMHgPd54ZSam3qcHL3lLYigm2DM/7yJyItg
 4fKs0mA+OLTbFsgLr9lLCtX+XTz4QTAgNW+C0L/gMnlBz9swCiH9PmCR/pC4yiQ9bGYyuRbwv4J
 cziaXUTxZG7fWOI+1Sz6ymmL3ouetq9HwJibbxtWXv0lVPay+SEhZewPS5pIV0Dz+uxnnLj0Wsi
 ZT9GyZgpDEM+3OelM3G1cP1QdlXB0qVCbmVlxS3ku+HSPDvGRm01yrilUrH6nv03kEIvWBThd8o
 o3JiUdYngGrqg78vyeOcF/5TDzhPPSupacNUePYJ70xRWhTY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXwoCQ4FXa7hhm
 aV76RsJ62dLAq6R78jZi/UQoVu98UOTZQVGuXpiKG1LC5NZ1W3KJiT/mlB8A9ML2gfder62AsVx
 N3Y64Mic1oIxzysgnhqcVA1QAVyL1Vo0SxTl+WoA9Z82LkkA59qQjTu3woxWafVHXLgVw7br/1t
 /tYQi9cD+9wFpt9L3p4dERK2AApeE4LxcsGhJ54rYYuiJzCrT8+kKp9cvZmR1v65iX/PXOtEOPZ
 VJZMhUTHUQo+5/s8kQBSRR4k1v/dXcPREfPujRekNnfmyC2zEuw23vDkq/1FdQ4uY3u27EPRN2A
 wxvsxXBxF+ix5Lh4ERukgv/BNbGgaUbLSBWeKmDANnG/uAtexShYN8DsLjW0YEy/f+MFI9eVCpa
 8YcKUc58U6lOASwK2yGi1W0tJhODQF5OFFWJTOxSbknB80LRDb4NKuXtdoszt+Cs4EnJI4QYXAE
 1iq46CTjDB7zW5TT5Ig==
X-Proofpoint-ORIG-GUID: dpTagZjV7nQa4EshHtmfG-4VxemqvjPl
X-Proofpoint-GUID: dpTagZjV7nQa4EshHtmfG-4VxemqvjPl
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfaf3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=RhhBY9JSujscMo38ao0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX4mTbOCqv099y
 7UTV8XOavOrAdIXl/Hh40hm5Fe5XQWX1/PEaSTa+3tPTsSdp8pmv/0MrGc54HBqj4Y5/iKzedvy
 F9rcNWv9GGZ/Wv14fx8E1CoQHSdpigc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 firmware supports encoding VP8, but the iris driver never
advertised or wired up the codec.

Advertise VP8 through the Gen1 encode format list and register the VP8
profile control. The firmware takes the VP8 version in the level field
of the profile/level property, with the main profile, the same way it
reports the version when decoding.

The VP8 encoder also needs a SCRATCH_1 buffer, sized like the vendor
driver does: the H.264 formula with 16x16 macroblocks on a single pipe.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  3 +++
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 23 ++++++++++++++++++++--
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 12 +++++++++++
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  2 ++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c |  4 ++++
 5 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 1608d7e2fb9d..81b10a70d5d6 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -639,6 +639,9 @@ int iris_set_profile_level_gen1(struct iris_inst *inst, enum platform_inst_fw_ca
 	if (inst->codec == V4L2_PIX_FMT_H264) {
 		pl.profile = inst->fw_caps[PROFILE_H264].value;
 		pl.level = inst->fw_caps[LEVEL_H264].value;
+	} else if (inst->codec == V4L2_PIX_FMT_VP8) {
+		pl.profile = inst->fw_caps[PROFILE_VP8].value;
+		pl.level = 0;
 	} else {
 		pl.profile = inst->fw_caps[PROFILE_HEVC].value;
 		pl.level = inst->fw_caps[LEVEL_HEVC].value;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index d3f579f43153..5e38f13e72a8 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -147,6 +147,19 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
 	},
+	{
+		.cap_id = PROFILE_VP8,
+		.min = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
+		.max = V4L2_MPEG_VIDEO_VP8_PROFILE_3,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_0) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_1) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_2) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_3),
+		.value = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
+		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
+		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
+		.set = iris_set_profile_level_gen1,
+	},
 	{
 		.cap_id = HEADER_MODE,
 		.min = V4L2_MPEG_VIDEO_HEADER_MODE_SEPARATE,
@@ -470,6 +483,12 @@ static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
 static const u32 iris_hfi_gen1_enc_fmts[] = {
 	V4L2_PIX_FMT_H264,
 	V4L2_PIX_FMT_HEVC,
+	V4L2_PIX_FMT_VP8,
+};
+
+static const u32 iris_hfi_gen1_ar50lt_enc_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
 };
 
 const struct iris_firmware_data iris_hfi_gen1_data = {
@@ -891,8 +910,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 
 	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
-	.enc_fmts = iris_hfi_gen1_enc_fmts,
-	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
+	.enc_fmts = iris_hfi_gen1_ar50lt_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index eebed65e95c7..16d2c9d9b375 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -543,6 +543,13 @@ static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_hevc_levels[] = {
 	{ HFI_HEVC_LEVEL_62, V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2 },
 };
 
+static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_vp8_versions[] = {
+	{ HFI_VPX_LEVEL_VERSION_0, V4L2_MPEG_VIDEO_VP8_PROFILE_0 },
+	{ HFI_VPX_LEVEL_VERSION_1, V4L2_MPEG_VIDEO_VP8_PROFILE_1 },
+	{ HFI_VPX_LEVEL_VERSION_2, V4L2_MPEG_VIDEO_VP8_PROFILE_2 },
+	{ HFI_VPX_LEVEL_VERSION_3, V4L2_MPEG_VIDEO_VP8_PROFILE_3 },
+};
+
 static u32 iris_hfi_gen1_find_hfi_id(u32 v4l2_id,
 				     const struct iris_hfi_gen1_id_mapping *array,
 				     unsigned int array_sz)
@@ -578,6 +585,11 @@ iris_hfi_gen1_profile_level(struct iris_inst *inst, u32 v4l2_pf, u32 v4l2_lvl,
 		pl->level = iris_hfi_gen1_find_hfi_id(v4l2_lvl, iris_hfi_gen1_hevc_levels,
 						      ARRAY_SIZE(iris_hfi_gen1_hevc_levels));
 		break;
+	case V4L2_PIX_FMT_VP8:
+		pl->profile = HFI_VPX_PROFILE_MAIN;
+		pl->level = iris_hfi_gen1_find_hfi_id(v4l2_pf, iris_hfi_gen1_vp8_versions,
+						      ARRAY_SIZE(iris_hfi_gen1_vp8_versions));
+		break;
 	default:
 		pl->profile = 0;
 		pl->level = 0;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index a834135954d9..d7cdebcebef7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -68,6 +68,8 @@
 #define HFI_VPX_LEVEL_VERSION_2				0x00000004
 #define HFI_VPX_LEVEL_VERSION_3				0x00000008
 
+#define HFI_VPX_PROFILE_MAIN				0x00000001
+
 #define HFI_MPEG2_PROFILE_SIMPLE			0x00000001
 #define HFI_MPEG2_PROFILE_MAIN				0x00000002
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index e74746d73ea7..47388036d1b6 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -2042,6 +2042,10 @@ static u32 iris_vpu_enc_scratch1_size(struct iris_inst *inst)
 	} else if (inst->codec == V4L2_PIX_FMT_HEVC) {
 		lcu_size = 32;
 		is_h265 = true;
+	} else if (inst->codec == V4L2_PIX_FMT_VP8) {
+		lcu_size = 16;
+		is_h265 = false;
+		num_vpp_pipes = 1;
 	} else {
 		return 0;
 	}

-- 
2.47.3

