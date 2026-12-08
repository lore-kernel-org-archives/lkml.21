Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720620;
	b=H+btrsy8x178UnsErRPArxRJGnNXkdN+y1xu6YvZov2b9t70ZneB6C/QSIJYN1udq0B0
	 clrwuk0yzF+DmE+fSLNdxZm62iK/ahdTTR5+Ny8QcZEkfn7Sk/BKfyZtleNYdMR3Nwook
	 4Hq69R8coRGuevghRJkziaaplJWWCz9r4aObhj0rXLw7AiOqvSU4AASJv0zAM65TqX1A2
	 ewEhDSo/YlOk3klfk4csOh6CT7CJVzsrJlEqIAasmtou74G5P/r+aESoZaK9Fb7Gcs42N
	 y89OlDZwFdSF9G3sEvbkVrrCM4bXhSWAVMknJoxGKHc8gu28rOMoVpocdxOrTDPOiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
	b=wAo1roj7Kj+vqxlAWy34RFeWHqqqAAX7zEE/3yfeQuhbgirZc0YWY2ABMfd3y6z8EYA7
	 grcz9IoB6oqqSvVjr8HkOv8UzO23qbZm77aatoyMzDbW6onGe3BbOK1BaiZ7PKyiGnEER
	 Jci7QS8xFvgkdRdNdJBxWVLUEQLs8klSKf3z0deItqUv5DBnYSTaIupTEN1Bkp4KM99kI
	 tE/Ofx/jxUnb6u3uCOsoGihk7cKo2j0S+Iuw81uMXK5EeIm21s2FjS4TSyNK2Q0FsRYdP
	 dXangCRywkBVjn0MplOFe0E0dcB9moEO8EhrHflCSIVO86KXemAH2X/gQMSPAjYlKSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4r3wBMl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cq+B6725;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD63D606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD63D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4r3wBMl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cq+B6725
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B866rfW4098309
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 09:03:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=; b=e4r3wBMlhbizPaEB
	jXs9HlAkHttm1aKige8WnfsYN2T013HFew8dCxMoXU6p7PATiMPag8Oit7mOtkLM
	RJeHBm2W5Li3Gos9kzFag1Kj0ezi/9oKsrhUKE/i9/bX13HhQyWCm6q+ja70cZEi
	SD9Zay4W8Y8oZ38dVZb3PeEuefdSJq6SMz25Wqpe/jvx3AgP8DLxyd58qpldloMC
	NW2wbM5wZUml2TrfxlfokR0JR7uY5twyPg3NITgEEKKHMIidf/T8HJS/HLacUn3D
	ESxNhc733QZKl2Wa5+lCU+j7xLj1ZnJqb7J8HV9K85WWQXbiKJ3gX2wtf/vomZnn
	FNveqA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fj71m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:03:39 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e263eb939aso1861650b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720618; x=1797325418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
        b=Cq+B6725a2p5ky6kz5WwW18MNBIHfXiSEFetcc6u6LkAJPFNZD4PRwvRMG3Oc4NEnI
         h6NFjzsj+WtN65HCnPPDwmRYFk73bwQJs9lz1vpAKlnxP6hnYrxRkuVAMpvbnyEaMXlZ
         UKl6q9/67JH4jtvSTNv+2regiN9FtswnVNxs9hhex4NDIfYxaG5fp9sX+2JWCOBmqi78
         BtptcFNnPLHlC8wRRwmr1V4ph9z8c6Y612WkLrW90K2mXYF1GZ/vr0lUJz4T4EqRltn+
         HV+2RXcJlGpPR0zjGTP4PLWBrTLlr5w7UL3itymhIbAzhubjo64YF8x4Vw1Q2fp2eKzc
         Ar8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720618; x=1797325418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
        b=rDjRyD0Xrij14FU5U7uq8PQ4YTtQqFdJTUEXsENZM27AC6GQqMWWruf//cBK0CUo2r
         kMWlvKnlzuAcUsRlMUOlnx+fVF31cjH2lpZU4cApNIYlqPePRV3s7cGtRfFm78ES9qby
         lx/gM4TKBto23QComp3JVk/ErQHSPP5jXtWFoo24vGggJYk8bNFWsE1W3C13JYYZ4ktg
         DZ/GN8qax4LpKG7mw577ekjr/WTG3Y0je2LwN2ej13+QZKh2IJ8Gha6oygAOeHHtAy4C
         EA2BNoZ8Ot+6+oWv/fdfHuSrItU4E3WrdLBDDSPTW87lG3M5VhX5m0T2bdC1zv74zYg0
         AISg==
X-Forwarded-Encrypted: i=1; AL+hErFYUI/yHi7LHCRAdDUBQfh9E9ciwVU7kP52cMjXF98eQGHc621L9RkY4T80ViASdkJPG79ki6jSPVNiMl4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9zlYqTTPCDzZVkumke/tdMx8l17yRwwZVl7VbBubEi/NiYPua
	p3IivadDIFC5/Cd0ZPqaXf6oP6itudl8dGpvRP4r6kbi1u9EW8ACblMhOCASHpe6KvrVTrKAlJ5
	4w/naMB3BAcwX5KpeXHWDq4XSZFBD7RyqavWmLZFZ/I+jwX5nc454N/3NXichxmwEuebtBFDYaw
	Q=
