Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116694;
	b=Y6BHg6knRYf83aLOilwgK7V45z1EBqUAiXnf2CfF2zouAJZNvmbREdk/6OlkZhAr/2rG
	 PGLam7pjSnjTDJty3KgkpkAQBcCgW1FqzWzqCgqVifO3Oee7xqocyRnXr4FawU4qsgb7K
	 2NahYy5eZZUtBpiCW+3j+bHBILo7zmNBIXbfCMZYaBsYZH0kwsx/pxltFyW9osyXkpyDE
	 qUqsrmq1EWSYw5LWRIPL1zhIllDlMlDTCZvO6zmcmfjCySyofXuw1NvctJlDZIExOVko1
	 g8Oh0AvbNFgs85K7pgytqPD1/LrqDyrhjCg3/+GoSuqnRw0SyljipzPxSm9FtVZjlgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116694;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/VbKcrguxh6v2SMiIO8bry4peFw7ig+f7vthneAMkjQ=;
	b=U/+AzVJvw1uJpLAlJQ00q4MouXKl9KOaGnLnj9xSui3QulTcxMADYV8IIlUIkz0WctBX
	 f2uXipCcru4maNp0D/jqbaStY7igAKp786tR7LmStRRVM4okvsO0B3pYn8FwUpchWtvOL
	 WZNvA0TfnS6fPpqZey2vjCLRQyop2hcUW46+TFFY0Bo2q98wKWgQpasZpA0mdG5Pr9iit
	 MBjhIgjPxs2OyWpPBRsRiKQUqj3d5cP7FPcsK7m1KyPxb+pSLdyAm3XFqveZ5gsO1E2qL
	 JjZRC7glA0vlf3cgOunhEM17xfiQeT2UkIrRRNWWBHY2rpjztYBA4RvJrxBxHEB39Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=majuXeEz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5iykRv1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4096E606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4096E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=majuXeEz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5iykRv1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17jY0I1044275
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=/VbKcrguxh6
	v2SMiIO8bry4peFw7ig+f7vthneAMkjQ=; b=majuXeEzfiMANPOGeQOb98nOQcQ
	OBpThjRgcUtJDeLd5m1iy/6tMO69EVX5uQdxjEVyNpCBLzuuBmerB6daISJOEl90
	ab2IvKuo136cU/yapv3SLZ/D/GxONW3xLjjUOVJCp33bsgzQL6OYYPMM5VNJrKKI
	pU8IG6Z4nkF0iQm8HWqtegZtNMSubvVmQ6+KOROK9VnyIbvChUU3Lhahye8RX4Rf
	vXkPZOBgaN5ZrZX/8pDWttQDAMPrwYZaGkWaKYQGe6Lo0KZemvR9OxDb4geguGvs
	V+5hsy4FW0CPvKiUhOMrABJ1n/pqYZ3fhsa1u3KasQrtibCIxpQooPDnxrg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31wwh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:18:13 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a01e2962a1so9122201b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116692; x=1796721492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VbKcrguxh6v2SMiIO8bry4peFw7ig+f7vthneAMkjQ=;
        b=S5iykRv1X8Rvu8z4OsCCtBiTugLATeLYcMNZ9+C3vKTexWC3Dq9mlGT9FlY5F+cqvn
         9olqpQVD7zNfd0q2YNz+U/85+wuokybtkIxiXwmhHssUQd+i5FXhGHtGVO4zwuc8DK1Y
         +L5wkIAsuXriv3OvCfEer+sF2omeMEtFE40RL4dEaxBXpBLNfOBgZVwjW2aApVTESEY0
         nJOS7k4xU0AotS+aWaqSkprnjORD3JZdxhF1d5v5lderEoKgKZVU4/rmUpWmbkwnbDXv
         Fk8MvvIbT+KgGi/VIRnVv3nx31PbdRLCwAKP1dEVJBd5oVXCxSTrs9+SyfNAVn8+yDjO
         ePdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116692; x=1796721492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/VbKcrguxh6v2SMiIO8bry4peFw7ig+f7vthneAMkjQ=;
        b=kw+cPJ1TLvRVNkdau9DKlGotoCIeiGe/oertxUe3K1YI4rD7GcqWbIraDFFhmzV9em
         j48K7m0p44HPtPMy3IIW9Sowf1UpaiW6g4eHhaN7RxSWDmgG0QWO4h6wvOm5WqLMKesK
         LrxiQ/1V/szIbPdrBq05ce2MSZoCbBFxMNKu0LN9OwBBTWXopvDnhSKQrSGWoYoqQLua
         MWEAxoQJ7ZVB/RcfGYM5arFqtERphERUwOgkeQRbUzlfJCM6DxF8NWlEIHhykJJqWpB1
         OgvDfAmneil44Z8VR16QvWk+Mi6B5pITbP72Iluet5wD1+duwa4EYzaUvQL7dtlKdsvY
         C/AA==
