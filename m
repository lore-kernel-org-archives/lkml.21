Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558219;
	b=rzzj2za9fP0Tr40y6NaunD6ejQ5+YSxw7gWmxRsrry9ydRHYZucJFlma59nxmRfowK1Z
	 FFkFfga9JyB7mXUol0Qdr3I5goZWg9adRvVTDvQyjDkH5q/pHNc+EoHXXXWQJy8Gfo21x
	 vzbFEcymKKMpWJwWrbI9v7qSRfzB51kbg2M1HHTEPY6Yzd97Ee+QgG0pmgTxasE8HNdMv
	 PZLAmmEL4/H7gO3GO8Upv+wxkihO3paECsPvQ4xuFcm4sKXTnFPf6UevZmECnzrKkyB5j
	 x0DH0MkgZeb1RAp63bHlF/h9iUPw89xpDy+sXzvTroPrtC49fuNygILyH2iLKD2lXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
	b=XZX2VaOrdD5hzejXRj1hotf2Ka8uu0JjLBwrOdEjGd0SN/YZSXiXluEVuzUhmjbNh4Ah
	 w8NTILSW7sVw6sWNN06UnCXG3attYeCFsnhjWg+PvLQWOXqTTBFq9wah1nLCn9HUMq5rx
	 HOsInB/uzOFnc/QQTGuG6K6fcb8er6IifWryj81hnUFCVuf3/stxprUkEjvLtQQz13eRL
	 PFRYVQVHlu62Q0EovwGk9r0FBoripkdnJJB40KmSe8sexpNt1bwOSDJD1SZ52MmertPA3
	 ZW1Kn3ZTiwFEufWjgEmu/bfzGGJ+4X6Xh7lGKj4euYIOKZBakpWjfvobGO5PCcjGE2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdynGLZ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q5tkaXRj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E125606A33A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E125606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdynGLZ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q5tkaXRj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALhOM1177074
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 11:56:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=; b=IdynGLZ27yc2Yrdk
	ybMkN+Ce6tp0/xMyKY5u/bDXxOzx4pwL+Q3+hUPw+DQw5srw+1aNgeJgPGhoOf5L
	ZGQ9oZNBfDFhlD6UDMftdOg2jhrgpt5NUP8iXsjAF2pNIPatmiPN0dnwNiqIx0KZ
	K9tDu/7CgW6BiAc65kxIt/P7yhbJnuaGEBMdGDqIuf0nF/Hcc70hjmMS5yUsZ96b
	GMd3A2i1a0ira7r8hmSdZKb1FkTze6QMEld6Xl4deUtsCcqnSfpe1YhwEeSAQBTm
	uIgISoq4WAtJ8Vl4eLjm1e+oF/10gDNJ1eoLifwJQ9OSrs5hsXPyvj8hdFfSn9FY
	kN7x8Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh3fn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:56:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so6941599eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558217; x=1797163017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
        b=Q5tkaXRj4XYGi2mcb1GG+L8UPLnV8573MFy24mJAdsLhyB77tAZFmnM0+JaMpe4+72
         VUjYbLi7xn8tJV8yu/BH6u8DbfEKVWRad6XnMgLLB1XsV3WSdjUlB0dBYQC7CIYAtnqX
         j0764G1UWhq3cVRN2Dn6b2MH921fS85J1f8UKYIaO0Rgqqsv+web6l/ruyULUpTcBA4H
         sCOa8obFxTZZAq5UJbhy+92b4s/s210IAk7T18M+JeN6OHhssE2BrSLO3jBV3IzysyoG
         GuC3UYoaoHqnDXUjIa5xkoLt9IXbsbojtT+MTACypccELj0ZfQ2nKiWrOqZmn6jjlXly
         716w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558217; x=1797163017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
        b=tC4ZGD7yz1UOLjBW+J2zJUTMji/phRcWfgpPZtb4zYVCBPH26U2/5wggAXnAPMImgb
         Z3CU8+4BePcR6cAx4smXX4koXZ+JzNi4BA4ecGr0+bflFx+b+9xvpPDQ3HRABZNFYBis
         QsIjJ8idaC0G1N61QYxC3i1FRcXMaE0P6KYB9//AQRT+tMO6hHCqcKvb1oCGIgoNxE9N
         KRhihK4Ae9egP3yxpSrRDxd/OtbASSjHh6BCHj6WiTvEtpFnZmKn/6u0Dq9Qb3HG/SME
         q/xNhOnwb4Z/7F7Vpv4Qkfv2yRFxuAWM6SchzLLkQ9WEOaROoiI8pKw9MEEhXKFlA+Pt
         Athg==
