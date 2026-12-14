Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245179;
	b=DL74SQwZI8DBcz/shPzhgFWdUa5r8djDEcOl0uVwiQODhazb4pQe2I2qvCk4rq8rfPA6
	 CCZw4hUq49SI2wp7Zka+0yQUT8CjzK+xfpRy1GpUkxC2iTR99fqdpYaujH03PWfHpcGgn
	 BeZS9MhjgHQx3ijNFlA4NEgmWMKmKwrcxyNaTAqEGq2cyr2gW2GAgm/ZteG3PuBtJRO7i
	 E1jqvr6nCUy/tLMLcSfkYdDHIejgmsq3RAxmAMX5BsQ7CrROoWHyoBH37LQnOjfI/8Gqz
	 pWf8AHIIBcNmvzk25CbWbK060NSLFgujlys2DiI2MUPCDaYyTnEIeFHUSatFKXjTmQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
	b=i+0YmaQ9rq2xYsth5zIR1B0a4DTNbZSn7iNQ/hNuekpZsAXWtPZayRLRz/3ciKuy00Gi
	 ndE8rvVzQKPaeSQnV/Bquzv5VP8SbWaFYe+hHPrHYBjuN/i9YLgnJPb0PphHKaXyyXEJ2
	 gPcAtP99jspWdnxGCgX4CFnEISHjeQHL4b/8N7ZkFj1oEOZkplKfLXJHMtTpMb89W8XsO
	 8hLExlUSjt5fc7KLmU5hZ6LUv5Yp/v++qVffiFDKffMW4aXrjwrNvjnzS3RjFfFe4o+hR
	 rhO84SnFIATNhDKE7sbs/GDlvDojbPcQAvaEybXnYkUEm5ywzwAiEK9UDv846hdwbow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CplfY+Ae;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOCZbOrX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1C360A2637
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1C360A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CplfY+Ae;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOCZbOrX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhEUs1001237
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=; b=CplfY+Aeb6NiTyCf
	7FnWupYtupCapJu+vWq91/WmIbPliPwOUSqiUcnlJyLj86E6EzNUgb9BAEUS2CQF
	5r0BivVeHPspEDrI9Ewda10fyYs44lWAw+Djh2qUEMeQH0TfmOfWP2WVgpq2H4YU
	HeOTbzchpfc2Xg3C288PEBZ47OpEMyjBQ/6Wdd77ixZ4FJWrFLlRzZe3knSZZM0r
	YBiuCZIRFUBG/bk2FU2s1llgzJ7OPjn1MuqquyXjXpTzjIzRIV9CPPL1hJhvbbNT
	JW0otS2YAU/QJS+afCGtYeh3cvUiFq6xf6mhh1N0orgIJOE0ZpIXC4wM8Dq4bML8
	NLYL1Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35md3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:16 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so2998597a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245176; x=1797849976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
        b=dOCZbOrXomxdMm2+xDi+HKr+HJin1reTmd/uePFOCNo4i2M8nO3el4Mp9QkmEBZXFq
         /mbWw1QUnJpAwPo7zJ2ljY9WJmYdpdb27kFOdZa65BMb2dDolU1mi0TWSDaiVAJHcZOB
         KFiYXw730dXXCnx3DE/v2rwaIYxy5osvELD+LB1EL9gXkvUvAEUXAElrnz7jMrq47ofS
         NVe/GEriGmSgX37f2vrzax8Q8o+VC6eBhaM90+zIGSWURfuhP4u15oGLykDxrrzkr2cX
         R9W4eDWhrmh0p7SgBkKRvsAud2h6uVGADuiM3lVKrUyyaSpHpc/juXAdm535piZqYwL/
         plgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245176; x=1797849976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
        b=xL5mh/Os/G7r6ZWv+rMAdvtuc+t0PH8UhqVAuz4+okQRDCV5wPJ9ahSwdLDAE7/TGj
         W+oc3p/FjO6oE4guwE+oJisjsjFK6wDPO1bouutZgMbTaLdxlC8JjzikScZ0A6Lqo0ga
         eSwjGZ/O0pgz3zkwlBiDJkozP0HOHwvxxms5qF5Hc0v/ETZkRnQEW/AJD3xmb/Qszuxs
         T4aZf2VsNMd9MJ76GaiMS6rzbR5wO6w6JbfXKisAJ5V3/Y2kJFdYslun0vm2gOGxunLX
         rQRkddlXJPp1Imjpy6UnR6U/ErgqNB07Hnrli5+auuFLNcHM7RKbHwKR4fLEWYYPNTVv
         mtvg==
