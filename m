Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953463;
	b=msyBE3YXaAgrAdNmx3+6ZckWNgrFKWQPtDakwlJz8JcY486iTKc/D43uPYnrk+js0VcX
	 KROfvxDZPuFc3zpXyqHaoT74MGgutimGoiwlg1oEMYxpjOtBGCm8y9Rzf1RY1i1UL5+H2
	 bTP4Pic97JRgwVsczYyDWwAra7Mnd+r9pF10el5oTHu1oZ7YkNrQhIn6JHlRiB0pKcizB
	 RsqTNL9wLh0KAiupmUZOYDZrHpcNlcJQGxNCu5p74tBbkhQVyLNhFGoHSqubOHk3Rs7Yh
	 Za9OSSbC782RjMGj5J5rQmdXw0GjQQc6isgaKS+bJkxOKoB4QlKOpgHq60jxZFrg9rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
	b=EFHXjghnwpv/hZ2F6gYZZZwCZOs96DbaspYKDecAsU8vBdxLcve/P7vomTTFMK5XtV9/
	 BeGxRKAT7/hQsNEfX8hUduSYsn494y/WLESEMCQ8kTraVPZEC6icPzCqbPzd+LeSgVDY0
	 wpNW0CHimhQCQ60JT2L2+FNK0wVe9cGkwH6NhV+RXFGvGoMza3XTKyiU5PdMHKVs/wMCD
	 wi57FlU1nyqo5yYW9b8AIR2SUsCBcEgyfqpBOXYMiKlVY33kuA7HNCvfUNT/eWkMCNr86
	 twqOsnAX+2XDJkj1v0xmxjcGOJhyq34KOOcanPEseFEdMvqwkrRPqhemcjJWLuGnKSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FLka3GKh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/M9ls8L";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4491C606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4491C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FLka3GKh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/M9ls8L
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELQL62665043
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:30:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1iCJli4tZnCn7IQ8xSHwyS
	7xFENtXC9kt71mYl+yJ7M=; b=FLka3GKhBv0KiMTSAj6Y66rx3y+lX2YwevhSmS
	kdERDOKQxibwFOAd3lczinHVKpJL0I/na4laYxHR3MsMDWj0zdjp5gXunD4CAOtY
	FAbBQOu3ESeb5L11LpV/DTnih2+sefS86nWRDiQ1v2ewaGVFz2ZaNPthlLQu+qWU
	AyfPbJ6iM1Vag9Lso9AFLf+ej0ZxVjAO6W1kKKZPghn5GsC5bBjaLgwpC8BHSYiP
	6l1n8ajGwCWOeZYUA9hWeWhw+cxE6aayMUeg8dBIZayUuyfXhZvhLixOSJrkKC+1
	7t/HoZu9FcIBmW7IgVaRJpZbD7RFN5meeD/TpPO3mtjgz3Pg==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr308teb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:30:44 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67bda487981so1078052d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797953444; x=1798558244; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
        b=E/M9ls8L1EFfE2PKDt5FdiZG4B4tQCa6oRrIIhU7HMRcfnfrhRbtXVUOLAGXTA2EOn
         yKQSC2VuKNDx+pk34ksms2/1PNHOCeKjEXUQiaLjcgMBF6U2lRtYbNUopyuAutqfOqxB
         8bRSrDhJWE1cwi7NVCnkpyL1uKKsHn/yKQh6xFt1vQ/Mf7A2dS9Fk5k710CSXdI0cbjT
         M1uqOddoGSz1pplD39UoFueD6LWzUI4iioBv1Vd52HdQB4n352oFIuJd5kC5ZB332qi5
         oJrc5lGYyk1hxupoyEVYVYSS/stDzOfLX0c2SraBTASuCwRdaGHKJkNQOqLS1d+pKQT5
         gQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953444; x=1798558244;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
        b=1L4yM0l4tp1bEV9ns8XqtwfpgDiUj748mHGiXoxY7PSS/ZHfEEYFrNv1qIDFA/MJ5Z
         IrUP70JOT3UnnP5AlTR8PgQr9XqYOCw0RkGn7fPacMXcoFv7rwiUJIYZfm2RDQPV5lW/
         OT7QkrMBp4VlZ/aWWGB0DTzhLCJJXXB8qR6grXmDv/OCmvlaC0+rvkS4A/u4VF8eRNCW
         o/VXujtRjdqx6xKa+17XnoqDATVT6MrKKvMxfYX0WpGqWKNnQ498kKxpKxW503ITXNXs
         D385tGR3Od1AWzhmsms9rZ8P8JJrgRv5nnAwKUaZ/EzMF0WNnUdKHNHtPCKYpaxJZPq+
         bcuw==
X-Forwarded-Encrypted: i=1; AL+hErGPnxCmi+LlZ9Ke07rwW/py+PBwCJsAlQT/LMxN/GlXQDX9dYULm/lum9fOrtRrzcj/Wjylr8ZBm6droWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKTiNDAM1tU2v8eqpPVLjjsl1dTiE9LX4GfwnGdksLNo0XnwNK
	a82xCJmIkytrDjfuverkX20xfmWbbo3IegL+nUobe6CO/SyBR1dhHiOSAQ9VStKtZxOc5ka6b3k
	unMmDc3RhVIYSaUWo+Al3eogUeTMrY7kMIe7dD2mwLzesAZ8Ca4zXRAiFoUP2BtPXULk=
