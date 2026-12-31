Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704346;
	b=O0c97+ktGkHTtCf+kaLlWa3XBaUyG6QzG+XOUp/5j5RQeLgq8yiFccZRn1y3OaFhQ8uj
	 xVDPcbXqW4GHTlft/UA7S3xusk65Q15SK1S8L58yPe5Xx6vS1le0mmNkPjwO2QNiP11/E
	 wQx7hYVVz70gsxj6RkxsdflX5LQSzFiM66gAo+O6b0TFwK4jUqihQbAEMkHq2ANfowVfZ
	 QE/SWxcLJV/WnJ1qpuXvaCnLvYgaXUAFw7owiq/pM7W0vpUXI5ZqQP7xchH3FGvSHdbhl
	 GWpX4QIcikUI1vEWYHSv1relqCgZ26mDYn46Q28W45LGcXaDjK5qzx2vHYl4d+RXE6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
	b=L8We4+N2AVJZ7IOcEWKNvtZiFRgdrBJ+Oxd645+Ej2SCs6b1rCxF3WknvKSlOkny9lVV
	 G7gel3TV4fc093W6+gAEKCaXwecn0lhhA768mUg51NB6Id6mNO5fdARHANtXOpZuTQcis
	 SYJyKBJd53TiAwLyVfYJLa/Gcj6GdSTp7mm4gy+SqxlSSuG6WzBcuauZwbXF8C4JmOr95
	 +lHkxYt8K4y2Gj+LANzZSQM1C6e2h02RFo/f/WzMWaZ4UoSGeZ2ZNIyrTAvH03+3zGzjl
	 b5Fcx9XOpWTRmhcr/nzjc0QzNN/3R2HrMHBUt3XoCYrkLK1NlnuCqWUJrCa0zHTmeJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RptnWPUP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TurjG8eH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68AF606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68AF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RptnWPUP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TurjG8eH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5ui7o2142673
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kBhY4zCjHF9
	JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=; b=RptnWPUPnEddwOsoG3uZGJ/RMSS
	N2aM25zghRX4k/sge1KgqCPTsvBa4U0SN2iXSa8pS/rmIcMZM/cAOXxbN3E8Zyln
	z6gzgidUi06fQYYpxRU+6BAnIqJUu8zqVgEpUTmBz35+2SoGFry7/M6NYvhcsUNP
	fR0g+VVP6pS2KXxRJbKIMuKrc/58SghBJxbP5Hplk3lCS6ZYxV2iI86OWLVxFNp6
	54HI/k7eDk2Ec9voRtZobQBnjoNq3Tfl7usy+WfVyeeUnbBvRIfQx8xO9lTBF80d
	QSnKkVohXTFGAIjMjnJ3mI8bztTDpRvlcuTQEQCWQjWYiBvSDPxSuj+7ggQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqruxn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:05:44 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so6132416b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704344; x=1799309144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
        b=TurjG8eH7Suolj2NTF+j4RYfvPYaho06pghaBTbQuQzgxkvqPpR+VA7phISTexu68S
         PpmLu6AyXwjOAW/QFvuGRIbdSNREO+XAi4IVGpw10J5e6vvl27XsqF3ldnzHhDKrgnTX
         AllI8t4AY1q2E5eEm5VsA0BwfjSk0Be3dNzrzFrxCarwmMfdnduFIY+Wu9DvmqUVPbbs
         MQ4oJjLraUjSBq0Gbwn0V9LqGtZ331OxSG0neXM+mOWgu3kDlfDKYoD3CYWcp7Pm7MCd
         vK6p82GlUZO1PPaUbay0ntSAYoTXEcehtT9pEX+O1rvqbUPDk4FvB04Lzd9yey2lL2sA
         qxyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704344; x=1799309144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
        b=C48ozRap5klRtF8bCeUiklPXt+AirSij4OoPoJRG7CI5gxfLRDB1dtDAZGxb5zkvda
         RpGUIwuHa0JnAdGo1z2ILmnSBD4pQm0nNq5K7uBMZ6YNkgNj2wlZ3XPgajOD7SwhAPZZ
         Acc91ZqavUhVveDSgGsolfVoVZcNShXOvEu8aeXIZA7dwn5BDuoaxx8pzWfzbd8cRxOk
         dzYY5TJsXXmfiEpDPnyNN7UoZaURIPsJ/i4r4GwQGJM8wnoukoIGNjiwKuRtJOBRQAyk
         2E5fK5SZWDspLluhACKKJ6PbKZQhcnPK55L9cawHjVNE3oyGjjM74/ifhwBCbqMuHpl7
         FcNQ==