X-Forwarded-Encrypted: i=1; AL+hErHAADChZp0rnZGAZWwarhom/gYS5lmx4iSqPGMHjOZQRI5EqXTwUiSgu6frvjHJBNIVyRpEFJ6Ly8Sv/Cs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSDRhOdGRiF21MR1dRJz79v4ilgJfcyLtBXy7k/vWsk1PYo3Vw
	q8difS5QfGhRImp5Cg3iOwk9dYdVH330oeV9ZRECij0mBs6kwq8NQnskipuvIplCX7XRKN4J2De
	BqbpMWlIQTEXX9/+wNnYiwHoA1VUJTJPIQkkZtGmpw4BFKwRBLsVDfCdKyN6wh7M9tBE=
X-Gm-Gg: AZFdTZelch0TlHyo7oax6SL41VwxoILCG8piVKTCCDEAeLulP04KKb4K1CWAV6eYUfn
	VqWkl5+hGXvHU5eb/0v+HchYpEIMIkalvLGyKUzHxPyIHqBYKWJtTWbsnOfSVg7Q/Al4V5XWXQY
	1daO/wUiw8vtZWo8fFFaYgM0y+nEwhdfbiLMsiU/u598exRak5nqSTCHoLZvYqqQYiQtW4AGRko
	5tWjbjO5OcfXM5/UQpkc5kbTRZuPSJJX3KDrBBII/B9nsn2fD46XaZ+PNGqJucJBQj/zdqKPCW/
	qLjvigxh9eAaqLTMCvMjX+mnthT7AkPO2Z8rXYDUx8oP2zdirTB4CIbhEEFe74dbS3bnMZL1+zV
	S5EHuf6HUP5pevHHVe6AX9Btaq13GJsgMCOsyKV4olzj0ateMkEShoF7s8ziaC92Pyn56FodaHi
	nRbJUafD0tkk5/4OdCu6tDEd+5I2WsTegAnah3ZSrnkdQxs1W90A==
X-Received: by 2002:a05:6300:8b0f:b0:41e:880c:5148 with SMTP id adf61e73a8af0-42341d1d01amr4945302637.56.1797245176204;
        Mon, 14 Dec 2026 02:46:16 -0800 (PST)
X-Received: by 2002:a05:6300:8b0f:b0:41e:880c:5148 with SMTP id adf61e73a8af0-42341d1d01amr4945261637.56.1797245175588;
        Mon, 14 Dec 2026 02:46:15 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:15 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:31 +0800
Subject: [PATCH v25 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-5-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=92wtjCsZdG5gNs/9XmoXP9YUor3OE/tpzc4V04CPpac=;
 b=Cya5AkTsjjzX4toDMPISvxe5T7BUYi4ar8k1+pteV29pCjCMyzALw9O2dQxpCEdPqzQB0g5aX
 387dKitYXibDB+7QUXTXGNgjhFHhr9enimbww2GKhH4Kk/F2v3M79/U
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: BpZ2RzXUlOT5jusbEzFgn3xNo4qjcFuZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX7tkDP8RG5tNK
 pa5EBbL9t2xwVb74TLrh9CZWt0XzryIxwlGfj5Xvnaa1+i7FyF6LOGgHePVzovsOlgjVBVCXRHo
 rI3GUZD41nQpzTzZdRftO25d/KD951cdwMNdyj5ZFirAOWyADEHHcFXGraxPeFbC2MtI87uQXmq
 TJtJNuLr2ePtmECF+Bt4kA7gkiVuCNmlZcgKaMUBgnntSGEf8JTpIpPjLwIGAWeHq0ffgVAnb+6
 /4jPpQPeUsy1J/WMiWmaOdLuDjeQ3mv9vPDbvouUAMpnTlU1msqzJhikZGP61M9avUfxOQcu6JS
 CZLzjTmOwybPRPkRA3qPfzNh9BpNV4W71Mu9VuUGYquRmv+H7kGTrz/gdqp6ZVHfbNiJzSjglII
 TAL7F9uzoTAUrj8MBXbqah48dlbB8L++J+HZRrC6KZHycJAW+sWinqCbYSIXSU6wO9cAiiyDF6M
 LyxsT/ZBpHIM2JWOlzA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fc8f8 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX6tmj3TLChFuB
 Biv5in+J1oAuQns/z7pfSrKP5G3/XAjbicwP8fEsVkD/71oC5FgX/AQQ7wOjX3ac1O+Oc4XamIs
 eUJCgl3PGKmCXD2O5v77BYW/Wyx/xcg=
X-Proofpoint-ORIG-GUID: BpZ2RzXUlOT5jusbEzFgn3xNo4qjcFuZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 774f02898545..0e9870906386 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1

