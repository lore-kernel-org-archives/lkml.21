Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710742;
	b=Spof5oj74WlSVRP5LsbGlpFanEk8JpmGWtMlfL5POFMSfnNRKbyabuPmtfTglyr4gyoB
	 RxbKoioBtQxyK7bhXgF65YdM7QRiCe8jZAxENEGBs7W3hzbBXBJtXX7nXxy9DUJmWyp8E
	 nEAAaTikBuFVRVVwcNNNCKLgh2+LfdYeeesmaa9qUqG32qRmpFMnBOyjRJ7jo/u5Lo5Vc
	 4bTRr9jQbGSSwCaObM14NMtm4I/bTHrcruaTYFMla9R1C3MABAUTktjwrHQu4EGYywSP7
	 Jdliws6O3SojRBmqIRB1vjxP0wLxoTGfnCPp5UoPkU2hv2YwMKoGD4gXrKtBWNI2N7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M/q4R/g7w/GVO7d6nh+tNTj1Tn2uxTtt8FM391OUJcM=;
	b=jFZoa/fiQBUOxdJu++IwJxdADeWyLC2MLbkM9+Qx2lC81P7U6zpdbdcy1Ak4RN5QwXRU
	 yY7pOuElwYEAntos1kJJkLCPjJcJpOEWJpVbKZu0rFFD7YoDgtELYQutVrGz90a/jVma3
	 mMqPZitdDkDtYuB+E5HRk0AcBMTTLWcURChrc5VGXco9/L0K3O2zU1Z7AunAknfw9F4JW
	 7lRCpN4s1uI0D7LytuHglFEQLVeH/2Y+8rjxE0IzjBvviO6glx13CqAZiui3fXMqQHe21
	 D++6GtnQxqXBa9f9B4z6asQbbKg133F1XyqZlT+vDxRF22t7k7V/HE3C52+m7uLSJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaQaXei3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0vCnadG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776A1606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaQaXei3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0vCnadG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VpCd2609932
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M/q4R/g7w/GVO7d6nh+tNTj1Tn2uxTtt8FM391OUJcM=; b=TaQaXei3VVo6sUUI
	qVS75xZKPXBbOWrKVLG6FIXlnTMDFseskCx7T92Y+js7841Xlja47GR94uaLIApA
	6/ppVrnq/Zq1pVxWC3226pl8L0y9ZPyQCCvKRsA1qpCo27n20Q7r+Qfvn5iiS6BO
	3kZjrxBVJtYdlquG2dJnfUMrMvk3UfqqDfNho/1LGQDREveSTARGFWxzveiJ2C6A
	wYMeKmseweGPYV0uBq2qXVLuTjhG7Yw00t1ocEQ6VFtg/ez7xpnFy3w1z88gbLXe
	qGGiv+W5ZCcSdPPaaKk8F/InvKr2o1TVTDzHAt3yoKHJd47FTDTYR5bGJ62WKyrE
	LhKZ0A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqs3ya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:21 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f59742e5d1so73077465ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710741; x=1799315541; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/q4R/g7w/GVO7d6nh+tNTj1Tn2uxTtt8FM391OUJcM=;
        b=i0vCnadGs6CQ4TLchrwsaT6/dBAGWrAQXg4Bu2QznWbAAfQpWyUBlF9i1pBbyAkKfn
         QuUPEl/lWuRmZAgs086cNRImgD4uwIhq9BfUpJEWMFY0O0Bl7gniUkoukb88eKenf9f+
         XBXWuUlNpJhz0SHQw7dLW5LhySKgiyCzz/WjRCl4zQGgR8283YhhuuPoEDJr+5KjV7v/
         llF3i4kBHWQQfi4cYuJqjgE0BlIJW2MPoF4coc2HEF+C0RuWe5zHYilmiqbg4pHjnnfD
         IY3N5PPMJtlEFDSFDPTI3zBPUIftVP9RFjONS9IWNBGVqEga7Sv6N5XqqNYlI+Q/gVGQ
         lh6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710741; x=1799315541;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/q4R/g7w/GVO7d6nh+tNTj1Tn2uxTtt8FM391OUJcM=;
        b=McwUwKukZnha5Fn0bpMLjSPooWB0lt/wITihxlnAb5uE+y4GNaBftN8KKehRG9BbbP
         vboZf+3BklZyIAlfG7yPygwBvE0Nt+1yFFQVKVsuiZPyzM6pm0U//GNrxgT/srQ6n7Cu
         U5QoS0B/+AlL/XV2ZZw9eXlRhsigRFPe8nj0CHN3tWPvt5ULEiWaDXd/KFlftxhtVC2i
         Y8mtyWiqc1yqsGli2pWhVEEXYpN3+Iy4PC3ff+Mxcr98qENzFbngNqE8ix75i0J6eBVt
         s6/fkAQDBo2f6PtYKjt68N22OVD43Loek7A/0CSibtqR6dXKMc6OlYOGfKZ1aTWc/MyM
         cqEg==
X-Forwarded-Encrypted: i=1; AL+hErG3o7pv8S8NGhST+zyIPx9a8gxb1H4luDgqa/Dh71r8zB/+VESINF6dNTBx4czzh9oyendvGzJSqGbgffs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYoNfwCqrxqd68rCKF9DjZQWeIlLshN71N6lM32IiLLl0ecvsA
	ds6zh2y+etnjgdPoxPasKiLcEc0YxkHHEasJDE+2l3gV2vLqTa+CCbZAbpM5/FH68FayFHBmyeI
	zGto3feSplg5dQCVLNvmyDlYpJePDOhuYXqQEm6KAXskYCodLgswwQftjifYXXCbwXTY=
