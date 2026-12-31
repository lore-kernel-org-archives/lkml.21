Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710747;
	b=ehRCRJHwyEUNUXwRceVnYvpeINSj5jFyDQNJBFqfJdXopZ8aa/NeSvj+9qZmEsMZcpuM
	 1GEQU+tPivK8uCAzwoA+00JSIewLSJ2qfsSPcoki1b+rYQoKOEKRQ6lwZjxbWGEUxnop6
	 XItTvBLqM+15z8cx3JCIEb+XqYoRIqjgiJkG3H9ASS56P7dn0F+9FztkqUPO9D/KD+3L4
	 9cuX4W0puiJ5eJFC4CW0BmZngnHmN4Hk6XQAaBvIbYQpeBDRG9st8z7R6rrj9q08b6hiR
	 k6CTPEE5/4FmhfVjzD/7fplc1C8uilcL2ngsPJvQ+qUn5DxkNWWbd+md7d3RBrxmqFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ih6L0u50w7I+lKWpzbgwZR1gfGqX/6WJ4rOkiM07A5E=;
	b=z1YAR8BZt364I4nnP+VDrIqv0SvZ1eAB2/PutE8y8rKGM1XHOT9t1UGJ2G6UE5LhCH5Z
	 J+0fyuBr9qgZ7ifwBL3/Dd4Tmr/faMf0PBvZ6MVKVLF/7nkHoKgobRPLdwqFQjD8YTXpQ
	 DquLLXCyVVcnrfvye27fYjMXGX+O5naQnImDXH2N23GfaDl3SlVjolt3TU3fdjrhvp9Nh
	 69Ehz3Ml/q3lHJRzJqwSbIOubG7Y9BUN3XNF2jmb8vC4bF8YN+iHozUTzPspYdHXRBQfJ
	 keIPSb2BO0FfgS4bLzxMp11F93J9bhiXL/AzUSQnT/SQ+vC7fNXgDap4O4vv92JndRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2ZGj5a5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fsPAhKD2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB5E606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB5E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2ZGj5a5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fsPAhKD2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9WGCp2734111
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ih6L0u50w7I+lKWpzbgwZR1gfGqX/6WJ4rOkiM07A5E=; b=J2ZGj5a5eyp7xiwu
	BiUbCD59zYOQvasEN76I1oPr2ZEf8CSKbBFAbEtHvNYiFig/UtAqyQf2mKjVHjiy
	igd5XxV0W+N3eDzq0kua3gvjlfkkjBn7Ic0HIBMUQx6+gk6CY9tCYnnuXjmAmrUh
	os5K6Uod9hXjbdOnqJpDdR9mwyy/MKkc3sPzZwrXl4NvEhTRCd4Ycwp4HjjvbzI1
	5c1s1RhNBm7D//OCxPyffADCtMCIwXMf4l/EQFfOhtW0XyRnuPi+cRlOXA6IUwLg
	S0NM/uzVq/4F2wU7lmIheSFuoxQXBVRut7QL/LVTWYtXpwRaa4PSYtj7LX2PY3ZQ
	V2V9bw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6tgtx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:26 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f76729f505so77073285ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710745; x=1799315545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ih6L0u50w7I+lKWpzbgwZR1gfGqX/6WJ4rOkiM07A5E=;
        b=fsPAhKD2O0lcvZAw3MoWUlONIo6DlbKw1ukT/R25Hnjhcpps3cEJj/dc/X5Y4BrPkC
         63kS7Mh+taLS9H1Os5/OCnFbQ9SHjG1Qgw7wcGvhQ+yEdzgDZ+GfsZOpDpvr1P/Zzsy0
         q4ZAuTw4xtt01c2NqS4yXXBI0G39SotijR36Tm+bv0vAiy9cgg08bWL7tSc7z+2a2sE/
         qKg3PfhsGff/fywGkNBS8zlzKAh7wcoaZE0To8N9yDLy/Wd+rwXDHl1fF3tMNn4fLEiE
         nXDaaPxICMjA0C2lB7YD9ptezj45vFfHThib9k6JhVB/C2iCFOI7JSmHjImlor+dk/YU
         UD6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710745; x=1799315545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ih6L0u50w7I+lKWpzbgwZR1gfGqX/6WJ4rOkiM07A5E=;
        b=hgtPZKFW24QRsO9MVjwyuxGgD16YSuRs2n7xkikKmShZ8mYAy8tXbMNnG5HiF8uB4F
         6gHCiyIKswX/mJmozODvHhKMzKbAu7X4n5+dnCmnWdiG8Xp2SN+TcNAMdfHs70/tSOZ1
         FExjhFf51aZaytbrmLM67Q4eKp6vF6U1xHC7zIQpY8Vj7XX84qy9gOiMPLt+LftCK32c
         BncbA4Enwb1cwV9WP+/BFv2za23dzp55VSL50PwcbxMtn4VhlJeXY1IzIy+YTbgEf49I
         HISiqDvAqdMjaxCepn0RjaS9fDhObJ3vdVbg66twmEOqawyIeugVjfn4wKgA3zWkOUih
         xn8w==
