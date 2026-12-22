Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954517;
	b=gqjrOWNABFkMxcm+WvjxjdGzo8qvnvMgyEq7Dyyeb8elSrUVnNp4bxieUrDWdQGJXdXx
	 4+gfcyyvaHrclHitu02ZeZKMfZ1CZaYMbVlXFC4w5JXhgeEejjouWGMdBQIAmJgzLbEG7
	 NNOCeQFsb1kys2eCxsJ2q/TMN+mSGsNRsoIu+ss3d8NEkUq1iNYwnDwl/cWG1mG9Oxmqn
	 SRtepucan+mVVAGGeDEDQmqNTxupUEuBskE7uuxYjAC8VfKqLgUiznd2CNqpybH/maRQQ
	 bPCoqH0SyM/toQ3sx/QqTjLO0PPlqR79QfHS/lE4w6zdfRuTOVUOrLi54ESZk5XQSQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
	b=fPMepZ37LrG+5TxZo0S2D+QeZdvWUR5Af5tJJquxFZyODZ8AZouJJCavR2h0mFzwVmq8
	 VHl0zBGMy4TONx5ddKxdt62/ByW8C0D/BJuZ4BN2elb7IxM7lRPnVc9/enbrNnGevT8qA
	 XAmRNSuNQm1nfxtmm4tJwxHGJrAChrCVh2mUFQDFC8Ff67ojxGg0hhuJAmxKOqBWB1sU3
	 hpH2R/vPymSBvJs30IuB64RNrktT+E2m4C5QNNHyWqi0laUvv6fTaiz/TvzYMrCQxg41G
	 g57rR1g+0stM7LiYTsFeSFnUjUtzin6iSe/8XsnAxQCbtTiTsNFNoh9Kht1JmcFVE5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxxexfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE46AfPf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DFC606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55DFC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxxexfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE46AfPf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6vDx2820379
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=; b=LxxexfS6fdO2ftWY
	KsNNIPfvebwUKJZI5D1wbtRsUb35h3x0khyNg75OMpVFdP8iB+oHUfdRGDQSJcAm
	mflq2P26eoeL0Ds4bIviPk3yu60i5QWFvPwTCex79EjgKRK9j0WKXP6aLD+OLgGQ
	Oxe2d3JNv19royuC3Z7I4TLI566YyzW1HMoz/DqqsiOi4VbyNLDTjAVbzV9K1aPN
	J1Gji8i1eot3obcHL2G+ZxuXQFvpdtxuzfxY+sJvsDEZI+eJqTn4wQFeIwFOgZ53
	m7AWLWjl+iTgn5KwJbA5JTU7dMtt50bUs2YbUiNrsqzx0ZyDwvLUS9jzvq/gBu5/
	Hj0vRA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj0557-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:36 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95306fbeb58so221563385a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954516; x=1798559316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
        b=NE46AfPfZVcCpERIa6FH5I6SH2FSeZym2BLbiO1cxlpIzUwY97PSw9ZCxDLWkMsMkc
         +FZ1BLczzOeeSTL3tnERYmKc1UHG/oJV4qiHtcsjuI2pe3maOEoRfIAhjw/HLYHIgBn1
         dvKJpIRZ5dOQlftSwSESuA+a634K9gaG5gaDE/AU9ffZsVVxN5oYBWrkPZPOZoLL69WY
         4YtbffEWEY+eGXNkVG7EJmGzB99tmsGMn315BP+eeHyxQtoxJ6DZ7uVYPXbVhSZR07bx
         Urux82gfWNEOJzXZSLQq7grJaYHV83wXihRX5vbYI+ztrJcaFc3fkbVdmVVF3csiaADz
         1hZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954516; x=1798559316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
        b=ororcexc379sLd4T7DqjVmmIT/CMzyzNgx8aUttYGgQmOf04SNJToSRHyyQHwVac3M
         YIsQnTAfcEzBRorj5Y4bNyPqVrg+q45Fr+x0UR0nc21h41blPrqWVyeUgisOiX+7+nkT
         RusRhF2wNzfpdc8W+929W7A19o2MyEyeXXl3tvn40+Ca+vnIpP9FjWtk1XIj93oC3rRL
         Dhch/YTifH8Y5cRa3IC/Sgm+fBf8VY59HSmvmb6qg/FvD/7Xi47BobtqDmcz4q0hytBv
         X9AXk4fxI0Jr6wpg06rKSGS7hfan5UgoCcKT7oJe98XJMda9vncF5EVbdihYbp9MJL/q
         W+nA==
