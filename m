Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341713;
	b=cPrXhyEfrN6NTCrowe4SCI9T+8JyHLbKTgIeDkywECMlKQwPR3oJpvQzzXRqVzgYKlrW
	 JdjbAIsdgQgRJdHAVxpbj0oMK+w/0+3U2Ln0rwV48ggEF34fPc1qpznk4YmNIi4qxOLyO
	 fJJiu1L6xVI9VPLyLWqR1pX3UrQDCIdNzQlCO4OQ469TUbhxG/A95JjU2RFrd9bsKv8LD
	 kzYclVpA0gc+Tz5nibucUspxJGsMtYIOwhfNknop1pcGE5tMhSaAEpfg5sa+6EJq9m2lR
	 jYamSltBkqiRRMuYjqIUgt1RpdKxQp5/SHi9V5oSZmRS4JsvICClOLsJBL0Eh8m4Yzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
	b=Jic2rIqDGC3LvTucH3eCJEpZln9U6WPPXO2TXoR9QDierUuseIhOeBFZkmkaxVLCJ5bb
	 hp9FH5ppCWYXRX5SEI8nKHJ8U+5wb8A6uBSXE8+9Q/jnoql7r7XgwcKYM8i68xA6nvpS6
	 kVLxpfgCrQjZxdi6RUx84Y4pIQn78UmsotInXq+y9TYwET6+zZTEPtqJILWT9/WAytqK8
	 +VW5ibw6Y96c2XXXR1CA2SYJN7u39DMY9cvYkcuNTGUaLQvaRpoeWkH4G03vOUBjbpULS
	 QGEzcPCK1xP5TbBQjFsGemSaZN8UNGvxvxAVosv5TiCB+oozH3NaHK41mLbTh9mwLig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="izD/SSgh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7210606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7210606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=izD/SSgh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD25BR2573090
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=; b=gVNIUfySpWLJd3Xu
	Daxp3cIsN9kiMzx+XRTf5/bfKqxBXy+0z/bhh0BT0wovIZ/CBw4q6Fcabi8+NT5E
	t17Ylne2ti3cKNiTIWyTIuHBf+sAiTLpA3KR9VGApDrwmF3wzIGu03nXUcbp//8X
	eG4micm9Nl6okO3GgjkTIof+46YmF3yZsIMwxNpRqwZwIi3qiy87NAMHhn27A+tU
	eC+dOtkt0RXvrS18pVt7MWuRbQgD7M5pwXAT3y4rhqFiqt4GtG9O6e91aLKm35TG
	sPX14CNt0ONhMrp9NA+Z99FFvAU/wYAx3lAL9r+knz/cUMepjaCblDrz/f+HyG67
	Tn6q1g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy425dd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:35:11 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso695964b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341711; x=1797946511; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
        b=izD/SSghPUcBKzzCkLRuO52UcmSFJfvy7GkaeEJOokAG4dAuOKYcGjJoahpl71i+Ee
         cufrjEloUeM9qjigBCgHwtMaXmMTk7rRAou7hAS62W6aRwfiuhOTvjXkmBhQLtm2yFnA
         n6x17oJPwXG8J1jzvCDt6TAMGpaRZmCyrbownlwUGhjnbH/d1PvgudrytesnZF/QjTWy
         Oc9DeKlzitWVYWaslOkJAyzCWCQhzjc3cwM5WuSPVglfLWCfwJBWC9fsU1sBeOojsFw8
         Ku3LDGuGjKJnLzKOQ7m4sbFbfj7HgbvM1zYgOeX6mScnH5IuKoZCs/oiL6K6nVAjgV32
         lhxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341711; x=1797946511;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
        b=XulFoCWyn8rYrP5O3g5Cfco6Zdql5F4KqrbrpI6dKep6qvcj3mbSdX6Ws0xxwzrFh4
         a/dobZKWRMZf9XUEbBNcYHn9DwZr0qmqLupi8ATA8Bjnf3gwaOSZ4ruI0eu/yjNDaI6c
         +O9BXLb8izbJui8UpwTFotk5uXJtZGVNWx3sSiZv+qiYSN202tOpVP8cq3CpPJJyvklh
         ak9AgQlFgltzffSLYeTEa3PetzfcnaOYDIM1qOMlPIoJXkkcMGkRczVv4qxWe/N9Y+2v
         siWCYHV6atDfhCdtzS9+LS0sW9l7jAvLRNQg1wyADbBeEnjELq9zKuP4zV7twG7f+kxw
         mcQQ==