X-Forwarded-Encrypted: i=1; AL+hErHUNMq6sI5QtvQIYA/San+J+I+NmoyFI3j9htFIUCWGBfv/cTMCtA5jjV6QIK+xlLrEBlgmbHcBI0J0jvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg1nzrb8sb1+GO4+Cpl2EggI4MZm5SorSjecw4E5ScHGu9yN5m
	mneUlDmPITujMU1M7KDUTHJRoPTM6TFctQhEy6R817k1llEdz1cAX67BXTtwQM4eFA572F3oTJY
	F9LNnKyJwrgP2ufv6WZgCrWsBQvvFFFpVNqluWzjNh5P9j0ZBL27Y6dLSrC2pee5LoXs=
X-Gm-Gg: AZFdTZchALCyaMnMAWxGuy66bamQ6+g73d9MlyRvi3QF8j7bJ0vB7XyQLREB+BvAUiP
	Je9Wzlnn2AjUTGtN6osYBAAglGRTTQgcF5xqusLFPdIt330hvNpLl7mQDCadElgHh2dKBdHWwE+
	Gss0YPCCllF9EqT0mdPmy3BpV47LBbEUb0ljdkTRpzT6URmrcSpDutQmKibC+Zbjp6UcBtExi/p
	NVnBBceKWZg4W78d3gzOfcAM45+3nToQ5RBAWtPkBO7+B76w7lpIvTRBAjCVI/Mk5vOY8u/WPIz
	63p3DcajneobYycbfnAgYRt+htHPUFQP+yCKETUIjlE0f04F3KY/3bEselTvD/9ViwGrGcYOV/c
	mP0z8dhVciD4QHCPQmKwNncrS3xzcEFuHyiI3yYKCrHd6orSH4HZQISDgdSojc04Yb8leLnnOw8
	ojA/ZcILufYEXCcdRwhNw=
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8f274d98b14mr21500052b3a.28.1798704344021;
        Thu, 31 Dec 2026 00:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8f274d98b14mr21500033b3a.28.1798704343511;
        Thu, 31 Dec 2026 00:05:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:43 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3 2/3] pinctrl: qcom: lpass-lpi: Don't mix up pin numbers and group indices
Date: Thu, 31 Dec 2026 16:05:19 +0800
Message-ID: <20261231080520.2256719-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: 4AKCco-6xbVuGjiXskuTQGVXKik1aSpV
X-Proofpoint-ORIG-GUID: 4AKCco-6xbVuGjiXskuTQGVXKik1aSpV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX2GnfYj69jtPs
 qPEuOnhQHL0xfugMmSf61vv0zpIY9bu8/3lI84/Hl0vt/1m89pCshSmMiX2BdSDoy2yrp3LKMML
 SbXykRdfv6qdvbU2CX2nz+q/CBc6wic=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b360cd9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GX1ubD9WeORT7HqlTqoA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX5gXHFt9fDfVS
 /88LpUxGvbniVpHBZj5Mj6B6ZxSrC/dd1BSZgUDfJx3sbtgMnIyWKpbJjNGQu/+AGiSxIFsGERv
 CH3jdIrYd5v4pgvj3odDzUKDESG1c4vmZFWrM3Mo7xCqHqqSWozU5PDEddz600o+RiV5GDQodAw
 j1/SIRzTVicscFbPuR1yYdLXkw2sUROeXWYl81uiVqA8yoQZgiWl0ReWppDfQq8Dz8C/rNgtMt1
 z9EfGYaJzW4AWHX1ZmKJZzL1o1N3S3Nr7fP71PB1Xhx3tcpjzeaftJIagawbL2i+1Fi5UtV6PSB
 yFXhPZgp0n5/ALZ7i4cgSMfnLJgqeCwDovpVKe4Vxe8LHzPyxLaLYYi9mJ9UhIG5fVjdaJIeiPu
 ZwnuwYixf+pnjkfwjYqOI6FdCjinVLqe0rm16K7fhQDo8XZ7s73RafPzMz3JdlLjDmIVFjSYMiH
 aBJUwBox3MbjAA0PGcw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310031