X-Forwarded-Encrypted: i=1; AL+hErFPqeoRkjMiFhGPJJwVNIaanmNOPR38HBWkk7YX4vFQtX7RtKwUcTnmp1AI+jA+VNdQBVKWmy5pOzM24sk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgF20aKDlt2XeMvtqrF6/h1kBRXkGADW/e803Me9Z2MvbzNj/m
	0cn/grFCoGQEL1+reOmOFT8WFiSx/oOaeDPF7njMAZ8r3ZE1dlwAewyUBky/GJ0nIFTq0sINkrN
	xPG8D6LKsw9l0p9hTO88SwbRPvE+AvAZEYYRZSUf28DxLJHbftw/XeFCzWmH2g0ixHlY=
X-Gm-Gg: AZFdTZdXSEyY+XY8ctynSbQOKbqtYAY2bKxgGMrk4AtNaaEj/9ZuHfamKoGdrhWNsrf
	RlAprSPKc8APo8PtcdYckEhaPXBqC0dUZtBNIVEeOzC5k1pAJeiBvvWJLl4Ccc7n9+/Eii2xLoW
	VTzSuaK0GcX1kCUCut7gaZiTeXETEwdjQc6QsHVLavkGVxTPNySBzDUWlDgSeZ9sCc8N0N5VYTX
	eXvBDjFEQNGp0oQBs25wcLoGIx2wq012tdIZsQVl12Xk0Dp0V6lpm+Hg2h3kSCPQSunF109AVee
	ntkeVyVVv+p+dYxJlW9ybCe3EjV4z99ebr481muYFxMqjOGp7P7s6rrOxMjXTUh+HR/Yf5HyOXT
	9wn0a+cXEy5AYvdABjkOAEsbKckk4oB1mhFMJ8CYD+ATKap0dMSKrvpv3pYO2zkeHQzqMnDmhXY
	1/Kz5ud0Jj
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr8156561eec.29.1796558216914;
        Sun, 06 Dec 2026 03:56:56 -0800 (PST)
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr8156531eec.29.1796558216337;
        Sun, 06 Dec 2026 03:56:56 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:55 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 17:26:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: glymur: Enable SPEL powercap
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
Message-Id: <20261206-qcom_spel_driver_upstream-v4-3-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=1092;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=DlzT47e3azpElguApNCkETjqPgaiy2OeUfKYRqqhdrs=;
 b=Eh6tu1YGWBqKp+K6UU2YX7pmplDPA6S9IKurPHEAGY9mVc7IPhrJs8rktiDi5uPSL0r2O+K5s
 KsFhRf1NVmMCCuRBA7FA9Vq9ibxnVBOZLsE67n36QPKsaPZBcJZS3kb
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfXwvxAga9sJumL
 c6/+ElK29DTZ2BV7+GY1zaLbdW4g82zoA8pL+ZXNOksAtFjIlU2ewigQDMY2nH+ORxTb4NUxoIE
 SMYiDA0zpFBbc3zAbdpNWWZseXSxrscFlLKVYFZ2s1JFMhTBf6IfJaUQFL0C7KJRuYGaW3ixDao
 uFeCXS/PCeiMw23+80UJ1d5iJNZBekeyGnbJ/BXg3u+MG8FmrbIQcIbI/gKYjwQH2bBcpVvB6yL
 /mHPqQNqkFEB1p0cz2uPGiWIKwJXRvQEC7FNNWsemT7s46/IPVX41Lo+wG92L3SPyZb7xlR9eS9
 Z8GtD6sEcHSyNhpbeanOlwI/jRr6SXIXNpQzaIewo3cdOQzVq2vv65kXhsLxWP2sYXSznedZKEW
 JXYVaWZl3JjovrSQu/7yiq/pdimqVHM+ZR5QEApUE+L/TE+BRcLLVRul0x9P4WM/kHuk+Bld4pt
 VsLIhVhbSpGSoDdnnyA==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b154d89 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=O8dm-XbEgrUGq90DOXoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: cAiYcGmIurQCc9XIyv-WYgoDJN9Gyxkn
X-Proofpoint-GUID: cAiYcGmIurQCc9XIyv-WYgoDJN9Gyxkn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX0Z8wUnNQt3fg
 Ej2qzHHPNgfZwBAAAgmAEMMpAWP+HIp7oKhIPmA0foQKbPcgkQT9Mw1djfbssVMZHeqXQP86yvw
 z12M4zo9aBrUqbcKYgWBlQd0/ijtVPU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0

