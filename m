Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423999;
	b=bjyOsv/S7NCFOEiI7ouTvS63Un0lNTQ8niuYFgmXG/uzMv4manxUph8ai4MOJkfc5TsF
	 C5sOKzj+EgNnknv5MOkFy69dWKezeLNZ+mQm4PBjrUhxVlUEx1Cq9JksM6l1uxihI1cqH
	 9DjAVSNbCfdHac63JUj8OGJniiFecDeT8oR+yfDf1yVsgUesP/Bl04+275AQeJtQrFhh+
	 h4aesPu3wIn+/asCO3fPDUmeyH71OBFU7Ov9izvCGIx/zAlQzkJiS8lAE11L86vUWJFoT
	 KYv89l3zfG2Iv4B27zPyTpw00NP4q4+2DVIO1vxggLUFUyhwICQ9821F+ncTlEx6jag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
	b=t7B89bX4HesYKrxWu4akOrh5HIG04Zu5iJ+vDB/zF3XVNjroPnSXQNG8acHUYVDjSjXJ
	 v/Qds1TU1hE0mb5zOhgrZY14wKbwPIG/7yzqCwq1Y5+8R+r2963/S274iHJ+aflJH6Q/W
	 jmbUj5yzKlb0d3NlV+VuxDkIW7vCthhY2FA+IoFKn1YUtdtKpvfG/+vuH67/NDNJiuz7M
	 +33gZ9bbJHDu92Kqp2PivAPCWzzLGe2aE9BT3ToZnvUeiYLCfBDV6W3u+PPceH2byKDeg
	 /K/6jM8huqOzlc7lyDIvHN2DaVPL8rpPt6kaoyL8/Slk5v8in8yQQsrkidVLcvipZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBKoRkWU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1ysxwaw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8A7606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBKoRkWU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1ysxwaw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5eR3380492
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=; b=FBKoRkWUdlmkZjVD
	RVLuvczLfwfhOlOgDRgBcXkSCIS+KQ6pRuDgDpypzRZhM5v3CVH19/YFlaHGgCcZ
	bE1TMYS8uTpoqTpj8IUb74QUJSCTfA0t8MAlDDrF5L23CTVfE3eclNBOFI4I74yh
	qTyhIlYeAe4Toa4seYuT5cA1sTKVxGh6UUlVYQjN/ApC4tmdWKCCyXtObABNDwX3
	HyAMYHMUsdi4VdjczKhDVctuuQr5uEwEWrU2AQC0YHUSMI5jibw10xGUvk1Oi2h6
	iuy9DHClQ3E03QcwLkFFekMskCH8Xy+4w9pc15r3YThKpFJCFkhluUoiD+HaaghS
	r8IQoQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a92cj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2446606a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423997; x=1798028797; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
        b=V1ysxwawjNspKSHaBdwo297wS9XZhYm4noJHu5KFTpyJygzqetx56158NkYnWOeiFq
         qyVJjhtI7zWASKxYOnSX/Yg/YnxlPKgyq7HHn0C5/lUUHmHDfEPhcr1GuD22gihTb8Ue
         ShwN/FHe2YF8pSGlenp5BE9vhO2/V1ApuaxlBShe2cNPyc6dYbeCLqU4QtdLcYEG0TJE
         PBSlD5H/ZcX0Avxh/VXcUqJ0WaIm1WR2cf5duO3xJnvJWf1akoOsA1DDl+yiX1gMPlUT
         baZSYc3NJxFwmf/l2PcaSoHa5kZTGJpftXwjPVEHJbObXqFv/koSm2VjiNO/pn8VAazj
         Jp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423997; x=1798028797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zA9cDtADT2K1f59YdEynCOqqFtkFGlSIDqWdKqnrgM=;
        b=bgNFeeI4S7Blo4Py4XKtBYidqcOkYzlfSprV64Iw7cHXVN0lCKKs0lgARfaCIN3SCJ
         VtTuraDzgiupN5HTxKl1g+gp4szY7qZpuU8/rfKr/1YCvY63lAqrqFYvX+gc7SymXWqs
         poi5O9WrQt/EvwtKBVZTLVIeacYui7YAVm7HKTkCf1wMbncpWN8cnY+5XTeCRGQsrQQu
         o4/zqBWVUSMHPAbMR2QWGiYoPm0cIc0F+O5rifoRunOfE3Rjy2mjb8JULHWPBfe9g/Wk
         aPhGvjsMoImruiVpoMurkzBZHz9Hjri/PaAOdljOqoFdt96pzMr2o2kY3hTFgk/5z5Bd
         TIeg==
