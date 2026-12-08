Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730605;
	b=A6BF7VhnFbwKjt36/e+Gnuns31Sa3WeynBFavoTITqcqO1PhU+yRtD/enDtrV0ma8Sak
	 qeg769QnXQQi8Ylt50rGc+1tiyX2EjfrzbIwmBv54KdonZ3lD7ftVAk/bP0SFcdNTaApj
	 Kg9BQIxWhFQ6KesCPvR27NzOSsmx8dMvbGQSgxHQEqcGeoP7mU9vZBFPwvXNtywqHJhOo
	 YyVxElNJerMbaZW28yuXTzkarkKsfmyzY9U/CvPtL77grSh3a84hufcOgX0seVQpCPTIw
	 qFGY9ASCpH5WdrfjBpblodiRSUg0h9PaSQBDE61HZiL18Ct8Aw4hy8dCs3HJcUKDspA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730605;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=harQg2jBv0bNl5h+YxYwHwyEbhEAcdIkAW6EGdsJVo0=;
	b=QqhKoPL0uRLY3ZLZfKOF6lSuF7LSOIeWFR0DyHtsO5njcAcG5U4AM2BuUvTIA0dLa80n
	 nx9AwJNZz0CKKPa2W9gOzBZ+7lxueWfkfbVJwVTEERIp2sgOcyKacc65Hns3StR8ejbjH
	 j7wHShBVJDXfRCSdqbdrcUvuTJnM0vPcXAuyqZuCIsgXVLnTCOwiZ9K205bNlbj/5bi6u
	 Uhp6eqmzqJFZvl/41GovWZQUU0owbaZsLNrjcBKu0+O269Lc4UtiGjRcDXN/aKghQSX66
	 Pr3ldaOdgEpR/+6gjp+nFDFYIp8qem7XETFcpAmB0IsqBA8jm/TapaStyL3DZ3Trfog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=tZAHtaQj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qn+po92X;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A12606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A12606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=tZAHtaQj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qn+po92X
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 71D70140018D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:50:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 06:50:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796730603; x=1796817003; bh=harQg2jBv0
	bNl5h+YxYwHwyEbhEAcdIkAW6EGdsJVo0=; b=tZAHtaQjCqEiRIoszqsOl2b74r
	d3B9VpRNnsLpMSz2t4mgEnLKOX8nd5P+odf2NG3hs0IQpgm0T9OwL2Ltj3h387p8
	PdJ1xIsTyGsCYS2e7GeK7wfUriELnxyFTnVQnPhCA9xsypP34yVNsnJrTH4aCAd3
	AvbmE5fjqLXQO+Az5TjzjycwszukGiHZDygfQyiKOmj4Ta4vZgu0w2GZYkhMnKde
	I1I6lNgbMovSjAzpH9Hp6eu50b1U8JMwUNL5fc6qV4gPHLkkHPnadvmg6UgAohme
	StcwH3klI0c/G2mpoS+xnVtvdc2hT44WsEbU7yU+C48EchRmcr60ewAbxxbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796730603; x=1796817003; bh=harQg2jBv0bNl5h+YxYwHwyEbhEAcdIkAW6
	EGdsJVo0=; b=qn+po92X/FNQKnnC4vo+vZCekovYU/XptGg1SQVaZYIkERa5Rb5
	bWcHG8II+r6tVt7p6/WZ3uWFY6bVj/+NpbT9Pfdk6hohH2av8oCc+sgSWkCfPKsr
	uEi6SJC3rvBZvWSBssqr14lqV5loPVyfuNuDU4qM1/P4UBxN99T7OjaguCrhEJe0
	hIVCWibfrUmNRB4RvAjHtRON8MEeEFtQQrFU47dyPvtoLNyiLN7ONEYgXzdLhR7C
	1Z0afIkEYJYeabRsxPnZ37iTJ7BpK+PBrQuNHeimOQLalvGWzfrohK9kh/0JNhgE
	Sd9DDmCYRzFTm+Td+bkCwo5cS8ROHAY5yig==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796730603; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:JwMV5OC8JLJPf9td4w0po6/MT0oadPPHvNm/jEu4geQjKnz
	Km76URgJr1SNlhczBICHh7u2c95qZMGWrAVivZAyR3SNcD7+jBNjhOPVBZucYE2h
	TTh85IOtb4ceza4HP2ArRhKpG3RWwqiujXl90NsqxjHywArzy/be+Ix9MzQZP3cZ
	X11tFv3QHBgPNjd/1sT7ux1oJaO+fLRLDG+7i1ICy2P/NxdmsYuLL8hugHLydWDL
	sEcy0xpFvItIhykp8pfW7YMCQ64tQQ4GI0rz5X2JO6ECnviEaDFCB5fwr5F9enb7
	yvD5yB6vJXTGUhmgCizm6MDwU15kPGMylWpuCwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SCI7cQcDDNdCv8EPm8r3+IrPzRSUItGZsqYnHpJkEjY=:twFMrn9dknXKCqrMhhIczMCGhpRIF+FCFiBgg4+Dh/w=;
X-ME-Sender: <xms:6u4XazQm8HPHvBWwJtM1prPfB1MnXNvchbRfzMTo2Br4cV0ZORjmEA>
    <xme:6u4Xa88M9THOTkVR48SAKJm05Udglm7uUfxAG4TOlXdiVFJ_ZYj_Kkp4dp0GtKdZN
    wyWE1yaz7CuDp5J5rzXQrWb3Yg_H2-2CAGbpI6Lm8UKdmwxs52iYB0>
