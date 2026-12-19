Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655158;
	b=vyYXX5sfbU0csB+WVC8riMznPjylRD9enZtm/r0g2DForKOXvCXRwdGtzGHL3J7WGK8L
	 NYaWtPnRCJBt2fU/9Y4v6MSfGY+1zYtFWOGcWP5QFNud0nx4h5L5jU8Ezzt/U/J/9mJUT
	 4pOHh6LFJnO8BJ+67w78PyPojb6LMq47uzjdO4IBGm4Nt/m68lF3o/PjH2KLbmv9HyDwS
	 hgCSIccS2f9ihbHbJhirD5+yPKX7RKZGaehHqnEPuq0jeM/lx0g9+iopH9HgB2aXhnN5/
	 4/wXV1J4Jb6uyf++10JUI/UOEK8nOiL6FqdDiYaxW95FTaCcb9PO4Bs1oG5+Gj4f+QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
	b=vD8Ds3DbP0maBFJlhF74uvmFLTn0hPxFzIS1EglvnYieU/HzU00PV/Xe4XID/KgtWfjD
	 IBNL9jzk0Sp3SH74i3i2//2ZTeP4EhqNyfKIzVFppxo70s7dnjta5J1NJMcPVl6eMLfz+
	 nwkJjRHCxNAzqEYN+6TNdWxpFYW85IAL8KbjXYYK5ZIs4+EtBnkhimCRgKbEtW1Z2IsZP
	 iTCIVh6+DinaYxUczXzPyxHoQhN7++ex7wrBgTZri9BgigOgDSYIKb200DXXSXTbezb4s
	 hdSSw31E2KXH26iMX4SNROWdF9PJTsrwBLPuKRQxhLsumDqNZCLpXKitOCPvROaKgXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQBIGVBW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwoXjvwg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C6E606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C6E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQBIGVBW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwoXjvwg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3jh5x3228378
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=; b=QQBIGVBWVyLJivCD
	u+/kYRMq2y3zZD3QnIKQkb7IPjsPgHIXWq98B5OFYVbAXRQQgB0oEKzmTRAoTN5E
	M0cMAdll0vECU0cXMsw0ktpcDmI9cE/2aULKnXkD8KT/v1AtLsyd/fY82m9BFLII
	DfTBeDHaYRLnQ+qc19nI49DN88CJSOgEgPgoCzLbPbyMdknZIqN9zcS3eWdn6AjO
	gqvS7nhyg9YXFlbcUd0QMLc4JG+HGObLi+nkUp6GgGK9Vldw+xJXYCdVA8QzMSdq
	252iKi0Bd9JIt+w3yVghaNnEWkOYDdhklxKaa9kUOeviO8BFueLGqd0cSNafNi8V
	GLNfrg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g33s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:16 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3130393eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655156; x=1798259956; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
        b=GwoXjvwgxOTaW9Xdtd4Xij8LnNCI1RGI5uBaNqnlzDwUk0mE58cksth3A8+tp1FNqI
         6OKSIB1RrPeCS0aN62eTRMoL8l2A/gJVuhDvC+nlQTxaytHP2p1Csa4WGek+FqyqbzlF
         UmUk0rNeddu3KPfLSf3HaTUoRNnxcWHAa3v5t7d4wh2AFSSsvN8lZ78Yoa7RhBCrNQow
         NBTGq0MP3nex4VwCQA5mDc3kbnbFJNI0PLiaUalGplVoynfNnIsMhPKSKOZZ4/k42PiO
         o8hPtbyCi8nm6HTSiimEgsLE3kwiBXLJ2F0Nn7RWfHvLp5VCPP2nbn6+9SRDuQqBkcJ4
         XlzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655156; x=1798259956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
        b=ojjsH/kOV9YzPoiqqag2BZDoZQ8bvVr4YHxDs5MMe1W0V6ruC/4BkD7LBFdCt3FQn6
         TPMb0BcKTIXEAbQG4YUlgrx2w48usr8q3Zl6qxLQut5VSVRU8UOsHrBAVAjgcmwn1Zfb
         Az4/MNSaqZI9P4w00iKT0NnigC5ybVd4sdyXKGFwqvkhXN7Jf9A/b5ML2Lqm4RWiUwME
         bxXU4O/whUQYYzeNrCbbDfuL39dkKwnkw0kArSkHgVq9fdiQlTk+Nbh9r0oLMMEFEIHG
         9JNF+QeW7Tw711o051dp7bo5pQm9nLo0R+J0soIN8+wnTIUrRKdhm39ykYeX+Dh1o7j+
         oTgQ==
X-Forwarded-Encrypted: i=1; AL+hErFtJmMXvBD/VYlKMwY3Khl2ymR96b7bAFUvaKFOYlxrTF2OyES95nSP33ITf4Fr0Os4dgiUG5B6uGL50Rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYgZnJg25OdJ3FmcmJt7xmXERtwiOOByXrFRghLL00Gy0A1I/O
	ox5/mABKmIECksJTVNPR3AX7YTigXRtMFbbc97we0+d6aHHXtFWoOBwXU08sCeYfYnT5qF7OVLc
	+SfrLyzLf09NidsWEZ1O0tLLLuQMqhKye7Hv/Z49gp3yft6zJxFDHyTAu0m19tJfE0hI=