X-Gm-Gg: AZFdTZei8w3Gu3g/LttinZJl4RKZJ3nyRflwaFUb9q5WfOgC34bYJjtH1BaYHqFdnSz
	1tlDVIYgUnRIrQ4wYK9bPZ2YRYnDnhbeu7tf+XkrGi9X2mWQLtDJnTgZU9fmJXkwkqItNkOt2k2
	Kg5bgX85SubR1lTxlHEwYAqo09XYxzZB3WHWbte5jt58CkZRZMbsviIHwFFe1z+sHukkvWuvs9D
	gR6AUttDHTQTer447sqbzgz7lCmtCIXOadFThQWNTq9LZP7KAoJuDRuZTtwSp48rYiHJac+qavB
	0fOXyY6At6y1/2y15Js2pPOiqvrGiNMSR3p5+jI57OOfDYF/MMp22EyIVgjHIqsLR1u0393rY/K
	u5pTDc5svxoo2E7RmQlRSb8TR+OuFKbJlyicuTUNqXtqWO2CbeWnXbJbPRBYFZ/FR5lVMLALsoD
	ZuuUsgbxt6ypHUbFSaH+fMq17krcDGtxW9iB4TJ4eoZAscFLjHPLh3lD0=
X-Received: by 2002:a05:690e:118a:b0:680:ae75:6db6 with SMTP id 956f58d0204a3-6820eb3df56mr620714d50.58.1797953443636;
        Tue, 22 Dec 2026 07:30:43 -0800 (PST)
X-Received: by 2002:a05:690e:118a:b0:680:ae75:6db6 with SMTP id 956f58d0204a3-6820eb3df56mr620699d50.58.1797953442994;
        Tue, 22 Dec 2026 07:30:42 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e8949b64sm3305879d50.19.2026.12.22.07.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:30:42 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Date: Tue, 22 Dec 2026 10:30:41 -0500
Message-ID: <179795344121.59411.1885552752422548633@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: 50MOpumpsmgDM4A7FuyiFcmDVhjbPYlf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX+3j2JU8T0c+Y
 FiGMPP69vlEgo478F8L8OQ0kVpl+EfIqas9ktlHnxcV+uOMNCMZo65+894GTlkukXqCW//rre0H
 AcJ+cJkoNZ8IOSqBuyt+ua7ssWmZuoE=
X-Proofpoint-GUID: 50MOpumpsmgDM4A7FuyiFcmDVhjbPYlf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX9OgOpN3vD0Nj
 rAKzge8i3Rp5w6cDdnkAUg5EgoZQZUo4eFmAXgd6Qez5joNlqIPlvVDShN66I8C6DWIs7DFS+hh
 azINtyOIcUG6AD04VWj4Q5oB7dsrR6os98toE+x4DRAWCf61wIL5FgjJRW4t3GCjmPjJlqHFMRS
 /QikP1avTDPK5+GaQ/qgoiHZ/PftOwV3wVhVTEvrbw3wr8lucDfbfUtNlPnQlYCXYEJve9NLMDh
 mpG6S8H3oan2RsL1CzOzdaamRQmvrMW7a4P2JNCq5Ed4c1qak9PJl8P/Sp1quwt6T24L+/GdnNu
 VjDQ8dvroGE2C2f/WmdgxbUQ21TJWUOU9qSNUo7rW62/WSys8XXvkAi4QcQTVZKdoX7mGegRv5v
 ZD2UZGW89OZqgVxfg3qKhdaQElSmoTzwXOxghnxQ1O4IteZ14cc5FPD6sSPdZeQK46Heq5fsLPl
 uiB1YD9gRNTr9QxY1Jw==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a97a4 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=L6gP8EPq5Kji612S18UA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220045

The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
while the engine moves request data on 0x1681. The crypto and cryptobam
nodes only list 0x1689, so the first request pushed through the engine
resets the SoC.

List both streams on both nodes, as on other Qualcomm SoCs, so the
engine and its BAM share one IOMMU domain.

Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Cc: stable@vger.kernel.org
Reported-by: Bartosz Golaszewski <brgl@kernel.org>
Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Changes in v2:
- Cc stable, as suggested by Shawn
- Collect Tested-by
- No code change
- Link to v1: https://lore.kernel.org/r/179774152738.10793.9216951725057115256@oss.qualcomm.com

 arch/arm64/boot/dts/qcom/nord.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..fc4814f6325f4 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2183,7 +2183,8 @@
 			reg = <0x0 0x01dc4000 0x0 0x28000>;
 			interrupts = <GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>;
 			#dma-cells = <1>;
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 			qcom,ee = <0>;
 			qcom,num-ees = <4>;
 			num-channels = <20>;
@@ -2195,7 +2196,8 @@
 			reg = <0x0 0x01dfa000 0x0 0x6000>;
 			dmas = <&cryptobam 4>, <&cryptobam 5>;
 			dma-names = "rx", "tx";
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 
 			/* It stops nord-gearvm variant from booting to console */
 			status = "disabled";

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