X-Forwarded-Encrypted: i=1; AL+hErFoFnvxcontCIuYN6DhMMrm7xli7Vpvicol4ZJMlYmg19e8bOkvttSgGifJ/VGb0s4stH8ZZU3yoyQqmV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjJEVjOoEj4UIYp88wrlRWfDQ2ZjJ4TqvZtkYh6ce53Fyc4hdV
	NTQhNk9CXvayw237Wid/cXCVGYImvs+UazLql8NB0Jq2/cDDiRl+WB8qvq0dCkbtYVukpJ6YAGQ
	wlcuuv3IO8wPnhxa5wpDw+o8H6ACbf3hFbZnWGXMyccHQtHCFjgmxw3jEzE2G1Xd/GE+oiBJ79B
	olGA==
X-Gm-Gg: AZFdTZd1TcIjvJgEA6MtY9RQy8L7pydgEiDxPwulq/T9E+kE71ZwG5imo8cvByFjBBB
	7Pjvzp6R5LxBc8JeDl5ekmox+pfNzIDHstq3aO3omFjSEEdAdsM+9TZiFT4k7jzsU0pQM7P3jla
	XEFgqa7GSJHiXoXb+WK6nvhF63EeAGpiIAp102BOBwpMmuwmWDBkT7CXwvvsh5udSpQrjBnWnF7
	9jE4OuSDSHSZLndTWy0ed9gxaN4+upbHgHYItHGPgsunSargpt1qc1c/XoBS7/pRA3MzwvJYO2k
	qViw18gxkK79hICXitlSSH8uB1eH5xRq7CDiB7x25EEeRliCt/QiGXzt0kHcrez8mldE3OdX9a0
	u9/C9wgZnkjzlY2moHp4eU9GrgbOqAJkCtZf3l/w85MQ7X+0BOSwG2AO3bd4r56J136egW4pnRI
	hn2g0AMHjOFQ//5uvr98JjWE0D0w0My4E/rOMmAZUFXIfHm8JCFZubH+4lHATeVi+7tZ0on+/VY
	LVau4jBQBsHkw==
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr420581785a.1.1797954515623;
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr420576485a.1.1797954515106;
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:34 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:26 +0100
Subject: [PATCH v15 6/8] arm64: dts: qcom: agatti: Add OPE node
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
Message-Id: <20261222-camss-isp-ope-v15-6-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2a9bd4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=1BEw5LmG3YzgyHxDt7YA:9 a=_whCzp9ykyTPiyYt:21 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: TVvH8c84zBE-lYPBlEpQDYRoVfLddYwg
X-Proofpoint-ORIG-GUID: TVvH8c84zBE-lYPBlEpQDYRoVfLddYwg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX9B/+VBm6qtBJ
 diA7fkAtGz54OeMRujNwrIK7ot3GmsSl5ks+/ExQM7Xx/a9z4h8yHJeRfjaBCo0+E576ojvPfb7
 E84Ohrm2/nCTWl+HVgbuPevg8SVeDz0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX5nAucEMTZNMl
 OHuDSEGLqr6n0UIIIXeRoI0Ag06cLVUwWhkKwjbMRLWX4TfY7m8S8ZGVA2D7UQMIDQxelEUvP50
 xL/XRs4wZkzZPGCCOsVDvin78necYObiOxT6DxlLdAU36LOd2Xfxa36mPIBz5aQwcaUAuxiYE45
 KeXnW/LXCgHfZqw0X9q37ofxYK8TzANtWtuq5tC2blc/z9e2RyoNBJvWhsEMkTCbmqWdReIjkF2
 KAtoal9oJOijZisXrx9BuMvp/TXr9q5uF1KjmBeucDcPqL4yXgrHtzVxiEHT3lFZIZ4RA5g4+mc
 CFFurdMx3atADTRLkg6T9pdkz7h6wkIrILC/LmMBZmUNcbiYzPb1lZsOqe2jUKZTWj12Nh01cYW
 VKv5umCZOF/z6EzSsMUzOzXyUD50eSjLLeW2rFuLdbJf9s4uWOHBfYVMuIhKdGAlFkg9RGvsL+D
 j1IaLQTUjEqLgpp8CJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

