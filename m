Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502161;
	b=moEYU2lkiHO964V6PB43P03vXqLbk4JPJPTfxuAfn7SSJPWh0YHmPIzjuGjH/VoOKeSC
	 roBdRulSuvOzmyduQBV6RhuFUeowqgGCrejb2lHOC6FuHxVkNvkgbhfiyERvNXAPuuZnX
	 +UsZ0ZIicfUqlYVJjGix4JtgRQyTtjUtNr5lbuxrvh79Tm9ofpeORlsQGS18c1Dock78I
	 h4eGbol0ystUqNnjvn+1rbjSm36cQw6qZ53yWnOprINe2Xoc6PUrmXIB+co/Znt89k1LP
	 fD+mjYRJ73Hb8WRkSZ4EZOHgd7Xoo55qPgnoc5LQ0lGeAUpxa6ATpP1/SzY0ZvoT2qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=efexLl3Av5cLdrvEuYHjOyVrYnZKfARN4Dt8EgiupN41v5XJKfRMW6NIfDCXd5SetKsh
	 t34mCr8MHMM29dL/VHgAW2//9aGuhDjH09b48SCoMf0BuZhHtSJVTII1peji1/3zAUWM7
	 VxXRU8Xn3o7okOR5kBTQ9KZHkr4t8r2/s9g4mMX6i/wiwx5Ef8bxVuhx4MDhU7KYDYMyf
	 ceTiJTJOVyoVesgKTtNKBEEKXibStrsDdWQa7MjDq9GZ6TJgeHfljShPn+Xb9ZwuHmdjW
	 CckJARmjNdYbNuaD2ZGPyjgQghD8HkcQlMjU2lMWlqHMtJKyzdUISPIN++c46qA1GmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ER9RgujG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0075F606A6AA
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0075F606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ER9RgujG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c4Fr2395560
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=cnUF08H4CGCwvpDW
	7ucm76GWFWEKpE/LCvE/mYX3qJM6FrB3qa68LF74oEJWfMqK9NJhmETFJAOYAwKQ
	kJg27GIUYQUM1Ajs9OZODyFp36lj4ykcBSVx5wOxOgZqoZ+JUkUk7s+hvVELhDQs
	iXtab7gRcD7aHSL/eY15Tjai9yUAl+oblt98TvEva6aBcN6FlaYDsLRZwINELk/V
	PpANbwsccdNus/6daliwTCLUCW6WOOSOa8JuKOH2jhxp4aGUVfY57d+dPCMd+lOE
	nxCVBk3e9fd+GjF8LPdGemKt+N4tx4yp0F6XxBbFB5gJSMjThRYZmg2bRUsHoBx3
	Fgd2+w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkrbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so95103285a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502159; x=1798106959; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=ER9RgujGB+f6ssKsFDSbZCZZFO0n6/PLoRz5IaTWDSxDIuW0cvLIS9z15U9GRiFRu2
         Uhi+C6wQS/biCsa4irFgJkPNsKogJ/SFZi9NNbDzaQhLUTIJMNY8GqZa5Brh5PDpLN0W
         pbLxtnJUXmv14P01zdPuql1qwlC6btb2AM5SFjfqUnHZ0y2sooW2zgNh0DwLzXYWG5z7
         OtE66ApB7h4pMeBqQQ841CnzGEfae772HxEATjneinuMZDNOOQsNT3mVYrHO5CrTefsr
         cOnJxUHTLX6vDDRAhweiaT6+OiIdTNspvW8UYEMn68ysI+MjJWZEVLUIiPwUNSt//Ctj
         Vj2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502159; x=1798106959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=Q/PxbVfwGiyg/CDok0ZGnA1a4ABfXow0mlZRSIq2wyrkMxyj07zxghRV4b8kk2C66d
         H0fOkPFA8b6tlnqzQcswJ/kPnUMguTX72zqoqwibDgf+7wfb8jQApN2NzLMowU9M8O1U
         lbw1pHo36SBUToXc5V8FIgmPXwNyfz3be0a7Bt0lnVQ9cK4ZM7CKosKCN8mlt5Atcqq7
         AN6W4xxmnmjzeoMaNvVMAls0JTzhzzEYjautGDNfXwx7KQDDRrUjlTXDuXO6vTsFHixc
         X5EEfjcduqmwnpMvNPx6ZW04M5Wst9mOTKzOcjlLuJJ/7264m1IPzdwANzdI+jhyJJb2
         D4Vw==
