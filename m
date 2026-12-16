Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423987;
	b=H7ONbHEsZrHLFe8UrCwqlnFCag53BEqZrJElUFhekAYNACVdv4ABnwMZnIQBtJkki686
	 ty33XKrBTIT9X26Az3Hy/P+lomYOZT29pZG4SUM0x6MqNEMPROcoZ0G7vBA/FVwBVu94Y
	 bY/3BsvO1rDpnr+5nv1n6/lMg8KC6pMp3nMDLBs772+yfJeY60iOkqRAYf5+1hQGNSypB
	 5amq60f0k9pCITbYu5n59r6h3kuwAdpMNb5dF3putBxiwyx1LTjLI2S1EeYWI3hz5EbjV
	 8c/XyIiKxwRuc7wdfpRPMCp0rdTugEZnRSxfkHjMqeIEYTUyxJ0aczU2Bdx+nmBJVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
	b=o2XhNpLzPag5wAHpQx5oDvGoowoSjbEpcyzczPd2QPoM1KTAm/4NOfGDEgmVkPnIpoTK
	 SuoFp6bDsZVNUzRJ7u1UcKmIHjrp321d7SjCGGlr10uri3BfFmZBvjj5x1+dD5L/yvjmD
	 Q5reZb8T2ThLKiwlCRpqOiaUbUB8V29eOAD+qpPb5ee04qiApTB8RoWCcXhjFmqkCDbZM
	 U2vD07PhqJp9unwWCAkZYAKDa+EQ/HKnKJp54Tt1GOyDSR5ByC4RdF8n8K3PebTmLHHws
	 zXe71bV59J00WSagkDPdcyJMcm2Vxe9AWDDWrulzXO+g+C54VMdXkkernK5C+dcW7LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="plbaW41/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcpwJPFN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B9B606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B9B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=plbaW41/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcpwJPFN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbahq2936034
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=; b=plbaW41/x3UO6KUL
	yrtzWP8TYBNXWhLXhtBy3to7wZDnfwwFKMiDFgVK0S7zOulXwyQUpIJC427jWLC+
	pylL6qZYnNBk0jzF4bxlDr8WbeOwa440vb0XV975CtWyC4UcP6hDhLcgutPMUeK7
	SSc9KR4QVkfTyiROcJmaw0sZ9SEc4SwFSxyLP+Q5zM/tRwNDS1lCGqiVaWwtS4+I
	SQSM1h8ierVxDkO0jIwcIhYt8U3YOZOn1NBlRZLeYNfE2sp5d2a3s2jrBRaBLc4t
	bGHqNmfaddsy1rdabHONYzRjQyaknfCfHUdmxdYAW/RJkiuKX002wRRpr0HaF58X
	tZURKA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46guex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1770650a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423985; x=1798028785; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
        b=BcpwJPFNNkx9iDIp9X5G9AKiBR42bW6w8g3ET/QYmPVcfMDWshFUE0KoQaTDqpT+fj
         0WYIwm65L5150bRWqREELX0STgVxFNhevc/hU2N7wd18zPwEmDw/HgMzMswv1lPAquKB
         fLZsjXTzGQj2wL/1OjNZkUQgCc3nYO03cUjk/MqBFx8XVmEbB1duXQvo8drIWKXJk0yV
         oFziWWoE+7D4Dwoq0F5SxMs48r4DLF3of3sx2WsU2XZRMbwTDmJy2dwTFr5ZOlqd+EtN
         kCEIApkvCX0BJZAlumUCMofWil2rzLpSqHl/C7cWm0iMQoKOc7FySH40kG2dcyq9n3d5
         afJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423985; x=1798028785;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
        b=Ne9lf2RVre7KV6M2DiqlfgcHx5xnpQiExh8ISRBI5kzeytOCOXV7gPO5t9/K/XgKbO
         VM8rzDNzyxENgImdMXeJhu11WTFrnRX12yAy5DJFF+688e3GnaTFFoT4gydMQ5MvIT3C
         HEE7IZCULBFOk4GCcCIFb2znry69m+mDobkU4ttW4EMkvGskAY5tCo/2KeX+rQc3Vz/O
         PfXEOdbvNGqnHlgU3sh27otmaO5sdszzhusbiZ+TlXRugQvrOCqkhgn/dw5YlyMSFnOf
         b+RSM7xe7uTxPAUPJMZ5RtYvyephjjTQVxDeCLC0BIeSVh2qEzudhZX4snUOSqwvRqsq
         sGlg==