The driver assumes in two places that a pin's group has the same index
as the pin, which isn't the case on SM4250: it has no group for gpio24,
so its groups 24 and 25 are gpio25 and gpio26.

 - lpi_gpio_set_mux() addresses the configuration register of the pin by
   its pin number, but the value register by the index of its group.
   Muxing gpio25 or gpio26 to GPIO as an output for the first time then
   reads the input level of the previous pin and may write it to that
   pin's output, instead of keeping the current level of the pin being
   muxed.

 - lpi_config_set() looks up the slew rate settings of a pin, which come
   from its group, by indexing the groups with the pin number. For
   gpio25 it uses those of gpio26, and for gpio26 it reads past the end
   of the groups.

Use the pin number for the value register, and look up the group of a
pin by its pin number. A pin without a group, like gpio24 on SM4250, has
no slew rate control either.

This was found by review and hasn't been observed on hardware.

Fixes: c2e5a25e8d88 ("pinctrl: qcom: Introduce SM4250 LPI pinctrl driver")
Cc: stable@vger.kernel.org # 6.11.x
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-273074@kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 34 +++++++++++++++++++-----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index e68c37913616..f4237cc357a5 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -110,6 +110,26 @@ static const char *lpi_gpio_get_function_name(struct pinctrl_dev *pctldev,
 	return pctrl->data->functions[function].name;
 }
 
+/*
+ * The group of a pin, or NULL if it has none. Pin numbers and group indices
+ * differ on variants that have no group for some pins, e.g. SM4250.
+ */
+static const struct lpi_pingroup *lpi_pin_group(struct lpi_pinctrl *pctrl,
+						unsigned int pin)
+{
+	const struct lpi_pinctrl_variant_data *data = pctrl->data;
+	unsigned int i;
+
+	if (pin < data->ngroups && data->groups[pin].pin == pin)
+		return &data->groups[pin];
+
+	for (i = 0; i < data->ngroups; i++)
+		if (data->groups[i].pin == pin)
+			return &data->groups[i];
+
+	return NULL;
+}
+
 static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 					unsigned int function,
 					const char *const **groups,
@@ -178,16 +198,16 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	 */
 	if (i == GPIO_FUNC && (val & LPI_GPIO_OE_MASK) &&
 	    !test_and_set_bit(group, pctrl->ever_gpio)) {
-		lpi_gpio_read_reg(pctrl, group, LPI_GPIO_VALUE_REG, &io_val);
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_VALUE_REG, &io_val);
 
 		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
 			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
-				lpi_gpio_write_reg(pctrl, group,
+				lpi_gpio_write_reg(pctrl, pin,
 						   LPI_GPIO_VALUE_REG,
 						   io_val | LPI_GPIO_VALUE_OUT_MASK);
 		} else {
 			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
-				lpi_gpio_write_reg(pctrl, group,
+				lpi_gpio_write_reg(pctrl, pin,
 						   LPI_GPIO_VALUE_REG,
 						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
 		}
@@ -284,9 +304,10 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 		return -EINVAL;
 	}
 
-	slew_offset = g->slew_offset;
-	if (slew_offset == LPI_NO_SLEW)
+	/* A pin without a group has no slew rate control either */
+	if (!g || g->slew_offset == LPI_NO_SLEW)
 		return 0;
+	slew_offset = g->slew_offset;
 
 	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG)
 		reg = pctrl->tlmm_base + LPI_TLMM_REG_OFFSET * group + LPI_GPIO_CFG_REG;
@@ -323,7 +344,8 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32 val;
 	int i, ret;
 
-	g = &pctrl->data->groups[group];
+	/* The pin configuration groups are the pins */
+	g = lpi_pin_group(pctrl, group);
 	for (i = 0; i < nconfs; i++) {
 		param = pinconf_to_config_param(configs[i]);
 		arg = pinconf_to_config_argument(configs[i]);
-- 
2.47.3

