Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341654;
	b=TjF72zY+NsMQxX0Ht9qhHhNbciekhts/5bTfia6y4yxFJVdc4cWuHaOIELym5KEptqkI
	 5uzdaAsfSXLmJWLdVCOjjzaD2BKySCVGmqpmb8B2zBnzy/Aj7shy+R2bvzdbj7tZLiQrw
	 VPuBcqrbOrhvpmh+MP9dp6KJVdD3cC/7vcllZJDh12r5gTwA9e5vjZ76ujlJHW7wJqxiW
	 Nv7qVU0Ub3TUkffeBdSYbuieRO5H0S0m1VCQ8QfBZ4NbhTd2+MjzwQxH46MB4XtReziYC
	 AM4643N6YFnJ18VuX/b6BrdMVzHyyfx92yBqWcYT0jIhECRqVrmVmklyhY0JwX3Fdvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
	b=ZukS3B/vD2V4JrP4bDwZ28Sqry3WXcRbYlbwXxfyRWTfazR8CFA7jkHJrbMXTpJm4X1Y
	 kpq/OFRRBnf+QQ53rjFAkuufaTnkM7efRRNwg7el1pJFjevPFwxlUV16yjHVQRYPry7rw
	 aDvO/sS/Cz8JU85kgbxOifTJ4LYLvkNAT3tmukoVj57JIoJUTWTprZDLDOW6KnXKGLMVJ
	 M5OVkW4tmA955dHYqYGFextXGuzy1WNI2q174UiHs5LzZ8OTgOz4SJJycxDneAOKLWVYO
	 TEgSL1hTg9/pGwY3ua0CT8nTBbzS0XGldA81UxGSU0PR944ZFF1Xm5WAtIup+b2FKpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VHuFH9Th;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjYDgB1d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD88606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VHuFH9Th;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjYDgB1d
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15CQ3191582
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=; b=VHuFH9Thh+4KVMf7
	rBzVCHzuzeZ6DZ2hBmY0FruSXnVF/VIrvajymV6iL3F9whMDK8su28OnVN1Ej6On
	ZFHOm4VhYzuEAacWyeBz6AimvpXtYC2KWxUIcog02mnr52THwWLEu95FnDFmIW48
	2/llqNG9SqNCvD6r6tzu3qNZ+VKGpAHe88JMc1J93ToAP+C9GcEWKWxSP2bOW6bW
	uCOSp1ghlFNoIEWea7N4vpj1m14g8haWoXMaQOGvl7D7i1SMuh8byO/Lt7iOG6xu
	1pk7HfNoeOZ/D06xws+K8KXISARa3LMM4h38T8jMU87bCnMNLud2MjCRjZD4eQse
	XEoF2g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1ktv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:34:12 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso813884b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341652; x=1797946452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
        b=SjYDgB1dDgXx5qXrMh6A4H+bp2KQaCubJWAWWBfLANPhGsaIvkp4HK4VXVEJSadUKL
         2PZq/AfSB0qH9nJ1+NsAcRkg/wlAoJ3e5wXzG4XfOel4B0cmMJrJps7O+XJzTEsCPpMX
         fLqtgz5+qBFBNxl7JP37wxTOKavTJUaUBmg9QTRVDcxil3BSOIvvZEDSZclegU9h3GfZ
         6m3flgUtPZAkxdvN0caaci6z+Nfa1MPFlhFl2AXkGLpARlS8miOOTbQoNMOM3uru+Mn3
         idAXDJm7lH9XWoRAcLnd1H2ftMs4/2rnm6JoFIMd0Ac2sK3Ugrb1mZXmGxNZuDEFeo7m
         QD8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341652; x=1797946452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
        b=epcueTsRIBGO+FeKAXZK7r5T0IIrJkSAuoLuhS0zpNH8GYrTugFBT/nK97OtRl3b/8
         CWpEtKJVH0mRezQckJ/KefvDZVgu1OnC/b8ZjfQBWsbVvXHDO87EyIdHXND7nchFTpQ4
         +lonhTfuk7QjR/VHCBoKcG0M+u6clLkAhAFpz1AoGNNW9p148fQlo32vGdkhi4lJQyAl
         ZZ+aci6ST6VbhXs9LXkpRW4DTIgawWQGle1v5+ooGKjSHoNjp/qthLVmqw1oY7oZthYr
         O3uDkKGLpGdyans/41CdJtIkQ95wcj9NNrX/c4LXeNAOHH2s7O2eoxG/tTNtlZx2MVgt
         W7DQ==
