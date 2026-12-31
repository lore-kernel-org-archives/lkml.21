Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704341;
	b=WdBtRrbHUypoTPC8IaeEuXUixZuRZPuvY+vM4R2JanGu80v98p3v1D/vQOyk4Q6D/uxH
	 8gRKOym9dyLNBuEcrnStm8FTFxZoJl9qcW1HEGC7VTr0xa+lYavwNP9RWusr9tLCrEE1W
	 /6DargbGaBIZ6faUcSlvzCq9DztrHjfEKjelsOVToZbBKKQhQkbar8LuuSuxW8SwKhvu5
	 lMkYdsC8J9hczVi+1zF17Tuo/AsyBtNtCWA/39tJyUmojXeKcGaWvoybdeUV++L1iA/Mx
	 WoR6x9dsxaSjg8IIVXBRESroqdr6rbyRI4GhxKKdmla3k8XnJZHBBbGnF5gp9B83fxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kmqB3/e+iyR2vkZsTNhVZ5oMHCvqWa5iiWklQY4bF6k=;
	b=kgDu+A7deZ30Sxgw4ilCPQNhcWsNdr2xB1jHZwFCPTLBs6ABqdfzA+5L0lGPuA3XCHtI
	 XTN4X+XCXyL6+7QyHPnWcDzZECypQi1rJdeib3Z0kloYI+xSszesa/cS4t9yC+6Abo4Y3
	 oVDWBwI+9gOhQYNyxD07rsI9qna179DwSG7Bwu465sThPw34ziGgLgR8hiDipfOuogRRp
	 zBkBuJUnluNpFSNJeHo6y/TWQJ+jxMjb3xJDOV3/MsilkNYoVUCajvBtts7n2M0TGGRez
	 piIyHFSqOA3jS5v36Fmv4E3C5V/b8iUMT1pwEB68okYPeHWS7wjzY/ZBRMzmRbmt/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb0tsiCS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KaD686g1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73582606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73582606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb0tsiCS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KaD686g1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uBJY026989
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kmqB3/e+iyR
	2vkZsTNhVZ5oMHCvqWa5iiWklQY4bF6k=; b=Sb0tsiCSBemK96hM2PBns0mWvwk
	eF0QBNw1U7bT7QAgzulNLJU/lNwG2XNprwnlcA3K0KOOIexbRcT+9BTayrAC5+Rx
	iQrib9u3Ta/rxl3s7Pyc7AfOIJ05x5ytmRUgUbf/Q5rXqPocHEy9cHDIiDmo8HO2
	A+a+r84ArifuLaKceV6sB3+5GRFiBsxX6+Q13B2bwk1dw85q9Fw4SLhH3S+kSRPm
	KGBVMXuZhA3mQqHw0K9hRsEnH+LyIYAuRMSP9s9vnwRFLD4iYNgVrNvX1tgiOK/5
	ZpHeUvM1Gh9a6nLAGtMTZRx01sr6voWRlv9Kk7bObJlZmbPfVZ475pUwDjw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7grphy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8ea828e2415so4593781b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704340; x=1799309140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kmqB3/e+iyR2vkZsTNhVZ5oMHCvqWa5iiWklQY4bF6k=;
        b=KaD686g1RqvxReLbsOnETYCKi/FBNvUhhhH5Mv+I3kJKjrv7Rmk4iR/ptoDeKFOoE1
         wFS/5ufAjbPQrDkyE+Is703Y3RMvvpAtrIwdRFGbGZposBHpSi+paG1JH4cEDBvX/kap
         Ma/v0csfMWbhOvZ5Rhkd1tgdMtZUQBCkS55Vg/emYYUMzEj4AaybesBrC/M26YDDm8GJ
         25FTe7sS8yAECxSlm49IsZyZ6s9ex3ty4ubxQ9Nd+d6KHwfWiU6+jpjnY7nmuo3sSWCD
         ACGzNfkGSKsk1eal4ETpEHwDZ4J0UVcUGt0EgSGPUMyRmkf7u12PAnbQ2QAb8KXFyFMt
         KeXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704340; x=1799309140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kmqB3/e+iyR2vkZsTNhVZ5oMHCvqWa5iiWklQY4bF6k=;
        b=hoUvtMPTmizv4Cc6opOTr4aWumPnX0x+ICb/cJMmOFK5+QJVhFaZJ29Ea0sV/Tu8Ul
         Tg+0USsZgSBZVFPo4CK7sRDnKrb+nWd9vOB+xxTzboZTwtPQt03/90Qsr+86I91kn/8E
         xvxj4tNCuCoesQ3RPIOf3udCXpVfTZafgsPS5Q6lE/Rn0Akzbru5ZH1falXM1N3T+qTI
         67sinPSQwmXq+JI/cmj3rEs/61KIxPtqZZJt1A0Y7RTrlI0yUafT/2P4gonkuC08uWnJ
         +bvmnknIf1oLRMLasmJwlrIdcF6kNHtnfCzzsJP1EqWPutFaJWTJHzOzsDR+nBsJJdQG
         pN8A==
