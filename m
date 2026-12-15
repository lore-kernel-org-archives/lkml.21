Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336578;
	b=Qx2LwKJipeubPaYKj5JqCjp1lboOwXzjMyZdd1qcnjUc1x+JKviXLUdcT2Dw3zS4uObQ
	 +IGEvLQwQeG8KQ/aw2sy82WdpsBz+WNPUk+246WAHQdRg8cYPZOCddytNCNrbKrcbuvQ5
	 i2GiEEumoLvCZ5S9033Xw+kO9o/jTR7eyWQNhontv1xzeC/DmV7jVd0lb1H65GfOV/gGA
	 lTenvtf8bchVO2aOLgkuzOO1BhPvJkNIraUKfbLIP4AmPKdaK0nTfAEfoXRaP7YdWCsSk
	 4Azb+nRewBBNzckVLakgqBmdJsb+k+DsbJolOJpbjBxnn8+siXPWXoT3Ev0pIGnrSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3ykwK9luOOTMVlt8V1iVAC3ZdOIULIsG2YsHt6pnnl0=;
	b=EIG2BB2k5ruE/giWbYkGO+MGEJ6OlLEzSE/OHeWZ3DFzG8y8ec/Mkjm5xl7Rtbhp9OSJ
	 ZsEwYrz0ZoA51vv7IxMJ2l8jPTsSadzKBIpmDCVjW0xeaKAIM3EL0Dnn+bFbW14/ihwvp
	 f32Z8H9GOhAe/IrWKv5xNFhrk3oI8XA9DCa1V8Ml0cCNDbtRmb5EAgnrvq+HO1jBhgraK
	 B6twM/Ncx/D4fHjXSy0HGB3bh4aMyaWJ6eSoImCGWSB260CcTPZDJuFeKZTRvU2mbgr/4
	 6fF7FdqoDiKro53T4b1+5DK/MNCix6CLC+J1wk5ir5agLEd7FzoIYTtXbvIj7qpSP7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTcaRkgP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3nyxgI5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE245606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE245606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTcaRkgP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3nyxgI5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAIUZX144941
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3ykwK9luOOTMVlt8V1iVAC3ZdOIULIsG2YsHt6pnnl0=; b=YTcaRkgPCdPusnA9
	6cu1u64ABeUlIKqxc060EYoXVQ/371hg6zDcQEQDGY8YbSZBT3KCjx4vsc2Dahke
	2i0WD2VpLTnKO1mWuUdYwAiRZLhNzRHS1I5QQyeuQfbTlZ2mxqsNrwzkXwH2jEQq
	Gnunl9tF/34lpqHwvjy5aJL3PSL4AHD5Ih0qp4/x1Ut34s95zNUiwjCinRBHVmI9
	5Jscue8FeZWF1vswqq4k6zSF4nrMnTpIx6O1sRlGono82CMUVxbaoABvSQpUlMMC
	YNzSbnQIu91Y5dbmD+WVr1ttkStIDR2HcgoKfBoBic1H41ydPzfrYfSY6IVnHt2e
	3zgoFA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhtsa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:36 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso842925a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336576; x=1797941376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ykwK9luOOTMVlt8V1iVAC3ZdOIULIsG2YsHt6pnnl0=;
        b=W3nyxgI5LvSw7hz1YS25bzarEu+5QJZzVWzNgUnD5noYOYjaEPVeLJVYhsD9AIw4JE
         Joey94Q7Hw97MtCqKIWKiktePUzpxwHwQsu/rC7oaJKCfhVLUvL0r8Tq6SKzJIUXb216
         MohUzbbkRfY37+I5w4op6VqhVegtQs5llM4KcybjM+abmcuSBq9joHPPwnGyo1hVXHVf
         0Cm0I/iPDEXQZtP7VGLR3Ba+IvItQ1FNwxuTKBSV7zJp7PMOkRzX+GPHVVEq1Ba/a4VS
         J0edDWO0EgbJ8FS5weWNn6HjxJ9L1/pKwhlyQ/L6tjlzmb4wrGJU6zQV2NdiUbRssWj3
         zoWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336576; x=1797941376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ykwK9luOOTMVlt8V1iVAC3ZdOIULIsG2YsHt6pnnl0=;
        b=cI/mYJeWBH526P+n5qXEVT5TzwHNzUDwnMYejLn9UPWdSLcY55w8uyraJhexArMXX2
         HYcULe7DvB14249Cl1NiEe8FJesey9JXWyfdxW8gDS3UNUkQqUClTcP66lOBRjyo/Az9
         pvTTxg1FtIQxhmu+Q//NrSWvc3BD3NF0pN8vakDBpJBhn6uCrTh6q3R66vJVo1xyqWWE
         i4evPbl3C3qHmufzECVEUfz63pz+dICNgnbKU+mOFfCCgNk+f46FTXO9eypYStoM+R5e
         qcViRnZBim4Db93UXA7ASBl+FEwcTdLXeI1N5qB6F3+XutLlPzLxSMfQVly6S6LlEQ39
         Nx8Q==
