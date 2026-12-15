Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330304;
	b=XYood9tiVf8qCuD7mAtv6fhI1ErzlW9CrAZhklr1he67O5zWOqXzwnFm3ppTbY655P6v
	 CdEk9BpYk4vbC/1tfXFFXvefr7pPV7RL+a1on8e5OXu3IpP/3zkEIxSbAjvlHynWQ9MOQ
	 LTC1nyPtzdMoLTzG6MlgmYqKU8izQW0tvLB9G7uaXSJ1pCJM1p7rKhOHAkRmwYRlj9gx3
	 EROyzcY8yyRQypka0w364MZR/bmz3l48BnaRq6hOBFma5gleAH8OLVOXfH4waTOQ893c+
	 wekWcE1htnB8Y04ECtmFvue5F0rcE1G3BrjPdZYgPubz9FIeEF5t4gWVdwgz9lp62lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yUAnStbiD0Ia4apsLkGxNLuG/HT/loHtKsC2uD7dhyI=;
	b=caBMBpScdCWd1NQrzE2y0AlHqlz6yGpkIJrTF2M/dbS3bkZHg8X9wn+BdB5QDvdn+zR3
	 iOLugtbMECIB8BGem3guz6XjB8iSPw+sgbElpFL6pcGxJNVqg/FuePo+DLUFAi/jEjqh/
	 wqG8oOT0q6E7ircqkZJVyPy1NavgrZVEU/73NN5zfE9IALzm4TyDa4nRkK1fbAhb80gNl
	 H9P/4qEZ2q5pf/Fshb/hrHldQZIkmpzCU6Sr7zfEyoowTS4uGzo2IovezVEkgNrXxKS2Z
	 kLFZDZZs6VrzSQRMsn+/CDjmWjTEMWBM8MKCC9F0XnNnY9JrOt0eks0mQOwDwbp7BFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbF456V4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UevfVjTl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5775606A6A0
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5775606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbF456V4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UevfVjTl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nEuR1748469
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yUAnStbiD0Ia4apsLkGxNLuG/HT/loHtKsC2uD7dhyI=; b=GbF456V4zjZHcdcS
	qvI+obTuZb01Netc+fl0VikevkYM8IBblaulvNQvIfvsN8WR53DSSw5POqh5ahmc
	87Zkrw/906bGw2y7+rtB6C9p/AdOwnVGS1TL1N+2taOsvgymOmoCnuTa2LZkGvaW
	idp0cI3qVOzQAFyIeMUzzX+XpW0fAK+mnuQ69kfEvEaUGUEu4BzOFaak3/82/VVr
	AhGCPUvgx16kpjFB62+GulboXCwTk+Zyvrdwwhaigz1InxoYYNTIdj6LWwYIIkmG
	o95nhbZm13cjLFGEwF3un73iqHTd4DzFgp8aEx0M9EeYDqj7ac9+3/MaDu2Suaq3
	/Lwdxw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0ynp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:02 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602c9d9e1aso7732361cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330302; x=1797935102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUAnStbiD0Ia4apsLkGxNLuG/HT/loHtKsC2uD7dhyI=;
        b=UevfVjTlCE5aqh3/nX9KiQRrS4jNKOTFx4SrtpaB6/KaWBcEOTOLa+8yXDGn3yJIX9
         mVYxl6JrK3I8/80sbNw/VFkC4Dhhk7IDGmJfDERMqMDYEP2jMSaJwPL1OclPweNr0nOq
         /v4THMrrH+oCwouJBI4PwTUUYKRMFFEdPKQabhsfPnuJtJwtGl+oJdsOzX8UvAZMs/HF
         T9tX/R2Y5Sd6kuJpfpxc0Vbd6+DKEdtwwzrUB0L26+KFX0cohNd+ugOxy/j689gZ34NO
         crX0/u6wR6eGTlMJRZfygtc7N7aONJqfmOniAa4ViTNtXT4X+acjfYnAl0Lyz9I8infN
         sNow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330302; x=1797935102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUAnStbiD0Ia4apsLkGxNLuG/HT/loHtKsC2uD7dhyI=;
        b=C+h3Hkcq9oeWpbOWp78YoJsC1EyqmG70CX93+l37m+FZqOZ2D3s8CEHGYkTPMMYJg+
         IceLql0OvBFGie2tX82IiQiqkcLuND9VaG7D0pSD1P+h0c+Q7RnROgzcsUturQpi8FyK
         MSX7gBzYbIyW1ru+b2tjAJ7wCIfEor+6zIK2uInA8Dr3pUnvf0V8UN5kwFnOG72Y7ylZ
         LFXFuqJEEZWyVyPBHtCd3I9C/VWPYEe7vqQ5KBOuMV62haBPWb9aK8gwrb10PLakCrbK
         ZUNZahw07MGf/uaSgtovjtbs3dWYf8g5lB/D9t8GmnqcE2Olknn5Wacu9pBMbOJGjbx7
         KVQA==
