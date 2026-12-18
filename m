Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594951;
	b=2SihGOZDvVViWxwPo+LJb7nccUxxe95kW+h+MIVdvsfiXJMNxsKKtUbVzu8OUdwOVh9y
	 3fiX+UF6uMtWh5q4UJU21fQ9z6BbtXOPCCENVm9wgYKOOgnAZIbleADrh6SFw7vqgNe/3
	 DNevJkvg+YApJtN9asnVp/If9rBFtNnuX/+7sAe/0lc1u2kH3A1Oa2fipaqwt5TThVk6G
	 /gHebAzvqI10tSQl9aJhcoCHJ9G+fJFwlKeXtP7gXMatnVtEumlmhpzDeuPTMqGtpLrSu
	 r/hZYfG/oYpkGRcdKTgb8eJ6Uao575XTMfJ5L3eOdOq2Lw8ARp5O6vkqAI+8h+spXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+IxsZOtvPuLVHfD7QSpm0h9JlzdpkmUaz1GjIoWtyGo=;
	b=WUOQIjezWEjQDLvgsgFRxq7jsoCeyVGqU6iAm12bpnKxNH7bd3ibARyUx1jIEuBXkq8k
	 WTcyRFmRTRai4iet7lbdhEs7RxI+tuwz7uJdUSykgsUa810PkdqSa4Sglsoi515MKxi2c
	 ZOMqnamheOct0dhuaEfR57fshgK4AJTZYFNKEJOpJfgjXiy8kzJuiAknSuvoCrlAUiiIj
	 IawDnZbEiC30f3zqHjGykaNXkliXsRdhZZIKoE6XWq6y61+mbdSWPLeInDPHfNs+ZBsIB
	 PejH6XFMNnYvHq+WcEfnvXhdGxk2y5oA2upBbVxG6MIsSMnaUzIlujN765SjrSZ7UgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXGWLtkZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHc5smk3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F8C606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F8C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXGWLtkZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHc5smk3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3PY173442
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+IxsZOtvPuLVHfD7QSpm0h9JlzdpkmUaz1GjIoWtyGo=; b=LXGWLtkZ6g6yXb42
	Xlp2l1lYeFuA+Oele1pin0jV9bzCK9Jz+PfezYw87jPWFs8Wz0y2Fzv39TQQUeIz
	4dZ2rmVYfwPedd9vDfnZbqsHT5h6UVNOdWuR/4I0qln7RwDKLvYZ5pNaRJ13KdtV
	zelBgrXGrCw2IKgrnzEczVzvmWzap5DTbFEczj+XmEXUFVIJ4WBWtHY8vDVa4qxQ
	ReDNBQPTVj6txXVFtOLA8vbZyA8/aRoLW992b9B2df/mK5iOTkmH3NM0gN9Gw8pW
	xagROcxUPyeNpaLaEizmbkvgtcX6SFyAYdzhxDVCxJrPj/aCQ0SgPmg01Hkd0FOm
	/fwNlg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:55:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so392510285a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594949; x=1798199749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+IxsZOtvPuLVHfD7QSpm0h9JlzdpkmUaz1GjIoWtyGo=;
        b=jHc5smk3SMlJpmm4ZkI06UIb9ELn8VAubxp5QojEXS7h3sPSUZgsRoo7LfbNz9pPyF
         msdFXk4P5E+lEA3sBHOncRATBENXVlLTzxW4LLNEDP7aIGcmZr8J22jL6VQtFkmSnM/X
         2XbJFa/B7btxTHojV5cz8QrPleNqC/1n7BPQV4H/XKZBPVQu9Wh6rk443OsD0qDdut3G
         1MFFQYxvn+dnJeWIm/SyR9Y3z/vvjXZZx2W5XQu0ho6lenSIoeLKKkiCpBcRu0unKVJG
         03LV3fRD1GSaZ6xr/KHhiPfSxhXbKHtvlDhrpn19U9mLQbaTh4cAOdZHBLu0lm3rL1mz
         Nb1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594949; x=1798199749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+IxsZOtvPuLVHfD7QSpm0h9JlzdpkmUaz1GjIoWtyGo=;
        b=n6DdHvMqRYj4vzPr4Wnb1lWJ/PKDISXdJoSou7r2AyGzrNss1zEhi7aPdh1kGJua0m
         wN1wtmLbINRNUxvULGji2oDwKCpsyo4pIun5J0YrCiJ7J2UXNSr2g3khA9YnO3bkJr5K
         qPYaB6DCs2trcyq3dQvuAI9fCIQsRGyn9wcpwvHb5A4/+owbIb95h1gqTerppN1XlIAB
         q0ohqhDgZfjEQgxxTBhUKDmRdTtIO1G/AJsfBm0J7h4voBUlFItAIU7cyelzKF5RU9ZK
         Gf8kInkCXFaGmMA7ZDFN/xN+SBnV8E0V/E+blzDKksUaMMwX+DebZ/NWF+YWoSMZORST
         sCow==
