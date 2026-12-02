Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222553;
	b=HaY6q6Usv23tu0u2AaMBUikH97kzSsXgGKwstx2l9Q27TGHT2rNbB3C1RCil5fRkj7i9
	 bYQxPpdjNrGqI/Mgk0Y9oCheGGVopQpUcAYjv4pzZdPyXr5hJENrlUvzkTRKm8t9Hzb0S
	 lymbXsiF7kZjpOSGW7SRVI0IM/NbPd30gLR7hJtjkdGPCRtPdFqcM3gjkjpGzo4L7GZOH
	 BYs/S8BIzxwzcVet7+MX5lY1ZAH5upfElhEl9umoUXovJKvMzltyCAjkNsWy2S0vDiQbB
	 LHBHRa4EvCPBck9QyKZxW2aJAVYsI0gR1Fa23XjLMpzHOgjK8fS9KGb0PSZ3X07lx2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
	b=orcD1i42TvqZZMd29DaCHLUL8EpOQQ7+ZLk6uQg/amAGQ25kXTEL+aBirj14OsubaMVe
	 FrfiL5j4WQiJsNv0QPVhgxuQQdLgCKy6FUpv/OTumfoRhV1zrwN1W8mWEQl0NtNsYTYwq
	 SSJwbZhxmoy0aFizOQ2zh5vcJNnQCbRQA9ma/xvcAgP+6FclYawQg6nJRdjS1gsXti9JO
	 3r0L30BjpN1OeVgxNYp/VV+9uxCI+xX6pmLu5Zhgidcrh0s+ilB2Po1RUZq9zk+C+AaoO
	 ptR16x3q699HC6E7LjT/WwYMncADxCYw5v+P1QGSG5uZ0qsz3EEdVMI3JbpQGdKLXUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B58VC6cb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WL/DoY0b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403C4606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403C4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B58VC6cb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WL/DoY0b
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQFae1708440
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=; b=B58VC6cbIpK4G9Xu
	EoJkjBxcCbNMrmJlT3N69tE2Xtg6neQJB2ckr6hbw5zULsZYpd2aStlQx3M8Ge9Y
	cl1yBVxwGfj94n+cLA+0W9xTAP21BR9rYgg3IifaCBnCn6+nYCxlHRetrgmYkOCH
	58f4R0pawipR7DgjZCq24EpgLymC5ojNbHLS8pvp9/3HxblX2QxDmCUy9w/OdNTx
	sm+jO/zhwPIN77oJ1GkBl9cEt9Y3oQE2Y78aiW1xpV2fvThicbWAeOiLBSe3oG8E
	Aj3nS7xDPnD6lj3V5r/MwggfSJqsDMWQfiqzz8OUAASpUeJb9KMF4HWlueMJNZlu
	R6s/zA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamykg5em-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:42:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso15428224eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222551; x=1796827351; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
        b=WL/DoY0bXesDIS9MQYJb2nXQ2uRss58ok61MSd2uK9zexDPQS0nFfzbwHqhbfe8l3h
         NTAnhLAYKFl+CyPwWGSjjTj2N2NcL1plqWBbd3B84yPtCsyvRhJKCED6J2Of5/I8ko/m
         hTG3exZz7tF5qmqoPI96fQf/lA4SbZBY4MxRheptQM88cpUgq9RDexRUEfDPsA0INwfZ
         VnkMXK68/2Bv89OnA+eY7Wi/nPcoSlKDMwesPUzSnIZxmuiRoB4lPl3GPMJNSdkWlb4v
         ZoBiRIvyvuHH2pqvYLfeqOpt8qEkjHKxZH58rYXS6lfDX1WlRwp65Jj8uQ7kMMfwAeIV
         Isgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222551; x=1796827351;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
        b=gtQ98rSMv3j+6bKmlzoO/PR/GVbbUq42HfYqjXEANHuacKRprfyt7efYaSgo5Zl23O
         7eYPEfUT3UgjHO08w8QenygEDRN+2EXu1KolXp+iTs8tOuXRelEfnm4HvAfZJhO0tJB3
         U7kZ5gfMutvSH0KDusIvXifP2Vht9K6MsEmZ3xd4HBKo7ZL635ik9zFoXKl5LUhH1y2Z
         jowe3huwuFsF0lPyk8O/0DB9j3KO2WOJld9eGa91mEXnee8l7A5qfwKH418HW0D/DoDJ
         dQxltmwJUI+IOpJCSBYUkIIopzLpGIzUPnmUN/0MfqW/C1xVie3qJwLl3o6HQwn8gbmA
         yjAw==
