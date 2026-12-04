Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370843;
	b=NYug3+g6o3w37PYMcblEzoXx9mBX9SGRRIZk6KUkFUjPL+fZybc3QAnkZCpjGVYxwoLO
	 cI63vzQCqKej7RxuTl6Jbph/2uN32yClad6eCHYZUsowA455e/xIg2X7gUnxPQygTajl2
	 jPIlntTQoHtq9N/iumu0AQeodHdR6XMiOxQLQz5X+4mSJVvX67OM+eLWwF9BT4WzOOqxx
	 QpPfPo4LmJg0qbMJHvmgMicKoW/JNH0RDhvIR5QB2hEsRsvOOhTOdP4yKRInRZN7hqKnZ
	 v6JJO17e2jea2dNGZQ7kTMvEjW/XigwEYvzGyDSXWJPpYVZXeVAbHosQ4ch/IkoCbnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
	b=x7/+tSGemleBpg5Ars9NkGjDg7iDV2In2atTNXpBZFoPRzVh1RVSyixhJkF3/wqov19S
	 PAHfxwAj2dCsrd+jYTDuX2cs6YhLIyEZ141lUHi+JxBWhOKMYeydUxjoVYaqmBQ9WJ+uM
	 nSKK/URsjkD/70l7qDW9S1vKQkjScLFacmuISWGqVzz273HeiN7HYqnn1jRzsvaTNjkWX
	 xV/zFikCxYP2JoCCVTEeZWB9rCo7hxR/9us4eUyMV5gGWNeHuMiqAbxTmiam1Ed8O+wgv
	 9Eu/aCMygLukW194ztcpwF0fWS7DVRsIid1SdTHaUa85dqo/M3PyVgf1f0KmTk3oAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F208606A6A4
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F208606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Ge8r2348374
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 07:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nqk1AK56p7W
	yvSp3guswzCwGFAIGdiseRsn0GuJ3gng=; b=PwxXB2dfeYFPSLWHZ3pTBe+myD8
	E71khtht6BJh8cIOeHZE7Lah5DfrOrtkX9caetxS307zMB54cp/+Rd3AxcryLPEb
	Usqz2V/Ncx7/R0B98/4qHonebiifwyEjLF/NsXW62mirLyiUdnjW5Vz0TPxp+OMC
	0Ep7YCWDdDHAa0nZ2YkjeLM7bi7pKTA6CXKR/PdGziYLzn7DdS1jsWr/It2QJ+v9
	gr3s/+TiWjOm6agO72VgwAqzLqPOX8IBvhbM0fM/WHPxNNqhJ/ndpFp7NQJGHnQj
	bIqgDkiX5pnTbm7gWh56GvtW/g/EXcnBku7sNYuX/+62fLnWb8UJX8vkMIA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uge4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:54:01 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99c47fe8cacso470886241.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370841; x=1796975641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=Hy7tNo2MWCike+2PIASvu/y+5jMMgxlj3tA2y3pUoA+SWNK5WbRFNtwN6CHEOSdfgl
         7y1A0kSE6ThjlmHVKk5UrjxIXVGeTwLcWjn0YHCnRpQPQ96R0ZyLXkVfsWEkEbZaNazy
         1j/mVDu3bnsJkFnMFbIhAg/UMSGCJwHN8j7lMQh590zn+FZRDpntTAomK45oPwxV4vBx
         XdJ/lt2IjQ9e6tBRGMNHJGnIs4JuJ6dqE1rXi7VP92mkj5gmvfvoMA6gbhSfIj470Xzc
         ErVD8uFNvwptLQqs/n/tHTLB5dJwn6/vdXR954L15gh2w4D7Nih7+jamhTZrbypJEHO1
         bsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370841; x=1796975641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=uTOE9jQa7ppN0qMbN4XUzwe4H1MWt5wWRS1TqZsjf2kx3p0YwPVwfLaHIwUSuRPhsM
         Ipas7br+8RJfeLJ5j+fYBnVPAb7OAtNc6+vxMGsychcHEzKYgWg0POUnGnWOs5cRLQEJ
         Kf3W4A1HYJkP4VHq77wlzcZdstmjBdoEtYDi/kTYweXaqc/TZejbIxioL8NEvmBlw7fH
         YhiRefftYFn4tia/RGKzfFEwexSoRLK/sdloyJQhc5ezu5Geo0DJRG0MW8tauXbgk1pM
         jcNqyxFRZ2MP+PdYH7pHgaIAbCR7tfsas9kmx8IO3ujsNVwY/pCKmc3bGqzdktMXhWCM
         YCmQ==
