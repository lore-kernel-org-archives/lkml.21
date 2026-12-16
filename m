Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462953;
	b=bizefNaX6t6f+wpfYiNip7XwZW60dIPCE8cAvIiq2U9Gz5BcLPOVq7icabYSWKL0358y
	 C5bNnZ/aFsEa+g8iRO08PAsKxb/Bem7hLJJyWZAS2ZV21lWPl2xjMwAVwl8S87+z9Rqz7
	 xRvXQs24D/cvQhvw0RH78uuk+RYeRSkLdtSTenWOzIET/+5Bmbm9xXrS9Zv+zqtq/DeS0
	 5rkhNk/8K7LTNr5jsUvfwMBmXHloA4LlNM8DLzsyRAhlxMaCNpQlrCTBgcDxWRU+8TcWC
	 TSIjhBfJKNmnCzsyCf8cK7NyqIf1vjoOtEtkp7HnSmoD880VLhf1o8SGhLDD5w3Iotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l1N84wLiwzAlndz3jP2UObEzr/eYsMfzqqsb5lZ2hB4=;
	b=AhauxqeNtQ1VuZUSV7hBrxRJ7x+cbro54N4FTgPGdMsbGOyvH6FP1zH2G/uwMdCFKjzW
	 7qa8AzP8ZXC2Rljq72BqqKaCedNZzVZUzEC9pm055qJPv072kcI8lvJDHWmAgv3uoZ2UG
	 17BG9CGx6OVnLw+jrBEts+3ylYUuPIguvlhF3RUdtHRXEC4gdhK6qgNX9CvwuCj5xjmA0
	 RaWHmUuK6/9oi6UDDAzmd9MWQ3zFvTRJb0hbDxBjuC8axaE76zn0dQIi9wXCRwWdWOm/Y
	 XKD0oC6Tkzz59X8NhPRxLY0oLWtfOZ3T0QkRbLxwKIx3L9s9m1p5cdnm7ocLGGMhTvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6wL20+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TVR9W/3l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C38606A6B7
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C38606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P6wL20+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TVR9W/3l
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6m5C325331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l1N84wLiwzAlndz3jP2UObEzr/eYsMfzqqsb5lZ2hB4=; b=P6wL20+quoa90EM9
	ujtTMelOItg7Pe82fgGosSJaXDGzKUo5hWw8Vw+4WXkMVp3s9GmxIA0e7E+FInJL
	Wy54Ggc+SFmC2Mqh/Q5D/L4nOmJDTJcWkmBz94mYZqCZfH2OD/3wi42Go/oi/nBQ
	WK+YtUCZb0cLc30wWs5L9jiZWLRs8YtOmNaIm8+YYLxhn+5zoZzlIWvNuj13/FS3
	rgmzK7RCvkjbwv4grUxCG93sEyCD8QLw+SBg6MuIaftfuPOr0cEiOulroVkvTXJd
	rm+FhurG6budW8TZr8XIVH7Hb2Eb2M8Xf3YLKZ4ComVWfIzyOdVR4bGbqyB3w4JV
	Ls5LJg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abn0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:15:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so39685585a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462951; x=1798067751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1N84wLiwzAlndz3jP2UObEzr/eYsMfzqqsb5lZ2hB4=;
        b=TVR9W/3lBh8LXZI+iyMIkCBNHS2jbydEAX/p0NQd9BK8ImJ9+ezN8FQRlcEzAHnGpD
         3DbsVOckfuKOgFtHq4S/PuCNLLIU8RB4UfH3j4x19KN3mAkirGysdMBVMq/2OZPrWwiL
         SUWp13rRGDmx8ZfBZFY5YIHb2hJ1kgq1di3xsz4gX1fv9VLBKgnZEV3eqOoIy+MO9NKe
         n324om02zladxv5FNpF144SrKL7MNCAQLU1tsVCmhXOlB9uvezV4AtnsRt3DLBJ6SFVx
         CRGvh4ji1j6FMfMhP/gD2wXNwJ4rUluxCAGoOkUKx/9o/+NdPuOBfsOrYxoz0VK4ueAT
         pnXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462951; x=1798067751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1N84wLiwzAlndz3jP2UObEzr/eYsMfzqqsb5lZ2hB4=;
        b=A3YkisLZKiyN+2eVL+wbsaWxcY5fo8/lHfqEuMnbAV0Fn7Lswr9LH1pA1U9GOnqTbW
         O/7cjXkz/sYlCnvfUM2HjsV5doUd/mfIx4ulHQPllQxI33WrUB9T8WRHbs2/ePSU5TDn
         lgxp/NrVet5DWS8YDMQflZzHLQpSmH3wjwupEP/svk+ZaW9p0RXZFA9pokf582meG21u
         gYXzAoBc8VCBNUOV1hzX3cEZxBKfNV1QQeLm8l9HVT1vWPChShK/ctAxaj4tSLxRFXCr
         G1BRc5ES75DdR5xJAvn8H0SZ+E0cf/L1T7R27hqmE4eJRtimAU7nIKPRzPXl8Q7uGNjt
         phAw==