X-Forwarded-Encrypted: i=1; AL+hErEAYj6izkEJWdbr03s7kHWTyj/aICU9WRj0Kj11ugDM7t/09QEG1PVPEMFKPRRso5pQX5t+1Iv0rn88pU4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rHV9z6CTzdNzuSL5UUQ6zdwaqLEkHIME8TSbyLkDuPY6LRNcv
	dki5l/41dZ6eIFbP2h4NuvW5eB4V6tJ+0itVKhrfx7YGKfsNRzS5+QNOraTOJRWr5s0pz6x0mXa
	pGBDBLJb8rZZB7Xd2biDZul0tf+m+/K7phhxKDqV9PR1L/pyqderP49wyeJ8gJ+xUFgM=
X-Gm-Gg: AZFdTZcpty58EUKcDv2gczGODyBNznp/3XeBvlNzSWfFITg0H+wA1TghIRHH+33ogjx
	1itElfs77aiRp7Fu0zq+ku68HYV9TJdzD5P+VZA7EU2d/cM/A+8Zs27IiirG1NF5ztXRhRYwiwz
	T4W7eaJhwnO2/2a8Gl1Tu8i5jKLrfhE1SGzdxSmdZb/LZTHksprGWGCDbGIgsnfDfoUUQmWMnO8
	u7bfJLMQDymfZDmovH07dyDvpzMoAfBtSE2sRvVEHEQqPuPwnkost9VN3GOzyD+xe7PEUZVIe1o
	JN06SHRssNwVmTadiN46PSHM83qwhNQ4rN0mnjtoM+SRRzdZGblnQuthk5HEfCpdR3KcGYc50LV
	7OxGBwngcFsXZoFF2O4WVaqPCaYxRUHi06sbKZjH/M+hCae2iIyVeJdw7GQzPpOicMd/Z7QN2lI
	/xQy9ooCta4RxmQcCejUeknuQu/YcQvF8cfLcWqWnKoYy6tAqGApIjY75VB9XoYy9o8UTUTsaRk
	mpiKdh6hQ78O6DUGg3njHX7l3znlfXZQjin9QA=
X-Received: by 2002:ac8:6541:0:b0:55d:8486:8fba with SMTP id d75a77b69052e-55eab58c6bcmr165651761cf.21.1797330301892;
        Tue, 15 Dec 2026 02:25:01 -0800 (PST)
X-Received: by 2002:ac8:6541:0:b0:55d:8486:8fba with SMTP id d75a77b69052e-55eab58c6bcmr165651431cf.21.1797330301508;
        Tue, 15 Dec 2026 02:25:01 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:00 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:54 +0100
Subject: [PATCH v5 03/15] media: qcom: camss: csid-340: Report the hardware
 SOF timestamp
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
Message-Id: <20261215-camss-hw-ts-v5-3-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX/sjKglg1rtGB
 xNEpTbhl2jw9hNxvFgYw44h47TbTdNiq7UCes6dCib2/uQ3wlXiWHBOaZq76RLLuvx325f8KARd
 T0VzX4jIjST6BEx22z1DVxkwa+VpbHI=
X-Proofpoint-GUID: 8oJc5BPEz93yk4CfWHsFs6RLsA-oiKEv
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21157e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=9CIP3N11DPF0qMVJUKIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX2VxJJmAOqBVq
 5JO6kQTO58PSBt9R+n44Adq5UPa8226Xg0xvBN7dRo4EVmR16phtSiLMgvWaW3VQa0l1mwwyBp/
 j7w8EjqSaEM1iHoanB2eY1oCe5UmSpHQUUflQQsPIPf5Gw5TTS+4ZLgvKHzhYJ1jQPi/p9LxDZ7
 bBF/K+N9Mxod+eHEBfxi8NdGflphKMFJ8XsdaBdODIgFVmcwNDYsP4NfDXzMTeheQDqw1hv5o6t
 eBEm4CEkY1tETUSCxr9h7jXfg5PfR4usArcvPmeLpKod65SOyWs8YIvnv/W0P6kguCXCJ1ieaPW
 DO4FN4KC/fufoR3WoNKohrXQMLKwvQQ3OYhbqVOHmm2LRzR4SFau/3n+1rMs03xXRgyrkxHRLXE
 K+62nHm5SGtKWdWPXrzCBlvLCznzQ6j8phz+wfG0/RWdqzxoji03uKiCwNOkRtuZdUleesIAL3M
 UAusaUpGJ4li1zCSQ6Q==