X-Forwarded-Encrypted: i=1; AL+hErGaBxiLXjbQzoPtWWBszdK2Ae9IAq1o9xfhd3eeWwtq/NJCQjw+IxEvv6/VUU7llrlOhe7/R5NOz8zXNyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbI6RfnUSIHwJKB7z1O5im0VQysvnfHqpfIlu+ge68D+J7DNOO
	pzE+o/FMHXS+KWmzan531SjlQHlceG/XUI9E602yvmrFjL00EnzhT7tSyf6pBWCgfZMjAHUbuWI
	/1uWMgn82B6wdWLELZfHq2/w5NGdRaT83OR2OCisjB3GNkFnYGSyEkoQgNrAVX+cFMMU=
X-Gm-Gg: AZFdTZc2X2Mpazj4LjUGuUnyzi643xeoq8H0Wa35uqU6CSQXsqdokB3RNFMBNcS0+dt
	IO3PrwKJiUqZ5zlIC+//Si2CFslMrqff11lV8OaKDuaM0Xu3CqKgoGOn+EA+N/iNJlJJ9OHGsqU
	CD4xI1vNseQnjA5dHP5R6SiwEdHJnzbEZFN4wHyIFWQQkIQjJQGy8ZGFSFizBub8Ot49UBsJV1C
	qbrhQDxmS/1EUOQmKlcD4yTQ65/AM9XFhEgD/H1oT+HQaiMgHT+5ZBl76DngjhegA3V+hXLpJR8
	b5tVKkoR37vpdtO9Qx0qNiiHCkG30TuE6t2Vmgg6e5dLe3LYpIXizgBA6yndCQiX5EyjzRjSy57
	OtNaYxZngWfzdayGG2DzJ+m+5PGBrVsFIvcVoRBC6pVZnUG0LeBJGDKbW5+jloXMOYKHoae6Z3U
	9zQBk=
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr214002585ad.32.1798710745188;
        Thu, 31 Dec 2026 01:52:25 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr214002435ad.32.1798710744688;
        Thu, 31 Dec 2026 01:52:24 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:24 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:56 +0530
Subject: [PATCH 3/7] arm64: dts: qcom: sm8750: Add ADC support for SM8750
 boards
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
Message-Id: <20261231-gen4_adc_dt-v1-3-0e0a9903e8cd@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=9763;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=v1aNsdn4xjcZcUau6tr+sT2FpNssUduwV4mDSdgAm2g=;
 b=Gh43//hZPu+g9azP/ELFTi6Xo60/tpaqoDUlx2PuLGGt8XzsEDSQr1hhyMee92fSC36pWWy52
 E5b/yk4SQUbBBtD0dNfeLdTOI5WWSfdL+WnTxU8OQ/igSiWFW8OCkmC
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: cF9YQnjMiuiXkATanSL6Yw5ggNfl7wmu
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3625da cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=AgchooSo7o51y3qzFS4A:9 a=LTo0AX63_12ivUlu:21
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX6HwNK++MCsfY
 BQR7romcRQ5PwBe/Lm13xAX1VUh1m2Gdie7BCZC/vYnBHwnF9fgx+miGF+28zncFaOfUob+glKV
 Jk/XM/0kI7S2q9msdQxZl41I0TevRdY=
X-Proofpoint-GUID: cF9YQnjMiuiXkATanSL6Yw5ggNfl7wmu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX/TUdr1LoEihG
 f/0Vuy4jEV5rXpclJevH8bqOf4TdN5FqvEptPpXue63whTqyGaAjkjdtF2/Cc8oApRj8XpSdcW4
 dGyxsw83QocdDHFAutLbRIghuQsbGVOK8XBKIBas2Tll0i1rv3xEuHGL3wd0tCrTUktjK0yFLh+
 mhrrrpIlNasg9cJmMgZR1QwLDIwHBt1ApCuxuX2c04yo/XG6Z05ybFNzt59DXHEWPHjgMQF1bJE
 zcn2yx1yErW4KAEebQ5HDXkuP7xqh7KJj135J8dS2Q6GWlVdDBNtFYQqif+al3lmLY9fJkdkHH8
 DIgCmGSU9PntbfIh9TRAtBBmRA7ZLdYHopo1RQAIBTTVJpjphvqZNYNFc6uiAiV1j4cc9zicy/p
 vLhVxY1DaWuGliJI/lhJuPDgE9lDeg5HhpN6s9S7TSlh4LIjghL6k8RsyBsv32/ShB3gjxAEP+Z
 onXThTF5w/BP5qCVFPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

