Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931633;
	b=s95AcarDShfvs4o3jH0wQJJyJ+HOCLs33eL/izIwkdACP6iC+PN6Nm70LIJjlVd53YHX
	 lL5TdAUabMFk695U5OnzK/4Pu6L2nV12txtOz9H2uCXIfvxDiq14OXL98UV/JO725hHXS
	 W3SfFE2m8U9nbJ7pMJkW/bA+6cZ4pXGjWE5YBxH2jLC7YCkPdi8Q2hXMVSsb1+a6D8oBJ
	 3d+I9xi5XzsSaHOOxkQ2XFoDm46v2TXPE7CB0nFfhDO95cJTHue8BJr6AA/Y7JCqe70vH
	 4ZoncKO9MZbnfPQPSzFzP/PCRtvDLn87+M1zW3iMmW2WhD0gB6PQ2J9WReX7mVPIdIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
	b=rgII6l5QUQ0P4yIWnRQoE5Php5+umKdC7qAhEN9x9vb1W/TRwGuswdul1MohVJEA3YrR
	 9aZURS2Y9NVuVXJKZ6fSf8Y71RI64mnlCOWIdSEaQyZU9dmba7Ifkr+nR6C4w8EBZhL11
	 uaVK8zS24xqVPaZmA3J9ss11ZkwNVvi5W7Xnt9z16KkUvPnG8n9Xthg3y87z3urhwJW2i
	 V8xMxNRfK3QljJGuIp+GlgQqGA8/JqQX6Idj6pYwSMrnzF+3wtBe6hbZhVKOI7AzXa4nS
	 o0gKyohS968FNwzj/saKYwUc2A09etou23o1m1tQ5u49lYc1iaXfLzVEmLTrCJyzltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA286606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA286606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso80790f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931631; x=1797536431; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=ciYPxFhX1uUEBRBuAqQdEQNPIiU0e40Fsuz6yCKKG8z3tO9/wuo4QyD8nI+pu+vhoJ
         z3E+slZJBVwKJixamu3B+Xx3G+RMtvywnfBJblEB9SXlh9yCotSb39O/5XFugG5vRCzD
         fsi27cRe8pX7qEUajvW5CWufMAPWaDqA+DT4y+Jjauurpjqkj0wsAB2wJssTgdUhOr/1
         VFGbBxyg4oYvdoxSm4FPfikRMWlnXvq7Td+PPUom+cZCRi0lmo+RMEqDj8u+JxOMUVfL
         3sNdQSjJEMbkTHm021Ze+EHvhpvARmGzqmmrVAMJ3CbNL3ZVWNGWF0rhlZY9nTwqPm+f
         vvdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931631; x=1797536431;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=2vUx7dkWhsEr0Y98/iz3Lm7X2R/0XtMb1V1kJ2ei1+R6cvgDDQ0bcSLxORYX6tptRW
         s6DzMcF9drmabY7SSRt9U3G0+GMzB4gPn4UZa98Ci6qNvyhSH/0fZrqB77wIAMkHIDfw
         dmGhE7zjGXo+jiOLM1CQxpTGkqvDdPIqB1AHSJhoFT2+yWEToD9VC5yep2n7Q1w+psOV
         xvd0UVKXQvUtseN/GnHaacmmVnm2Ht8y73G0eOjgwpBNEuGs1NF7H6d6Thbgbc6Ju8hr
         LWMp/LHN+M4Tl9bOix7wQHNJcZUmukucWVxjWLbTDKNfHXRRsWQ9SGZRweW7g6wSKgua
         2lwA==
X-Forwarded-Encrypted: i=1; AL+hErELagECd6ijnUV5XcOO0WMkpvyOvb4PHPkvv+pF8ZpR+dHe0OL8rh3Q1ZQJQWdlUOTamhuH8iaEmtwjplA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpy9/OVgIh9WmLVGvR2zn0vCiaurCj2E1exT/X75Eux6itQbHz
	icfgy6apF7NAbn59r5pc9qTaQO1i/TajrGEk9JIn91S/YpI1bgCEUL9p
X-Gm-Gg: AZFdTZdgFmpob8RWFIkiWjS73/DhFnP2kJF9FpOlR/cb0P1fhl/HhUL67T+D+3c/k1T
	UsYM6Dr3h1r2C7BB+HL3sHAVlAyDdzHu/XE0FdU0cw5GEibs5BnU4NJpQfpySZbAFCiqwf1OLle
	oGxRHg6cfU8bUH6X0vjQgs8RYFN5mxuinVCDxyGJeoAx/NvqYLTZOdyyZOq2twDXG+t3s1DQR1m
	tnw/el3RdcmKA9rV1h8WV9SXn4+BcytbyvkqxxSUGiU4/zphrgwctBcAGCRAYdewBBepMTl+deS
	r239Z9PV7w3otDqQ3hVN9bVwiDU4/Oqw3RLt7flMwqOgbkEQ6kcMa1DxG/AVlQXB/KzEwVnR9Ul
	aWlEruvzT8Dlk0l56T58ot2yiRWA8fIg4wuO/9AkH3lWYXVVF7hI0X0InN0JZ3FcmX4RNFzpPgJ
	ldFJnzMNjor9fH5LXm/eFEusAp/mnBc1bJXqLROa0D75ZEhHlVsH4Cctn7LIm501PFGpZenNk7v
	pIIwHn7GAUxgy39ohRJf4Jfz8xcXVlSqqXUDlP7icS69cDjKqwsrhuvvmmHLZaZWWUnUU+TV1IR
	BmCrIRTziB7sVJFAcGzToabLEQJYiIw4uB7dQO7h205NA11MhG7S2B2wpDQRiL1FLlFm0OD13nC
	OpfaSPO9Fol7Z3Mkpebd9vY7l1+cHSipUu7SIrKR7S3qC39pM2ujQREJOql5+Ml8fmt0odE7MAe
	5KmjQIPwFMrWjCOL6oqeuD6P6JHdE2CBKOkITpSZwbDGdGYaSu57fbqgh6yLOrFuYsqXlynyI1F
	LwMdTUzYwzuc1fxa6N42zrTQepK1VG50YptbyrCPUXlBdmEsJ0/IG9D
X-Received: by 2002:a5d:5d01:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e33afbd9d0mr582623f8f.6.1796931631066;
        Thu, 10 Dec 2026 11:40:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm376864f8f.48.2026.12.10.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:40:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject:
 Re: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when changing the
 rate
Date: Thu, 10 Dec 2026 20:40:28 +0100
Message-ID: <ciz2BJlESMKw51dH9QHMMw@gmail.com>
In-Reply-To: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 7. december 2026 ob 17:09:47 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
> needs the update bit set for new divider values to take effect. Set it
> in ccu_mp_set_rate() as well.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
> index 7cdb0eedc69b..e1407e439889 100644
> --- a/drivers/clk/sunxi-ng/ccu_mp.c
> +++ b/drivers/clk/sunxi-ng/ccu_mp.c
> @@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigne=
d long rate,
>  		reg |=3D ilog2(p) << cmp->p.shift;
>  	else
>  		reg |=3D (p - cmp->p.offset) << cmp->p.shift;
> +	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
> +		reg |=3D CCU_SUNXI_UPDATE_BIT;
> =20
>  	writel(reg, cmp->common.base + cmp->common.reg);
> =20
>=20
>=20




