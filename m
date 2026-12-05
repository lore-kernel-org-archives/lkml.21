Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449018;
	b=R6zxnrhe/ciNJl6sJU3ww9b8NxuTnWlU9H23oIHjNpQCJK0nhPLZPnzcin0foYIx2IIe
	 GHOVUaCwIUOWWnX37MpvtkWubpL2oeSfWCQlOBgy2Mh04nf0ZhCIbbYL56F47XRcPFZiG
	 B3UnAPTtfdybHgnuUcVEQYGHjNc4zOMN8Onat8t5PnwXpd3RCPXdp13xJAgEy5UxIQvHY
	 lG6T1S0rgtMxves6UufCYcmumSeJ1Rqh5AW/j1QyBwMeCbx9GlOadDKtAGCllxCaNuH6K
	 NsZRCbZxwJ1Y4tkQF6joqVPje3Y7BotMKni8kqdeTVlD2QFQDVFLT9p0G5RwoXyYg2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
	b=FHVpQbnv97IOLG46r9ynTTf9U67agOvLiizVa9qEyKpjNY8+mWMjSvT10Y36EaK13b2r
	 gKqrB4WOqGkhidG388SohAXHNJ/mW6mtWcbkxVcq8BLUlvB/WDXZY7KpYj45FBJiZi8ii
	 SqNE1BJJeZc4TjSEy/ColDLwaHxbj/19WQl0MIVKaOLwPQLS5wP/l756SJI2C8R4GX/rM
	 gQmBYkJAICLYQRFYzMufBojvxuCX+88yyw7VWv++CQX0dsa/FvFcOE79WUzivEoJdE28f
	 VZbcNfzRV7+lYOIgaFtI1zlf1vlU24BCmXWjnyWCKpHNloXcv/q/0d1TSJLLBb3aqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXot3iOP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4A1606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4A1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXot3iOP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55Gnub2525751
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 05:36:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=; b=Gu4Jzb3UX/0jStvm
	2r4BnlhZlWjv/Sqp+lcKJbYXUu6+lsNPDxzGH/h05aaIn9F3q/PO+8W6nbPJjbkX
	/pzr8HxHK4LBm8CDAFRrVme+HVog/fERWpiZDxKVZsXwIxKpNGqbr4Ozl26+eUvv
	rsHZsnQych8W9NuQYTz6txnK10I0jn/7vaY/Iipr+EOtAWV1xI5EcLTgR0g174bE
	39hTKlSteOtISrJxDvBfVrku4i+9czkR5hmhQZrvSlRek9Tx99yZkGRnyEfutA3K
	ICDS6Z+FCrfaod3fcOYKoTOym5QPJw/PbLqDOMUscAOzMU2C227DCeEVPJ3hNZ0s
	CV6GDA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr03qg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:36:56 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so1054889a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 21:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796449015; x=1797053815; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=jXot3iOPArzYMY0fQEfou3F70EUCx9gX6yb5O/vomLFm8ft1Y8HUI1l470SoGEW+NM
         RmxKYFszNghMIjPLcfPUAOTIOOCpp8X42PmCWHBLzSooXizljRLQII70JSP5wICqxzFt
         julu5txSCGQP3CNWeWCk3fCmayssuCEKBH+ub27pH9RGOJ9aONLLETN3aZZXnGZj6fw8
         chb7wr9iGAjcPe3zmDtP+zSn0mx7Bfr7dhTHfA8FtFK1q33nBAWIFD7NCzO2W4N4CstA
         9E0j6ewEa2XMcUSJo1Y3GgIyGqu0RFSw4mpNaCAlUUy/a2g7uABQH0dTDF4nmQ4qOoQh
         HxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449015; x=1797053815;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=f1hq8L0LPk5Kdd/30eqxy+uXwaEo7WA/jPG1ZjrH+6LCufKZBjoD+GJq1VdCb62Wbj
         waDNApeokh+41FJrVyNme71KJC+8u+OTlE1KMA98EZGprr6Ogvm3JkdcF1VKpaQQVPHE
         6NDz1Wj6zeYiPLkIWcD4yNhWwhmeGMi4aciZmrBBoH8+GAHKCDzW4Mm81b8fvwhaC6Dc
         h0QS4CUAOI8rFERfueZR1yIYf2qmCX8p1c7NTl/vDzvaUWB0Kgj+TVh4goZqRjzP2mij
         NKMbDf6GYxQs7j4vf0FXNV3hyQ3HyMUp1njDNprfcs+VtNpWyW1v0XRcbW89ByHcCYd5
         Ct0A==
X-Forwarded-Encrypted: i=1; AL+hErHzAiOGdi4eT7KZDxMiUk7FlXmzIAhM43PImLZASjnVit72lQ7HfJ9MonPSaHj1XcK6axDli5R/UoMiwmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu+ASXc34dDdkUbq0XdyD2KYFxVRO4Ue+Nb4ngHegdBn2OSbKr
	eOFHgl3Q4Ehog1m7TWokLxULKhxMja6SHzKqZpUo5JlGeskQ3LVlUBkAFjVQbbahvkL5ibY2HIo
	QwARp5wti9QhGoOFaK6obuXNBgiJ2XF1DXvlH+0kYRw0b1tSaBxhTUY9STSqbjirPW3I=