Add the Offline Processing Engine (OPE) device tree node for the
Agatti platform (QCM2290). The node describes the six register
regions (cdm, top, qos, pipeline, bus_read, bus_write), clocks,
interrupt, interconnects, IOMMU mappings, and OPP table.

OPE is a memory-to-memory block with no board-level dependencies, so
the node is left enabled for all Agatti boards.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/agatti.dtsi | 76 ++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/agatti.dtsi b/arch/arm64/boot/dts/qcom/agatti.dtsi
index 5c45a644b270..35301002ab30 100644
--- a/arch/arm64/boot/dts/qcom/agatti.dtsi
+++ b/arch/arm64/boot/dts/qcom/agatti.dtsi
@@ -2061,6 +2061,82 @@ port@1 {
 			};
 		};
 
+		isp_ope: isp@5c42000 {
+			compatible = "qcom,qcm2290-camss-ope";
+
+			reg = <0x0 0x5c42000 0x0 0x400>,
+			      <0x0 0x5c42400 0x0 0x200>,
+			      <0x0 0x5c42600 0x0 0x200>,
+			      <0x0 0x5c42800 0x0 0x4400>,
+			      <0x0 0x5c46c00 0x0 0x190>,
+			      <0x0 0x5c46d90 0x0 0xa00>;
+			reg-names = "cdm",
+				    "top",
+				    "qos",
+				    "pipeline",
+				    "bus_read",
+				    "bus_write";
+
+			clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+				 <&gcc GCC_CAMSS_OPE_CLK>,
+				 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+				 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+			clock-names = "axi",
+				      "core",
+				      "iface",
+				      "nrt",
+				      "top";
+
+			interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING>;
+
+			interconnects = <&bimc MASTER_APPSS_PROC RPM_ACTIVE_TAG
+					 &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+					<&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI1 RPM_ALWAYS_TAG>;
+			interconnect-names = "config",
+					     "data";
+
+			iommus = <&apps_smmu 0x820 0x0>,
+				 <&apps_smmu 0x840 0x0>;
+
+			operating-points-v2 = <&ope_opp_table>;
+			power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+					<&rpmpd QCM2290_VDDCX>;
+			power-domain-names = "camss",
+					     "cx";
+
+			ope_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_min_svs>;
+				};
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmpd_opp_svs>;
+				};
+
+				opp-266600000 {
+					opp-hz = /bits/ 64 <266600000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+				};
+
+				opp-465000000 {
+					opp-hz = /bits/ 64 <465000000>;
+					required-opps = <&rpmpd_opp_nom>;
+				};
+
+				opp-580000000 {
+					opp-hz = /bits/ 64 <580000000>;
+					required-opps = <&rpmpd_opp_turbo>;
+					turbo-mode;
+				};
+			};
+		};
+
 		mdss: display-subsystem@5e00000 {
 			compatible = "qcom,qcm2290-mdss";
 			reg = <0x0 0x05e00000 0x0 0x1000>;

-- 
2.53.0

