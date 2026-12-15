Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330310;
	b=5BCxtMqXjZuLF1wfvijT2AJK0alm9wmqf9CcMt6UuPKniU/K1nLNjX5RVlaU8pRUBh+i
	 2Q0NJTv08We3oMCpD/bvfmb0tidJ4msRz7c1QKTHTfLvXRz5HyrdLkX/7IXQzkBojWDZU
	 WrWrcJnt4OPp5mP9gMU+ae+5yfzglYQc1hHoZtnM0BPhIdSIf8OMDSw2oqa7169JJIMsZ
	 TKzJ59zI1QwN7BoNN+3VkWR/bDY4cWnVsIdQv7kaLlMzy8BRw9aO3f/loxeaiZ+jU+wNn
	 94tQ7elej2JkhiG0lkDBsngQi/zawDcBn6/S9YG6Zg4GEEwsULxJw2swT1obqF4noIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k/hTB/lzjiLyFz0MECyaghcaeQIofFXC8Mqu48gkfRI=;
	b=oom0O21P7D3EdZOI+k54C4284ahfh/90DWAZ34NLS4bSj5msxkoMMCXJZa1O5qaNW3gD
	 +B0Tir8orkAQ6H6ZERFh8K0tikArXJFhek19c9PSYsoCi6iEAHQn074oUNZ3/cMMQ4Fkc
	 Ukv4z+rQHE0qCm+YqlGKhUvsdWI8I01kMBdFXeqUqwuIhh2yqx5wqLQm1E27+g9PaRQ0x
	 mGrfUdEyT9Lj/kVJw/UVRYGELSZWCOrKZ0Z0sC43g2Ic7nRTFuN60NRB23IDC9qII49Wb
	 VvytoujmAE1DHPhjFtbAob9yc+pNYcZkMjbngdze/RmU+GsiEqwB9+6depeTyZ10iWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ibkT2O4j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReA4Ap3N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4725460A261B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4725460A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ibkT2O4j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReA4Ap3N
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U1Sw2433687
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/hTB/lzjiLyFz0MECyaghcaeQIofFXC8Mqu48gkfRI=; b=ibkT2O4jaQ4FrQC1
	kMAE0J3SeVt419BMZczEWl79FZASRWHD+8owT1bDfODF+pWJaYDDodt9cMhED5Y7
	K9Jnutf5ezeq4cQCZczc2VPKL0lZKmzsvvrlupvyK9XTp5DRObLTbMrcUDR55TVb
	tSmEDZv4obZjMpPK9bz68M3glCaAQnRxG7XcHCJKtFjcH/tuGhbPfmI2D3M3qzmH
	ClhM0hdBGim3J7jSXhLYk7XFhYKDs+FMWft5eXIVwM7Rnbn6WUIAdx3HmvYPO7cE
	w5QyTbT/DNM1UmT4dfUnsal9FKj0U04nmDe8tYho2rpol22bZyJdn6xtHVgFb9II
	MFT2WQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0srk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:09 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso7873991cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330308; x=1797935108; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/hTB/lzjiLyFz0MECyaghcaeQIofFXC8Mqu48gkfRI=;
        b=ReA4Ap3NopOrfRYyXaJ+F/aZseCqxlF/g/sF/7+98+iHIylaCP9ZtLXq2pGmE4b4rd
         40XnVbISoGlOk/61iQ5LhKjmJpaB5WC4EnKvgsU2xBQTwiPRqvqGwFtQ4LZ0gkYKJWeZ
         1HpTdW2Yg+SFnz2nqHAP1QtRX4CdzN+EB8rUdVJ+SU4Y9MzHawGdUYQ5cCBcUZQ/es/y
         C7HzGNdK1BgI1jJkBd9Elku8AN9SJEsDRVY3xECPU82ieWRSlldbYwz3GPxjhpNX/IoB
         bODo22O8xVjzTqxHsqrUviLpbz+JgFXldkcdliyfuc0hQpTF6Vh7MbNiAHYfe9lfp8mN
         KTqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330308; x=1797935108;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/hTB/lzjiLyFz0MECyaghcaeQIofFXC8Mqu48gkfRI=;
        b=kN6vnPWsashkAR33xyAWTAbbvzqgpLGntofoZeZ2ZOML54+DZMwMXccxrCCHfpPLof
         ohpZaNwyUNnbj7dNwq0p4Evn1UfuBL/Y7AMbZGKxmVJU0i/Wffq8Fzg04y6CabCew5Uf
         2XNTOa3Bb+/hGgBxBPGn91ITOETifeZacgP8UShHowwhfxz9KMLJEBHly5KlIs21/R5q
         WNIzLVPJCz1zATb1hvXFDzjVSdltcZjrbJfUBL4bcr97D2No4JOeK2bGreNRDuJQ38s7
         zzN4AsUIT0ocySiBrdGdKxfd3vUvMtNVL1McB+fTOjPOc47ng8Sdt/671lK5mk/UXMC0
         BPcw==