X-Gm-Gg: AZFdTZfNEXOGWUbSbvkbnDUNOmD3VjcKrW8s0/d0O7L+pdsQ/VhbOx5MLFglfxKE4yI
	tcYsPlxRLxnsD94sc/zdilWFLnPpNop9dYNCYcSjXKRpQycmwwxsuknvkLGWSM4d99+cmmNMQ26
	zoLN329i9uafRe85txK7ey4EO3TuGCworlYMdMbs5Zjv/UIULTpFHgXiMGkfZLGg1T+MrzW60vv
	2Bi1KDE6kV0CIvN52D3465rvkYo2m0AuZMFlL1K/Jjf/uN+DQk0s3Tf0GMVdYyTe7+v6orOQ0Fl
	mKNWaTXkOUtykgsIvu3u9yjRx9/go0hTJQMlHtA5eqXz3E1QiFXEWmxHLGSeGNnkXG/jkmgNaoU
	03+yoB3y9ecLpLTDIk17zFHtfWayDRxn8JULW7V1/EHGW6NCvDZzCqh3XWPBFDmSkVsV+80NJ+0
	k4qTw=
X-Received: by 2002:a17:902:cec8:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f771d481d2mr232590735ad.8.1798710740884;
        Thu, 31 Dec 2026 01:52:20 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f771d481d2mr232590515ad.8.1798710740362;
        Thu, 31 Dec 2026 01:52:20 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:20 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:55 +0530
Subject: [PATCH 2/7] arm64: dts: qcom: pmk8850: Add ADC5 Gen4 peripheral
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
Message-Id: <20261231-gen4_adc_dt-v1-2-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=1939;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=7tft9ma1sRjegy3goZ4vweo6VcQ8IUfXMO+74yPU34s=;
 b=pIgk+IWfemjZde5LnvDvTSLiGr7pZ9ENd7BH4tMLxKQsYAIM+bxllop6q3bTQ43o6yI0nNZK+
 VHtglPGJuZxDSng4U6Kv4f+Be7rBkPr8N9NVGDjnsWNEjuBcKIkCtiO
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: ivT_I0HFTyLFkQhqYI6LGZlWwlPFR08F
X-Proofpoint-ORIG-GUID: ivT_I0HFTyLFkQhqYI6LGZlWwlPFR08F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX68+lXewjdtFL
 4w7GGaAaNX7LGr8hlqjt3fia1CbkQ2JiNmmdvygefoA4c6dbQRmcpP8xQlhKRlxoRcfZ9320ESD
 1MFjYQQsDUekvV12TNXJbw5qxtoPOvQ=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b3625d5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Xmzn2woAYKT16mU1vCYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX2lDFNvKSD2Al
 lSCz8EAxWOo7OaOXWEH0DdKjkS2T3A6GhW12XATylUMAQ3YaQ6hmv1GuJwq9uSqAfseUlq6Kj6Q
 yNvH03/TCgneFAYMIR86H6p9axjHdUrgUSl4NXgd0fjpqWUxQWV1GlG01zrTtrcEYetUmVC/a/j
 q53RvVMApCvAhsw6DaafqkoJZeGHhRDtDk7YVqcfKPjSOQ0rkea8IRiMnuCN1c2DfqId6UHLMoX
 sEhAmFyQ1MI75vr1eRcO7YZxYCz6IDzIXafGBBguzmEtP6Z47U4p8s1al9Uq5qugef2dAi82Bfh
 jGDRoUk2Nnj2ZV20IA7yjSFyWR6NHZa/R3Gwi4ssLsSQr+8zaiZFhJoVK26yabgkbUpOX4MRpAt
 nExY9EPAZgstZqs+dAsZKwVM5Iw0f8XlShnwJy79C2hEcdcT/edw+ZN7iHD75OSKkEprQcYZubt
 0V1bI0PjCH8gJIMRBYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

PMK8850 has an ADC5 Gen4 peripheral that acts as the master ADC for
the platform, communicating with ADC peripherals on other PMICs on the
system. Add the ADC peripheral node with four common channel nodes under it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pmk8850.dtsi | 36 +++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8850.dtsi b/arch/arm64/boot/dts/qcom/pmk8850.dtsi
index c7ba72fd48bc..8e605c6028fd 100644
--- a/arch/arm64/boot/dts/qcom/pmk8850.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8850.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/spmi/spmi.h>
+#include "qcom-adc5-gen4.h"
 
 &spmi_bus0 {
 	pmic@0 {
@@ -45,6 +46,41 @@ pmk8850_gpios: gpio@b800 {
 			#interrupt-cells = <2>;
 		};
 
+		pmk8850_vadc: adc@9000 {
+			compatible = "qcom,spmi-adc5-gen4";
+			reg = <0x9000>,
+			      <0x9100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			interrupts = <0x0 0x90 0x1 IRQ_TYPE_EDGE_RISING>,
+				     <0x0 0x91 0x1 IRQ_TYPE_EDGE_RISING>;
+			#thermal-sensor-cells = <1>;
+			#io-channel-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_GEN4_OFFSET_REF(0, 0)>;
+				label = "pmk8850_offset_ref";
+			};
+
+			channel@1 {
+				reg = <ADC5_GEN4_1P25VREF(0, 0)>;
+				label = "pmk8850_vref_1p25";
+			};
+
+			channel@3 {
+				reg = <ADC5_GEN4_DIE_TEMP(0, 0)>;
+				label = "pmk8850_die_temp";
+			};
+
+			channel@44 {
+				reg = <ADC5_GEN4_AMUX1_THM_100K_PU(0, 0)>;
+				label = "pmk8850_xo_therm";
+				qcom,ratiometric;
+				qcom,hw-settle-time = <200>;
+				qcom,adc-tm;
+			};
+		};
+
 		pmk8850_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>,

-- 
2.43.0