X-Forwarded-Encrypted: i=1; AL+hErHLxEXa71O7uyJX7Of/81Fp4mhCNC7jJMRQX/aibisJqeHSt+2Ox5clyHtimdUMv123446ooafvVOXALX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIJc1RqslA4grWJdl9s7T/w6JrTNjgubqX/VcTXMh7TiqxxswO
	D84eODNO6kzMr/A0mRZqlF+Dqm9ffgZTDH/iUm7d9GiondSW/agLOSfyQt+FGOMQcvJQ6c4pVA7
	J4+Z73jphb3JpVQc2unuaajDL+T4S8P+tiXxGxII046xuwJQBa3pl6D0MzXlsH0YvtdI=
X-Gm-Gg: AZFdTZcTxlo3tNGcA3MGIJ8BWD1RK8Ilwhw/uBouinjSlc0SXTt74FidcC1scw3DHvj
	S93E2SDy6NhIPBnZVGJ8FbxJSowG8iPMK7UbeOUsPz4jay8f+vAkJmAwIrETPUvIpg7IF1koHwA
	bn0Rd1xddCzg/Gu5CqRsTuSEaCQDJZqYj8DiGWYqm0+PlCjaxKE6Kqd5U4dd3yc513YX/VFHAHi
	YMWFK+zvNVDo3daMScDv3cIr4OjDsCu91vHWYPmie4bp6OF8HsJ8/B7FjlZ5uYP7C+Im/Ll2KXd
	/HaB+3F9TsrWiecLXEEmhZ8ShS0Nk1M1BUc1CtemtfUF7JjGWobbMepcubCjdfLwt6Deft0uSGR
	+gfaLrqb7/EbkvCI8I25RBDIoKNpOGHehUZoKHALuzH39dXPhLjwAtWazm8dbqNDF1tr1HQFde8
	Hs9HhSbgQSHXPKhLViLvT+df4/GwLB124Tt6zwhMFX3uDA6y+RgZBfXxckrKqGA0dqMHLmR2mM
X-Received: by 2002:a05:620a:440d:b0:939:fde0:a71b with SMTP id af79cd13be357-94f0b74cbb8mr956839785a.0.1797594948719;
        Fri, 18 Dec 2026 03:55:48 -0800 (PST)
X-Received: by 2002:a05:620a:440d:b0:939:fde0:a71b with SMTP id af79cd13be357-94f0b74cbb8mr956835485a.0.1797594948137;
        Fri, 18 Dec 2026 03:55:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:25 +0200