X-Forwarded-Encrypted: i=1; AL+hErFvxcJ/IWRrlv370nY3bLHcVvpLttUSOTlNZTKxzgObtlZ6j7Ug1AtAOFFw+NiHtTB12XLkD17qrTUJPc8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xmG8Zzuxag7+6pkvRVFVekAWlyYi7XP3Zb/vP0ucbitUpEO1P
	BHWTCuG/q6xyPj/EZLThuB036sQ5Sss2VrqDV+Wb3HJVjwbxOQxyt0z6rb6wquDOdJJx9LS2Xm+
	ZtjnNBSrZoeY9VdyfOf5NM01CePQXCJlZHaxV7lvrP6zXS+d5C5sidzclKE+PpBKRJK1IbBmZ7x
	bf3g==
X-Gm-Gg: AZFdTZf1IY4DfVS58YlzcY6e3sHTaXlwd5FQmjrEGf8Hlgiq7whv7OXo3LdxQfQ0qLk
	epU3uBBeE8m0w/US8zjtmXQHoVH7OpRBM63G7Pz9Gj3BDKTGl4P5HSzz596tv26ssCJ5JzQ5tRx
	w8SBfF6Fjve41AlyLal7vBTmIBfit2nbZuU0attnwmYIIjZVLfXlG8U1TOwZLfvgRdvtWbg3ofW
	HoZ2uZneCzdqDz/DLscnxzJzOuh6GTBeAVzsUittISqrsgGZabA1BvgyB3rAveKy0XmZArNXiSV
	+oDU87fw21MvNQ0uCH5tQFaIIFsKEYgF+BUpZHpBn/fuUAKm35+TjaYxDobCIA/pehvVshMwgS3
	s0Kxdf6QtOe6MEsMHDismhaidlWt8gIXdmOSUeozHT3Q7niXYE32fy0SuB3qb6GlFts0/os0Sak
	b4qPVEomAMi0X0siP+7wzRGR/kRvTAG4JoAWQbMrOdTPvnlSgiJ8DCL7cM6tMexFdD6qgbWCeZd
	OZj0VnSNrQKRwLo4xG8/JPB07fagEIWuGy1rM8=
X-Received: by 2002:a05:622a:5a0b:b0:54f:50e7:6d69 with SMTP id d75a77b69052e-5602fdfd951mr30153101cf.1.1797330308283;
        Tue, 15 Dec 2026 02:25:08 -0800 (PST)
X-Received: by 2002:a05:622a:5a0b:b0:54f:50e7:6d69 with SMTP id d75a77b69052e-5602fdfd951mr30152851cf.1.1797330307841;
        Tue, 15 Dec 2026 02:25:07 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:06 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:57 +0100
Subject: [PATCH v5 06/15] media: qcom: camss: csid-gen3: Fix the RDI
 timestamp controls on Titan 690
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
Message-Id: <20261215-camss-hw-ts-v5-6-122f2ea5108f@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX2wCR1fvDYsdt
 VJOfs7sU9WsVqApQrClerewGDbDXFWl/hdrXAngMMT53GFLiOB79pVh3+qIuD4ibmliq8IdF+mh
 E3gQWJHdROYM8q1nJiELwBsv4w/RWa4=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211585 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=e6Flyy97cqtIGV8zVF8A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: -7dN3TezHHDhoBEhVloK8ipDDB0t8fll