X-Forwarded-Encrypted: i=1; AL+hErGXqqpIj0QgVY4aR/ddpCPIh+l8Yub6prBxe5riRDvUyHxoDwOx05G5Naz9VQ59tOh4CE8BzIm/SDYMgCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFltTyN9XtS79qEmsbn31f6987oiZNjodNmf2Vl4zJRWbYrbv0/
	Qew9aYhZqqSvANxnPShf80W9GPphWrI9v0NTgQ8RxyA2ij3TZrybmX2O++ndYw8smy1oP03jfWv
	NtaN/FYU+d6rsjJS2WPqSU1Ku64jbprwH8lZ+WZ4Zf23ENRbzJ7p03wnAOmaJFHP0iyo=
X-Gm-Gg: AZFdTZcYrKp/aMpl2O3koLcK7unN3yHUimLLFgKPfHnkNAfZECtgDnllxPCO14v2/8W
	WjWWYKHuOABSpDie0JZ5sTi6MQldA+5VRQ520eHchRq8FvvJ2VYArEpNIhVxa1WnGMW5+G/hbwv
	yX1rcLTWlRt3FD+9vYHQqB6MiYXUsGgcsvzmklXTP8ADWx1lx82dHy5h7QkS6L56tclAzHKGziI
	mHBPDB688xU29Cwt3+M/npJPR6bltfS90BU4G222xj/9FLEcXzspmduMcO4XaHmwWHsDMhN8Tbj
	M/FdECvP8d+ulV8NHQDdLRTYINnwps96CJhOmm7fvs7XyOTCxkWpGcxv977L5k+glGTiw03zb09
	gurk8ZJF1Cg6ktJ7cnjqYPGMsX10HVMJlzWW0kJe+Egh7JOoo9r4BDbKJsmZZHtVsxU16mE9Sfe
	0+oc0=
X-Received: by 2002:a17:90b:5544:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8e9ff41admr7574202a91.50.1797336575809;
        Tue, 15 Dec 2026 04:09:35 -0800 (PST)
X-Received: by 2002:a17:90b:5544:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8e9ff41admr7574162a91.50.1797336575303;
        Tue, 15 Dec 2026 04:09:35 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:34 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:54 +0530
Subject: [PATCH 7/9] arm64: dts: qcom: maili: Add camera MCLK pinctrl for
 Maili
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-7-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=1780;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=OOFJItyL1+cnNKh8PyKoGoTasFdrTtO5RmahruzdJM0=;
 b=9JZp88ftuZngefNgP1U2uBdmVnzPbMv3zPl9ceb/5MBsYQA2dZUXh85rsY8DEMDaEF/fIB5d/
 czoJdsAHfBZCPN6h/+V7/3eNiLqhlDomS64ZwWn5bUB/4aoIWG2bKRj
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: cE4iLly6MWIo9jFJqlyZgbf6s31vdtCY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX5h/5DrGWALDu
 5U7vbahlyW3FnvpdrS8/KFgwbo8e3JK1G3zrv39SptIIH8n0Hja/Cr9jGSGLLtJUMWoktQBrGSw
 f/nD22ZWfn9pFE8RKn/Ru9qBewSob5Ib8NfdlTFyMjBP6S/bkjDbC1x4qOQx5M9bOTdLGhQiSQr
 WsbJvZ7bprzTO7f//4G1Eu0PS6TOI1IhlA2Kkv4TgHU9kwQQmSVbkzFrjpIFHknAws2NZbRL/Ac
 bH9ittXmLgggJwFnZVay2EA6YgLYcPILhu1oMnGqz4arBwnB53A/tB1f8NtioYe+cUYt5y1G2+m
 vF6mTWO577JJM7JCdk3yb+0tlSazudCvVVsEAzqsNpzL4tiq3Ii1MlD/eqxeGM/B1Ad/Kf++G6j
 49sgfgykOYPYRdbVSOPiLDhM9ZxVAbjt4h42PnUgehR08I+ODgyW2vzBcoPTHxfYH5y+NZqELX4
 QO0iM82+ZZRdNNy9/gg==
X-Proofpoint-ORIG-GUID: cE4iLly6MWIo9jFJqlyZgbf6s31vdtCY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX/tugdKyOyLOb
 FEJv18k4UltBiG3Tg7bQ6ElB9EbuVxQXNQ08IfDgmHol/nVn8U/Le1qf5zLlj4ZQOwq/V+3I2to
 V+ZUdoAYXMeRK2aql2hLwTzCdvUIbrQ=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b212e00 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=IHoe2CqtIN6RXqwRSgsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

Define pinctrl definitions to enable camera master clocks on Maili.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 43 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index e8c2871fc2a4b34ee1bb000d5f8f6d683b9b3568..9d504e089ea503e22a93570cba0ef7cd187c4992 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -5487,6 +5487,48 @@ clkreq-n-pins {
 				};
 			};
 
+			mclk0_default: mclk0-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk1_default: mclk1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk2_default: mclk2-default-state {
+				pins = "gpio91";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk3_default: mclk3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk4_default: mclk4-default-state {
+				pins = "gpio93";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			mclk5_default: mclk5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
 			qup_uart22_rx: qup-uart22-rx-state {
 				pins = "gpio98";
 				function = "qup4_se3_l3";
@@ -5680,7 +5722,6 @@ qup_spi0_cs: qup-spi0-cs-state {
 				drive-strength = <6>;
 				bias-disable;
 			};
-
 		};
 
 		sram@14680000 {

-- 
2.34.1

