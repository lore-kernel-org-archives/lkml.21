Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676259;
	b=bLzlQoO3K7H9VT3bSkm5tgqQjWXzUIJueY2ssKS6G1Uo4wUhezIFoBbxTWqsQFiwuXs/
	 D8Bdaj61j3MTz8paWuxKRqiUiIwhf9UNKHgnYRsmdmlAoVKd4xdUZNHY2SQhNWzX0oaDA
	 3eJmL75QZkcliLb4wFLSR9hy8NFO7jq2P7Xn6/AjRhXy6mjhSr84nfo4IoP99N8DmdyJ2
	 3W+HkhInJP6qyy+G5gLJRw3x2JB4Lc61GekcXygzl+Obdrlm4r/9jMCYIEVWG6zLYhGVJ
	 MBnaWAar85MuW7P0xSyS5yJJ7jTJt8ahRXZgZ5XxjXEr2T2u3Yh4KEeZZcq8BwAOvNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
	b=EgMrDKr0Go52PFgw2dziIkk9YY4PfAuDb3tB0WTC+CMacWzJBR7E+g00lb5fqE9/QmPJ
	 nZG6mwZm876VfENY1uDaXXC4ibDw9BV8BThWaCxPhZJFEaw2MIq0HrkAss/ZkRwb5fpAD
	 0HLspDI9f2g4js5W64q77dsuYzIHenkag9sUHt5VgYEqlJ8gTGHI5Bq6ryigbB6SQvdKN
	 iduGwWlQmiLNxbSWIhhFsAmDACyZJXiX5ZiNRYJvi+ceVMpQLp+G3/5QPx09iR4ifnJpk
	 lHZEZk0RjH8qyj/gK9N/1fqkiJPBC7uch9Iq6gLFEWg3P8Hhl0Dzm9WzMunpLLO9IJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RfJ96x/H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6AhKOWc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3081C606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3081C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfJ96x/H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6AhKOWc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUKpLYu3190625
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=; b=RfJ96x/HfyTIJowu
	cZtNHUv4+jDZWrWkDeo5VF3QGysWw0LJmKuXIuAoT2i9TX8fK/pENVp0fXpIEgwX
	Tud5uYiLUn60ireQhyIEICvWWBP4w5qc6LcEi1H38VdpQqZYe2ZUb8wS5UC/gWG4
	+3dYrIxKICA75bNjGEYplYKRsOvMZzpK4k55RRsUfESoagoQCYcbpGQnk5M4BRVs
	63xtJQjhPrDlulBB8cfljs2Fn7UNsgU81H2IDbeC360egFylCHz5S7DS/koiV4tT
	p781sZi5oRwdHRsk1GScZsQGPRFJEgFB3jtMomJ1fYJ+GnY6RsBVhAfwuHHeJcXt
	e889ZQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx8bxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:17:38 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so5028528a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798676257; x=1799281057; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
        b=D6AhKOWcBFmvZQC4xPn/pQ1IfsQQy51AGpQ1W3LX/2s3S8GjT3jeXQ5vraPX5+np+h
         fNTvUg+kmDb2yXbvxtEfpvTdVyH1u0qJoCR1u/t7+Aw6QIz0veSdYcPPd1mnVOMwcZwg
         I9IdEJw/MtlZGKe5z/Q4zVDf51RwkBVkLbqRTWSsud5pqoDurNw5FHv9c//ZCLaCsNz9
         Dg+8KmpmAUBH5mhBPZU3Ndx/ty+SRQ8mpwA5SCDl8A5qqWaL3oJS2OA2pjitoEeHosRo
         EumhddfMTVP351neu4f/6BR6OLxiGOvslMsXsup7JO18hwV645CQCliFlZ8FtF9W7lRK
         aD3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676257; x=1799281057;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
        b=YdSox4K+YaBaj3NAibH6LMu85bFqcB2xooPFL6d6N8+Kg+sjWeiY3GFaLwI7wUeeDB
         CIDAiWydln/L9vYiq413ZYXwVcxSvD2qFGyb5DbrnybV0pqB8QyQuRVQoIaEF5sYOjcz
         eiP86ZbBgbNGEujNlGLB8OwsRAvCvW46riU93zP5P1Cv8AvosDj8Me5ae0Hpkug8PPy3
         bGp5QlQ2s6aqJfOtKzSARz1DnVq7+mIdu22qLFRSUnRHNwiE+xe5PAaVABgsfUepHjyU
         3K6uqWYvHHlf61jjkiweh04XmZGAXwnCIHeGKG/uYZctLmBniBIb5yElsgNq2s0v3hOg
         Jm2w==
