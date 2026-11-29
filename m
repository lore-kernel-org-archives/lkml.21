Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923101;
	b=C95KQTYZ54mSZbhXh4/nepmxBkFsSLDbBcq0qpHFK4TYUZNo6IRZ8+Z175jk53AgUuqE
	 AiqSh6FVugZ3QEn2UzmCxOX7FGTj4PI2v7AjrBoymleaffVAaYw/ccVciG7Gq9vNb5NDs
	 nq446tr2AQ1geIhcxaNGwJceodHbLXFDejdd58C19ArsvdLSUT2rl00Rr1FHyKRmjig5C
	 i1mzbo0ZsA6NKArsO5lirDuyTAj2WQSYLFMJXUicLvNPiri3yMnmaZPYvWvamnSJlkaf9
	 PBxiHKq/v8QkWvqhysZknvQZN7wJ/XAIb3VoINc72KLBVf1pjL8ZSz7l+WBLHgNEbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
	b=y7n46Wub2SdFZaOHnW2xGpBngzw0BBiqXxDTC3ALttGb0gba4xklX7rLaRIms5qM6QLb
	 uhww0afI9DybsnGSYnuhXLDW2+61zMqlcsacsQyx+Z5+VGm7xNnhUm3nk//du6WiMR3ba
	 UVCg7tZ/a07xSXPqz2LXUKvAGUe+0HYf0NGl1lOHyPzB0Jz0yoc0kYQpbJc6WCcSu656B
	 cvp2FuudqaetjcEuIxSNK0GQ0c6psFIKLCr3p0aJ8utQJ70sCZ3jn5eziErYnD2k2fDtS
	 8DVEvmeWYjTPOE8D4OJFnqHWspbrQVGjHPenHE3f4zfcuL6Ka5WzePFGlwukruZKS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyFY1Yg9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6414F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6414F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8jCIbkm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyFY1Yg9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0GDsC2689252
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=; b=m8jCIbkm95kcq2BS
	KV8VmEwTJHLcIur54ZEObq/LLRSTiHdOyG6DmWiJG4E+IO3uBqQ6qJZCcL5Ss0NH
	h/hTwNV4XOR9WQp4/JZcuV6jFzBIpwKq1RWo3VvaaEfJxVOJ7y4tl1X9jdKFsk7D
	D2w4+yxePfx+8woRRFOGJ6jvFiIEpyuVYf4m4q7Tfgx/3RpdmybXM9q3RWbso/Fz
	iIljjlX0D5n954DXE0buiUbxmgFK54YIGXPiixizmo1mIy3+x068fPoXYOkOrFAG
	KiW0rhJaW5Isc7FaGQNUTIdc5R8ibgZ9Ir3AzknDYZfLp5K06dIjJgekeWpzBs+u
	vHnteA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwste0w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:31:40 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67be4f2f42eso14063216d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923100; x=1796527900; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=iyFY1Yg9GgJ6OkRQL0CWKfMp0Mp6wmZTiMG8ZF+eb5YGJUFxm1iGMxHHYY505tNAKT
         PzxIYaFaFS0uWYHaW9GJrUtna6BzYeOnZABLtfLsydQqamr/E3Gb3hQKjpWpOTZaUvLf
         ho78hQBYnSLtarHD3i8VwGDL455P+qANNGt+Hb3zknG8NSCSnlQ6Om3mBQfFsxtXelty
         PsSZ7ugRAgDk9cbZ07SymFTnv+NN6lCHb5FNjXkyihAdCeBPfHxSGdHTzPw63942k5ad
         vppmdGgxp/oQYgKx8m5WqSle1mmJtvGbvSyjTYPLZdBBkOh+N1eOG7p06nVgsj+qQNWF
         imKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923100; x=1796527900;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrGfFvjq84ooI2sj57jBxVSH0LJ5NesXf9YLoZXvKEE=;
        b=0ihyNfhSG2vWzaYlhbiPQQgc/oXcE7aTjTeL5OhxMdk2COVDue78OHEFrAKiTshekZ
         RU4TzEGD6ZiK7J00oB2fmYMC1y+VnbxiJRg+0h0BsUYM/v9ympTNr9MofXm9GIgGSDpW
         8q0ZTLOWlz0HcWHLK5jNoOlBk6MUk004Str24aTXUjtK8aoD1S0G93M37gdhfMftPj4H
         yCfChA5uz7Vhftjde4S/rBvw1/62RKG4AvE9iUwbpXuIKh1QdVRrR3OCeQsF0uJYVdlQ
         0Lw9gXGJ/ELeQRo6OGEW6nxEUbCYyD0VqtaQcHw6wulvnXtPBwKi/M+HDLXCrhyp/lQf
         HNOA==
X-Forwarded-Encrypted: i=1; AL+hErHJiWZuwhEsyWdGITOKbaItEAcaldT9im8p3kAgptoE5qJZZ+fFIO4CLWR4kw5mZ1qzCq24Qt+lynzCqnY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KffGNgD5jnr3wZ0KCMTnuGhN6o6SFyS2XJZMgE8jl5hiJc5Fx
	ZRY/nIr/AWgqHxc9jYkwetTkIvGKgfLI3LDN2TGtM3KNr9/1zMXl2vc4kCXhb2CGWM01aUZTyBV
	eaujMPGx70RSJrS3+QprMCQKfUPUtcZzimlUDsHQ1NiKed/VGQTyAhKBPJP8D/mqbdCw=
