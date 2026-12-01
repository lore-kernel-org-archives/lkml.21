Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095717;
	b=TpNEM1a69IaZuBHSXr2OdQCrDB61t5m227T74QbX9f0nXhchG8C1oBjuRfY4oFOCn0TD
	 bJ0Sz356IuJrxudmLn7wLbNK4ORMRFcqRVYUw0claGGl7FwPWKT9U6G9+Sw75/+iYyMuo
	 eZNWWuX9DeTZpcheo5neOEg7BWFe/oSSbM0xB1umo9O+yDq20RK8LdxIWil/f7IsAl0Di
	 oL4sjj1ht6494m3cKF+ZFIcCl3KZvli9S/BpRPS5aIuZe6/IrjHxxcCoHWUzlCpUygYjb
	 cHKnvo6A30fcZOrk/ZUl+XyP1VaFul8dqiWkrb25yAQ/KwvL05mRHcjPC2ax+LEHIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PUt/fN+ENfZ65PWLdzATuoeiUrUM7uSTzEZTU/4ypKc=;
	b=CYCD5rIHPAgpSH1Au154Z8IuqdpxD0DKtt/MgdAc/KySAm8yM1EdsDuSpiVBIBjDW9Oj
	 L7r1ng6WShhrV1hoeDmjCrSS6K8Uy98Ascmej8BTDuOrp5zSM6ZKO/FWiUXxnnCQGI8pR
	 +f5LpZVlvfbmSM9MWEQ31FT+MlXrFS5O3H+zkB4NszR7wKS/eGMXkPAa1CU3/r3wSamj+
	 mps6Is5S/EM19cGtErjtLnWCB6EG7m45KQxgyFSirl8ng2qD+l/zV0U7WnQyUKB2nfXT5
	 BdtEfWvFsHhsv/lLJqotbtIwNkJ+kUcOwgogj3cvFdhYlOgpdZKCWmSKdELmBX6vNJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gtAvytag;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+wm8COD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA275606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA275606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gtAvytag;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+wm8COD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L7fD1043604
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 03:28:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PUt/fN+ENfZ65PWLdzATuoeiUrUM7uSTzEZTU/4ypKc=; b=gtAvytagbzQ+j60A
	AolnscsOUigRxW6QygCjIaaOwtAt0zlarTtV0cxO56NM0apXzfyW/UL/HJLr6n/L
	t4M0Vuzcel0o2Dc3u72Bg7u7n7+AFDIN90L8ir4dIASAYQGjDMHsRd9SC78ojnNH
	ZfQFb3nF2qhTWriOnm0uAErWBfs6Z5ufr3eNqqLHmGN3+fljGzy3C4nqZFVtqTF9
	lE3x9KkDKJJB2P10m6dtNXSPJvoQKqTnf1gMZhk4628IT7H59By+s/uesqNdyQn5
	FYIBK+PEVTIUq4SE3DsXtaeTBaI9rnQF+eNSZos+PFGAjVi9D4VrHaP98pr4hZ+n
	ajKesA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke30jy9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:28:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so1838802985a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796095714; x=1796700514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PUt/fN+ENfZ65PWLdzATuoeiUrUM7uSTzEZTU/4ypKc=;
        b=P+wm8CODHKwYTtsCpJbatIlpf1KPmpGA/m8DjMBy0MIEJQn844sUZ5BVo5+ke4FGSz
         s/ufX5FQk6Wsd6rd9/6fyVxHgLwriJKGe36HbcqaPyPYp9pvuBc/3fH0BnIm4lb09KXe
         o0sNUjO5In38lMcWc2EtGly4Gpyp9Wy/zjtumCTRuxhjnrogC5mhatuxZkOOXSmRBy7V
         pRv9YWq+vjA58lYfI/sinXX2NsmKPl3OwJUjdi7J+xoWFSXtCpnc2i25Eamp2rwXYWgv
         1b5ddC1/lWI+Pew4Dmj0fLEO49Rw/MMKzGq4Hq90Yne87gWuv+JWDEdbYPqrmrdBWoNH
         EJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095714; x=1796700514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUt/fN+ENfZ65PWLdzATuoeiUrUM7uSTzEZTU/4ypKc=;
        b=w8yPYiFxrY5TlocswQ1A660y4WLduy8SfcxIoYXf+3BR6EMbT/MwfNh2FecJGutsTy
         4di3XNIH8XDIvEHYFvPPvhYRV+0L5OkN7PYVIa1e6T0W8N09gXo4q/O1mm3Zgt1QgDDx
         v552mdMdVByQOqNZv8DJcfpcTuoxSkSm3rZVZrKw+bqLcrq35QUuGpD0m/Q+2hQeIRo6
         OAo1D8wjNX+yoNAj669oxhQQAce6g9KXEGt6ATnH44jP8C0Jw7zti1cTmRMj50OMDi+n
         6B1AEWq07yw1s7OXIPzzXaTumaEcXr7d3Fcb7BpUJJQiaAf1H0pPlkqXxAH5lo1+lveT
         4MwA==
