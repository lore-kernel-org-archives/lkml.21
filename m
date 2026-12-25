Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182568;
	b=o//VQFvwj0tX1rfbqIGF9wmG/Faw3KuRDnN1uZYqztpsclzoi+P6x9Jg/A4akYDEbuia
	 +cmVHJJh94spAbnFSUCRRBfZ+wRabERa9PX+vupNxp5omBBfMNEeOltLY7/n4yXB12+Ef
	 eEgMogWN7c+R6IGe2YH9WrGE8M5OVmPI0wUKhYck5Mpt6HOYkYf/Pr08++2/IRYFlLeiI
	 q8X1CBO1S8RnpQSqvwA3niWc0yCXwQ4/xpsX+0S0ZozDSHddeR2LPDuSauCXMf2U4X9HK
	 8VfLO29/LKn3kgl4VspnWbNLJkH+kPFxl86DmXwft96dL+3scGxlEvMoSawuKEm54yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jfDbQV229NKW0OVPFw+01JiiNk33Mma6qD7jzaxx0jY=;
	b=UuJzm/aiDfDKCX/hTFjN8VeMGw/rIoYSoWXOs3qZ9xLRKLzf0SKiZjCj0txQT9Cz9CB9
	 21M80lLJ95du8oCEhpMhEBhyuZDPvo64weLKRIzbYwYZZLmw4doSrQPDZGNJjHQBXvlSQ
	 DSy27qWcuhMqrkb91L7AdQmqm1HmAipXFOdf/ohtNQXOCFgUUJETeZY4xHBysXPY10FvQ
	 kDmTq4PcPlsUGIvAzXL8qUCzUls5rCIX42evgrlgh+i8NkehWnVumyXXw/cPXKW1YYVqz
	 yzWPEryMciOUabFVTj675x4nHl45BR2SLA9u+YyyQgL6CrgknEo8CMOwpob5ejRh1Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4dWrU4k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X07083eD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FB7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4dWrU4k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X07083eD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP412I11496928
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jfDbQV229NK
	W0OVPFw+01JiiNk33Mma6qD7jzaxx0jY=; b=i4dWrU4koG/YhUaOMOu7vFTSvhH
	8PBXrpEe70tV1r29uqeuurM1SsgceNyMzMqrkZn4/jdZgCjM6qa9pfq6EE1Mules
	5JC9kORUbqlALnFZPmRBd3NYOZ4dFbFpiGhxJUR0Jaga277dAwx5BpsuZXGv78U0
	QK8bvzfcsJ/F1Omqgut7ZKNXsEIeKBgMv8k5OujQ9ILks/2Aub+tiQyps5tkzUkv
	3l/IPV514IgMDC5yXscC63/YXRXj9jf309wKe5x9E7Bc/5MsZ/WxS0T6BmcxLJOP
	fChjp/FTqNO4uK4VBGtXIAC1pFdQBm+0EyAj+HuKuq3JWhf9qvXDWSwkwGg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992s929-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aad61c18cso11620054eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798182567; x=1798787367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jfDbQV229NKW0OVPFw+01JiiNk33Mma6qD7jzaxx0jY=;
        b=X07083eDnyKXYlIVPbev+EiOyUzJJv0DnBe/r2eSgBdHhT6ItmStgoFWoGeBy8BIP8
         V76GltmmTg0SLxUqQlJIfvk91+YOy60891VmQYJLLad3N/grnXBKYq9GFFW8GjGyQjgF
         5csNd1PtoikZ7cZRZoRfc3Ay/9fhpcCl3IG+6XUSirKmvsHoQ09Asz6nN1iIlb3ZIJ4t
         briPj5F3bFjlMvntjMYdwNDSX27hVyaqSM+8RRNjuDtHUk/q9frvrB9u5HDq9IwVupzY
         DPwdDQWKOz0U0BVKGrARWB15NL94ZSkLqcj0H0cRdx6gVC/cjF5T3FKL6p0ZSDOvBBp0
         wJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182567; x=1798787367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jfDbQV229NKW0OVPFw+01JiiNk33Mma6qD7jzaxx0jY=;
        b=v/0a91uru+eEOyCB3HQjxDI1aOZJfJHiq944xozGdta+zWAxSl3o9b1s/b8ny1onRt
         ryjFCM7WgZJlp5rgdN/PUVGSTp0ZdM8L1mFk2oxN/82RyVBWYB2kkxP2HhdnmMo7Er9T
         OPtJOg3yultavOQItyadPzjt+ri8sqdDK5btN2VNu/hu/9tvekA8pZfBj2MpKqnOrgMZ
         VoCud/viQujU5UZJlr27xFUw79HED/lSTC29l9MXZ+bFDprV5iMvo9GjICZ8TDdXDCil
         azUSJWdV0tQm0U6WqiJ7apOPWxtG/fiwxptxqBlPhDI1ItXhoMYAM6polAtOQPGtz6RZ
         eVvA==
