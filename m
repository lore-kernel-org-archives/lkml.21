Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316829;
	b=1P6zMEJ0OMUVmiWX9zgrdoqR/88KlIPF5jdbaAMsJr37G1sTol1uEjQDCNgD1GJYQKDF
	 JpVRLqXCSVQg2XNxiFjvb3nZ/3n1spBRFwrz1VDXaXRSVRLMjRnxxyxeO33kqUqFSrGn+
	 DJhNeM1ihLn0jK70hBX4pNf4MGpnA5/lGgx78hJ8S9g1GVkQyJy7C4ufEVdZor2L/8qXO
	 bIOxLmixGpTybisoce6M7ue7NRhI9Vs63r0Q9BDlxdOSSfYGH0l6aX0wK14rgcJ49RNmf
	 UHQbccBcfjIETcC5xfw9k7F+f/VMCdDGj2PTrJCktDbrJkpk7gJ3Veq5by6IwhwqTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
	b=O+1Ky3d5bIyrP5UqDG/+lYzsdOyTSyNps7eDa+bSX5JEoqKDqmBSK/uRJgCohsT3nZfA
	 +i5wjkTCsT/SuXcodnDvYgJqtMBrNgKqgzcDzsV/cCTvpQgK0xg0HUp66y23F8GAt29Rv
	 etPSaVS5Q6FzQeD8xJ53dfKeaBqRq2v//RFlg5XfkljhqmoUEhXmZh2Xcq4kpQcnEwpuE
	 q9NEbUV94KwphgZqImBaW3AvZf9lZk4O2fctYoOaYjFdTpOpAduRjyhzU3mVi0CYBtMgQ
	 d0EGDG4aYIParAfGDW8YvJdcudPfTIYiYLwzvZntYEy7DcWY2oFejI7+hu88jJAI53Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRqrk461;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7kjkPru;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B990E60A260D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B990E60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRqrk461;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7kjkPru
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmW5s3919087
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=; b=TRqrk461HcKR3Kd1
	31HhAjd0sCICJ+WZ+t74wWrHXu90e62HRRabTrSe+SkCk+fPaXvW1jFOmS1yPwoi
	s0YFTIQV8J6KyIIy5gbkcFLlvBWlXoElhI8PFFDdPXZIfg58ThJfipMLH2oFdKbI
	5cHtsJPlXIGsQebD8Tp+W5lSnsVyYJ/+uVk2XcSoxMn4VyaALfJVx8nc+DWEQ7ms
	of9LbOUQ/HRuT+hQ36sMItnSgr4VmOOKwQkB9XiiRDn4Rx93D0wFcrB9N11RepUL
	ATKrKxH79aYQLdmV7ZGQsLYvvBIKPD7bztbYjKpVbZ5ncEQRB7QWy2pW6x6gKDSn
	9OrNRA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq182y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:47 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-998a2b06e4eso2785321241.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316827; x=1796921627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
        b=O7kjkPruxkUVDEUgTDHFsySgJApb79sPcemtaFxMFC1T0267GgJtNL9wirrcsJ101U
         fZfM3QLkfYjoqkcRoUNM7T2+/kDnRInvYp6ERgRVy1uqlnp5peMtOkGzhl27uzaL4eki
         QOuV3hHy6ydMBWIV5/e8kdW1OF833UduMH2Ovr+dzAolj/OfVFCByD6wl9vmtsY2xdgn
         BFkrNp+yPrk/z7+lFj46d8J3tA7KYSPWOaUs5lrbsAHl/LHulC9pJSZ4Pe1mrd1pP543
         3J97VX+UQpYc160qfUoNeq6QZtDUkPNghOjHjRCW/k5JHHYFqR+rpb89yUHSTd24ehLP
         ukuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316827; x=1796921627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
        b=G7IpdOfJVW6ozzy+offN65zMCsuz2VpDnEx/UJqf7ezb3KDA5YSbQxF1xnglPTMHl/
         xop9mB8O983u0rzN4/5YoQSjNZzRfLfepQZ+nKYuyu0APFhKo/rZUJrTbN6LUWTEo1Os
         Gsrr5h7IRrfcdDSN2e/qKWPrfZpToHncGt5EFiSMWIeAUgEi8OmqtU/GqE6/RF1TasjC
         MZ9VHEe7vZRn6d3MFc39r9Wwxs15X3VTynrYBqXyYQQgX1ZO47PXwVrf/3IfaAOkGrxG
         XUaY2L1FCOLwbGbsNd6wUfpWBWfyC/LBEqghmz9qYNwgfc9sfa0dfhK2JM8soH3g7xY7
         Xfxw==
X-Forwarded-Encrypted: i=1; AL+hErH7OeZ+EijLCMQsX31Y1aSroh/5y11PenPtF8uF3fcCX3K3qVJ3eUZRmDirm54ZTcKKyFnGOcVxj7mjIgg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZomNKuhb2KAaB2DxV8KZpYTraWkAYQSyKXbbcRcEDT9N8iL3z
	y0dOlxlw+GDim7CEB+Yro6Gj5ewjuvsSidCYcvkJf4Wq1fov79GxTxgzvBqVtTj3rSy79QGO7xV
	a62dSgMyhL8Rtc4/jEHqjh9wFfm35/N1NOWBP+Mr4vPkEaLE/yiIqAM0C/yZCIxX7nrc=