X-Forwarded-Encrypted: i=1; AL+hErGt3A9HSBszCXGA6jxADsv7cq+lru4awDlfXDNdA0I72aDETEkngpSW848xfKpLL9Cj0m/BHP1rq+zSecI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ataIrOSzudto2pqjWxErAoYWchfEKvcJqJLeCr2f0uNtO3jV2
	NHIJArRxVE6fI3NWpuh1uj4ehLX2tY3DX5BaPAlQ7bQKbo/FsGP9mDq0eRVDwMaMJPDX7rFLihQ
	R0oTDDoKrag2T8ID78hcBEfVGncAuIMN2goGXLnJxPh+0Y+FJOsL1P0M7Zrs4uzWYbMw=
X-Gm-Gg: AZFdTZdc8H7ASLeJbSd3oteOQznKdaMQdz9B5Yzj3tnnfYjrJFCxGKdSxbccZelWYGS
	FS7GuecBcal9i84RtFtM7ciCmZnNvTg6MI9yEuGZIYYmuq25FAGWXoohFrhLWXkTcLpBiYjM1An
	2+rwez5RncTCLzTGL9ScwP5H3pMfrWz0gNg4d4S2FodSnhbZwVBCduB2cKst9PZvBW1i6JyInrl
	LMbeyNox9tWFfn4nMiL52w4xYwBgs2EyrKrkg/05+Hx5HkRExChWj9Qczb+S6ji8djn0Sn+dMW0
	eTBB5zEhMWjj3Gci9Nb8dKbPIQvdgvzt5ncvFimQOCMIz3RH2Ep4SONFMBlCPdWZRFdHqrrYbHZ
	vc4uvlIW4BesusOIMD3+EWYDy3vIqcjnugtH1lr1IaeH92w6pEJifB49zLd7UNToSZrbTaPzvMX
	T/fldJG84U3C3yAHEweBrmX9PBaez4ZiopzvW9HdWZ
X-Received: by 2002:a05:620a:7001:b0:93e:c12c:f136 with SMTP id af79cd13be357-949bab3ccf9mr5558944385a.81.1796095714043;
        Mon, 30 Nov 2026 19:28:34 -0800 (PST)
X-Received: by 2002:a05:620a:7001:b0:93e:c12c:f136 with SMTP id af79cd13be357-949bab3ccf9mr5558941085a.81.1796095713481;
        Mon, 30 Nov 2026 19:28:33 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2679643285a.38.2026.11.30.19.27.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:28:33 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:26:07 +0800