X-Forwarded-Encrypted: i=1; AL+hErHhtxYAGcaHxfQjoXB33ZuFa3nHUr+W34+N4ItTlgn0ldKcSuxY8q9wG9ALi91U/7wXPETEsuhNZbGK4+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Fkdmvl4Gg/cd59rGbvb7/p2dZRLZRqfeO5yvV3zjjrVtmT0Y
	CoE13MXF+tiwjU9rAfb5t86tiR5NlhIk+SS2YsU7gTFfDCsuDhWMTg09AzBsdLzEwVi6qAR9MM+
	dczSI0mlhZQsIdGRBw984xsCfUuVJqriPlhKYHLe18jaI0OihMmkEgluGL2SjSg3yRxQ=
X-Gm-Gg: AZFdTZfzsTXeM+YvAXxCmIorQgoxHK6KGFApBgN6o8qU+c4XJ4wdSCMkpxkqfTORkh0
	Bh/otqy3QugGgqS7hQWPIb7DOJv/arJan9JDHd9oMLSFSdQ0sp6Xq9kjAnRIF6x62pF2D89K9+J
	jHrj7W8LlAZIvvuNRdK3zWA2SR/27TJOBEZgHdatOBt/HqJW+EbrXRLlEBuV/mPelfSAoHvUkW1
	Xm4wFBHx0pMlWCrSRPWz37/IyuyYY0ZAevqA4VmVQ05RUCJxBumklQMdy0kYtowY9m89QJLedvf
	/FeG57cPX1d/nJ4mfBxkHVaps/1rgOduJYeP9h9BAs3eBjzqm3I4X9lkJx0Ib3Fo9DIKq/I9VxW
	Pi/3Oq8UUTNMuNDdBUwdfV51XpCeEYDUyAx5LhWpJknFQ96bZKopphuAPywhPL4K/t8wUyXLRCE
	lPIep9XwasZL2hhUg=
X-Received: by 2002:a17:90b:1dc8:b0:3b9:47df:93a6 with SMTP id 98e67ed59e1d1-3b947df94c2mr2129499a91.32.1797423997224;
        Wed, 16 Dec 2026 04:26:37 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b9:47df:93a6 with SMTP id 98e67ed59e1d1-3b947df94c2mr2129478a91.32.1797423996749;
        Wed, 16 Dec 2026 04:26:36 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:36 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:43 +0530
Subject: [PATCH v3 08/10] arm64: dts: qcom: qdu1000: Add support for TSCSS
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
Message-Id: <20261216-tscss-v3-8-28cc093b4321@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22837e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pCDFdeNEuqTB-y8mxvIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: iRmkD8H9gwVkzbHLKUG1nSJCJNYgXaRb
X-Proofpoint-GUID: iRmkD8H9gwVkzbHLKUG1nSJCJNYgXaRb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXxARZUJgie2Zz
 Xcj2ny0vVFyqnprbfOYbh6CNdIv5Eprd3lMaFWWnnUjBx367Fn+lE9NMb/NCwy0p4T9z/6Bc8ZC
 axuk3IPM9pFuMkLQN50kEQZQy7JVDIQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2eMsj5IDmeK7
 0YDK6mSS+p84x22VZv1/OyGVzedwEMYD74hu16ROtCbH/O0pMkRbqJ4nL2QgcDFDMoAsX/LDtOb
 lWJjVCskWwEbvYK3iiV9ENKglV6PYUgXhNXM7vkuobWZQyMa0rRp/xZP5+g3IxQxKdqN6oU8BDD
 XAItArOi/9vBxbAN94O4es4Z/LRN1vf52RKJzGNc4a3XV1YcA5OEuyL/rhfyL8fbTcw7z/idfkf
 s69UtVrcuu3rEi524wOYFyQDTqsMbjFAH3HvJ3doMO5gFKrhGiBBK6A4djJDC76Rf1s4lL8E28o
 fKHjVsXZmjkcW4xpQl8Hb3uDhPZDR0gJMiJGVlvyMzSh7sLUM0dgrCxeVkPC7abef604z+kxlXW
 N/GVJeKf1Vh4Ba5JWn0YZWcwa8wET6jP2koOS8TLQMnLC5lNYy8uhPokKuvEJ3kXYisMdLfGHxX
 Xs2ht57BnqNAQBC8nKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm QDU1000
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qdu1000.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
index 30a18360ef2a..8bda7245f207 100644
--- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
+++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
@@ -877,6 +877,20 @@ system_noc: interconnect@1640000 {
 			#interconnect-cells = <2>;
 		};
 
+		ptp@1da0000 {
+			compatible = "qcom,qdu1000-tscss";
+			reg = <0x0 0x01da0000 0x0 0x2000>,
+			      <0x0 0x01db0000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+
+			clocks = <&gcc GCC_TSC_CFG_AHB_CLK>,
+				 <&gcc GCC_TSC_CNTR_CLK>,
+				 <&gcc GCC_TSC_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSC_CNTR_CLK>;
+			assigned-clock-rates = <500000000>;
+		};
+
 		tcsr_mutex: hwlock@1f40000 {
 			compatible = "qcom,tcsr-mutex";
 			reg = <0x0 0x1f40000 0x0 0x20000>;

-- 
2.34.1