X-Forwarded-Encrypted: i=1; AL+hErGZKMVy8PmK/N8Nwb0eBM+Q3PObkziGGZli6Ll9nCtbk/TDpKi7ltYHavQzjkgarr5dcyVsgUW5T6HeI6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7gUEzz4tmHxTBYU3GHWFAJ/sGNCKCmL/spMbSQ1Z1t6feqRzD
	DflYW7E/vzRHpbNemkHWXpWUrJFf++E0HMNm7xP3AVzGEUtV2WH6eLpoawP6mMgbqvYaCYZYHV1
	gHbUtWGWq2jhA4XHq14/gxSN/cgc1LtCEHHAjx/a6MGaC/2EHXke6pgigmxbXq05xc5c=
X-Gm-Gg: AZFdTZev+RaIDRZd7ZKFAIUbis2yaTfeGjxLalCWy3IRE364e9qRZZQIxYF+RPmthhk
	qjnOBg1zZ7Zp5BDsBiR0Gy+q32LuTXPxC1wA5Dxefqr5GxuMx57EmEKzqnUfshG5NEAQW/F9OBO
	9ZELi/DvlN2Z+8J7pyOmj7KSTF/0dA3nXVgr+8Iheb9sXBZOSwj+DRGjFybd6RdeWW8Jfg0fMML
	DyxLBQ7JKjTcK6oAX/ATiq7wAh0vsfLVd1R/gEcAKROziMZpOGVLRim3dunO4EBUNMPprhZ9DRW
	cNOegP5tM1Lg2nteBIuUDXmD8zTG8VUviDWolas/fLXRCALfYGqZ6/rce+pJ/oSaml2vyE6Svlo
	Q2XqZojmcnZisrK6LHVG4jTrnxUUxrKn6/P/kslsCWq0ntH9hVkWBBwFVEHkg75e+rhdo+p3i4V
	dycED1XXlb
X-Received: by 2002:a05:6a21:3b8d:b0:42b:77fc:b9d2 with SMTP id adf61e73a8af0-430dabf255bmr25135857637.6.1798676257222;
        Wed, 30 Dec 2026 16:17:37 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8d:b0:42b:77fc:b9d2 with SMTP id adf61e73a8af0-430dabf255bmr25135818637.6.1798676256571;
        Wed, 30 Dec 2026 16:17:36 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:17:36 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 05:47:01 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU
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
Message-Id: <20261231-nord-gpu1-v3-3-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=813;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=6u4QBHd4sd+gdgvHorld+OP+VBa1pW1pUZApw5YILjg=;
 b=NxfG8b8s6rGptZplXI+e39VKu3NTtwpXRl2ao8GH0/AQdBcIgKC8cPNkDd4SQ/Uxv/Ai5if3O
 2oG0jISE+rxAq0kEtRTK2i55JQj4ZFgtb/rpA5RCx28YSWMuGJsRqck
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: kSWbBsz20nmgyqNZPwMMucszDhmD0-E-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfXxJVgHWxFre4Z
 Fz69y4OQPfXOqyvjvmCJlf4hsyQyS/7SOL+3Ema+WT4QJe3lGPNC+C6Q6ZYgdZzxxPAqh4YaknL
 3QEzeUO5BclAeMfcgLAd5Q/YTFkZIFZZpkLy5fzF+k8NZhy9EAsVAB8GAggziamOr3MtY1TqwGd
 W072SsC1xS8siTEZZghD2hIeRKoaPGfaQoxjvcmcBLHWuxij430vcPijw9G+f6+pqDJ5/5jD+jJ
 dAGzFunJMmKrHdLQ3SKTLZb8VYL/8ccq76+XqmGkyI5dGxf7OLmNAyckoNdbuI0Y7Mec8tH3toO
 QIXTyvApeQ80db+Ermkau7lR7nEwuLwf0BXcX5ezjW0f/SSF1O7nZa4CuvEyFJNFi2uoetJkSUv
 VY2mrQSDjN5+Fwle+NV7rtWFIa61qZ0YYCWCBR4atbF7z5sMgLv6rwL7Mhfd7MQRmcMhzXcJoXb
 knBx12jziaM0+hG8Jdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX5fmehMYUIC2A
 ZL4fzNJIq8IvnHGz5kV5bDE3RnlS7OV4V2tNf3IMi1QawQP7vFi2/HglRIwzerbuZr0amTwPelf
 vOZrqfmGYnzlibLPMYJS67jok/t44mc=
X-Proofpoint-ORIG-GUID: kSWbBsz20nmgyqNZPwMMucszDhmD0-E-
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b359f22 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Xl3f10jGzgz6Ja07nhwA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310000

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Enable the Adreno 753 GPU on the Nord RRD board and provide the
firmware path for its zap shader.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..b496fadee123 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -622,6 +622,18 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&gmu_0 {
+	status = "okay";
+};
+
+&gpu_0 {
+	status = "okay";
+};
+
+&gpu_0_zap_shader {
+	firmware-name = "qcom/nord/gen71300_zap.mbn";
+};
+
 &i2c7 {
 	clock-frequency = <400000>;
 

-- 
2.55.0