Add ADC channel nodes under the PMK8550 ADC node for the other PMICs
on SM8750 platforms with ADC peripherals, including PMIH0108. This
includes voltage reference, die temperature, VPH power, and thermistor
channels per PMIC.

PMK8550 has a Gen3 ADC peripheral while PMIH0108 has a Gen4 one, so
the PMIH0108 channels are marked with the 'qcom,adc5-gen4' property
to ensure their conversions are handled correctly.

Add thermal zones corresponding to the various thermistor channels
to enable temperature monitoring.

Also add io-channels and io-channel-names properties to the
temp_alarm nodes so that they can get temperature readings from the
newly added ADC die_temp channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi | 354 +++++++++++++++++++++++++++++
 1 file changed, 354 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi b/arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi
index 6eb8d78937c3..a2af84a796e5 100644
--- a/arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi
@@ -3,8 +3,137 @@
  * Copyright (c) 2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include "qcom-adc5-gen4.h"
+
 / {
 	thermal-zones {
+
+		xo-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX1_THM_100K_PU(0)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		skin-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX1_THM_100K_PU(1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		cam-flash-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX2_THM_100K_PU(1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		wlan-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX3_THM_100K_PU(1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		pa-1-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX4_THM_100K_PU(1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		tof-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX5_THM_100K_PU(1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		usb-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN4_AMUX4_THM_100K_PU(0, 7)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
 		pm8550ve-d-thermal {
 			polling-delay-passive = <100>;
 
@@ -87,6 +216,223 @@ trip1 {
 	};
 };
 
+&pmk8550_vadc {
+	/* PM8550 Channel nodes */
+	channel@100 {
+		reg = <ADC5_GEN3_REF_GND(1)>;
+		label = "pm8550_offset_ref";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@101 {
+		reg = <ADC5_GEN3_1P25VREF(1)>;
+		label = "pm8550_vref_1p25";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@103 {
+		reg = <ADC5_GEN3_DIE_TEMP(1)>;
+		label = "pm8550_die_temp";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@18e {
+		reg = <ADC5_GEN3_VPH_PWR(1)>;
+		label = "pm8550_vph_pwr";
+		qcom,pre-scaling = <1 3>;
+	};
+
+	channel@144 {
+		reg = <ADC5_GEN3_AMUX1_THM_100K_PU(1)>;
+		label = "pm8550_skin_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@145 {
+		reg = <ADC5_GEN3_AMUX2_THM_100K_PU(1)>;
+		label = "pm8550_cam_flash_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@146 {
+		reg = <ADC5_GEN3_AMUX3_THM_100K_PU(1)>;
+		label = "pm8550_wlan_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@147 {
+		reg = <ADC5_GEN3_AMUX4_THM_100K_PU(1)>;
+		label = "pm8550_pa_therm_1";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@44 {
+		reg = <ADC5_GEN3_AMUX1_THM_100K_PU(0)>;
+		label = "pmk8550_xo_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@148 {
+		reg = <ADC5_GEN3_AMUX5_THM_100K_PU(1)>;
+		label = "pm8550_rear_tof_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@700 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 7)>;
+		label = "pmih0108_offset_ref";
+		qcom,pre-scaling = <1 1>;
+		qcom,adc5-gen4;
+	};
+
+	channel@701 {
+		reg = <ADC5_GEN4_1P25VREF(0, 7)>;
+		label = "pmih0108_vref_1p25";
+		qcom,pre-scaling = <1 1>;
+		qcom,adc5-gen4;
+	};
+
+	channel@747 {
+		reg = <ADC5_GEN4_AMUX4_THM_100K_PU(0, 7)>;
+		label = "pmih0108_usb_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+		qcom,adc5-gen4;
+	};
+
+	channel@703 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 7)>;
+		label = "pmih0108_die_temp";
+		qcom,pre-scaling = <1 1>;
+		qcom,adc5-gen4;
+	};
+
+	channel@500 {
+		reg = <ADC5_GEN3_REF_GND(5)>;
+		label = "pm8550vs_f_offset_ref";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@501 {
+		reg = <ADC5_GEN3_1P25VREF(5)>;
+		label = "pm8550vs_f_vref_1p25";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@503 {
+		reg = <ADC5_GEN3_DIE_TEMP(5)>;
+		label = "pm8550vs_f_die_temp";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@900 {
+		reg = <ADC5_GEN3_REF_GND(9)>;
+		label = "pm8550vs_j_offset_ref";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@901 {
+		reg = <ADC5_GEN3_1P25VREF(9)>;
+		label = "pm8550vs_j_vref_1p25";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@903 {
+		reg = <ADC5_GEN3_DIE_TEMP(9)>;
+		label = "pm8550vs_j_die_temp";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@300 {
+		reg = <ADC5_GEN3_REF_GND(3)>;
+		label = "pm8550ve_d_offset_ref";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN3_1P25VREF(3)>;
+		label = "pm8550ve_d_vref_1p25";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN3_DIE_TEMP(3)>;
+		label = "pm8550ve_d_die_temp";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@600 {
+		reg = <ADC5_GEN3_REF_GND(6)>;
+		label = "pm8550ve_g_offset_ref";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@601 {
+		reg = <ADC5_GEN3_1P25VREF(6)>;
+		label = "pm8550ve_g_vref_1p25";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@603 {
+		reg = <ADC5_GEN3_DIE_TEMP(6)>;
+		label = "pm8550ve_g_die_temp";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@800 {
+		reg = <ADC5_GEN3_REF_GND(8)>;
+		label = "pm8550ve_i_offset_ref";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@801 {
+		reg = <ADC5_GEN3_1P25VREF(8)>;
+		label = "pm8550ve_i_vref_1p25";
+		qcom,pre-scaling = <1 1>;
+	};
+
+	channel@803 {
+		reg = <ADC5_GEN3_DIE_TEMP(8)>;
+		label = "pm8550ve_i_die_temp";
+		qcom,pre-scaling = <1 1>;
+	};
+};
+
+&pm8550_temp_alarm {
+	io-channels = <&pmk8550_vadc ADC5_GEN3_DIE_TEMP(1)>;
+	io-channel-names = "thermal";
+};
+
+&pm8550ve_temp_alarm {
+	io-channels = <&pmk8550_vadc ADC5_GEN3_DIE_TEMP(8)>;
+	io-channel-names = "thermal";
+};
+
+&pmih0108_temp_alarm {
+	io-channels = <&pmk8550_vadc ADC5_GEN4_DIE_TEMP(0, 7)>;
+	io-channel-names = "thermal";
+};
+
 &spmi_bus {
 	/* PM8550VE */
 	pm8550ve_d: pmic@3 {
@@ -99,6 +445,8 @@ pm8550ve_d_temp_alarm: temp-alarm@a00 {
 			compatible = "qcom,spmi-temp-alarm";
 			reg = <0xa00>;
 			interrupts = <0x3 0xa 0x0 IRQ_TYPE_EDGE_BOTH>;
+			io-channels = <&pmk8550_vadc ADC5_GEN3_DIE_TEMP(3)>;
+			io-channel-names = "thermal";
 			#thermal-sensor-cells = <0>;
 		};
 
@@ -123,6 +471,8 @@ pm8550ve_f_temp_alarm: temp-alarm@a00 {
 			compatible = "qcom,spmi-temp-alarm";
 			reg = <0xa00>;
 			interrupts = <0x5 0xa 0x0 IRQ_TYPE_EDGE_BOTH>;
+			io-channels = <&pmk8550_vadc ADC5_GEN3_DIE_TEMP(5)>;
+			io-channel-names = "thermal";
 			#thermal-sensor-cells = <0>;
 		};
 
@@ -147,6 +497,8 @@ pm8550ve_g_temp_alarm: temp-alarm@a00 {
 			compatible = "qcom,spmi-temp-alarm";
 			reg = <0xa00>;
 			interrupts = <0x6 0xa 0x0 IRQ_TYPE_EDGE_BOTH>;
+			io-channels = <&pmk8550_vadc ADC5_GEN3_DIE_TEMP(6)>;
+			io-channel-names = "thermal";
 			#thermal-sensor-cells = <0>;
 		};
 
@@ -172,6 +524,8 @@ pm8550vs_j_temp_alarm: temp-alarm@a00 {
 			compatible = "qcom,spmi-temp-alarm";
 			reg = <0xa00>;
 			interrupts = <0x9 0xa 0x0 IRQ_TYPE_EDGE_BOTH>;
+			io-channels = <&pmk8550_vadc ADC5_GEN3_DIE_TEMP(9)>;
+			io-channel-names = "thermal";
 			#thermal-sensor-cells = <0>;
 		};
 

-- 
2.43.0

