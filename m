Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316842;
	b=d7OmLGVGbjRyxL2wsfTb3Gp/p33YwYMiPgY/boajg+H2k8CEsrR175v+viuozIKoI/Op
	 Z9SGwVHWPSfFZUUgLvyDnC+uXLRVJr7RN81yvG0WSg0k2VY154E6bE5dOhqgB5bahr57b
	 x0K4AgsvrzdW37LGL840T4cs3JDs+I4nblWCpgZ/asV7FgfWBWwe4rqAeI6RP5L6IOhd/
	 zqPbd4/SGdinZimBcJtoT/AGjZnVLqlbfNBRv3FR0bTQJX/WQf7p83MYCeErVzmu4Cn+L
	 6cctumB8Mcq3HCrk7Mt55OLgOxaCVwg/AHdUu3yjz2ycceEOKVL7cWZn+Fi2qsn+vpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
	b=CopWkmG6MvtvQv2ANvnhbkSdvaxw9OuqW5oimBiVeUhfx1y+vvi2PwfiSjrfcq2brVd7
	 cfY/qa8AD/QU1cHzwXPXkheCNMvDDr3tKslY+ERpSH7UVyd/YVHIYtzIxs0VWkHWVxHnD
	 SM5P+mAV1kaFh1ry4XY6EQA45y/yVojPEiNgZBXpkjOzNk7ewf4czDn8LHge7N4IMbgYL
	 gh2GSRgYIbqDslw3IupeBTmRHA8435cqVuliDRDGQyQ11BA0MRjoVkIhTNwUey9QrGoNh
	 qnWNgoRBgCtcaVa+FG0ccwKp1xhPUfYgHVsG52PJmQtX525JN659CMmydaBA90hlfHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwKJcud2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5QLin9l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1164D60A2623
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1164D60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwKJcud2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5QLin9l
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmRup2433145
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=; b=MwKJcud2kuLjoZGE
	sFxzG9WEhlDtzW7yLXrWpoTahIf2tFNaFvST/QM6hLfYhk4zD/s33pmSgzDIm7Ab
	n0hb8RreGoIbcyF1RWj+WkwEIsWyh4UmoSWvKM9awdrYy0gTlkj8tc/hgQ0DX/Bn
	fgG7FoBJg76dzWMa05UYh3gB69/GOKOFYl1HaSJhyxocBkM+QooUHK9EoL9nMz+z
	Z67OYZ/C9KA3w3Kkp5ipHfvej+IzaJIWJEU90Tm2Yz8aVvmfEnxnv8A0SwhzsRW7
	HaOAdStis5nDoE/1BZ33OKl+WPxcDGDMpZAs14RK9Ny3FZNcoVuXiq6G3JQNu7+b
	SW5QcQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6duspp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:54:00 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921286add9fso164066d6.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316839; x=1796921639; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
        b=Z5QLin9lo2twz5DFojNQbVszd9ORTFA2Glg5eTssY3Kf92OmkqN8/yK0vMUR1KsOCH
         CZqOvxwmu3CfEDGcBAOHwYo617fftrSKeqKDM0qX9GSFsBbJcpBECCGPQhOkKzQxIFm/
         VuSgJU1gz7m6wZW9rItSMx2wkWSLCg5lfaphTMrbeGcSKrlbgaXP07bJO9oGRC0lYdhm
         0CGwaeIideYPziU51nyDwyAJxwNLl+uAfeqUOuo1YYej1ByJcS+ogARoXNH5WZA90E7p
         HmnSVe+9dWzQ4UOH7Xh5DMm1bpEzZU6uYTwSK/gZedemG7n2O/kP9w5nl04UdOCBZdvn
         4UgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316839; x=1796921639;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
        b=POcD6Bd/8rFV2NMK/l35gMwceO9srI5wF1U0ItCjd5rBTl0QzqeD2n2lRr0/B/aCe0
         t9jCFiu2bE61tldaiXOthHg7+ELmFmcEmiGWpJBWZUi40cv4VC/2TUMcI3IBHExmQu/s
         L3P6DOGxD+Yb/QAhgjXIcMhPlaeTUv8cZyupmwaKdiwSU6/AGpF3o5iC6Q5tojBngVZ+
         QEX/wkHIhci6vDcTeo40UmQfOjvMONX8+yU3tPkul6QmnoLScq8XJXGynIvRhzp+RDiK
         4v6370Oj3zZRyX480pYk9Bsag28xFXHUqh5IA498DdGqN0sIUVsR/ModxB/gELoSq3QD
         gZ9g==
X-Forwarded-Encrypted: i=1; AL+hErF/fwCT48I2M9/DggWJqy+T8EaDbd2IsjKgVYmHex7Fsl6U/YBqtTBan6wc2DtAC/evHOsPsvg7bPJjo+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8scTbn7CehQY0IxEzlF/TN9XGPx7pbbJoPLCKP2Piymf7+P5F2
	uqoZEcNOXo3O7LeJtZ/IOtr6r56V86gRaCUAD40+fcn8joKeynx1Q57kVfIcjOUd+6H9ziBAg7w
	/lfORwd8WEAeAB67F/7KEjMe69XlEniReVTDKNSyuh3xz64LN8/3K9nlSONcyQgYRDkk=
