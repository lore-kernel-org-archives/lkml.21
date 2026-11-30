Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035818;
	b=QUgGr/H7ZYV4OdmH/oIMq2Mt17BVDh5mGzu3//zfhFliH1rkR6P+GktVCvIBjoT8mjNZ
	 JxVeJzLHGOtou4a3Hi4Jn5SU6UJKvordZjK6XdfNzBuzwDelwKszhp+B2dDL9ApnTtF21
	 WudHLO2nP4XUHcEksrGs3zaJoRPoChlR5rfneZwVruCSEMWoWk4IqPJVhR3R+DeRb3q/4
	 3SCg7tcedlP5QZ7LgnFdiurjoEH8doWQj/J/JDQkPJf77e1Hu6vES+R+Ap7KhOCTrfiX4
	 2WwWo2HQRIbsi02NP1Gt2oPPgZUO7QbBhfmvjZLwYxDOO0naaucGnjBQHO7kGGUaqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
	b=VIx9ys7Bc7zGLMcZmbcTJ1cT0u2Z+gZhP6FFc+4JQHq4c6hZ6W7pkbyirw3r/7UuPC5G
	 qPb9/J6vsA9K+/LaoJqEVzTOmY+nzJbOcm9/8lCdCQhEVCDywf9mHwQ2dxf7gEzjtSAKm
	 69OYm8j6kbHuWkaKd2lLIYfTWi8XiveehUCyQB2oYBkecHcNUoRg+hokno9tjzgykgwYe
	 Fli9Y+ZUfX51/fVFdpCf6rBKNZhJNxAbFJVz3WzEHHETUyI/BLB55Ro+xZD5GiIvTrjsg
	 qexHjEYu/wPH64NMf+FuVgqrhVtmse9hDeHBovy7tzqa91ZUIGZjSAazGTfS1COeCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36CE606A6A5
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36CE606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHrmk1969764
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bI6ykgyTSlb
	UtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=; b=FKEPtWzgRLC5NHTFtdHKFzjiA/y
	mLBx3KOVjHaDi7GbwsCatM+f6dB1I9sae3PWOtbqUZG2TxM5kCnGjwToV5KIGkGg
	mBaKp6Yfkr0I8SWoq/bZrQSN5vxn+HzgpPKuZBKX2wC/tSE7dvmxwtxzLwQyt7Y1
	Zug/TmKrLz6iiinE7MabFlXeDW3mXQUSFEgPM62mefNhAxujHXoqCjNMElih5RbJ
	K4Ar8XwfD0WKF5wXhbQdVMvXTDVjMf5rXtmpSlWe5p5FsvKZqGq/Kp8q1B2NA6h4
	0iB8WVsIYYy+u8qdlOVvh1yE2LEK7xdGU0d0IoKGDb8/kzmw0s0goWMvDDQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g3ph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so190756881cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035816; x=1796640616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=j0R0uHRE6XPziYLjtkHNUKKoz8SYOAQE8GtUmuOGBHWcJNFwmqoMDUx8TXyzgsgO3i
         tw3SMnrY6SUgPfqc8duAcP0wihV55QTcrFaEsy6nJGRdZPEupolU5c/ronI5z1H4S7+h
         UorLJjhJo4C4C1ggmWT4qvVrnp4riJ527OguUDGrPh0WXuvg2H9PVD3PaA1NQyYjP+zH
         n/b9uxNw6DMT7o+3B4rfjh6bmlm+O5LA5pukYF38BuxvN8HHiPC/e+iw+jevqVpvNhEc
         l10vAhfoO/TxVFgFMKJsvHSz811JKSFfY0eiHKqKdRAw1KCb10RtUtDus4Jr70J7FRee
         /4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035816; x=1796640616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=q9zaC3rcMZOq4GyUPIYA6ZJ67L7GIcTH2pwTW7+KHW8tCoJGcryIhm4H1BgYlmVq9d
         4XI2iqNXWq7DtgYifA9csiXsZOj2RZH4Xvy5lOTERO3pL6uVML7qR/eN3tBAD67exFW3
         uG9/Dstnz4Hd+wr4mTQG8Uspp5qocjzcE5F2lljDmvrgkw9vebcQjtwVK1VbxORhNq9I
         nrFAUYqO+crff0IBnnVEicxr5yqp/zHFjRBPrxwOXb8DQA0+KM4AGVgYPRTl2xnAjhk/
         d/Ehpn+DfioJZrgrvInFQ4KJ/30YoAGDORT1olUdap+LE6kXPPoegxAVOTjES+/6Xuks
         ecQg==
