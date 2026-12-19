Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655129;
	b=LXKA65D1q7pPxw8QfNTHUmVyPb6ORknnCj3Xs5CWSUco/05FeQJE3mCS/TIZVhJuwdJ+
	 gKg3tx6SgilE2URZITyNqlbHnLWWd187O3qJaqCrGj03dcRFme2sxJ+KOfEM6tA+PWVjD
	 kxhmyoVqE2q/LhB17eWwnJphVzWrv5MwMFdOa4y3qaV82vvqVPk/VvG9/giUfyUmlqBlT
	 AoBKOpkF4d1RVg/+KkUXbPj1pzPeFLiomurgssLG/1Z/imN8nmuEotsGBxJ7IwEqd1PIF
	 JUnFha6VVdW30U5vs1DPEnpniVdgTgb/SrrlnmF18/BSg6dAe9tm0iJzBP77Jv03JtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rMFo64sM89dU4F266oeUciYOYeD+yQPaNaH86H0gLRE=;
	b=4ZjU4Ns/xGZowMHkX5s3kg9w5/5Uuuan4ifsgjk5ZRLhQ6iPFp2bzTOaNnWzbz5tmPhw
	 WO8uZQULuoGPNdG56aEQSRyat/nz1BJZMLxJKNlZuUVx/6MSeCGq1h5Wm+QZHnxetfKPr
	 Q+HmIkuDQBurvfMMqA/C1I2Xcz2Rk0UmNUhBI/H04FpwUpZz4LGiO8PYWiK1pj+wCnu8g
	 Yobv4/i+MboWgQzGvT0wGvOtRR4xB7j5Irq3shagbD7nRPH418MZZn83bK6DzeZuh2SMI
	 a3MakSQzYwMe1A1Upt52Fumyj7g+9D9BoAkDBnyGIWAPAW+EhrjQSC1EfeDTEaVNBNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6KAiAAa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ag+CKdu8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABACF606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABACF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6KAiAAa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ag+CKdu8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3YmIO3655114
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rMFo64sM89dU4F266oeUciYOYeD+yQPaNaH86H0gLRE=; b=k6KAiAAavwxRSXdg
	p33XkBMPVHHQvD0vZPA53O7LTwNQevSzKpp0mRjK238lMH+bw09/8WEsxWJ/JQjd
	Gza1NmzTgMCjvqq7CIKoG39MbwrHHlJl2rKDseKFxUqhk0CZlMk4wQqobvziYuKi
	hutmw1bG12Pi80YZVjEWlAU4cqG3MTlLpXHqNJJ4ywhENB8x2VmBXvcvK7pYEGWL
	ylVoBYikOTcShYRMlbwiwn1WY47EhRpXXnP43KJ4mLORG6ycKZX1I619Sz4UImrG
	UB1qKf5XEwA7Jz4ec27UxZpnfom10HP6P6knBROSsuTXclhcff5F3XoxdlbqAYIw
	89Hv6A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj5403hm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso3569693eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655127; x=1798259927; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMFo64sM89dU4F266oeUciYOYeD+yQPaNaH86H0gLRE=;
        b=ag+CKdu8SjeOn9ZUSZzC8iTpuC/WOqWSc97z5fl0kJlt84CcWdct6wyg9Wv1FPrTEj
         J2K4v63aLVFN4mV4GWvH1sbeN7fcC0/+OaEy+yBzPDOp7FKhWIXkS+OoDU6uZachsyQi
         E2WUfudfyz9MwQNah7c9NSH9h54gNlX40UbVnuxLoFQLfyve6QKG/lIor4PmapxeHwWG
         baE4hkin20gnxnp71p9rQ845sgb5/vgs2YSy/VliXil9E0RUYOTgBaxcpkuTctfkcoRl
         ndF3bs3HZam/V2AEfS3+TWoKMQu0JZxN5j1IxF5c2DapcIEtJTCGerXWgwExdS3BhhYa
         tCVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655127; x=1798259927;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rMFo64sM89dU4F266oeUciYOYeD+yQPaNaH86H0gLRE=;
        b=RdgzqJlOzyioAGERJZWAReAml89zvH4OGTaOL3rXpNQbyfZIJMCqD10yk7EkjZbtkS
         ufCUPhG8fmVekSUsE3Wl5818qXvsNm6MUSMi6BJtI7scRDcRw+YSzKxQhwawOcc04G+d
         qh9tHIyGj/07Mds3Ry8m9nJRCf0S60g9BWsnbNMbTnTDwhSViZ2BABxeUq+Ke4vzaHcR
         dv4OpmKLLB8WLdftt0nZZuAhLqknD5s7bq5dyYLxTFWzN9fEWfswS9tnyJffzAlWQJ/L
         gFLAX733dqPhjjjXEVznNo3sKeVdj8TKeO2tSqXJHV5C9QgNrkrn0w6XwYzmxhd60SyI
         9j+w==
X-Forwarded-Encrypted: i=1; AL+hErGqvs0jX4h4E5NUOm4X4gEzBBJz19cTpD3EMQZi8SFSPLP8mzVFtooUvXEWyGdyIhnC+UQR+uftY9oCXQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLYvxBOG/Utl8KqpFdHUVfvaZ0k0elOfop1OpdJgbJzI29TS5H
	yyDdm+0yW5Nzz5ar1isneSBfxh0eWEs7vTe39NELuGJE8Gf47rL2u0g52CW5aE3xuV4dPrQHJZv
	7NADAaB0y8W/3fNf0Gwex7WGL+6rL6Y6/Pz7+rrXSavIt3+96j3BaSyDKAe3lRRY7RRo=