X-Gm-Gg: AZFdTZcr9e0c8yW3siGCpWVXNUS05L6qH2/GYBCeIz9JVLW0CofWDI7apsBCeHytUBv
	J3ZMHw/hNbGiKElitrcaNtNmLEGqOqsUdbmlF/m4VgiFivflV5qMGfmVNf0oO29GDiYXCpOy8xA
	KtNELIOKBWxb0hHcMEQJWChxdHcKxo/1imDmmIKrkZyzeYi+UyCEd/k5goUAIAtNM433T9b8Av6
	A3fQFShQ6Y8QyEOxvzC/KQJn8mocYWSpB4XFV4S3uqY9Jy1DZ8BbvESgBCPs6+FXosjsp46RuJb
	iYInixUN1xFB9fPOml8FW0Z9clzBazv5DNHiXLSUkrVdgsZyb3BKOI66Rxz8K3AQyJP8neu7Pgj
	3WEGzy7vib7heWSUzHO8lCRGi/Rh+RrF1/kX3+Y35l00gP4v0l84RIv1L2xMdTO8C1WgRZNpX5o
	j65qe049D1ljJeehiYAtJTEdZXAzWnTOokLMrO+H4JrCeGw3wloo05qzSJvVGFrg4ptpKsKlcyB
	Esarbp8ZrbXEdCFi4nbAhNP8ZHb
X-Received: by 2002:a05:620a:1b9b:b0:949:6898:2e4b with SMTP id af79cd13be357-949bab47043mr7506937485a.66.1796316839372;
        Thu, 03 Dec 2026 08:53:59 -0800 (PST)
X-Received: by 2002:a05:620a:1b9b:b0:949:6898:2e4b with SMTP id af79cd13be357-949bab47043mr7506933485a.66.1796316838873;
        Thu, 03 Dec 2026 08:53:58 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:58 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:49 +0100
Subject: [PATCH v4 14/14] media: qcom: camss: vfe-340: Report the address
 of the current frame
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
Message-Id: <20261203-camss-hw-ts-v4-14-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: ybhNVNZyuncU1csmcqU449GmTB-9TbuH
X-Proofpoint-ORIG-GUID: ybhNVNZyuncU1csmcqU449GmTB-9TbuH
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b119ea8 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=gyVf6RCMiO2D4750RKcA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX1PhmJBAH5AZa
 PdVz4ZAf+r679sfKZL0iPgRpcFoCsX2CpQmaR4VR7Y8pzq0oJhwyfsK5G8tRx6i/0ywhZ0Vftuk
 QFgV40mg/c+kcRGPqCBCgRm9Hv9nqVzlvZBdwI7i8PLAdxn037lY3kMW/UodZMNc8BiENYQFFah
 6E/ue3FBtCd1mkHQdD2Yn0bFCFMSeD1vOX++Y5nA9OLMdgmpo/lsq5rRgqR8EyjD3TKCwbJdORw
 5I5ASFY4cA78G+UZUQxb6y5N6qV8bmDfEVRms+7LmgGBY7AE/75WrAtn608eMd4CRPRfCvgGka+
 xShptVhtqlf1Fa+E8h9p8Lfm8bigwElrgMQerTs68phMXXlftlqeGpjRDqZT48RX30OtK+9LlUy
 ZK7uGREs2Iv5rxJOa/Y1vGDzckYUtFqm4Wt4+vS40IAc9F7z0qzeYJq+7V1QE3hFNGHDKS69A9N
 fYqyuEKPxHXh0X7zsCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX0Jvfc4PKQqdt
 S0/QwqHKMMPXt1SNtTD7/YXZm/UK4kYVvFU7RnmvzH6zxdDPb4fJr5LE8tQTqih5BBdTaonXe9Z
 rqqraHF/csc6pVDrCwoQmxiN2+krQgg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

TFE write clients report the start address of the frame they are writing
in their address status block. Implement the operation reading it.

Documentation for this TFE revision is not available, the offset of the
block is taken from the IFE one, every other register of the write
client being at the same place.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-340.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-340.c b/drivers/media/platform/qcom/camss/camss-vfe-340.c
index 2526d568686db06a233f0aabe4bc176e4c440ea5..00bdcef55cf2afa43c4dc829c918ce43fea8b9ec 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-340.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-340.c
@@ -72,6 +72,8 @@
 #define TFE_BUS_IRQ_SUBSAMPLE_CFG_1(c)			BUS_REG(0x234 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_0(c)			BUS_REG(0x238 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_1(c)			BUS_REG(0x23c + (c) * 0x100)
+#define TFE_BUS_ADDR_STATUS(c, k)			BUS_REG(0x270 + (k) * 4 + (c) * 0x100)
+#define		TFE_BUS_ADDR_STATUS_CURR_FRAME	3
 
 #define PP_CROP_REG(a)					(0x2800 + (a))
 #define TFE_PP_CROP_CFG					PP_CROP_REG(0x60)
@@ -257,6 +259,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 	writel_relaxed(addr, vfe->base + TFE_BUS_IMAGE_ADDR(client));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u8 client = tfe_wm_client_map[wm];
+
+	return readl_relaxed(vfe->base +
+			     TFE_BUS_ADDR_STATUS(client, TFE_BUS_ADDR_STATUS_CURR_FRAME));
+}
+
 static u32 vfe_packer_format(struct vfe_device *vfe, u32 pixelformat)
 {
 	const struct camss_formats *fmt = vfe->res->formats_rdi;
@@ -378,6 +389,7 @@ const struct vfe_hw_ops vfe_ops_340 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