X-Proofpoint-GUID: -7dN3TezHHDhoBEhVloK8ipDDB0t8fll
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX6zOp/mJdRGTL
 9TDXbW4ZX8XYnS6pgRcL6M/cG4aRt+mDhQRF8xD4/4fbdJ3Z3svrgwtyC59gl9PxrjV+SvGyPQJ
 sm3consekTjwY0Ebsv050JCnppdX8EyV0x+jSXNv+h7zyGMtWigncFkEqA6qVQUvn+W5GAo5y84
 6/7ZHwRigIeCr0MxyU1PEd2tdvPxQP/VjIpqSujJuqqS+x7OpkhfGjRyl8eeHgHr1ppigYv/Pj8
 2rmCMkvEr0n/Jb4gAg+QGl3ZsZVDNOZ2jbfPu78cuoJQMai7CIz6D16h6MZ3M6gOiy3hUiHXidM
 z1RS3M27k148o9QYAvhQv57pldiUU/YrEkXj9oCSKaaz5ZWp+B1FWtspuqSMgF6d+2FHbpWOC8u
 UEk9RGAjnxbBHVkHcSkaEn2hfOG/n1eLMxofAysVKfcRbc5EoJ8+NjWwfmd+ErnY86F8MrLcwzP
 rr89eusvgbW/Hl9IGXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

The RDI timestamp enable and strobe select bits are programmed at fixed
positions in RDI_CFG0, but Titan 690 moved both controls to RDI_CFG1 and
narrowed the strobe select from bits [9:8] to bits [1:0]. On 8775P and
8300 the current values therefore land on unrelated fields of RDI_CFG0
and the timestamp latch is never armed.

Pick the register and the bit positions per SoC, and program them with a
read-modify-write of their own rather than folding them into the
RDI_CFG0 value, which is where they no longer necessarily belong.

No functional change on the SoCs that keep the controls in RDI_CFG0.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../media/platform/qcom/camss/camss-csid-gen3.c    | 23 +++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index a8b969bb4ad9c5e34557269088de5372e4a731f4..e3a06b54e999434e95c5bb72d326fe5c81646879 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
@@ -80,8 +80,6 @@
 #define CSID_RDI_CFG0(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 					(0x300 + 0x100 * (rdi)) :\
 					(0x500 + 0x100 * (rdi)))
-#define		RDI_CFG0_TIMESTAMP_EN		BIT(6)
-#define		RDI_CFG0_TIMESTAMP_STB_SEL	BIT(8)
 #define		RDI_CFG0_DECODE_FORMAT		12
 #define		RDI_CFG0_DT			16
 #define		RDI_CFG0_VC			22
@@ -103,6 +101,17 @@
 #define		RDI_CFG1_PIX_STORE		BIT(10)
 #define		RDI_CFG1_PACKING_FORMAT_MIPI	BIT(15)
 
+/*
+ * Titan 690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, with the
+ * strobe selecting which event latches TIMESTAMP_CURRx at bits [1:0] instead
+ * of [9:8].
+ */
+#define CSID_RDI_TIMESTAMP_CFG(rdi)	(IS_CSID_690(csid) ?\
+						CSID_RDI_CFG1(rdi) :\
+						CSID_RDI_CFG0(rdi))
+#define		RDI_CFG_TIMESTAMP_EN		(IS_CSID_690(csid) ? BIT(4) : BIT(6))
+#define		RDI_CFG_TIMESTAMP_STB_SEL	(IS_CSID_690(csid) ? BIT(0) : BIT(8))
+
 #define CSID_RDI_IRQ_SUBSAMPLE_PATTERN(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 							(0x348 + 0x100 * (rdi)) :\
 							(0x548 + 0x100 * (rdi)))
@@ -188,10 +197,8 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 	 */
 	u8 dt_id = port & 0x03;
 
-	val = RDI_CFG0_TIMESTAMP_EN;
-	val |= RDI_CFG0_TIMESTAMP_STB_SEL;
 	/* note: for non-RDI path, this should be format->decode_format */
-	val |= DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
+	val = DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
 	val |= vc << RDI_CFG0_VC;
 	val |= format->data_type << RDI_CFG0_DT;
 	val |= dt_id << RDI_CFG0_DT_ID;
@@ -207,6 +214,12 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 
 	writel(val, csid->base + CSID_RDI_CFG1(port));
 
+	/* Arm the SOF timestamp latch, whichever register holds its controls */
+	val = readl(csid->base + CSID_RDI_TIMESTAMP_CFG(port));
+	val |= RDI_CFG_TIMESTAMP_EN;
+	val |= RDI_CFG_TIMESTAMP_STB_SEL;
+	writel(val, csid->base + CSID_RDI_TIMESTAMP_CFG(port));
+
 	val = 0;
 	writel(val, csid->base + CSID_RDI_IRQ_SUBSAMPLE_PERIOD(port));
 

-- 
2.34.1