Subject: [PATCH v2 02/26] media: iris: defer Gen2 decoder capture set-up
 until the first sequence change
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
Message-Id: <20261218-iris-gen1-fixes-v2-2-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6010;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BuPbXm9gHqq8pod/wosWQw8kM/p2jWZwYevvIU8dAsE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8xOi49jv0fcuQZ50Uw2UzMwG3C/W9gU26gF
 7S0Vybvu+aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfMQAKCRCLPIo+Aiko
 1Xh3B/9erV3oqmIwHN6m+juy1O6y2j2LBMOqg1Ct+6nzJR0ZgNTwvQR9FMztypr6LnQJ/YuYenb
 AiSICydehfBU+hKE9mER3NKVI7qbX2CKrQHv3G8VHezimL6RnyBSZBpOGttGhrb2tn+X/1W1dUX
 OQxBsJgr2DbYl+oUydJcEapTMgwnbEdLSN2Q9GDTKoG4PqVVOdSO4T7BR9o8yXZpYAl4PitvYOU
 wXzLWp28EfuLk4l2apJXCTrWRwIboUkKKL0BH+ucp5bYoIkbn7OsnTmrXQ/Wj1PBrA9iFQRJZvJ
 Kl2kcBzEapZ+6pazGUS4PPQpLYQMKK9i6MRxNn8Yr5SZUY20
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: VmnNo8Q3nm1BDb8HxrWui_F2c_w4ytTo
X-Proofpoint-GUID: VmnNo8Q3nm1BDb8HxrWui_F2c_w4ytTo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX4ILEG32L0hqO
 pm0EObLwgg0uLj9xIfnuR5ce6OdOiKVEHF38Ga40JkvJdGZ0GgL8fFovephhSpXwnt8KVmGpp9i
 msw/B70NRpZjrZnD3Sshs8SToLjdu0VAgWaZtYq8Ikf8SGQt/QWAi9kqwM3WJ1Oqb8Q5eniIwqS
 bjFWbf9e5FyLnQz0oiYdFRXTjdWT7NzcviTaxC/m0nQhXAXSlrxqvfWqcyb7QSqhtVG8kMJCXSN
 nNg9gcihEop92nc8MZ252KjLjra9M+qUmRvC2ZUa/VHT78VJjejHPtwAuegXj0onTXzhZ4+ashi
 R8nmpmulvzhe85VTZR8SXFRiAvlMyVkaN5c2BQRq8//x5PLQCH4c5201jaVlZIKANWPJ1dW5rdq
 mLocs6D7O4DriXrN0Wm5KOOIbC6zRESErj47ztcLeSnZ6Bxq3ar/zEnFLLhtsxk7PD0M8vEHLP4
 Ly86Skdseo9fNPzTM4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+bWEuGj5jktW
 b0hfP1w/ZW3SzwGWr9lWldwIJbt4cyzjoKEaxaQPXm+dltkx9HnOob/LKHeDyWtEsFXPycOWSBS
 8zI05hc7cVFExIUFfxp/8JmwAUx6kWQ=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f46 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1jycVrCIcZuL-fSko8EA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

FFmpeg starts streaming on the capture queue right after queueing the
first bitstream buffer, before the firmware has parsed the stream. The
driver then configures the raw port and queues the DPBs from the
defaults, racing the firmware's own parsing of the first sequence.
Depending on which side wins, the firmware either fails the session
with a fatal error straight away, or pauses both ports on the sequence
it parsed, which the driver turns into a resolution change: a source
change event plus an empty capture buffer marked LAST. FFmpeg sees the
same format it already set, takes that buffer as the end of the stream
and stops after a frame or two. On SC7280 this breaks most of the H.264
conformance vectors with FFmpeg and a varying set of HEVC ones.

Gen1 already waits for the first sequence change before setting up the
capture port. Do the same for Gen2. When the sequence change arrives
and the format, crop, colorimetry and buffer count the client set up
still fit, set capture up from the parsed parameters and keep decoding.
Otherwise report a resolution change as before. The coded size is
compared after the S_FMT alignment, as the firmware reports it
unaligned.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  1 +
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 36 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vdec.c       |  2 +-
 drivers/media/platform/qcom/iris/iris_vdec.h       |  1 +
 4 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index a43a9d7687ad..73c705e562e1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1385,6 +1385,7 @@ static struct iris_inst *iris_hfi_gen2_get_instance(void)
 		return NULL;
 
 	out->inst.hfi_session_ops = &iris_hfi_gen2_session_ops;