X-Gm-Gg: AZFdTZe9NAOuQcM08qFWzdkSlicH8SDG/JHkjCgyRG/tt+RniWlavxHvGPHmurD1naM
	/d6cX5lNx4j8yY0ug9noF949xEdE+2cqAchC+fdq1ehEcG/xSbbubzTQ/rUWug8+N8ZWBHClEoX
	9EYFiStlgdI24sWQEeoXmf/oq954QQXmgLXq1WuCIr551Ta70KE00h9VDLIYsOVsSTzsJVsuy52
	Lk1K+redmZpQU/K7Ox6yApjO7dTKsJ5gyjmAvLIdib+L/vj9cv7uwaUV4I10dSmyS6u24NrkymA
	aaBhP5JCQJ/J8J7cf73TBs3FhljGudvZ/Fg6YWYv3M4y1lEsYQR7IYSXFrZBuYr7Cm8UY35JJMY
	7Jb4F95fU9suMe9NlAWfWFlUnAIIwQady1J4nTiDQLcc5xhsCG3hl+i5nKJd4zf9jpWJtGXwFU5
	PErsRk0ifkdQ==
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497424d50.59.1795923099215;
        Sat, 28 Nov 2026 19:31:39 -0800 (PST)
X-Received: by 2002:a05:690e:1698:b0:67c:831:4a2a with SMTP id 956f58d0204a3-67df445362cmr10497381d50.59.1795923098081;
        Sat, 28 Nov 2026 19:31:38 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13324388d50.23.2026.11.28.19.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:31:37 -0800 (PST)
Date: Sat, 28 Nov 2026 22:31:33 -0500
Message-ID: <96f49428e3a3f9ea4e58ae8f85bc66ac.guodong.xu@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
        devicetree@vger.kernel.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 09/17] drm/spacemit: add Saturn DPU hardware backend
In-Reply-To: <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-9-ec419e8e96b8@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX1qCLtf2WHixl
 umLO8jo4h4DyzEQxZO9mSW9L6POjxCdNGZHTwVd6wrJi3nC8wSfLHHxGutk9vzT8xbn9+sdz7cr
 jsnDWFutHEzpocgf/mesMpys1Oui2KguTWKRRaIFeLyGR6/Ugj9iOzovHrPkoj+5fYCSc9fs2Cp
 M/ACpfpkpArDVfcld5hfeaxSSvFnp9sKRippzq66F92kL0qhThhVgf92xP9FaNqCDrlId6aiUrS
 Ugvmmiae0YAMP334sb7iVQjrd2O8Iv9Voy6hycPjPqQB1i/B5f8xCvXMHZvmfjRCp40nQ+BZ2Y5
 pC6RvAkyjpcOqiHhOn0a6vtFsxu58LAcFNsR5+c476wU2UvSisFvER0Ev9vpNNf/PO5nUCJNzQA
 6nCiV1XRgZAPVn4CPRhYdP0KE0reWJNinervFB7b3z87QOYuYqyGF0oaGutw0vbOtPObuFqTRiS
 9FCvN1ClgsAvYa98zrw==
X-Proofpoint-GUID: 4Ic3pQaJ_mDY6VMLnyf8DTJz333xvPsC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXyVL5+Rfc156d
 MnLLqUXSS9W1RiKPr1XAXLC9Qf15yR6+KNWFOOwVcMdJe6s2IyHl0x7P9llUtXs39AsFEOpQkuD
 XOx/F4l8FKUmJCdzT6w+YyWG9Eygb7M=
X-Proofpoint-ORIG-GUID: 4Ic3pQaJ_mDY6VMLnyf8DTJz333xvPsC
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0b9c9c cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Q4ON_txRMTLcrLp_3zoA:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290013

Hi Cody,

On Sat, 21 Nov 2026 15:40:48 +0800, Cody Kang via B4 Relay wrote:
[...]
> +int spacemit_dpu_enable_clocks(struct spacemit_drm_private *priv)
> +{
> +	struct dpu_clk_context *clk_ctx = &priv->clk_ctx;
> +	int ret;
> +
> +	/*
> +	 * Rate left alone: the mode's pixel clock is the DP PHY's PLL. This
> +	 * input only has to run for the "lcd" reset to reach the DPU.
> +	 */
> +	ret = clk_prepare_enable(clk_ctx->pxclk);
> +	if (ret)
> +		goto err;
> +
> +	ret = clk_prepare_enable(clk_ctx->mclk);
> +	if (ret)
> +		goto err_pxclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->mclk, DPU_MCLK_DEFAULT,
> +				  "mclk");
> +
> +	/* The escape clock only has to run for the "esc" reset to propagate. */
> +	ret = clk_prepare_enable(clk_ctx->escclk);
> +	if (ret)
> +		goto err_mclk;
> +
> +	ret = clk_prepare_enable(clk_ctx->aclk);
> +	if (ret)
> +		goto err_escclk;
> +	spacemit_dpu_clk_set_rate(priv->dev, clk_ctx->aclk, DPU_AXICLK_DEFAULT,
> +				  "aclk");
> +
> +	ret = clk_prepare_enable(clk_ctx->dscclk);
> +	if (ret)
> +		goto err_aclk;

Could these five calls be one call with the clk bulk API?

> +
> +	return 0;
> +
> +err_aclk:
> +	clk_disable_unprepare(clk_ctx->aclk);
> +err_escclk:
> +	clk_disable_unprepare(clk_ctx->escclk);
> +err_mclk:
> +	clk_disable_unprepare(clk_ctx->mclk);
> +err_pxclk:
> +	clk_disable_unprepare(clk_ctx->pxclk);

Then these labels could go as well.

Guodong
