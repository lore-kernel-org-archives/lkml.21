Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316833;
	b=in5bVWeZ+/tKQEKZ4/cREzR8QoMW7aR3w7cYjvnbrptrsiiMMuxYFrWJoazTOzYUdQla
	 jKYOcMdBGy76OCnwqZeDD7JhVbo9qXjKlw2kuU7YVT2lbOg0M9BWIqJV+LJ1DV2OET4wi
	 spdeYJUeqkRwTVHyyt2Vdv19HoJiCWoomnnw/C2nej59rY4BvtU5bA+wHp7ErAIRo0aCF
	 yPOB60s98XhbVSZW1jRndLIna15wQMzhv6ufIHWG9TiGSpi1U9avNT0ps8X6q/hdp7PIu
	 2ecaC8UtYWIsl719zz8JX09mfwKPLxsiz8ZcdjUnUBNCp30EWAdb8LreGgLM8kTCBIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
	b=Le2OQ++c5Nr1J1BiqpLx5huSKKNvMdG5WgEzR0Ln0KfBx/NqlBWgLB2iQNau8X1LdB56
	 kOvli3GZtajZj7fq3BOJXt4ohP0OxIuVmc2fS3i1kZrPbLwgLooyGGBGtYycpc3PctTxy
	 22AzTsiPoSbz3gHSZkn8j4RFoi6i25taqwGe9Y0nNYpXBzc1augYuxBDJ7kYI8hvUjvn0
	 0TS6/Ij+En1TI1CFGRCndK8baTVI2G3fuWNO1qS+wGbgPfPLH4u/MiBiapnq3ufINM/gE
	 HRqzSIDGDXeSwswsqb/GzG3ab7OwS0xZIQYdTPSLZ7M7FGVILtk+8fmQlyRrbvIhx8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWyet8bS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXNUUv0H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233B6606A6B1
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 233B6606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWyet8bS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXNUUv0H
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmQ424074265
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=; b=EWyet8bSxbRWY+Ij
	Bl2If7f+xzNbwjzP3ObRKSw6DEyMWrP5iWyTXmxTt/9t+K02B5/Th5wm7QCNnN+q
	F+n6qQfgY+euU6EhtiXaep/yIXLl1dcFBrmRsoXY7hRwKhfs8S9390ISpVw1HPPC
	D8uiNbx6iMHLZhqZ2EFFGwc1124mqkgyRgS7nrIvnx1bKZNt/xXOr2lEJqjhk6BM
	06UsoLGyupRU9snFwd0VhxOmdzmIWqts2Pr7T0+uRJQi9rk4lmi6GEXqjn5sc6ze
	YgiGRyqwecnk8xy5tJggVf7yyFlXCqz/edpZdHOuZGuIJXjlmIfZSAfM18IABDnU
	eZXbXg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7ayah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:51 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9806756ea40so9448880241.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316831; x=1796921631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
        b=PXNUUv0HWQPu491VwRBpDQ9qSg9XGXX/5LXVr70XUNtQfCzI3KpVldbP4K/5TAOK+v
         1psar2fDY4qKEc6pcNGW5Yo19ZblA2ag3YknYuLimSfEyevrTs8p9lls+Au9ADKnK+b7
         dIDm3vwUFkaBiE1g3rA2OdaG/fOzccnxAzuq0nHDZrnCHeiKEdY8VCsOBAliDLxVBdl3
         qn1L9/Y0wjeVEo0Ph6FnNhVPBkMCUeDLmnB+oyCSMcpLnTSitjWXR3q1QEGsWxmF7Yvq
         +2nzVxeoq2CUQNDM2FJFBUUJsOTzvB8hHtUO+zc9/JIYg20DWQasWaG+yu2PTJnXXoEs
         GFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316831; x=1796921631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
        b=YdqZ96jSQ9T6YZMCL5+omdoUHlx+uTnSeMBLQV20anpqa2Lvd4d188ea241JevnSCU
         CGPDxIJU0ayW8iqoptocvrKft8j7aQEB2pA/janoje5jsE57SXb/lA0tPtgkIkQXRnc2
         B4jLH72wle/FLIbsvZtSettB+JbWTokfElTstzzsV5cPHTFKg8Qdhts3wOFw3zYErDod
         V/CxYIF7MUNoHvIWn9AdAyr/Z/Sic0BaZaq0gUtCbYgUqIvEfB9wWabxHjkm4hS8gZpM
         FMCODE4WBvH1PGIcBw2pG6c953TE+4/1A23BiYtHyndw5+0jVKFmj4mnMPKX8YwVC8UG
         PIww==