X-Gm-Gg: AZFdTZdm3AHVJtayK/PXtXE4eQ7LS4QPcr5Uw36g1EcTavjMsoq8iYfAqHciD9jBRib
	kZz08JdrkynyfylJp/5M0r5iA/kaFjK5Y3c0hiFAtJD98EvKfu9Tf2scML1x+E9z1Aya32QFrlX
	qeZxKorWnB253QOyZFU4YxDHoZGdoo9mGjcjQ1ln2KuiWwZbuPrXsi881auor3sfZ0JJxf12q0L
	zU5Uq3/khUsOVd0f8HJpkak6y3EgGiFY/dPKCLfdtmG2nqOh+0ZuXQnNIZm1iKP0LI27t8sZFxC
	McnLr9FPJ/OsQpN9N5A6P2SzjhmnEtmNFqx6wZQPfrVZKpVcNGgsxAX7iUgKp/z/c5RrUGVel1y
	HeO7lS4WXSFiZX5E6CVoy99MPV/AwPtanrXfzPKSxixYGUMIe6obl6qQ22/L7HA1b1xiE4NQ7J3
	qZL75y
X-Received: by 2002:a05:6a00:909b:b0:8a0:1889:9685 with SMTP id d2e1a72fcca58-8de2d32f87cmr12111915b3a.28.1796720618521;
        Tue, 08 Dec 2026 01:03:38 -0800 (PST)
X-Received: by 2002:a05:6a00:909b:b0:8a0:1889:9685 with SMTP id d2e1a72fcca58-8de2d32f87cmr12111898b3a.28.1796720618100;
        Tue, 08 Dec 2026 01:03:38 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:37 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:04 +0530
Subject: [PATCH v3 6/6] arm64: defconfig: Enable OV08X40 camera sensor
 driver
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
Message-Id: <20261208-glymur_camss_dts-v3-6-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=715;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=7ge/ovBe1gU8sW6NidDPfSeLDCnfsrffnmW3okdgrjY=;
 b=Kxvlh+fIofvheGVhi/qXjMM6t7SZbuBBKe1MnYFSMqLkTIfGvtwSGpN80O2koo0RuSpiGg4UH
 FEVmCAQpAueDNPWsr48+9fp0zIskgo6pneyApm24m49spOffuSkYKMR
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: zdd0QBXXFLWh_atqfITvTDnR8Nq5JMg0
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17c7eb cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=WSFeanDOTqpEkpu4Xu4A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXyFE5l0C2YbKq
 aId9C/G+li8QrX8sUjdWzQJogpCvPAPIRyC9pPNjtNFZSxigAqWEyC+jjVZmw/moUkaDle4Ksij
 Z3tCnUZ8NDkAluINXTNBuDVbd2nYuqk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXyj0+q6/ULt+R
 YfqeUYYteVqBU+9MkZJNCenAWsh6oKh2r/P5mxX0eLwpPx1V3pT4EvZA7Vh1Lf5LgVV0NfmSuA8
 PRv9VMp34lDEjALmkggRiiFBtE6BR496w/yS+DEqxGcig5qtUkGPVWc1EzvtBGfX7Imjl5t/F1S
 xgA9Sj3VhUKTwJImfcn+gEygROEyUnT5XQBno4twIch5WDMUbTut8MfO5FugP57hVhzID/BRVde
 JXc0k5OVxnKFhiTTIiBuU6LFYbxehdy9vXTE+lYDaV7rjqfvbXd9Hqb07hJzLtATj0PiCtY6uxM
 zvExQ+wbQ5rY5G3kcKOyJqAoItXvyMYu78g/J7m05wso34vJ90qnd9Jchjn8xqAOzgs0I+2E0pO
 pyapJDwIZM1tZLuFddWoUk6U4vM6xoEu+CvNJ53UW/pUVoPi330IyAXLCg513LgFzBtstvfHE4W
 bwmmajVYfbBOIOFx1/A==
X-Proofpoint-ORIG-GUID: zdd0QBXXFLWh_atqfITvTDnR8Nq5JMg0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

Enable the OV08X40 driver, which is used as the camera sensor on the
Qualcomm Glymur CRD.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7fe4d9ebb380ba4273deb13519f61..ee66420c5753ff9968621918307c2517a14a7086 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -970,6 +970,7 @@ CONFIG_VIDEO_TI_J721E_CSI2RX=m
 CONFIG_VIDEO_HANTRO=m
 CONFIG_VIDEO_IMX219=m
 CONFIG_VIDEO_IMX412=m
+CONFIG_VIDEO_OV08X40=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m

-- 
2.34.1