X-Forwarded-Encrypted: i=1; AL+hErHNsmzwxCijF4jHEzR36z5wWCHqFlSvUMP91XR1hxzcAObnYZOUDUGI+J5+TYsXdLdwwUNw9b8r9aeKSrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs8Ec39TabeGw/8cwUENJcB+VVk9N/t8Gd/g1zEyZnng+TwVTX
	y863ykymDGhacy/a7gplnYhT0wNppsyues8rvatgzgzpKvQSN2evERtj1MRCN2EajCO4EHk1nGM
	KdhD+EXM+LS6cgwzAeA0tQ4Xk0H4HxQtDvKhqqv+mCmWpeAvWYzdBCYIKIG9iMnypnR4=
X-Gm-Gg: AZFdTZf/PQHw9DfSCS+5X083xOT5ebZ+WBdOEuyRrzYowiVAi8rKA1ZLndaP6cKiQit
	jtKaXRlF3/ilNMRnsSn5A8iRgh9vYnI+AV++Ho61vsCK4gp1hBrY9fpN6RmJCJ+mjOLJ5M0+aQ8
	7gHKIEROYp1RyqeHoe1Z1FXXVH0FkVNDylTaGz0s6pBCw37LN6cwNlPpdCcjmFxA9eBybRs+aU/
	g575g3U3cKEkwZ0PAnZQj9hdUudHLatOeEgKd1PccsshoGPmWR/UCfF69DZPd3OF+ndf6DDPc9h
	dLpgICB5YMw1NXcO2GG1SUkDm3g4dQF5E83kLXnWDo10SDJUM3o5nJTAJS9nDfyE/ktnN/yxyF1
	QhG4IFCXvEpkUpyJE2ZXsJSAU+YWUpbEUtH/2NeWY4r+3FIO//DeGByLViYy7OwlqBwBt2FB0ng
	yrjEimDqsVbiZ4Z+8=
X-Received: by 2002:a17:90b:4fc4:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b9460633c9mr2239885a91.56.1797423984974;
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
X-Received: by 2002:a17:90b:4fc4:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b9460633c9mr2239841a91.56.1797423984420;
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:41 +0530
Subject: [PATCH v3 06/10] arm64: dts: qcom: lemans: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-6-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b228372 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=cV2z5tzyjUHL2YBgtoMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: n95sOFYnkhs5i00JyrQ323lGKjPS69tl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXwAWJkzIm7hdm
 xW1iV7eh1c/+bleksUIxlt6Kp8lZ4FwJFixtrtraJc469qCu8wseco3T0ey3zZ/R4KnVbpzW8n7
 hG8d7FxOMj/jQ3782/jgCKXjrgKA2s8=
X-Proofpoint-ORIG-GUID: n95sOFYnkhs5i00JyrQ323lGKjPS69tl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/7YvLFHISZV5
 vVezTjNFt1w0SujYFDdqjVYI+fx1SzoMG8hgm/JUb9zSQAnXOSNydL/BeV1USDwmQ3c53sk7Umj
 Wk3+jphmKscZS2d+HovUgJ2Odh1aM8f0NYDYdzRI71EHlvdJdeEy2vQhfioFKorq8L7OChVBAYG
 oLDeeq+zYRM84qI7Ew1VKT883ovtNgNtbUkuFSL0dVa4m9qBk5KgUCGkz8TH+2EeHp1pNpqanPh
 Hkw0s73cx778E0Hv24qZ6DCfpb4u+/mrJEqXrM5UBUST+ZpLHBRi14jWPMd59B4gnOUcuUQ+xx6
 Ev31GkRDGECloLW8wwmyHDlURZgwYnIFCDqOskQH8oszr4ABh6NGIm9m2Gt5T5YiQVeJ4FXCjYo
 R2ubYWoIw6tRUTNAOwJPoUJXmIEoJqZR+PW732rUsR+fJS1prw6MeagEbaUVP4hNrIIAxWU5YK1
 8XG0DJh/c4/X0i2nIbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Lemans
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 9 +++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..073b755e9f3e 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -3310,6 +3310,15 @@ data-pins {
 	};
 };
 
+&tscss {
+	clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+		 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+		 <&gcc GCC_TSCSS_ETU_CLK>;
+	clock-names = "ahb", "cntr", "etu";
+	assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+	assigned-clock-rates = <15625000>;
+};
+
 &uart0 {
 	clocks = <&gcc GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..25a2098919b1 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1732,6 +1732,15 @@ pcie1_ep: pcie-ep@1c10000 {
 			status = "disabled";
 		};
 
+		tscss: ptp@1c80000 {
+			compatible = "qcom,sa8775p-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01c90000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+
+			status = "disabled";
+		};
+
 		ufs_mem_hc: ufshc@1d84000 {
 			compatible = "qcom,sa8775p-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x0 0x01d84000 0x0 0x3000>;

-- 
2.34.1