X-Forwarded-Encrypted: i=1; AL+hErEuGbThrZVh6cLwoKxSCMwtoqK0lg9dlM9dxONnQWfIq0aBWBtaZqQsXhZpp25Aro4PX6MJQJrOpqd+uUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4I3QBKkcVOD1VNQehbTklRMLeJWBzDPfEShJv1srtK4NRrC94
	QCoxa221CzGZ8N6wE0hoYALNo+PURsXRJT+GHFWeyZE9TsvLqvnM5Q+FPvafjau4pp3rd0iTC6f
	+S0qe33fx1awhzo/+tn55BN6vXeGl0AyAw4clGPc4PuWDpz8EA0V9cIpVB0uIpa5G/4Y=
X-Gm-Gg: AZFdTZfF1TiA1D/GkEOIg1LTvu15Ngdu+wCzz/bfiqH4aVwr+x4OEOLoj0SG5z/gVZ7
	nPaT5R7OvuOBPkLrBLVBGPpdsUDS1MVhDVAA3wW4y8XKD3vp99yYHp0nOoW5KiQS0RUX4mNyfo3
	yv3KltBsY+6nBeE9Q0PJ+A4tIl0t5mqAa0o5hdUx2HaJMVTP4AOeP44A5ZM0OpbTMgJUxQq08W7
	NOFE+/r8k9L+ahPgLpTKxkkbkSwPH2TjOXkR4mEyp5f2178F8u1cnS1PjrZWQ5qRXL77ZLaMc47
	ba7Z5jDzOggKG2t7xE9ddRKbFsF07CKYGMXaZ1aDRWxOT+0957/WrxWO+cDCTavOBxNmBY+npSX
	oR7lv26tU3OZEYzybsYpXcYzD5VKPYPPv3tyHTq+NG6bmnz9n0juYvZvWFebXtqtfBjgvDNxN/S
	pl6GSwdTAEMq3e5JgJbR9d60idyvsu/zaCyDbhEK1FCw4=
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr15293079eec.12.1798182566867;
        Thu, 24 Dec 2026 23:09:26 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr15293059eec.12.1798182566399;
        Thu, 24 Dec 2026 23:09:26 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm6031971eec.13.2026.12.24.23.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:09:26 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 3/3] arm64: dts: qcom: nord-rrd: Enable eDP0/1 display output
Date: Fri, 25 Dec 2026 15:09:01 +0800
Message-ID: <20261225070901.1302584-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
References: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: e22DPDaAAvUk8BZ_eOqnebMzntuX1Si1
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e16a7 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=UC3133FenRHOfqtEnEEA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX0VOWt/YcGfs7
 qwhkMd3lWpb71zKJYLN7slTBb7Pb9pzwWZyd4L3Ay6gJhNo+M6EjKtXvHgehKCODOexaGqF7DWv
 ukkZay0Owqd/pX8A6T2KoWbP02iUoAs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX4H4zxbQtdp1l
 U/L5M/SMEZgaOnrDB+6VA9S1bBTg/SV2L3raJo5SO+Spe5bXB1kzeNUEpFVA24HPmG+huyY3GiC
 xlJWvm61Xu5SPG1554qnNFKR80bNwq4hGu4Dyzj0exesRWj+65jAK5QA6SULLPLBj66kWQntV//
 8EmsYwtQB+0BBYUrrpWY0PyIEZaESX5xdLw7nY9ZZ1ofHRccxsRMJxiz8NU4TXU25A5BCv/+pOE
 IzYZ8IoDTCzGdm3z4tDJdsUiC/HuZNakuLQbLl/2g5Ymd957bNF9Xrzrkc4r9LRB4jD7SWeiqTc
 ds/tkvCR905MgEUfN1xhReOmIosWhw9h8q2+pXjceXem9W6qdK/M031Bf+6QXcyPbHs6IZ1DDfO
 tEtANnDes051erAnIkMLkK7scpZR1c0i3Pa0XgrwG/Y2j6rMhBFP3IF2N/G724YoVp9QpFDSloI
 wBlLJEL/yZ4TEAhNJEw==
X-Proofpoint-GUID: e22DPDaAAvUk8BZ_eOqnebMzntuX1Si1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250028

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Enable the MDSS, DP0/1 controllers and eDP0/1 PHYs on the Nord RRD
board and describe the eDP0/1 connector, its 4 data lanes and supported
link frequencies.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..b532e0e6ff14 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -68,6 +68,30 @@ bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 		};
 	};
 
+	dp0_connector: connector-dp0 {
+		compatible = "dp-connector";
+		label = "eDP0";
+		type = "full-size";
+
+		port {
+			dp0_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp0_out>;
+			};
+		};
+	};
+
+	dp1_connector: connector-dp1 {
+		compatible = "dp-connector";
+		label = "eDP1";
+		type = "full-size";
+
+		port {
+			dp1_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp1_out>;
+			};
+		};
+	};
+
 	/*
 	 * DAC_ENABLE gates two load switches feeding the PCM1681, one for the
 	 * analog and one for the digital supply.
@@ -633,6 +657,44 @@ rtc@32 {
 	};
 };
 
+&mdss0 {
+	status = "okay";
+};
+
+&mdss0_dp0 {
+	status = "okay";
+};
+
+&mdss0_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp0_connector_in>;
+};
+
+&mdss0_dp0_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss0_dp1 {
+	status = "okay";
+};
+
+&mdss0_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp1_connector_in>;
+};
+
+&mdss0_dp1_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;
-- 
2.43.0