X-Forwarded-Encrypted: i=1; AL+hErFCjFGFN8nsYe1K4reaCq5L12fnfkHxXvBUfHVatSEsiehM1yM7FmLcoFudiLnF8teBzJBRM8Iu+3oNHI8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e8AJjwrlvzObW2k03gIVZfE0CXdv2i/uzQSSZMOmTz20UUt3d
	4jAIZr/9WcJhCvynFSFKD8SoayA1k9B3yFuSFKz+9LbI7JwLFChoZcur2i2iocCdpmOIEt7b5OO
	r9q+zwivGmqAIgKLhvojjs6sVy3H1/8FNfhMbnpm2QejfOsxM5zbwo18P6PVTNbY9gTg=
X-Gm-Gg: AZFdTZe9Bwdg0xZNEfGrMAy44yDP6RjdXfXRZRSnhi+KhXMJXlcFiae4j/YIFJKtklw
	B1dS+E/fq/pBi/i0bCOe32WoHyPYRknLsmbMJ902kz49SXZ01XKUx+Q80DbIw2pvlOvBtTdpctN
	/QSu9dyfYKnRppEC1uZcMgB8oDXxqz5JljET+xXwAmt7a1CpSe+JWtzXrfzio+iJ4q1LsrdpgzL
	Y3a9s7GghzuTowPaLOVXShPotVERviJjxGdQV3d5HZnabgN2MrLM/U9+9nmwoHVgZokDnPUYbr7
	ZXfWLSdDoOYXAfYLm4bo/APmSvAKKknmUj+g2Kmk7Jmrvn05LXgI6GVM+RNa6kP+a5lYO4jZFq7
	bHuUPPUJ730VmJMBYOnCELFuu6Rx2NjUzqowKiuaQoCNsslJ7ogkvL+6JUGAdQed7kLrenNwKYl
	KhOf6b3yX5+ysYL7YulSxarMmHM8aZSk+SmzJVR3FkmOZf2jJx8Ux3X3XA/WWYUwUrT2H9n8w9t
	k3ejlmigYyJFmNRHuhvEpg0XrHI
X-Received: by 2002:a05:6102:374d:b0:7cc:971a:61ee with SMTP id ada2fe7eead31-7d7393ff678mr32308363137.10.1796316831062;
        Thu, 03 Dec 2026 08:53:51 -0800 (PST)
X-Received: by 2002:a05:6102:374d:b0:7cc:971a:61ee with SMTP id ada2fe7eead31-7d7393ff678mr32308337137.10.1796316830577;
        Thu, 03 Dec 2026 08:53:50 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:43 +0100
Subject: [PATCH v4 08/14] media: qcom: camss: Timestamp buffers at start of
 frame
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
Message-Id: <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX4Z/M0HL9fQz5
 7pkSi5ozSYokW3QgO9uCkgavq3jf/1gZhuT4HS1ouHgb3JrTmathBdTH0+C4P70YAAqAfdv10a/
 zc6rRpQ5gGIvqJAG6A/7HcHDoNGImseYrsWRiHKbd+DEgYXtX01ikvebt/xkmCBYS4StSx1RpAi
 FGwzAye81e1T+xkgYeMMUydizjj3hTuuO8wVoYbBPwH/tAbB0+YDFD391pdkT1xYrfIX7AVnkRM
 X33p36TOOzOyz+mU2svGQToVpwlztSIOze3lnvhFLHSw3YYgKuwjbBxYiVFl4JH8Qw2Am1RMgYy
 5Xri64skvzMDHcvYAhUEDjrHBn+4gvApB2INX+bMzu6/Z+m/eeOx8m3F4LAnc+FmlS8xGh5WkbS
 uc+tcRLKf0efyjxSFngekDuegA4ApFDn7FyIbeU/HAwTf1xzUMCk+uuEWzSgzgB6HAQerJ3tLWc
 2GQeH+V6KzxjqUxnNMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX+auublYlUEYC
 RfDt0FEj1cST508qivVesStXaPdgVmx5A0HAdBnTjp1wLdmRW44WNsX+JvaBhnvFIa5Hwhh98cU
 fKmd+xflsEwfWKf/mDEujaG88uIUgQA=
X-Proofpoint-ORIG-GUID: jJSAzBL9CFBKMZzu_QDzT-9eqJM9FRAo
X-Proofpoint-GUID: jJSAzBL9CFBKMZzu_QDzT-9eqJM9FRAo
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b119e9f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

Buffers are stamped from the write master done interrupt, once the frame
has been written out to memory, while V4L2 defines vb2_buf.timestamp as
the time the first data byte was captured. Use the SOF time the CSID
already computes instead, handed to the VFE the same way as the SOF
sequence number. Hardware without SOF tracking keeps using the buf done
time.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 9 +++++----
 drivers/media/platform/qcom/camss/camss-vfe.c     | 9 +++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index 75f83601da8ef671d8a9f63e8df264729bf256f2..25840100a6565aef25140c7c472cd302573c9477 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -490,11 +489,13 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 73320bffcd48936372a2b2c4f79b09d3575bdcec..87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -474,11 +473,13 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];

-- 
2.34.1