X-Forwarded-Encrypted: i=1; AL+hErHJi2YRnuYf+PFe1lIiYafZfMBaYqzuAb1iyYPnFQ5BzAn1Mk/eqavb30hrSVI3Boixyf2QAbNFVrtG8Vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSmCbWMmOGEozQsOd98/EDNquuJDNdARj4YSgrhLnoDVkDFh55
	u5SOjwM7odBTcIJN5ZoJv5tj/otp9zYqVX/FFvAfuPv2Th74Py0D146N9xyJF/YHW/wq5khST+H
	T0Iv+0MWFquqMHybNI7QGWCzfSocC532NLQn76bTmpHBddV9GQ+bkchIJg1/JZiVnwCI=
X-Gm-Gg: AZFdTZfJbrjHMsauaiEGD5gReW6gHenL/goqqQizVXDW4y/s2tO5+rXDS4N/S7ranGH
	CST2bjgWB0NZo7hWDNweY8njOUxAqn1KsDx2elCA95a+nJiCD27oZyJGl1ELYAp2xe/eW10SNUx
	rnhumtwTFi49aBnGXAWG0HC/Qet6ERYnlZowz+lqtIpUQLTnCLECZlpku7Ajzhi9sG6R44SfFIL
	EEWqpvV+XjMVktpyXP6pgYNcXs/FUwiwUk9d7BQphyu1N4MjZYe6KmzcAtjHpeXNDTI9p8MiVyb
	3qbegFWHpnyaF+hF53SvYgrpRt3KJL52XjE5nvvZx7mhRO/5wjy/2RH9vqhNoMrifEPHc/Uhc9j
	5xHKqukh/19zg1pqOy7rv7jmuQOx6u+5udkaXraK7sxh2pCLM3F0ipaZIzI4z7BKPTEXEriNruA
	==
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id d2e1a72fcca58-8e9e9fed0e8mr7971416b3a.9.1797341652129;
        Tue, 15 Dec 2026 05:34:12 -0800 (PST)
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id d2e1a72fcca58-8e9e9fed0e8mr7971390b3a.9.1797341651623;
        Tue, 15 Dec 2026 05:34:11 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:11 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:36 +0530
Subject: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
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
Message-Id: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=987;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=2FkErxXNvLYmbnmG1xzvOM24ZvVQ0EZang6LSoisC1Q=;
 b=tCzeCKAWO9yCG4zHhtjVkIzQFDldbZHdEoLkrAbYSDH+KZleHpejhM9TbpANBAVxditsmAvfj
 GTCptJAbP6ICE07RJ/NsF+ir1+GfiVh7bd+sivvITW2SmDI6/Qr3PBR
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/A45i04HE0zZ
 +cBq2hnK7Uz58AKDbBP5Lmbua90/CVkuA4OH+84OU2LAMoDEaoPa9MMoA7t4mNLvvKXiplpJKTb
 tKCbkjXLP6PD8NVElhrLAB1D5/h3/kE=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2141d4 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=yzhGY2rg-l12nYeGKzsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: xMNnJmX_5C_N6vuStB3TUOGqvdkEpOpN
X-Proofpoint-GUID: xMNnJmX_5C_N6vuStB3TUOGqvdkEpOpN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXz20txp2odaSk
 Ka7OiXq1DKLICBxF/X4C89Cka82WfU+unGLFikiPTJu8SS+5C7kW0/FAZky+bvfNbSLMgrLS0gy
 w30oTRc1XjvIh4asZv1o+6ijlMqUiMp2dlR+IekXBwJgsfq6tLvLXtooZj3W0kFSafNKZzelwvq
 SzckVOKEPHqjYKJCbcHL67pqlP351McE4MupRFpUSPCmv15v1/goIOMvatfI5cNY0VpJDn7Z6p0
 b8/n1Jp7e0dPcYYihWG36FwWZCZqbxb/e6RklPhaezZrsZ3xx0rXHveH0Wiy7G/Cpll8NQWpeSw
 EtWCZBRJksF+7PYvjfrp2t/X/2N60xAitWaoHBHv+4iLjpvfHyM2KpQgTN3FFlfhXEbgITeFLs7
 xMgtie7JTetRVC8aSgn7kjxGHgkQH/KK+3B5GbaOT/ek+B1Z9PhwgF8dDN39e3x+IOffjuRE/eG
 ipJCTQyMxxkAZEf7UVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
Kaanapali fallback compatible so the node is bound only by the
Hawi-specific driver descriptor.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..8d594920c14b 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3619,8 +3619,7 @@ tcsrcc: clock-controller@3b13040 {
 		};
 
 		gxclkctl: clock-controller@3d64000 {
-			compatible = "qcom,hawi-gxclkctl",
-				     "qcom,kaanapali-gxclkctl";
+			compatible = "qcom,hawi-gxclkctl";
 			reg = <0x0 0x03d64000 0x0 0x6000>;
 
 			power-domains = <&rpmhpd RPMHPD_GFX>,

-- 
2.55.0