X-Forwarded-Encrypted: i=1; AL+hErFE48B7/ja4jCAGFBwMERDZZiFCa1v4IG+TYw9CxjMYZpc8NMYYyOTvQ9htCKHSLZE8XrJ2v4wnt0do7LI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNrKDvzFNhV6JDhTTXyeRrSq4TZbIavFPrOU1gWXp1u+WGvMWh
	MYrGF4Ku3F1WktQg15Jzext7qKdWGqfi3lgeGtgd/P9U/+sg4sWZY/nNrbQIosL081KrYmZYFBH
	vIj61aRPXkEx8v6P9e5agmyHaZUALtLjE++RSsThtHrtMjgu1+/Mq/8vPglyBQxuW08A=
X-Gm-Gg: AZFdTZdqy9wNnom0jXPymW3kfdjJu/C7F8s1So4WwUBQc0WIGZfh4YVFXrHjkNi5FIu
	khZp07g+oppS8DveNopY69zBCheLcCplNflHRfuyo+ARm4TFyRU3kZ2VBQfC5OnCSSCpBFiQBhK
	YCKrkfDbyaFleopAuRcXg9ILF1Qx46t4daIXW5cfuRgGy61FP45GUqtjFT2ADAF7aHI7WFtgNdX
	U2B3KnZusvboE8sZwuxVBLy3UnkkKNOrbJpP248eLx69HS5EyoQ1Wl5kIUeyDOAgDKEuQ8x5Dz8
	/L7qsosVJ35aU5292B0DY27+xBkR/kaRSvOF0yS7yiS0bSSz2D1gHxmY/hVqwzMYJ26ExuLKVts
	kMq3CwCJU5+2Q8flF9vh1MBMaWcWaEN+tpAYx688XObjUABSJgonDPnTXjnhLIIdoAuOquwE35G
	WrU4L0tPSt6c0wEBfpVYc=
X-Received: by 2002:a05:6a00:3387:b0:8e0:467b:9b28 with SMTP id d2e1a72fcca58-8f274d739f7mr21452199b3a.29.1798704339511;
        Thu, 31 Dec 2026 00:05:39 -0800 (PST)
X-Received: by 2002:a05:6a00:3387:b0:8e0:467b:9b28 with SMTP id d2e1a72fcca58-8f274d739f7mr21452177b3a.29.1798704338954;
        Thu, 31 Dec 2026 00:05:38 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v3 1/3] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
Date: Thu, 31 Dec 2026 16:05:18 +0800
Message-ID: <20261231080520.2256719-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
References: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX1V4kWJWFQA5e
 Ha5jxZ7796Gh71tBe1ewc/FaMU2A/rjUnxR0zbKD0LUVTEbeots3ggP7QmqtD8cLExFROV90a46
 UMGxX0shNMpQVGAPcIV+wXQPTBukdi4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfXwmFZLhkqpGq1
 w13YyKS8o9BGSNnTbx5nkFtlp7eFJbNRCOKjZt37YIdTzZRqbAcxt6nGl6zCVL2AskXYe7WbIAW
 SzSLK6O1oH73lqDewvsVh/MeoV/cJ04kgVaVOm1T02ctCO18WIZDvI1eNe392gNEnrU2YXbQ8iT
 htHrmSM3eiA9lT9Oxf/UvSzmBMYE9zHeMOGyf3XKFl9RZ8ZgNoBoPwXHUlI8NbxQHcif3co9rFr
 6SZwG1jq3Ert4WzvEJetP9hR+HigBP1n+/jXtVN0dEvTQ6c+5VpUhyaA53zB2rgHw4Ydl4wVl4K
 I3enwNKPrGMoIB5nZKmOH2WwTNo9ywAewoaUhk7iBpzC3G4D4wJ2ToWyT1ZztthuFnr1A0HHgda
 6t1g5mwNew0sXdD5W4opehYFTrhxJR5lxIcZkEis5CbuFHfDwVL4I+ZiFabCbFeb9XpS/Du6s3V
 TLMNT2LHJY1jUPNmBdQ==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b360cd4 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zreCsX0ivM1qgspWaB0A:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: uh7piReyBZeszwpZW2qRnBXqTrCclr3E