X-ME-Received: <xmr:6u4Xa0YwJ0kQuSKNPorcwNzfpnoKlXStK8ECBS2xsEL-XHoOAafW5JB7S4trwV2k5JHNKCx9WHBGWQHIASR0eRafts7PJF_CTQ>
X-ME-Proxy-Cause: dmFkZTFPnPjcnm2qNgujrITHMPbNX4sj+OAo6CFK6Cwk5su18Zws7fdVIDAHndPlHY6R5C
    at/1k1G5MzI8zNfSsR0MHbZhBg06EIJDhLEgMCM7HTUOMLn3e+6d1rtLZKYSuh65H/8hpb
    /dEISyvq+OPO4tJeyJnV+MxFhLUGlEaS0Co8SxRGS+jH43sQ51E9Fu26gpaoPnIzfbU7Dm
    QJwnDdeU8DgCKldOqY3fOKEw4iNEWCcwiqWGQNCUrWUu4qqLWS5UTY+3mttO/4EYungLoM
    +Ck7UiUkzeNndAPNZN4VELNF0V1MRaYDWxeJpjygJ4F3sbXfbYWqDmuLUySCTpksx3m/Uc
    ot4fx6riz4Xme3KSrCbHAqeNeQEADot8nO9XXkA/FuyuBqSjkzAANVKNueshh2xKSzEuQg
    Jzc5K5xq//VccL5vBuq0YFL7dx74XxZZ6sQg1wx+lBxt7JNF8i6ujrpoygTvOD4n13C/jA
    vgf0Kdki5PlYgrEn+M3JzW+FSNnJJIgS0fTpWsbHnKke/1qH+/i3SYSAehvDnXmzQZyifV
    SRDwJaCBPLMPUybzKR5a1mnA92RP0pnXVQFChO1wzaxRaiyu1QmegciGpfbPOL+baT2q5m
    nn7gfNvdZTMHxwJr7nypjZSUF9lI4M0L39xE4srbj77kE3dI93UDAYc62sKA
X-ME-Proxy: <xmx:6u4Xa9r3DvK_goBAwQfJMfmWL6xMFUEZ5OmcZUA9yZ_5HZGX5EZlnQ>
    <xmx:6u4Xa4SnUwOEmz2r-K0Z7-ags29AP6GWqRuA321o-m2GlMpZ23B8lg>
    <xmx:6u4Xaxq-s2_e-GWxKabQPzJH8_lTQwhjNJD6e0fGnIBvZWVKi0NozA>
    <xmx:6u4Xay1oFqg3jyGJ1ASny6NpIriElcgkRdoAAdBCQK92ktworlLqsg>
    <xmx:6-4Xa3Pllh7VJB7B8Rk4IoEU1Sgts_KlhK75V0Ey9uFMYHr_aU1Bslt_>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 06:50:01 -0500 (EST)
Date: Tue, 8 Dec 2026 12:49:59 +0100
From: Janne Grunau <j@jannau.net>
To: Ian Rogers <irogers@google.com>
Cc: =?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Neal Gompa <neal@gompa.dev>, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/3] pinctrl: apple: Set pinctrl_desc.owner = THIS_MODULE
Message-ID: <20261208114959.GB998229@robin.jannau.net>
References: <20261206172052.3906812-1-irogers@google.com>
 <20261206172052.3906812-2-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261206172052.3906812-2-irogers@google.com>

On Sun, Dec 06, 2026 at 09:20:50AM -0800, Ian Rogers wrote:
> pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
> and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
> try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
> pin controller module pinned while consumers hold pinmux reservations.
> 
> Because apple_gpio_pinctrl_probe() omits initializing
> pctl->pinctrl_desc.owner, pctldev->owner remains NULL and
> try_module_get(NULL) silently succeeds without taking a module
> reference. When built as a module (CONFIG_PINCTRL_APPLE_GPIO=m), the
> driver can be unloaded while consumers are actively using its pins.
> 
> Set pctl->pinctrl_desc.owner = THIS_MODULE.
> 
> Fixes: a0f160ffcb83 ("pinctrl: add pinctrl/GPIO driver for Apple SoCs")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> Context:
>   Following the Linux Plumbers Conference discussion [1], the __must_init
>   attribute (wrapping Clang's require_explicit_initialization) has been
>   queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
>   Attributes: Add __must_init macro"), alongside its initial user on
>   struct kobj_type::release). This bug was found while auditing struct
>   pinctrl_desc::owner initializers across the tree in preparation for
>   follow-up __must_init annotations after v7.5-rc1 lands.
> 
>   [1] https://lpc.events/event/20/contributions/2392/
> 
>  drivers/pinctrl/pinctrl-apple-gpio.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-apple-gpio.c b/drivers/pinctrl/pinctrl-apple-gpio.c
> index f903d29e8344..a2663d8b05bd 100644
> --- a/drivers/pinctrl/pinctrl-apple-gpio.c
> +++ b/drivers/pinctrl/pinctrl-apple-gpio.c
> @@ -496,6 +496,7 @@ static int apple_gpio_pinctrl_probe(struct platform_device *pdev)
>  	}
>  
>  	pctl->pinctrl_desc.name = dev_name(pctl->dev);
> +	pctl->pinctrl_desc.owner = THIS_MODULE;
>  	pctl->pinctrl_desc.pins = pins;
>  	pctl->pinctrl_desc.npins = npins;
>  	pctl->pinctrl_desc.pctlops = &apple_gpio_pinctrl_ops;

Reviewed-by: Janne Grunau <j@jannau.net>

thanks,

Janne