X-Forwarded-Encrypted: i=1; AL+hErF5N86VMQ6giIcV9yIynuDP+q0+blUuK643gjoQGsg9smDA6rhHG6hElavVO2WaY875biHOlcamDtXeUrE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mF3k7IjT6Y+Qw2lchaYLUCVAmC+H/PtGsw+A733MI8NB2YK74
	MggmCYfcgZbu+9y8aj/dzD2BaXxuHdhcGF3D/x7+tKasQZ58bNryGT/sfff7KD30ZH9FMNFDEIM
	4z1L8U7shI3YFtqMAuyyjAbtv0bwwPbkiGc2q+DjzX53kqprJ9gkBY6o5qSmCGpwLd7k=
X-Gm-Gg: AZFdTZeeYatDJrEg+8eMf/bxCRghot9dq8+2qharoiXqH6VdNx1nIMUL2dPLqNd9yHi
	nHeC68x5T9vVl9z2/Q0CRpobg92mfnBOYUJBvjFCkuA67C/LTil1p34F8hEW1QIp5gfZdVe53ag
	D9/KYOKwJJf8SihQzVynQjx6Q6+XgoQ9fNS/PoaUD7ccy0uxsZXoQIEaHHaGK7fYDLeggkLBgA9
	oc0a+5jnGczPJxTI8lNEs9HNpv1br6RbqMSHyAuO1bXyK/ZSYf9ex9OSPjuv6XSOlEOSi+x0H6g
	Em3BVqY5T5G9eX4gUdjcdfVDlgUd56HeLCjiNLYhi1xFGDvhRIll1VzVz1Gn1k7gROo4CL8mai6
	xTsRjioSm29DdESkwRWW6qPW0tKfsKfkFGbCDre1z0y7DkRq6Fpw2MohQPyisCTQbp4fTBq9qRy
	hhiNfJ5ZEqmQ0KLGgu8plu8Eo3NfLSSP3G
X-Received: by 2002:a05:6a00:44c5:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8c87ca520f8mr33592999b3a.33.1796116691750;
        Tue, 01 Dec 2026 01:18:11 -0800 (PST)
X-Received: by 2002:a05:6a00:44c5:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8c87ca520f8mr33592951b3a.33.1796116690975;
        Tue, 01 Dec 2026 01:18:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:10 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
Date: Tue,  1 Dec 2026 17:17:25 +0800
Message-ID: <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: UNth7Ec3_lHES43r6wi6JdJr_J9l73bW
X-Proofpoint-GUID: UNth7Ec3_lHES43r6wi6JdJr_J9l73bW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX6yQ3BQikUp2N
 kM9rzHnagMQdrlgC1WVqeCzarHa2aPPP/jIP+f7V4N0uHf3yeDGrjoIgv5FhB2HRBa1CwmrpYcK
 sQT0HKY6LiyBGUwXKrSMnLyeFvrLBXWSmNwJhcx+QZAfjfQs3/01dRUWrNqcTHOSiMw/o4ujrHc
 t8w1odInQhGVUkquhy8jkA4/hG+dUNNr38yOTo82bXeMZ3jyZOnihHZqDvLx5DS7yHhKIHyDEw2
 xzGDMD2lPLc9YSknXAepklwSq+0e5H3kKZrZrhkKHVeDSKndQJhts1iHzK9dPhjl1hfKRovSNig
 ieF1RI95rWPIU43/9B/Bm39+eu7l/xq9k9HM9U3zBDOIk8ZSP6XwkH4PrkLP+U9EWADxzNtM5N0
 DXFYc0szuHPmzGAm8urfhlF7CdtRdCCCPDBl5ojPzKrgnhCd40GZ4s7uWMzIwT5Ho6nO73R6lKA
 p11BzZLdBlITbmuZBJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX9JRLVqteQOVG
 J+48uJS5XVWnKMaOXawMLJOOiVNxpRfoP9oZcjA05N6dRYyMTeaNs/iQKlfuEN8K1dVtyIWdQjq
 +/F57GY2FMIhr7lu+evk69YUhDLChso=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e90d5 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=YBzuWTjwGWA_DxyxMcMA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Add device tree nodes to support ADSP1/2 which share HPASS clock/reset/NoC
resources with ADSP0 and must boot after it. The cluster relationship and
ADSP0's ownership of the shared resources are implied by the per-instance
compatibles, so no additional property is needed.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  22 ++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 220 ++++++++++++++++++++
 2 files changed, 242 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index e6d0bd21744e..5cde86ccd945 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -1144,6 +1144,28 @@ &remoteproc_adsp {
 			     "mx";
 };
 
+&remoteproc_adsp1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+	interconnects = <&hpass_ag_noc MASTER_HPASS_PROC_1 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	power-domains = <&rpmhpd RPMHPD_CX>,
+			<&rpmhpd RPMHPD_MX>;
+	power-domain-names = "cx",
+			     "mx";
+};
+
+&remoteproc_adsp2 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+	interconnects = <&hpass_ag_noc MASTER_HPASS_PROC_2 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	power-domains = <&rpmhpd RPMHPD_CX>,
+			<&rpmhpd RPMHPD_MX>;
+	power-domain-names = "cx",
+			     "mx";
+};
+
 &remoteproc_cdsp0 {
 	clocks = <&rpmhcc RPMH_CXO_CLK>;
 	clock-names = "xo";
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 56778dd444e4..3bb719a2969a 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -942,6 +942,52 @@ smp2p_adsp_in: slave-kernel {
 		};
 	};
 