X-Forwarded-Encrypted: i=1; AL+hErGscssRo9ty1vH2I2F5MtqhWbXFCtb/8D61PtrX+smaHnIPDd/PGkMgJeNqTI2FNmVHO2raGJss04RnWGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMAygmJp5KmdsCdYwkMgq5Lf0xR954n8X1gvk/OhA27PowvJfS
	KhgTfdnYCpEC9JekKE1sMQqK7iqbh03yfHCe5D46v/gKpq93PqvP00n2wTUOsgzwN2pvN25jYmK
	bTNmiSahDFaZmZPVwSA9Cia2yAZYAHJeSkSBrgrdFqEp9XHF3pgQ59ttflmPRRbAKcMM=
X-Gm-Gg: AZFdTZdlxrm0tv+4mnEIfxjh52THf4DBQKwMW21AHVv3w29cbucCjJ7zhM5Qp5tQI6a
	e07+8wDA3SVfHTbHhIlH8YYwNeJxKBw1YNS8FXfMZX7xCYbL3N2LH2S0jVmWYpjeRDtgW4Q6a1q
	4LkL6q2JiveLO3gcuxp0MxFXtu1HIh5DpSKR1+gwkHvpHvP1jbTAocJHNvB6zJnKVviC2qZjg5x
	Mgv6IV6uiuLL8uG28N7zKWicuPPl4vIOaqOEp+n/IKNXIGVSnkl/xzvflZaPFIyzE2spsPlkSgO
	2qySawqVFlfDHAG2d97IvbrphgHpMLxdw5Z1SKQ+uws3G/x10aoEHGfQTkJvxRp1HCFbg0Prelg
	df1aSPu6Ws/6a3jkSvoPUztqXP9O4FaKXJbruGDA14Tde50xcjok9Y5fwgZ/VElgJAGGuIZ4XDZ
	WPPpWNtfbFfdx4w6cvz4Jqr24LwRkcSponRSiOBiYp27+sKmYPZ+jJ6rWdeiM0aosXEtezkJJd
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201487885a.26.1797502159413;
        Thu, 17 Dec 2026 02:09:19 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201483885a.26.1797502158947;
        Thu, 17 Dec 2026 02:09:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:00 +0200
Subject: [PATCH v3 4/7] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261217-sm8150-display-card-v3-4-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCKYl3GKQvCdYtLCR3YZ4Uz6FOPo8HxrO2W
 c7+BzBBR5qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1fYSB/0es67vtOcHQGvqacL6JbuST5kYU0ffguMuqhc9ZeDcUGi10Qy/75qNXSjJXm64Rb9Yt7g
 eqRHeFy9rhnqcWqiNXj0FSPrOHrF7fpj2+WLb44fYbtQim8lu8XwA8bvPRvmFNkYcajQmKev4tq
 RpolwKR+g2jsA4zf8Vn8AXh5WYcEJWdwhsdkM03qDf3dzPHnQwiNF4kzkHcSbuAvL2asvREAiTi
 kZa4zfD3Hlr2jcH1HA9VpjL0P/JIurahUXo95NcCPIY43kdvy00jaVe2TfDiJqIFJ0k0Hh0nhrd
 K0EbCQoUf9F0kqSxzUALEyfe0oMV2wiKciJFwqOJWxTP6RgG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: USneGp5hevao6zsdx16S2P5VRH7F6iE8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX/xUmQhv6kCjx
 YMdkuZxWYlmvOfQt6/efYZLmOIV7vpPnDW8PK/RaCrGNJ0yI7P10RIZK2GHqXTSefjsN4ukgip4
 EL3fo330EpfzuUGvMjUQNEMdmjKXa5o=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23b4d0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX78KvXjgymQKx
 2AK0VDn0yi4ZcuvvuyPt/9WTo841eASmrIVpjrFnZNdetzGGF12KaRPLcxdGENJl4VoK3ih+fC6
 nRPdtPvLjWZVSN+G12nnOm6iWf+fEawl3j39VaULGmCVX85TI38z5I4EI3680cOoI2GJ4xU/QmS
 ObfIrMjeYH/jAg3w/2USm0579ckKyjNs/JqNlZfVg5mGmsfq9VjiJJ4qaAxJdAd313lGOTnM7as
 2ZdGnz/htmaSubfH7/Sa6VEPgeW5NeYNykrlodhiseNj5LvggVJAVbzR7SzRlOaRxyO6zxONlCq
 21VQl6X1ZULO77bavSERO+uV7hnsNWvJvx0dhxiOzlzc7mYP8SVm0NJsjf+fT1Y/DnGaS/mc5pA
 R7KcEz/pGHRnbtLtAcgJ5uo55ltmxZMpUyK5E82oEgrwZQPLTcVBOWTWeg78V9yOQMRRquAhAUv
 LQUrDqeBo6fhPOtcoWQ==
X-Proofpoint-ORIG-GUID: USneGp5hevao6zsdx16S2P5VRH7F6iE8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3