X-Proofpoint-ORIG-GUID: 8oJc5BPEz93yk4CfWHsFs6RLsA-oiKEv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

The CSID latches the global timestamp counter at start-of-frame into a
per-interface register pair. Implement the sof_ts operation to
read it, so that the frame sync event carries the time the frame
actually started rather than the time the interrupt handler ran.

Measured on QCM2290 that removes around 36 us of delay, with ~8 us of
jitter, from the timestamp userspace sees on a 60 fps stream.

TIMESTAMP_EN is not at the same bit in the PIX and the RDI layouts of
CSID_CFG0, so replace the single define with one for each.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-340.c | 37 +++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-340.c b/drivers/media/platform/qcom/camss/camss-csid-340.c
index 08cc88707ebe20a2ccef602945e2d9b1759ecc81..c9552bfda41c224c555e8b5c1cc65f4a989ee421 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-340.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-340.c
@@ -49,7 +49,8 @@
 
 #define CSID_CFG0(iface)					(0x200 + 0x100 * (iface))
 #define		CSID_CFG0_BYTE_CNTR_EN			BIT(0)
-#define		CSID_CFG0_TIMESTAMP_EN			BIT(1)
+#define		CSID_CFG0_PIX_TIMESTAMP_EN		BIT(1)
+#define		CSID_CFG0_RDI_TIMESTAMP_EN		BIT(2)
 #define		CSID_CFG0_DECODE_FORMAT_MASK		GENMASK(15, 12)
 #define		CSID_CFG0_DECODE_FORMAT_NOP		CSID_CFG0_DECODE_FORMAT_MASK
 #define		CSID_CFG0_DT_MASK			GENMASK(21, 16)
@@ -61,6 +62,13 @@
 #define CSID_CTRL_HALT_AT_FRAME_BOUNDARY		0
 #define CSID_CTRL_RESUME_AT_FRAME_BOUNDARY		1
 
+/*
+ * SOF timestamp of the most recent frame, a pair of registers holding a 56-bit
+ * counter value, the low 32 bits in the first and the high 24 in the second.
+ */
+#define CSID_TIMESTAMP_CURR0_SOF(iface)			(0x290 + 0x100 * (iface))
+#define CSID_TIMESTAMP_CURR1_SOF(iface)			(0x294 + 0x100 * (iface))
+
 enum csid_iface {
 	CSID_IFACE_PIX,
 	CSID_IFACE_RDI0,
@@ -108,6 +116,7 @@ static void __csid_configure_stream(struct csid_device *csid, u8 enable, u8 port
 								   input_format->code);
 	enum csid_iface iface = csid_port_iface_map[port];
 
+	u32 timestamp_en;
 	u8 dt_id;
 	u32 val;
 
@@ -125,17 +134,21 @@ static void __csid_configure_stream(struct csid_device *csid, u8 enable, u8 port
 	 */
 	dt_id = port & 0x03;
 
-	if (iface == CSID_IFACE_PIX)
+	if (iface == CSID_IFACE_PIX) {
 		val = FIELD_PREP(CSID_CFG0_DECODE_FORMAT_MASK, format->decode_format);
-	else /* RDI is raw, no decoding */
+		timestamp_en = CSID_CFG0_PIX_TIMESTAMP_EN;
+	} else {
+		/* RDI is raw, no decoding */
 		val = CSID_CFG0_DECODE_FORMAT_NOP;
+		timestamp_en = CSID_CFG0_RDI_TIMESTAMP_EN;
+	}
 
 	val |= FIELD_PREP(CSID_CFG0_DT_MASK, format->data_type);
 	val |= FIELD_PREP(CSID_CFG0_VC_MASK, vc);
 	val |= FIELD_PREP(CSID_CFG0_DTID_MASK, dt_id);
 
 	if (enable)
-		val |= CSID_CFG0_ENABLE;
+		val |= CSID_CFG0_ENABLE | timestamp_en;
 
 	dev_dbg(csid->camss->dev, "CSID%u: Stream %s (dt:0x%x df=0x%x port=%u vc=%u)\n",
 		csid_hwid(csid), enable ? "enable" : "disable", format->data_type,
@@ -184,6 +197,21 @@ static int csid_reset(struct csid_device *csid)
 	return 0;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int id)
+{
+	enum csid_iface iface = csid_port_iface_map[id];
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_TIMESTAMP_CURR0_SOF(iface));
+	hi = readl_relaxed(csid->base + CSID_TIMESTAMP_CURR1_SOF(iface));
+
+	return ((u64)hi << 32) | lo;
+}
+
 static irqreturn_t csid_isr(int irq, void *dev)
 {
 	struct csid_device *csid = dev;
@@ -233,6 +261,7 @@ const struct csid_hw_ops csid_ops_340 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