X-Forwarded-Encrypted: i=1; AL+hErGm6npDDHtcfxqjIyTS+tLscqNu+iyvKv/gvjpJ5CB4rPaXA7P+mrhLB4t8z19b04ql1LLzVzFeQuI1KfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqk9YhgWMnaOWEb8/9A2vD4xbS5cUGBCQz3nAh4ZK6COywDuj+
	P3m+4o+hmnDRjsCRgp/8OO0yucNfg2eizp1+aVC/2oRs2v6DGZHgZH6Aikhr1UOOEPIh40eraNw
	QBYZTvd/K86QY7UJOtxRw8WqzveYe0icBAfe/jf0nPpD3vLtMAfZUuxmD3Z8gIYSC46qMCyAGLD
	A=
X-Gm-Gg: AZFdTZfN6c0GOue0CWie7An7EudyMuUvoaDRYx0l0+FQKc14GJRjr6fmZYOgnL/xYIZ
	ts4eoTVJYOc7AUx1tTVk846pm2RDmtaLvMABpDAC84tO0aLdtu1b8J0HVgsUzl8M2Hf73oGavL7
	34mBYHBdQHvpG0ZfNYGnHsK9z3et4Iv4cpSlsUeLMcmIHbD1k0HqmS/TZL2CTldB2B49woJu7Nx
	ei3Nz7U7hqpN9VdjdMputgQMdJ1RVFqBvpcSE3XlK96n+Jc+NnLjLR7ZrtgrtSyHckDXmlVYAhB
	Y/PR+dqXkioMelIawXUshvt3ROFLUsUJp0HnJL/9jEHSpmS/ZOsAYnL7LYkQNst5HCOMYX6EMdW
	t2MHLiDU/EW7chr20QbH7cDa/Siw7OIxNF8gZnfXmt6/cR8Zr3ql1+Lo8fzM8aYINOS1qzMDHLu
	zhqaVk7bWz7bINyaXFoK3O5kahwTJmn9MtMFE+i05qmPxO9Wu2r5LSZwtfhFLErwnkDn8dQMiZ
X-Received: by 2002:a05:620a:a505:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94d80fe396dmr538423385a.73.1797462950887;
        Wed, 16 Dec 2026 15:15:50 -0800 (PST)
X-Received: by 2002:a05:620a:a505:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94d80fe396dmr538418385a.73.1797462950391;
        Wed, 16 Dec 2026 15:15:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:53 +0200