X-Proofpoint-ORIG-GUID: uh7piReyBZeszwpZW2qRnBXqTrCclr3E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310031

Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
framework for runtime PM"), the pin controller drops its LPASS clock
votes whenever it is runtime idle. Its consumers being idle doesn't mean
that its pins aren't needed: an idle SoundWire controller stops its bus
clock, but expects the peripherals on the bus to keep their state.

On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
data lines of the four WSA884x amplifiers are LPI pins. Once the pin
controller has runtime suspended, the amplifiers are found reset at the
next clock stop exit, with their device numbers lost. Enumerating them
again doesn't always succeed, and when it fails, the speakers stay
silent until the next reboot. Keeping the pin controller runtime active
avoids this.

Hold a runtime PM reference from when a pin is first muxed or configured
until the driver is removed, so that a board using LPI pins keeps the
votes as it did before that commit, while one that doesn't use them
can still drop them. Drop the reference from a devres action that runs
once the pin controller and GPIO chip are unregistered, so that it is
also dropped when probing fails after a GPIO hog was configured.

System sleep still releases the votes, as commit 55d571be69fa
("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep")
forces the pin controller to suspend then. Without it, the reference
would keep the votes held in system sleep as well.

Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
Cc: stable@vger.kernel.org # 7.2.x: d4a6257af491: pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
Cc: stable@vger.kernel.org # 7.2.x: 55d571be69fa: pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..e68c37913616 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -40,6 +40,8 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/* A pin was configured, see lpi_pinctrl_hold() */
+	bool pins_in_use;
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -121,6 +123,30 @@ static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 	return 0;
 }
 
+/*
+ * The pins need the LPASS clock votes even while all the consumers are idle:
+ * an idle SoundWire controller stops its bus clock, but expects the
+ * peripherals on the bus to keep their state. Keep the votes once a pin has
+ * been configured, by holding a runtime PM reference. Called with the
+ * device runtime active.
+ */
+static void lpi_pinctrl_hold(struct lpi_pinctrl *pctrl)
+{
+	if (pctrl->pins_in_use)
+		return;
+
+	pm_runtime_get_noresume(pctrl->dev);
+	pctrl->pins_in_use = true;
+}
+
+static void lpi_pinctrl_release(void *data)
+{
+	struct lpi_pinctrl *pctrl = data;
+
+	if (pctrl->pins_in_use)
+		pm_runtime_put_noidle(pctrl->dev);
+}
+
 static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 			    unsigned int group)
 {
@@ -169,6 +195,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 
 	u32p_replace_bits(&val, i, LPI_GPIO_FUNCTION_MASK);
 	lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -356,6 +383,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32p_replace_bits(&val, output_enabled, LPI_GPIO_OE_MASK);
 
 	lpi_gpio_write_reg(pctrl, group, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -625,6 +653,15 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	/*
+	 * Registered before the pin controller and GPIO chip, so that it runs
+	 * once nothing can configure a pin and take the reference anymore,
+	 * also when probing fails after a GPIO hog was configured.
+	 */
+	ret = devm_add_action_or_reset(dev, lpi_pinctrl_release, pctrl);
+	if (ret)
+		return ret;
+
 	pctrl->desc.pctlops = &lpi_gpio_pinctrl_ops;
 	pctrl->desc.pmxops = &lpi_gpio_pinmux_ops;
 	pctrl->desc.confops = &lpi_gpio_pinconf_ops;
-- 
2.47.3

