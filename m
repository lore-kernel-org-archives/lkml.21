Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139254;
	b=nHoKHBcB5mKaLqrFe301p4z+cEJE7DANJuNav+EtRNB0BAn1KC2RWeOadWNGdhetuCO7
	 fYfg9bXf/SnSXJ1pZo5N2udlfpqAHO9aRxWJjUVBPtmOE9yF0Y8sjGKqWngSs7mKx8FPc
	 4S0fTIn6g7+3I2r8YJx8w4oZBLgGEfmnCzQ1lsklaNxFf4Ptfqiq99E8CXmQ1lLPD4ct9
	 HV3bFSmpH82DFjIFUA/LcZKTASw/D3guiKrFxlBVg4ZuBW3WVwcUbixGqtNsvHWbk2qBE
	 /lcveZSKNljymcfgettE1rb0xg7UV0uKleSOXF/bmvuNrXGDaso5RuFV1Bhk8MIm6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
	b=Xg5i0YcAg0Oj8SBlIb50EKMbZdORG+nDuRFjFumfqfu6LaEmDXqn6E8inf7Splf9tntd
	 BdumEthyV2CqU8VLqYjS4lpNiXMhmMZqMc2drO6zZqe/uPSbIp4HoZbVEVI7n8FsUOEjL
	 QTmqY72jcmzcwPu0rXhZ/dNQX3sY3pw8Rl8AuO2qeHq6jmYP43Y0z36mLH8BCE7FpOe/K
	 roHrjNJ2Os5pcjBjz4e4rOdFCcBsajUrk0q+PM0b6b2hKNG8djwyEgIAv6Ty8Jy1GlUwY
	 ofiKnZyo4R245Fy/QHYy2ps47nzaDAumbqkL9li26xpVrgAm/L08gkpAH9QCW6OXUSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R8w05wxn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30567606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30567606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R8w05wxn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F75Jt1719331
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:34:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=; b=MP7MInUgOwrYCV9T
	Dg8lmohkDBndHalJu/arsVHDMDEhH7rAbS5oxtiUisOdv8ElsbHk3xLbnEti6mmj
	8fTu1Y49EhsrxCtM9yoSdzvcszyiVQ3RfYg42VDsGk5qNVpJ59SYTpYdhb7R0SjO
	p20La4u+dNVBkkHoHJNtBCI8XKEuRBtX+3Oh2QLkR2jWRif6SkK6hGl+Ar6kMIKV
	g85KYdnmSorXJ0SBh6f/gdg2xVu/Nx0Rhjh+IGbTeYjsCc6yWuPWyp5y7npEv1G1
	qwKVPInLicbP3JpCwN0+fbK8CQOv24JDHWOdWUemGqxCazAz2rL7QsG+e2PTJMwz
	4gmFYA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9nve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:34:11 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-14373747468so11401741c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139247; x=1796744047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=R8w05wxnghQcZbRt2XI6ZoYq9KweRIMrkUIXO3KyhnQRZnkImVZDDeQLrSogRfIVKo
         5t6rHh25TUUN5vmB71/3FVp+2LndZj4V3t2tPkBERU1jd5l5ICGyaIusgEijRqd0aST1
         B8F+nyw+bW+wKhe6JDAcJJIrdJq+hSwbQwu8XyIpwh+YxyDOGzehNhrCSuU/JdZnZeFC
         jzrGhCpITH//yDh8EXHWNzB32MiCzUzFXQ0au37IFHx7f2ehfXzdQefdab7MIzYZ57KT
         YMLUY1CWKjcs+RHwJE/42cL/EmTsyvZq3h0s5hj8TP3IRgCyE1TNW+MdI75MOOi5iNS0
         be5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139247; x=1796744047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=QT6KRvSjk+KJ2/yQYrdcaHW9/6aApX39eTLaWYHn/+ofy1ZgPaK5A5NunR6UE78usN
         nYp5JFSXIn3GJVUx73UervXeGYBbe/C0Rpv5uLmDwlrwl16CBKuY7mBYfG/f+ednt3Xl
         HSphJJ1XPZlGaSqWOvw603/oc6F+BI+AzSc//OEJjrn7yhfLxva6Dbh2DZOgrfT/F9ns
         qTST06nHKfTxK4u/vpZJEsB36d600OGXPPkiO+Qbcc/QPwxm5GKhL5JEmzD3n9jC9+8Z
         IKMUj/yyEBfQB1AIjERBm0WzP63TwbFkHnpB1TpQXMFLO2rOdeVELZmLMB/y50zniAJj
         NRAw==