Subject: [PATCH 22/27] media: iris: allow level 5.0 H.264 and HEVC streams
 on Agatti with Gen2 firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-22-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2763;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0a13qxcZCiLdVYERlkCo/cBuQbaU6QVHA6/HOcZkBpo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxty+VlArQGwjzb3wPOzFG0m5lRCZ6eheS/iG
 vDRTLWOaamJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbcgAKCRCLPIo+Aiko
 1YM7B/4/jTFtByII+f1WyDdkloFTZ1NuazAcwj2ltQHHkTBbbN1ftlgcyKRahh3lTbU0f2GFtm1
 Ptnn6UMk+1OA3Xi6SyVxLEOJzcNBWv2vz4zQWXyylpf6TVZLjazn0OA8kIpC21OQtmkz1yEDOQU
 ZABgmvkHdsEqD7TI8IadhyNJjGU+WhIfoVHPsNjhK5LccCjrihRzKfjofEzFg0O0nuBaSg5+COM
 mfJ4/UNB0IqVtxbl6kE5zrUjOM3M9Ly85PJDWxrET1+TDcSx0sB8dXzUVYBSwAVgrPp7JalzMHv
 WX8z9U6qsYdqHxdghLFP/q7jLG6d4wMop++QsnluLI6Jc228
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231ba8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=5B8AXa6kyQ7LqHi1x20A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: EKLixGYQqKwu5fEE4C12_4DZIdlCMa0C
X-Proofpoint-GUID: EKLixGYQqKwu5fEE4C12_4DZIdlCMa0C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+lo7ZCKAnrB4
 tAH54AApgvWr4AvpqAlSx/k/vvajpiw4HRrKOW9FoyUPvjxz+S7iSIj0HOEL2jsSpWMIltGIR+C
 t6OuafAqTYXG2cLHrjXhfq1WaFEHMP8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1TKLw989v7yL
 HzQXPEZSvmFvAxgN8PaIb0Q7HCnF0nL7zPWaYlqoMEynzD+oIZqgfsIc0fuAbeXdwM39eAHyYZ6
 gasSbAN0Ksb2PWNCCiptvJV57KmrKAnJF3bhe/vXIk0ZvdAYHhWR9x7fEL29xuEeM3VxlvsFZdI
 XPwgYxCY2DQNKfxtYgw14/b5ZRK5hb9jtAdoBICYAWyDauglkKHN2qXVMzXff08AMZ/08nUTfKR
 zCuGZq0xZf2rSEmslS37ZiJ5mjnlO6gadXfc4BEd/+VFt9icEn8/yR1Ld6WU/6Ktb6hxU/pmlpg
 klDProL9xFRWpKvzQx/S46Xk54gg2Z3qIlce5ila6ysbIWeoH7TUv3Yzgv3NWsUr8emXr5m/o4I
 vPVbCD/B2yaJXe5ruQKptIiGJi4OulHXZ62JGzIVIFeLXcBMmuoNK8BAuoNbQISMuljhIOcz+II
 miTIgeg7Dmj8+p+aMAw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

The Gen2 decoder caps on Agatti cap H.264 at level 4.2 and HEVC at level
4.1, the latter being the default rather than the maximum of the vendor
driver, which allows both codecs up to level 5.0 on this core. GStreamer
builds its sink caps from the level menu, so it refuses to link any
stream signalling a higher level before the driver sees it, even a
416x240 one. With the Gen1 firmware, which advertises up to level 6.2,
the same streams decode.

Advertise levels up to 5.0 for both codecs, as the vendor driver does.

Fixes: 4278c4e87a2f ("media: iris: add Gen2 firmware support on the Agatti platform")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2..4346c64775dc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -2094,7 +2094,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_dec[] = {
 	{
 		.cap_id = LEVEL_H264,
 		.min = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
-		.max = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
+		.max = V4L2_MPEG_VIDEO_H264_LEVEL_5_0,
 		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1B) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_1) |
@@ -2108,7 +2108,8 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_dec[] = {
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_2) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
-				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0),
 		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
 		.hfi_id = HFI_PROP_LEVEL,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
@@ -2117,14 +2118,15 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_dec[] = {
 	{
 		.cap_id = LEVEL_HEVC,
 		.min = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
-		.max = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
+		.max = V4L2_MPEG_VIDEO_HEVC_LEVEL_5,
 		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
-				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_5),
 		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
 		.hfi_id = HFI_PROP_LEVEL,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,

-- 
2.47.3