X-Forwarded-Encrypted: i=1; AL+hErFM74GcoA0RmxSJAjCmZhsm4b3CoV+1RxR8eI+SPje0r1nsVDYuSng5EArMistrqRA7uXIB8geFuwpQnfI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UhM+3cf15E+OxpxoKX8z0F3a4gLllzFKjQf6At2s4exoZKEtT
	xngyOtA8q5MpQEma2CDi6HFcQnUnR8uigkA9PUPssUZm3nmRgjpVRnYpsHCYIItj3/xDxieFS0N
	1AXbNKJ6vC3b2ExMz0WB8EpAcwZW2+Us/N1Wu7oGUiKHMRXmwPpGlA/VyHCTWmD795wU=
X-Gm-Gg: AZFdTZcNi+wtQ8/WgprCPAsQlvsAZEUizjCfOHUar+NdSQSCUJGs51zGk0giWeCeTFt
	2dAQXtAA0yUwsMNgGtfCETbXjsLM5Fp1b+wKNdg9QWb6oy4M6kaQJbr3I9WNDJWt8CArj2NuFUJ
	yd8T2Xfi8vwoVsqcLH4BrGOhQHzl+4TRvIssZUg0D/q4T34c6gLyK6tQ9nCS5Uqabhv7CyzR7gj
	1dyp5BlOW8NqvpE/BIhNoAl8dAQ3VOVxmQ9X0N7IPgJVLwEPVtHYElVq2kFy7T5FD3a9zZAKboX
	naBZSDef3eYkOBdLnUZy9anzdl3YZ06BnReN1BGEQzkAjxsnvx0jP0AELAdfvss8NkKyjbFnO2W
	2zRkKhSTd+MolbyIi1oIDewqyMK8HtuSVmd3F5A/5DrKJK45QDzFG8DamO1kWwm6UpjxjJGh+
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838504137.26.1796370840970;
        Thu, 03 Dec 2026 23:54:00 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838494137.26.1796370840556;
        Thu, 03 Dec 2026 23:54:00 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:59 -0800 (PST)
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
Subject: [PATCH v2 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:37 +0200
Message-Id: <20261204075339.4077387-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ATnAR2NGi9M6-zeMSU_bMItIOy2n4MaO
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b127199 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX7GgGGwZ0EW6A
 80DOw2OeFJDqYIn+guSxiKABvHBro0XEMi8aYoirCLnjxzB1bt9n5Xp2XkyGg8Www5Q2zv/QPvY
 Sa3SLdntE0mioe67Q2V4v7jAtBgBfOC5Oi4XOyaCFpeiPgtfIXtAImDP2MzaZ20lltSf/FOZAca
 usA+AKtiXe6o1dvU5vuHrcPRo+htpqGVGJaes/okVlicMiAEPS+RmYcem4AY/yBU3figiN63Luo
 rfjSRmQDz/xVaMgmLS8ZENR/4YTH3dM7Oqn1WXeSKB/9/RfiderHSthNWC9PNd0SNI/u3rKoFg3
 fQuHjHx3N3fhpUgfUrzfs/ZTGlDzS7t9wP87Ltdv2CzQbD6afkZfW3ymiSW/p3bzlmv/PLSBzc4
 FIcpbeD/q69AQDI50i1JPIUMEAbliZGbkuWvlVv7wEx7mPx8lQmvId6sI7uqA7HKGpM6MrU5BgV
 8Z6gHsduqOGMEAJ99Wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX5xOZjyKkmu0u
 o/W2MBaXkwSbaEI+zznC/KcIaZLcF+gohCFFT+eIBhEg+Tfq8NjrjcucbZgWrvmkUVjz8wDJ4Y/
 VTt/SDOBUVCwb5LUr87XG2L3m/QgHIg=
X-Proofpoint-GUID: ATnAR2NGi9M6-zeMSU_bMItIOy2n4MaO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..a8ed6d9847b1 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,56 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			cam_icc_opp_table: opp-table {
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
2.34.1