X-Gm-Gg: AZFdTZdD92V48ycrutYaB23lGjawjwfRHwK1zyfrAW3wKxPeLHGLVkqcw3qxoIaG9t2
	jOnPJfxBqE+ptQzS8PKP00qcbYzkdr+E2tsq3tl6FtlvqR0al/orE6A00ZH74q5l5xQNBPN2ICT
	0F7IWiRlsB5niVkjhU1wSDXk/9/I/1xXvTYXpE4HYCgLABLFFuvG2P4bYLHPgqk2i264QMzQnf6
	La3Tq1fzEa0R0nXXTGL1NvJDx92qhrrYejsEwirAtp7f4zUnpt0jnLa80drCgeRpmUDYDGNcqwY
	OiGNnrSUM1Zn7JJlUWc/Ydeh27dbG8mtqG6+3x+6j6Nu9AdShHB0XieAbr7HTAOQDpGxDveusNj
	6wSyRdE2jYMc+C1PPCfpP0Z/as8iBmKARe88HlnLGRj79z52cxcgdZrvSbTIuuwrioFM7zp3UAX
	ej0pcSKMU2qqj2zufdKbgPdrRLdxXrI+0EC7KCprcl5Ll/Jzqnxg7+jXY5MrXlhyhHZnYCv3iuk
	JNHlwo0yxU3dIbX
X-Received: by 2002:a05:7301:1f06:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a9a38f3d9mr1041567eec.22.1797655154999;
        Fri, 18 Dec 2026 20:39:14 -0800 (PST)
X-Received: by 2002:a05:7301:1f06:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a9a38f3d9mr1041504eec.22.1797655154433;
        Fri, 18 Dec 2026 20:39:14 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:14 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:21 +0530
Subject: [PATCH v10 11/12] arm64: dts: qcom: ipq5210: Add SPI node
 definitions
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
Message-Id: <20261219-08-dts-v10-11-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: OcqmBik8sAtJY6Pir-LRkgs8EoKZLFyB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX+6tTNZHpeoPd
 gZRImNpLWdcWGdDL7ATHzt0oTnWFj/QhNwzm7xyj1i356uOh1qBH42E/Qt2pB22LOSFm9jMQGWR
 f2CwwB+fIcKKCX3ouw7M+pXBNcncWY8=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260a74 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ll64UZJxbc1SGzsXvscA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: OcqmBik8sAtJY6Pir-LRkgs8EoKZLFyB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXyKso22jsynQ4
 2wNqUredShO2goxO+5vw8SOpQ1bX/D2lfWummuQ9rr2IpDKaRMCQb9/comnZRbt/oPX5XLihIhp
 guR4VcIokTEsOCBIcjLJ1Xc4CuwVRDppnD/Dgg+fusD97/Qo3qFTiPA9nU2GodBK/tC4OMcnLrj
 oFF1j7ZDGxD/hAUY2TgZrsBhZ7GB8Mnto1cEj09gMNDeT4AWrqD9bMK/U7u2WdsIShSpAjx8Y02
 Nx2X7SazD/9vFNZSB5FNSjmlMUVmAZM+5BC5IQU64NxARp1+Nx958johhjOl2TNksgav/zHVLvg
 HOIGbcrnNm+dG8nfcLsCCELEmy5Htz4dHguJ0B3aRaiKO6pj+77OJivW/rvzIggESlhGS2+9YUG
 eKmd4caZd916zhurzdna3DMYcGYtuI8V/QEuJ6aSFd/Ub/23qIwNJxHLTddsaV7fhQMxtCgdqbL
 nvRdKsoz837NRqIHtDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add SPI node definition for the QUP SPI blocks present in IPQ5210.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 34baf6549090..f42a1487ab39 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -173,6 +173,14 @@ opp-32000000 {
 		};
 	};
 
+	spi_opp_table_50mhz: opp-table-spi50mhz {
+		compatible = "operating-points-v2";
+
+		opp-50000000 {
+			opp-hz = /bits/ 64 <50000000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -464,6 +472,19 @@ qupv3: geniqup@1ac0000 {
 			#address-cells = <2>;
 			#size-cells = <2>;
 
+			spi0: spi@1a80000 {
+				compatible = "qcom,geni-spi";
+				reg = <0x0 0x01a80000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE0_CLK>;
+				clock-names = "se";
+				interrupts = <GIC_SPI 138 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&spi_opp_table_50mhz>;
+
+				status = "disabled";
+			};
+
 			uart1: serial@1a84000 {
 				compatible = "qcom,geni-debug-uart";
 				reg = <0x0 0x01a84000 0x0 0x4000>;
@@ -504,6 +525,19 @@ i2c1: i2c@1a8c000 {
 				status = "disabled";
 			};
 
+			spi1: spi@1a90000 {
+				compatible = "qcom,geni-spi";
+				reg = <0x0 0x01a90000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE4_CLK>;
+				clock-names = "se";
+				interrupts = <GIC_SPI 142 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&spi_opp_table_50mhz>;
+
+				status = "disabled";
+			};
+
 			i2c2: i2c@1a94000 {
 				compatible = "qcom,geni-i2c";
 				reg = <0x0 0x01a94000 0x0 0x4000>;

-- 
2.34.1