X-Forwarded-Encrypted: i=1; AL+hErHxSmIdYk6ffw4JHZ5YKgX4Q7uGPeGg2Mto+NByLLMKCDX/Davwz9uC5BDYaIv+rkFYrJFDnh38aoFEc9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn4VEfCbTnFJjSUSThj48gj814BMFlOKVJ03LF1oD3+4DY/HgB
	Bg6sYXJSeMQ8Mof+SPfLPSEzTcVFPQgzBJwnoDj02R8AM1dChfah/cYO2JNGzfzJ/UfCS1LnM7A
	NgH7Yoci1Lay0n3ccBTPqcJY2hLsyp48Qr07M/FdrQPgRJtH2j3QHlXOE9sKiHXHuSZc=
X-Gm-Gg: AZFdTZdUW6r3bdy+zJuCrk8wKUKEPMF1J6NgRE2Ih6PWfgkGoS5+WrhuUlYQ1j2gPHX
	84E8JYH0NvTHPR9j3sCNvvi9q8lZVfn+k51Rb6m5X5MhYHToiZtsulgJaZE1n3h/uH6fyrvAqBq
	EmSIUM1Vg+FashorwjevO9VMIkQFKCZ5twtD9JJWaBaA3rTh6awh7yf4jn15oL3lFKD8YEAj7gt
	yTjWl3ZfeE+Gor0seFiHBEjMQhVK+GXsBE4zkIlDEWHzum8pesz+SVSa48BrEXyM3/5APsTvDa8
	P2erGrnXtBDA+AjU037YP6T5SvuF9Jorg9/Xemu6//ZukvmJ13e3Sz0gOMXKDiWRzVIG1ok7d1n
	/JvTVNhM24lWK7/qsDvfKhbT7X/l26IDqtz2s9BQsmlm2YCRbUKYwYc3fEpPJyMCmSASlx2MAuQ
	==
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8ef4f400175mr1722054b3a.30.1797341711302;
        Tue, 15 Dec 2026 05:35:11 -0800 (PST)
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8ef4f400175mr1722019b3a.30.1797341710829;
        Tue, 15 Dec 2026 05:35:10 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:35:10 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:42 +0530
Subject: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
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
Message-Id: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=755;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=DqoqClNEm1hXXElUAcz3ciRakq0kWX/3CTRWLMvr7c8=;
 b=uIfQ9mTkLpf5Iw2gbOOBdqGk24ZcWlEjm/7fW6LQdf6Mm2M5XoCIYpyaJ39cB3tr6hViSfNUy
 2iMG4+lUOuoBWH+mUsM/LmihnIJFxViqhraj1817Jj0zZgIXG7RXG7R
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b214210 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=bOBbJXBpTyr2JeYZIkIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: ZQVSRYXB9U05e11jM7b_qz3-_aa9qkii
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX2U76akylFpPo
 db4u2L0j3JLv0bbWVyHwAnSw8Rs5PNqW+51qv/5Qn6H0BPntm8D+3h2A1fvJTHjJK2g4SM4YxlZ
 5Nidg0ALzW1oBoyWVvW7saSJZ+6S+jyWhcN3D4wI8c/o9r07zwg9GYHyFgqV9NVcJ37HL3uOx+u
 2Va8UmRi8DdUnYKwVXEO92thaV2sKol4yT1uFnTjvQQIfGnzlUQOofTOw1hhrXOTVin6PQY6HsR
 Tx1KLYc8wrOcdI+T4qW0cgKs7K4diA+LK90Pp8XwkaLeOP2OglowN1/Sfm4UhvylZhOUazGQxyf
 lx3t2n4HpvpqcMliLBJnbPTmujYnIA1NUO2SwlV60uHrEqiLVskksZ4C7TTGGnrjmXAFN0GbBFO
 hN9tc7W7cVrmdKbios7t50xLF7fFl/ZNX/rEvvUDnEH7Yh7NepbFRnUQ/ElBXuv2mzYGF6P53LX
 rwDBNQw75n3wW6jYDAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwKoUZZ0XyYYf
 SOIhYxmdevJuQ/Q7+0K7hFLUFjkG9SaRB/LjOPVJGelk3/Yqi0frykECSghMb0HhMC4m4a626Jd
 xuWsh8elE0c8Z/NtC6aTX/E6dR+rvEc=
X-Proofpoint-GUID: ZQVSRYXB9U05e11jM7b_qz3-_aa9qkii
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Add the secure firmware name property and enable GPU support on
Maili MTP device.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..411873efdb53 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -805,6 +805,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/maili/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