X-Gm-Gg: AZFdTZfcBb60OlnZXhQBih4Gys04uRgEegZsOSjyylwr1+lm/zCHPagTLYfVl6NSMc7
	cgekjnbaXmNahGkJOg7Im+tRCmdzKAy5t5efw+1/YbvloBUUNex2tQweXNwHm9r8oVsAO8YSByy
	h5NTFULtWymR1sB/cquZ5HKrM3YY1amQtl5ziKr+FjvA7wlZzC4i4qe055ACQhEACza4ouf0EPr
	V5YozG9udHIPZ2dOglU0ty2viahCAPse3uSwFT0vJELKmWaSueRlO4jgs8Du7zWaGDiIVdCmMm6
	K/vQPWBvIZjNZvW4uQUbgp0HJX+q4SE0bvXzvxNm+eRKguh23iHwPf4LkXbuySvebZIR+LjO5YG
	PdAlqQd0cXch6uuraKO8aW7un7pvaeE0uRKLXcepq9Nm9G6C+cHIO9mrwvO/Hz+C8RQOY/FEBNI
	ZCE6gr3HfS2Q==
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010665ad.39.1796449015259;
        Fri, 04 Dec 2026 21:36:55 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010475ad.39.1796449014619;
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm22713765ad.60.2026.12.04.21.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:49 -0500
Message-ID: <0631148803151ec032f09542477758ec.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
        Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Icenowy Zheng <uwu@icenowy.me>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sarah Emery <sarah.emery@canonical.com>,
        Ze Huang <ze.huang@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
        James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
        linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
In-Reply-To: <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: jFrCUND3w3-BfEnfAJaFtN_dHgbKiVb1
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b13a2f8 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=5S3CA2cioSLLhwxDJU8A:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfX2AgDA+2GOqQl
 Jn5NKkFdG9SVp2yUIz7L23eFNbp6Laq+GNUWapRxu0aqzdaFgNbGfmLAl9eO+11CGSSUsSNQ16C
 tjeD+K/q+RQUQ4ZvW3KhX+68CpXYsGfYBNTlryy7Fat5uS1+VrzwF18QgOdjI2QCBtRNUmY8pFv
 F9CKDgl1+jmUyTgdbOy3PxqMgKEGQgHMSErkuGtLp528pdEH1r6r+2McP0z2kSrFsHju+Xl1U7N
 GQFZcPJgYIxUJHvwtsLZVXVTHkZ321mESxFY4N7214/nfij49xKGB0rwJqIr/avjehowVm8X9oI
 +To19Sw2V4Km1g3X3MNWTuset9k90N+a5Ga8wnUjVkTfR8JwocHuw0GH4v+oLIDFvVDa6SgBi8x
 IxSflC7RVQLvDkY2J1Q/dSKiLJ+8vRCrVEVL4suatk81yjrntsvXW3c/5ydkCVi7fXZ9e4JqSGk
 dXAxgPnL+dpceWh6AxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfX/5it7jygrr6Y
 jtOK1JXu8ghnevtomHmYLIpUJE7xRGbo0uibUi3uemRpQQgFWuu/MK0Fia9kIRLqC3qMeVxkVUS
 0CVPOrCXy8QdVbfgMgqGnTYOxHKckRc=
X-Proofpoint-GUID: jFrCUND3w3-BfEnfAJaFtN_dHgbKiVb1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050022

Hi Cody,

On Sun, 29 Nov 2026 20:32:17 +0800, Cody Kang wrote:
[...]
> +static int k3_inno_dp_phy_power_on(struct phy *phy)
[...]
> +	/* The pixel PLL may only be started once the MPLL has locked. */
> +	ret = k3_inno_dp_phy_wait_mpll_lock(p);
> +	if (ret) {
> +		dev_err(p->dev,
> +			"DP PHY core PLL not locked, pixel PLL not started\n");
> +		goto err_power_down;
> +	}
> +
> +	ret = regmap_write_bits(p->regmap, DPTX_ANA_PREPLL,
> +				DPTX_ANA_PREPLL_PD, 0);
> +	if (ret)
> +		return ret;

The error path above goes to err_power_down. I see no good reason why
this one returns directly.

[...]
> +static int k3_inno_dp_phy_exit(struct phy *phy)
> +{
> +	struct k3_inno_dp_phy *p = phy_get_drvdata(phy);
> +	struct regmap *rm = p->regmap;
> +
> +	regmap_write_bits(rm, DPTX_PHY_CTRL, DPTX_PHY_CTRL_XMIT_EN, 0);
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D3, 0));
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D3, 0));

Why not take the same approach as when you init these lanes? Instead
of turning them off one by one, turn them off in a batch, e.g.:

	regmap_clear_bits(rm, DPTX_ANA_TX_ENABLE,
			  DPTX_ANA_TX_EN_LDO_D3 | DPTX_ANA_TX_EN_LDO_D2 |
			  DPTX_ANA_TX_EN_LDO_D1 | DPTX_ANA_TX_EN_LDO_D0 |
			  DPTX_ANA_TX_EN_DRV_D3 | DPTX_ANA_TX_EN_DRV_D2 |
			  DPTX_ANA_TX_EN_DRV_D1 | DPTX_ANA_TX_EN_DRV_D0);

Guodong