X-Forwarded-Encrypted: i=1; AL+hErHq2iJZuQjmeO230edMuQIIp+8AMw/GHy40vWG29Kna/uoyGXm3/PqakAtikhwJ9hDsVjjYoRUq3f4Wkao=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uZFL7WCZuAAWZBVzsWgbO/KqwIUlcXMYwBS3KO2ZGUvdasSKV
	HS6nC0ysjqiINtPiisekKAPBohBI2r9kFjFcrXdw4WTmzM0/3Nbv1PJ8Ocgy3m5+peANCc+1p4N
	KD08W6KSOSA4xSEtAminBqcCSDLjPYRqZdoVtxfH5p2yNXDv5Bu5GgBf9mDP0O2OfD38=
X-Gm-Gg: AZFdTZf5YZ+zjiIYvEJQnLtMTvORfGjLJ6MUvREuyisXH9nR25ATeg4Ew4TxMmWoUws
	BDLnJTCz3Xcr9JTnTSmi5uofdK/ZxjZgbkl4KzSdnilPh/QWEfTCPEoTO2XYjxiOgdvADS1jE+/
	rMKz/J9tRU16fw10x8IxsskmvWGpbRIlwtZNft2JdeT3tKhp9xbe3ULPWomy2fwfbchH9GiFFdh
	Iq3rn1DaaEOxrOkPqCQV7J6TPVf/3d2zR2RxzbW6LRYKPOnL0UhjN5Gols1NdL8Y9uKXKmptTxA
	VxYvFI2YNgTZvv97g8Vm/27+LizWbPfBQ/p9VAVkfrjxTXCXM8/1U1UW5jznyFZ4bWCIb/jeLB9
	OsRDHSlv5+LF0YOuKxhK385RStbWTzaPfaBi6HUIQEDoy6pjMeItEAFSGoFB9KMIk0LxgRLtEzT
	r+OqCjvzVAqTgoL+IsXWodwtDxTq1TVAbRpDvrLPlc92EuybQ2VehuV5vcWsU=
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr28221652eec.40.1796222551148;
        Wed, 02 Dec 2026 06:42:31 -0800 (PST)
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr28221626eec.40.1796222550610;
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 06:42:24 -0800
Subject: [PATCH v26 3/4] arm64: dts: qcom: kaanapali: Add camera MCLK
 pinctrl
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
Message-Id: <20261202-kaanapali-camss-v26-3-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
X-Mailer: b4 0.16.1-dev-17221
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX6dW1pnoM3FEJ
 Nhp/DQv5bRdln2ki0yifS8T6e73RR5NqzeShfRO2hcwuE+RAix30u6rWWSbQ5lACG/bR1kbG5PS
 PsrxjXXqAGvt5OZ+itZP6udqYeEV6io=
X-Proofpoint-ORIG-GUID: 3cCT6qxMNTOkAyjBcnCYWogck4rF87nG
X-Authority-Analysis: v=2.4 cv=R7WWitRX c=1 sm=1 tr=0 ts=6b102e58 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=4Dwyees-64n8yO_2jeYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX+ju9vWkyaOBv
 h2IX5IoRtug9VbsaLEmUegzQV02aai5I9OdlT1H5EK6i3s/ZOZat3g0yv8ZNYrPuiZUFAHFHjh/
 RqoEw4XaLqwc4YN6wmD99URPMiPGezzadJz7vo/WYkU6ZvDkQXYT+eBplnbqNJ0rqke/0fXb5rD
 8OXUoybKBpny0pLQGnuMY/SgWpzCUuT2TkOQxvsarrut3s8YLYD9OFLFJsNbsZE4x1IAwXy26dp
 HzNX6eLcBCzE2Cps9iqaVZdkz+kq7ELCCkjeqYu2X6aafbniWQl91my2iUgTL54bo8y0eZUOuv+
 MNiJwz2uN4EtX7NuQSUat4azBSdvReJx8gLDNdNML7uw0vMG5WO3e4/y00Q5B/fQe/R+ztjqTta
 gvMlc/ldFOjEssZFO9i+9oEJ1QJ2AEKPBtwOkxzTs6Y6jD75ioNoIvklSW6eo65+vv0FHwkiAMV
 yvf34CRirMsmBtIctug==
X-Proofpoint-GUID: 3cCT6qxMNTOkAyjBcnCYWogck4rF87nG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

Add TLMM pinctrl states for the camera master clock GPIOs on Kaanapali so
camera sensor nodes can select the proper MCLK pin functions when enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 56 +++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 382939c33915..a9f63bf6ce42 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4663,6 +4663,62 @@ tlmm: pinctrl@f100000 {
 			#interrupt-cells = <2>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio89";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio91";
+				function = "cam_asc_mclk2";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio93";
+				function = "cam_asc_mclk4";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk5_default: cam-mclk5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk6_default: cam-mclk6-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk7_default: cam-mclk7-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_i2c0_default: cci0-i2c0-default-state {
 				scl-pins {
 					pins = "gpio110";

-- 
2.34.1