X-Forwarded-Encrypted: i=1; AL+hErGYj33pzVT6HcDYLmijFI9sf9P+H7ezFxmBAv201hEQvXuT+6PFkyU2jb0AW6C71ocE3vp/yOIaHwXR+sM=@vger.kernel.org
X-Gm-Message-State: APuU4Z//Ao361Ls0TQfvZxs96fDvT8irXj1bo+wXbmC5SmFq4AfWUSJA
	y4u1Ksf2jG//6+UTBRJv6AtCi0RSvMYsY97RXYjn+vEe3RstOBUDazfqSLs4rrKJ25E+gVbJHdX
	IOZsnv9Qm+ZtJWllXrOe4/H5wTGm/OjTINEh9dD9G2W10sV1PXFHYYEGLCifDCvN7TsDeYXDUk9
	0AqA==
X-Gm-Gg: AZFdTZfLOl3KxqUV1yI2YNBT+vSH33PPYpSP3AOkR/AN4puceR/rxGSvvsLokVR2AGq
	kR1nt3SLm0kCZlL2/t8e6AeaMVq7UAD1wdvps9gk8wU/ZSC3Olq7C/mOoCTnNyXcdeRfw5ySNDN
	9mfWgQ44b/VY/v0JbyhVYAy8Q88IxnshwuN+9Srtw/iJ85xeNQYNVC3kQNszAKthDyTrnJ9PJ/3
	XuKZRB//GXa2LIRKGu0q+iq91Nr9qzD+9LOg3OA2gIhELYRvYIyIGkBTr7/e5ecVGCXJ7eva5WU
	0SdlYU5Lc2eSxYovgxQmRc1mHRrYdH14/OCTb/zdsv1NYhZIB0vhp8IS3hkmj6xTvJD8r4w2M2o
	mcPNSQp+WOnhxX8ZjUO8/g+VwJdOEmayN8brql3/wulIQGgsIVQRLxrKXj6QU7Hq+Z1bqiMiy7g
	==
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618860101cf.23.1796035816229;
        Mon, 30 Nov 2026 02:50:16 -0800 (PST)
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618859801cf.23.1796035815821;
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:53 +0200
Message-Id: <20261130104955.1288089-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX84qyc6JnVFdY
 X8hVqqwXL8pwU11kPyYdjc8+3vGPocZ9y4kpBy5K62RQLuIVIhNJ0J+qPBw5n52zskZImtcSlxz
 BBCxBAewyufPJQZw2v2zkUSjEO4DxUY=
X-Proofpoint-ORIG-GUID: bfCcrDLnun4-9_n98OgGdfrWY8iHdJLi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX29qWgOvlF0ml
 bTbqbBejwfA+6Kwwo3QHxwWChorSh9nCVeIIhcDPoS1p5zeXD1LZ6JcNaI8sM0NV1p/fRkwtTRN
 JrGwZgsCmeNnkjooS2DFnKCW2svkKgOxtIuDZM92CnZMdkKmeBxBJnvPTSOtRUCIRVIn4dCtda+
 YHBSVZdrFazii6oWH6G9/IG+aLP/ZE0ZwOmyVPk2qA/5cbNxF7GuiLQmyNSnP2+0d7xUx6Qn6w4
 VbQFFwX1sqZkJON/munijuLdU1f2gPZDpZSNRRg5FwcAvtZ5GrhqQwamzG75///dFiazq3NAiUf
 4RXLZkS+0XhZ7Gv17egR8HVd1R7n0Zk4N30sYNrHXTdOEHmEA3hHSp58JPf3dcTXJC1gKLkdxY3
 B1np04vQSGr3at7WSQfrlT4QVe2L8t5/f/oN/wxpnm5CHCeFrihfDljao+wqYtCOmEOgQC6hMCn
 zHTqvYfv1kOooeeEJNw==
X-Proofpoint-GUID: bfCcrDLnun4-9_n98OgGdfrWY8iHdJLi
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d54e8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=ZJnJxNgLRSob-3d0ZNgA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..798aaa39eb33 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,55 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		camnoc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 0 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI_CH0 0>,
+					<&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI_CH0 0>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.25.1