X-Gm-Gg: AZFdTZdZgi1uJPEhL7GhuXpMwii+9R4+Du/DN8JCXnaZmTEo2dOHUQdqZFw3Tb4G//p
	PqBnvPF6mowNRcAh7rofg+147zREfEo5eQgV8MzI7twEMdZrhHa0nUtWfbCz9/ZI7vvf5P2v6Je
	Hw80VJETHmiOB3tFZ15iRrkPzjpyAFpMyYZUw8CbEH4sSKYGk4V1eu0tKwOd3Sgt4GE7UdmHEGU
	TIrs4cWO+8ctPWRgOUNknbqPri998oXvp4055JXDXdh/XvXgYs9sjeCHIt1s9d5cqmZKwrTsKph
	0MQ7ugd6qNlJN28EqsjmQasgtJWe3l2QUWSzzbm8ZHPTCgzzXqWPzN65d0jxCLSEUod3O28E0dn
	1VTu5QfZt3TUy2R2ydfbFQKcnz3l/vIXxkfcSq3wzTS31Bltg/80NetdhQkuazxowLXPMrAL8JF
	pW8nqkEbUefai5MSaxyGHBkmGpeFV9dCGn4zxTkcWf2tdXQdIcspmAAih4hs5dkY4fpU4H7DI/P
	bS08Jsd/Og5bwRs1Znb0zYxMfLV
X-Received: by 2002:a05:6102:5cc8:b0:7c5:4da3:aefb with SMTP id ada2fe7eead31-7d7396b4513mr26882998137.34.1796316827054;
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
X-Received: by 2002:a05:6102:5cc8:b0:7c5:4da3:aefb with SMTP id ada2fe7eead31-7d7396b4513mr26882975137.34.1796316826444;
        Thu, 03 Dec 2026 08:53:46 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:40 +0100
Subject: [PATCH v4 05/14] media: camss: csid-gen2: Report the hardware SOF
 timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-5-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX0gogze5P4hHy
 f3W2SogkxcUkgJkksa8jPQBAzDDwGJ+RMq6b9nPA0rFTV7NqpCpU5y4jm7o3GCdHO1V4DAwct0/
 ut7/dTmyKxxpXoJnaAltPxeOXS6kXXk=
X-Proofpoint-ORIG-GUID: OT4Z7WkjyEhLicU7J4T3JZfyGwTWtSNN
X-Proofpoint-GUID: OT4Z7WkjyEhLicU7J4T3JZfyGwTWtSNN
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b119e9b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX0Mmy7ZNme6EA
 /5q7E0DgOGtYcQY6LdD0iOQhf1Xtoc6qxgrZOOWXAXqDl3csO/hIjNTsoznzAFzoePMujTeGStc
 hPG2C3ss/+eX2uO+y5CCK6MOYimzbNn188LkzXqjKcRiuP3A7FRjTbOkey40OUdUpTo3AfGsrww
 k0Ok+zguaonzX2Bv6UcnkAGXpFHbHkT/OuBFEcPf2WxXYxFFQOOu3FYKUQSGoGAbD+QQbaBShw5
 Qn2sxaqBxzPoS+C7adLcmRRUcp00mp1rchH6jO0KVC8qeTrqTFb1+d96sdD7H/qJeq4t+Zd5BPu
 CJru9TcSFo1LEFsKnv32bebwnFZ38WARArT0kOAQf66TzbOmmdtvkwyvCugl4X1CdaYL0iTo0Dn
 u2PVvbUSHzT19xisJ4oBExeDgU7gHdMyxrTXIcOUCqxo4DgFR7WvyWfP3NO4JY9Q9zno+OZMLdO
 vUcUHcVMtnC/RaHC1aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

The CSID latches a free-running timer value for every RDI at
start-of-frame, a timer that keeps running across system suspend. The
driver already enables that latching, it just never reads the result,
leaving the frame sync event to be timestamped when the interrupt
handler gets around to queueing it.

Implement the sof_ts operation to read the CURRENT_SOF pair
instead, and let the CSID core put it on the CLOCK_MONOTONIC timebase
the event carries. CURRENT_EOF and the PREVIOUS_* pairs are left alone,
following the reference Qualcomm Camx code which only interacts with
CURRENT_SOF.

Upstream CAMSS uses a fixed mapping of RDI to virtual channel, hence
VC0 => RDI0 and VC1 => RDI1, so the event id indexes the register block
directly.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 85e9eaf78df75f95d5f44f83b45dc7a3633401d0..47b0881e9c9942eeeaef53d8aa6b466ca21a366a 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -376,6 +376,20 @@ static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
 	return 0;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 /*
  * csid_isr - CSID module interrupt service routine
  * @irq: Interrupt line
@@ -459,6 +473,7 @@ const struct csid_hw_ops csid_ops_gen2 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