Subject: [PATCH v3 1/3] arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera
 PMIC regulators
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
Message-Id: <20261201-hamoa_evk-v3-1-d3dba76b3267@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796095663; l=2861;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=qCsz+ux/6o2mtzBrJ7q94Tq0c07nKeoK7YCFN85QqPM=;
 b=1ZeTH00i8eBGCmmEsMogGtTdSHOLtZ4ab6s/lHf11a8ierIguMlGSPbn8bekHePTecHW44ZNL
 I0L0nT2SDzRA9pE9GtW/iUyNjv71iPbmKW7h+gH7vJqb3PrQdTE1dVk
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-ORIG-GUID: iip66ZmrO4DRuUlpWzIDCia5X8rlwgI_
X-Proofpoint-GUID: iip66ZmrO4DRuUlpWzIDCia5X8rlwgI_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX0QvhhHRZQPN6
 1bULAlBUC0CaXoEmax82q3JewT0x7hLK9Moq1psZElBlrrMyR+aekDlqbRrWU4BPJB21/BDNMjD
 2ipj4Wjrmfn3IexHokE9kKAbPv91iye9QWKpeS9xWaB41PNwQEPH9bcNcwlV3bPMQietOQv3I4f
 g0TeQhO18cKYpVxaWOqdeT2ytKGuHKPi8ujoP26DO09oo6WhfeWZ4Xgddk0hnkFsOsRLgLqSNW3
 GrSWyrlNcrxkYEa+6OfFr06XYLv8GhtUJVdVb6M62dBxHbBbY3K7BhP4a6GbaTvClMXCQH+bFXC
 jWZQK3GfY6JblXnLxlOVMRT5zSmunr74OxoKT97tjujK7/XsFXqmiTkoCT7cKxHgIzwv9dPB598
 OkjPJQM2PqBUc9CFb8T5ExRFwvGBBD3OpD2yTqJj/mxlVv1t4qloLA4mSBaMeeZlEfneUVjFG4a
 xN+QYWnpYhwXMQ3bERQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX8v+Z6tI/TA0W
 dA71kXlrTeG3Iq2e+IspLUm0X5FucKvS4N0n2ulCJBkNDeEPiTSicrdZhbkW7ByNGvorNy0y8MI
 Uh88XcL7Tp5MPRdyb1tTR7jraGQUkgQ=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e3ee2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=0QavHmtauwf8lE8xQ9IA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010013

From: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>

Add the PM8010 PMIC providing the following voltage rails:

- vreg_l1m_1p1 @ 1v1 camera core (DVDD)
- vreg_l2m_1p15 @ 1v15 camera core (DVDD)
- vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
- vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
- vreg_l5m_3p0 @ 3v0 camera VCM
- vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
- vreg_l7m_2p9 @ 2v9 camera analog (AVDD)

Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi b/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
index f139f3adb93353ebf99e65d8bdda4e9209e2ef00..8b557455defa745bf5dab94bf5086001ec4bfab0 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
@@ -376,6 +376,67 @@ vreg_l3j_0p8: ldo3 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	/* PM8010_M */
+	regulators-8 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+		qcom,pmic-id = "m";
+
+		vdd-l1-l2-supply = <&vreg_s5j_1p2>;
+		vdd-l3-l4-supply = <&vreg_s4c_1p8>;
+		vdd-l5-supply = <&vreg_bob1>;
+		vdd-l6-supply = <&vreg_s4c_1p8>;
+		vdd-l7-supply = <&vreg_bob1>;
+
+		vreg_l1m_1p1: ldo1 {
+			regulator-name = "vreg_l1m_1p1";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2m_1p15: ldo2 {
+			regulator-name = "vreg_l2m_1p15";
+			regulator-min-microvolt = <1152000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3m_1p8: ldo3 {
+			regulator-name = "vreg_l3m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4m_1p8: ldo4 {
+			regulator-name = "vreg_l4m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l5m_3p0: ldo5 {
+			regulator-name = "vreg_l5m_3p0";
+			regulator-min-microvolt = <2960000>;
+			regulator-max-microvolt = <2960000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6m_1p8: ldo6 {
+			regulator-name = "vreg_l6m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7m_2p9: ldo7 {
+			regulator-name = "vreg_l7m_2p9";
+			regulator-min-microvolt = <2912000>;
+			regulator-max-microvolt = <2912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 &iris {

-- 
2.34.1