+	smp2p-adsp1 {
+		compatible = "qcom,smp2p";
+		interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
+					      IPCC_MPROC_SIGNAL_SMP2P
+					      IRQ_TYPE_EDGE_RISING>;
+		mboxes = <&ipcc0 IPCC_MPROC_ADSP1
+				 IPCC_MPROC_SIGNAL_SMP2P>;
+		qcom,smem = <617>, <616>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <66>;
+
+		smp2p_adsp1_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp1_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
+	smp2p-adsp2 {
+		compatible = "qcom,smp2p";
+		interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP2
+					      IPCC_MPROC_SIGNAL_SMP2P
+					      IRQ_TYPE_EDGE_RISING>;
+		mboxes = <&ipcc0 IPCC_MPROC_ADSP2
+				 IPCC_MPROC_SIGNAL_SMP2P>;
+		qcom,smem = <617>, <616>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <130>;
+
+		smp2p_adsp2_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp2_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
 	smp2p-cdsp0 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP0
@@ -2274,6 +2320,180 @@ compute-cb@6 {
 			};
 		};
 
+		remoteproc_adsp1: remoteproc@6000000 {
+			compatible = "qcom,nord-adsp1-pas";
+			reg = <0x0 0x06000000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 155 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 3 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 7 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack",
+					  "shutdown-ack";
+
+			memory-region = <&hpass_dsp1_mem>,
+					<&hpass_dsp1_dtb_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&smp2p_adsp1_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
+							      IPCC_MPROC_SIGNAL_GLINK_QMP
+							      IRQ_TYPE_EDGE_RISING>;
+				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
+						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+				qcom,remote-pid = <66>;
+				label = "adsp1";
+
+				fastrpc {
+					compatible = "qcom,nord-fastrpc",
+						     "qcom,kaanapali-fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "adsp1";
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@11 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <11>;
+						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
+							 <&apps_smmu_0 0x0a4b 0x0040>,
+							 <&apps_smmu_0 0x0a6b 0x0000>,
+							 <&apps_smmu_0 0x0a8b 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@12 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <12>;
+						iommus = <&apps_smmu_0 0x0a0c 0x0080>,
+							 <&apps_smmu_0 0x0a4c 0x0020>,
+							 <&apps_smmu_0 0x0a6c 0x0020>,
+							 <&apps_smmu_0 0x0a8c 0x0080>;
+						dma-coherent;
+					};
+
+					compute-cb@13 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <13>;
+						iommus = <&apps_smmu_0 0x0a0d 0x0080>,
+							 <&apps_smmu_0 0x0a4d 0x0020>,
+							 <&apps_smmu_0 0x0a6d 0x0020>,
+							 <&apps_smmu_0 0x0a8d 0x0080>;
+						dma-coherent;
+					};
+
+					compute-cb@14 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <14>;
+						iommus = <&apps_smmu_0 0x0a0e 0x0080>,
+							 <&apps_smmu_0 0x0a4e 0x0020>,
+							 <&apps_smmu_0 0x0a6e 0x0020>,
+							 <&apps_smmu_0 0x0a8e 0x0080>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
+		remoteproc_adsp2: remoteproc@6100000 {
+			compatible = "qcom,nord-adsp2-pas";
+			reg = <0x0 0x06100000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 178 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 3 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 7 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack",
+					  "shutdown-ack";
+
+			memory-region = <&hpass_dsp2_mem>,
+					<&hpass_dsp2_dtb_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&smp2p_adsp2_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP2
+							      IPCC_MPROC_SIGNAL_GLINK_QMP
+							      IRQ_TYPE_EDGE_RISING>;
+				mboxes = <&ipcc0 IPCC_MPROC_ADSP2
+						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+				qcom,remote-pid = <130>;
+				label = "adsp2";
+
+				fastrpc {
+					compatible = "qcom,nord-fastrpc",
+						     "qcom,kaanapali-fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "adsp2";
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu_0 0x0a33 0x0040>,
+							 <&apps_smmu_0 0x0a53 0x0000>,
+							 <&apps_smmu_0 0x0a73 0x0040>,
+							 <&apps_smmu_0 0x0a93 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu_0 0x0a34 0x0040>,
+							 <&apps_smmu_0 0x0a54 0x0000>,
+							 <&apps_smmu_0 0x0a74 0x0040>,
+							 <&apps_smmu_0 0x0a94 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu_0 0x0a35 0x0000>,
+							 <&apps_smmu_0 0x0a55 0x0020>,
+							 <&apps_smmu_0 0x0a75 0x0020>,
+							 <&apps_smmu_0 0x0a95 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu_0 0x0a36 0x0000>,
+							 <&apps_smmu_0 0x0a56 0x0020>,
+							 <&apps_smmu_0 0x0a76 0x0020>,
+							 <&apps_smmu_0 0x0a96 0x0000>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		ipcc0: mailbox@9007000 {
 			compatible = "qcom,nord-ipcc",
 				     "qcom,ipcc";
-- 
2.43.0