X-Forwarded-Encrypted: i=1; AL+hErGZKeHnMruW54OFpX32YCn7f2FoRiItzE4i6ldWOD35HuEgRZ/6UJPmiWNBxuD5NuwDZLNqxyY0DSw6+3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/52/i0EEEJIMNwN2M/WnkT5tIl4u+7io3/WU8lVSzFwL5cAAK+
	tHZO368N2SjXNJ4rEaCLHokfXnH1St4KcpQmQExIXUNPsL9ia896N4pToehjwFferEpsSi20vS4
	H5lMd9GO/XOKw0dQl3oiIgDxKqV7vhQKtWPzePJK9uG5wm2YxCe+T4UfL3zaIYuTsfDs=
X-Gm-Gg: AZFdTZdzNq5Mqj2UFQoJ4ySWwNKB9IRIllxUOB8mp0gn9Liu7IHQpKAjgebNPnvfop8
	7S84PtxRTooaw6mCyRMuhOLU9+jdVmv+8x3NKGio/YVz8GZxVyHfLOELHqbWvAw4ci3doI+ymV5
	N/ENQ1hYzk9AxK49CwDE6PRUDVtt+67fW48puuTjgZxfYVE0FfNtp9B6kLdn0du6c+H7dfd0vpW
	yaUBttNrfIuhlsFtYjk5lYWqdDN20Wiylf4xaJ09j5DQ5eQJBZZxEPd+cberCieoOQ1kFKKSi7J
	7HLgv5tI1Jvd9WyMiabK4ue/NwFL35lyJtD84EDnNNPdLOXTpUwTb4Hb50aKcPLRlhsQUcf/9Ex
	Srn7px50+wPOznjJxK63sIKvhhn+6Bu5M4Yia3FszUhyMkg80FFXLMkdyR05CzVJRtft5xwudVC
	GMTTcu
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625082eec.24.1796139246265;
        Tue, 01 Dec 2026 07:34:06 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625037eec.24.1796139245559;
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:49 +0530
Subject: [PATCH v5 19/21] arm64: dts: qcom: hawi: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-19-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1170;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+3q0zpQCX0OCulygMnCjiAmA03HVgSonjDLXCxw0iOk=;
 b=OUk+XyYE0tJoiSoHcunPqH+2ZlWhZOWAYUABKjIUJKZWT+9uSX+K0bDpJKoMbBMQu3bbNjv5k
 VVtF+uItymUDO68KtCQeWLdVVT6qYxDJeMwWGPkscGZzXKUJQU1t9qa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: d0q2JJwblP2tYpbwzRlzmRMp1w0GPmCF
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ee8f4 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=-u0lSa1b7RXV9CCC13MA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX658T1MAe9JIz
 gyo2lSLzyoECS/PM+7hPECN0EoCJmv+f3BHRke0JJpAcAe/6j0JbqhnWVNB1cNqnNWgCgtM5Fj2
 ICQ02KOARxGoEwPAcxJzFSecz/SvxYGW9v6ZCAFzRSbCDhYZP8tMPnkKGtYspiE7rzMxxq+00hQ
 InOERUQqveGQvau2mJKWRBF2QKuve6TFYlAWjz9BPprU6zGxofAvgW2P62zpqUovtpTptneDD4D
 jm8ZH0FcAC9oi5ErBQqLYYefYQsSqPjuaRaN2kAPLxslEB7pqN62F61HIcir5YzpwRkFA3ypyWo
 xAKOK8a/SKJXObX0XVjpkxX3dO0fP4HEe5nt+s5g8u3TuDyEpCe9B5GTCIHlGkCc9dES7Wz8SbZ
 ZscvsUrUNUcL/XdA3qq2Wr8Xzda2zaNrjUQfUMWrlctPcYOazv7dGwZlDZxpYUiBPgSDVZ+vyGB
 SEUFHg1TnvLgYWw3pRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX94J6v7qcSDJV
 5gNUEAAD6X5ckoyJWH7dWV5SpTsUd7nF9uXzRuJpj33TS9DU306/+9UlNY910KYPJiGNLEX3bu3
 B8BcneIEhyIrijKRJYtKNKz39ljS3IA=
X-Proofpoint-GUID: d0q2JJwblP2tYpbwzRlzmRMp1w0GPmCF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..bb60ed9384c6 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3685,6 +3685,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_mpss: remoteproc@4000000 {

-- 
2.34.1