X-Gm-Gg: AZFdTZcTUJ1qalQmdZ5y6Cjg+Kzljy5eq/oXcXowBwfnkWeCn2yxw3GBoLuV8juz2Ri
	TGSTHKXBjMbFZiWY4NsApo2ZJ8BriG5LOrBr20O21Xtn9DFnGGoHRFroHFK1pnkNZH1xCIdRzNf
	DqyN67icgKjbM6WkCGhKHZIKUtKjAE6oUbG6GBdtRGFJeuiHbK4kKWPKwzmde6hRgiH4Oy+JINs
	we2p2sChpRpPZuyY29I82qdDvqURMtfdzlal7v/9HrgjCvnGBFEUJfGzKKE8f3ktkUAillr6ran
	8jEjSKyeTZBlOeD1WsVZcDh4l4BXCCIOT2IGS1cXxWUv9ERkgH5DcjCqx1T7+FC9+I7jht2rHzs
	1KcfkRPb//GyygsWUUZQvAYNBbPy8B+W+zZWOo2m7FCIRIVx1HXAQnjboFdbbo1FGnnPQg0PZua
	PVWylAntwb1lII7Ha1eKzm22yP7j3O5bk+QwAR7BK1NFNOqG2eGQJTrlHbscoQnhyNVl9/XTMi1
	PhGfHLXJIIXjpl4
X-Received: by 2002:a05:7300:80ce:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38a9cd890c6mr608365eec.4.1797655127193;
        Fri, 18 Dec 2026 20:38:47 -0800 (PST)
X-Received: by 2002:a05:7300:80ce:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38a9cd890c6mr608340eec.4.1797655126720;
        Fri, 18 Dec 2026 20:38:46 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:46 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:14 +0530
Subject: [PATCH v10 04/12] arm64: dts: qcom: ipq5210: Introduce RDP504 NAND
 variant DT file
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
Message-Id: <20261219-08-dts-v10-4-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX4ujO0mH48Qiy
 RnmobUqCSCibqPWkH+OLGa0pxsSQ323v2EO1ZCaKveN5ta2uZ1aW+WQFvqc4cYpZl0QMbgtrqFZ
 rJBb3iGxCRa/IAM2yHV20iznq+8cBSYOtFxqEfHT9KEYD4e9JbMuLJV83lBJFgRnAfEHAA8Y66I
 HyWnVlzmNpvKYyaptJc5s+qzbMNzlLaqf9+5j/ObNSIW7/a1gaw2Oc/qf40tPO/JDd786IoiKDo
 KDyZTJ9og6Hd2G3FiRImgi1SUBLcdTrbXNhqcD6BdrO8C6NTCZy8amZPAAHRZYHf8axvWYCX7s1
 WCnNpAGbMRhNUcFvvLmEYUQtTNLm3Rp3W5y5PfbZWjfC7joTLnPk0Fp+SsE/N23wkFe00Niq5dm
 e7N8vEJeczmH4IO2EmZIh5AmbH10xNV+2du+fOIb20IEmoh9MXWQZz2QesZFDrf1gCZ3lHz0HZH
 NVcrmjW0vPjwoigsmLQ==
X-Proofpoint-ORIG-GUID: Yxt9gwv0Imh6m-h9wQlmvgIGyHegd576
X-Proofpoint-GUID: Yxt9gwv0Imh6m-h9wQlmvgIGyHegd576
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b260a57 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=vH_i_heqKRWij10IjioA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX7fLTisqbh0PM
 tB/ycHZI7Y52jsvEZTr4MVM2BRJyDkjMn1TAI36hM3Y3Ljvdj7JXcFfi/mzp1JtI/Av8yEVrbwI
 OTfhq6s22I3/+dBvQ1/tKtlAfndy3Bc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add a DT file for the RDP504 NAND variant and include it in the Makefile.
Enable QPIC NAND for the variant, and enable quad mode for it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                   |  2 +-
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi |  2 ++
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts    | 17 +++++++++++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..f8c968532bb9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -46,7 +46,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= hawi-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5018-rdp432-c2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5018-tplink-archer-ax55-v1.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5018-ubnt-u6-enterprise.dtb
-dtb-$(CONFIG_ARCH_QCOM)	+= ipq5210-rdp504.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= ipq5210-rdp504.dtb ipq5210-rdp504-nand.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5332-rdp441.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5332-rdp442.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5332-rdp468.dtb
diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index d8b6a8e412d7..c7db3ad5016e 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -93,6 +93,8 @@ flash@0 {
 		nand-ecc-engine = <&qpic_nand>;
 		nand-ecc-strength = <4>;
 		nand-ecc-step-size = <512>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <4>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts
new file mode 100644
index 000000000000..e27a2c3795bf
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include "ipq5210-rdp504-common.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. IPQ5210 RDP504 (NAND)";
+	compatible = "qcom,ipq5210-rdp504-nand", "qcom,ipq5210";
+};
+
+&qpic_nand {
+	status = "okay";
+};

-- 
2.34.1