+	out->inst.defer_capture_setup = true;
 
 	return &out->inst;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee6361e40..e836628f4fec 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -666,19 +666,55 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 }
 
+static bool iris_hfi_gen2_capture_fits(struct iris_inst *inst,
+				       const struct v4l2_pix_format_mplane *old_ip,
+				       const struct v4l2_pix_format_mplane *old_op,
+				       const struct iris_hfi_rect_desc *old_crop)
+{
+	const struct v4l2_pix_format_mplane *ip = &inst->fmt_src->fmt.pix_mp;
+	const struct v4l2_pix_format_mplane *op = &inst->fmt_dst->fmt.pix_mp;
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	u32 align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
+
+	return inst->state != IRIS_INST_ERROR &&
+		ALIGN(ip->width, align) == ALIGN(old_ip->width, align) &&
+		ALIGN(ip->height, align) == ALIGN(old_ip->height, align) &&
+		op->pixelformat == old_op->pixelformat &&
+		op->width == old_op->width && op->height == old_op->height &&
+		op->plane_fmt[0].bytesperline == old_op->plane_fmt[0].bytesperline &&
+		op->plane_fmt[0].sizeimage <= old_op->plane_fmt[0].sizeimage &&
+		op->colorspace == old_op->colorspace &&
+		op->xfer_func == old_op->xfer_func &&
+		op->ycbcr_enc == old_op->ycbcr_enc &&
+		op->quantization == old_op->quantization &&
+		inst->crop.left == old_crop->left && inst->crop.top == old_crop->top &&
+		inst->crop.width == old_crop->width && inst->crop.height == old_crop->height &&
+		vb2_get_num_buffers(dst_q) >= inst->buffers[BUF_OUTPUT].min_count;
+}
+
 static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 					   struct iris_hfi_packet *pkt)
 {
+	struct v4l2_pix_format_mplane old_ip = inst->fmt_src->fmt.pix_mp;
+	struct v4l2_pix_format_mplane old_op = inst->fmt_dst->fmt.pix_mp;
+	struct iris_hfi_rect_desc old_crop = inst->crop;
 	int ret;
 
 	if (pkt->port != HFI_PORT_BITSTREAM)
 		return 0;
 
+	inst->first_ipsc_received = true;
+
 	ret = iris_inst_sub_state_change_drc(inst);
 	if (ret)
 		return ret;
 
 	iris_hfi_gen2_read_input_subcr_params(inst);
+
+	if (inst->capture_setup_pending &&
+	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
+		return iris_vdec_setup_pending_capture(inst);
+
 	iris_vdec_src_change(inst);
 
 	return 0;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 075535109318..b7e9b3c98775 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -497,7 +497,7 @@ static bool iris_vdec_held_buffers_fit(struct iris_inst *inst)
 	return true;
 }
 
-static int iris_vdec_setup_pending_capture(struct iris_inst *inst)
+int iris_vdec_setup_pending_capture(struct iris_inst *inst)
 {
 	int ret;
 
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.h b/drivers/media/platform/qcom/iris/iris_vdec.h
index 5123d2a340e1..ceb0d9133a5c 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.h
+++ b/drivers/media/platform/qcom/iris/iris_vdec.h
@@ -18,6 +18,7 @@ void iris_vdec_src_change(struct iris_inst *inst);
 int iris_vdec_streamon_input(struct iris_inst *inst);
 int iris_vdec_streamon_output(struct iris_inst *inst);
 int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf);
+int iris_vdec_setup_pending_capture(struct iris_inst *inst);
 int iris_vdec_start_cmd(struct iris_inst *inst);
 int iris_vdec_stop_cmd(struct iris_inst *inst);
 

-- 
2.47.3

