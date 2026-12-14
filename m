Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260021;
	b=k3A3jFxLoee9NexRgtHPmdAfFCNNhb8NJNTrv+eKybqGiNZWlC7/zFZeliqSuRO4oU1S
	 +1tUqJWjnSwn60YoolyBjX1JjoVZADji0FY2hl/vra09mOpSHdOqpKSC72fIrAWfqRZ+5
	 3Wadx9dLzBvwH7FE+jDnbtJOjg8s19I7mZRvI/Pro8rPDfrBSCo149y57FcHh82m9nn4b
	 i+fCXc+ik6Mz9pum4E5gaINZEo237zHwaytbLBFzDdlC3Hmullav6iaje7PRwUwJXH9/R
	 K3VmF2HUl2JduPQMKtE9KGYa0XDDkECfteTfBI0KuKNNt3WQOUmP9Tkhv4VZzue0rng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
	b=hwqKXrz8DEdeBAWw50DmzWLOLwiiUAyHSCgJD/ejU6GUPIaBQLk6ioSwHPxYM30zNZah
	 x5mKUPCGL4Qqo0uEl5vMTcrL/jPxRhxcFKDe6oQWyt5cR/u67V+amzfKPDNVoPSZaOpR4
	 I8aLWtKqymFUJLyT8TEeKuhriLgODHDBcyaDGtopANgsEpcJWTO0qTEjiyIF0G9giJAYl
	 270KBJFkisR2KhLJUVxEV+93pVVQL2Dq5XgLTQSyCcmgsxEirx3jH4XGF5TRcPi4ywYTl
	 PZrH8Rodfh/Mi8QfgaauJ1SeBw1A5CYobiMva3LXIxGo120i0x7p0Sa+91iFXhQMZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l+SLLUiy;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9F8606A69A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D9F8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l+SLLUiy
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so8417185e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797260019; x=1797864819; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
        b=l+SLLUiy1nCHbOnnb1bl+X4l5NoGWlTrPCLelAsjyHx6hh/o6mZafSdnr6mAhca8Py
         Xlw9N5lP5hvDOoTgPAhRvRi4ndHbcZ/EcukIQeieVDBctxr11KytyqmykGlO/8sJiFqz
         lofZxtn3FfrVwtd2pgR0CU0aajIBodKXuIOYrU1w6EnmKpaIJpCceZ/w8Au5fcKGEJlq
         i8/jFvraYpnj+/JsmPfIo9KnjI51GEtbkZ8hWMr2gGG3DMVpVLKDfgYHhPnwNzwvEqIa
         d7zvUaytWSlrNPZ2PcUfoD85JmhZNKlUPryYbKh4IkA2xTum8LnlVOlcjjO6dX72FkSQ
         vBqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260019; x=1797864819;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
        b=rCzRw/Zs2Absso53qSql0QtJYQ+2ftUyhz4aXXBIZXLgMgbfR8tkWzRLXv3N50nTR1
         B3/ZfiHX3gA8glSiFU9vfvv7xaa01uk/ZDKJBwO38bHJQTqLv60JJ1inIZfnm0dxXdcG
         heB/ay76ctAhNIOJnP+VAkLREL7qoet1G/7YjzLB94SMs51AYbjtY8x5GEq5I2Jums57
         lPhAYIWOAmaznV3HYMCo2MOb6wR+CB4H9dN9AMn6CGZWjos6qooqNuQ/qVNZF4+KlmDQ
         QvgETqBDNzkjG8v+SYAVUGxcD85ykcJVxIxFLKiJePezTEOa0hKlgzYWOnmduf5zL9kL
         LC6g==
X-Forwarded-Encrypted: i=1; AL+hErFaYpKNQB+BGEw3qhBKJ8GP3dCTlE+5ZoCdfVEBwDMmhlyyun1Juz8B2bNsXAj/wJb38zY/fk8nA8ptviE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b24TpMeapdDA35bFvYQlIyeE9OAM4yQVKSr2kPIorvEoSd6pQ
	4jDDeP3JXgYPNNEWjPTVoWGWbSimLNRhpxUetn+qvihDvOzUiWqanWLhb6daFuM0WPo=
X-Gm-Gg: AZFdTZfbghwHCiti5BjwNm/gRteEuO10Ij2c9h/EDpdGd5dOORPz8NQl1ByhJu+9CJH
	QbyTJOg9+8AuNm1pESndXJHQrJLFUOqSmmBQZAQQY83qArfQMbGbmdVYsU+wKqQLpMfncvHBc52
	BjxLm9nPX7S1K1k94VW9gRPwzy5wxHDxluX1dNSGufJ5fsi66pGJoECWr9uafogLerOnM15mpY1
	f9jeZpTEfKAXOMCfoheQCoihi+JCLI0ibQFK7QVG1IR4hK0kKuwiJT4YWrODbnD9fWhNywt4Jpe
	WUIMX05LKwWfw0I/Ipl6Rm045qflAgeptW9OvUxoSK1yRB2N0T48QvN4f1VBibOvXtJ5YdZUcj0
	OOflkmS5PWMUmH1Tjr4v+y4Etg3rWAKttfcEFnkjmq15mOMPmn8sp6T6miThJQgemXWz7rSGnRp
	Q8DbUFsGOZDrIpKfZi5nMHGr3waxcd1b3gYyJU22WE3R6xk3qTgscyqxr+KyD2RV2BX7coynxqf
	Gptv2k3NX/PZCliAQEB4iJvi1ByxoV+xvJaMsrkdhlz9djp+RDfewo+3YyT3CscxbxPGsY7f5Rh
	zv01q/uP0FO9iEnUM2gDFTtdq/k92p8bnJwDRcXnEbJPTYuHFkKQjkVj
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr127258605e9.35.1797260018583;
        Mon, 14 Dec 2026 06:53:38 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm3902185e9.11.2026.12.14.06.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:53:34 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	linux-kernel@vger.kernel.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodms.org>, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Benjamin Larsson <benjamin.larsson@genexis.eu>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, stable@vger.kernel.org, mfd@lists.linux.dev, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
Message-ID: <ayACBAA_RyujMvu7@monoceros>
References: <20261210074442.386124-1-shanshanzhang711@gmail.com>
 <20261211051729.542007-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="y7rlf3l6ifef2cit"
Content-Disposition: inline
In-Reply-To: <20261211051729.542007-1-shanshanzhang711@gmail.com>


--y7rlf3l6ifef2cit
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 01:17:29PM +0800, ShanShanZhang wrote:
> The EN7581 GPIO system controller is described as a generic syscon.
> The pinctrl and PWM children fetch their shared regmap from the parent
> DT node. Child probe order therefore determines which driver creates
> the regmap.
>=20
> The pinctrl driver calls device_node_to_regmap() on its parent node.
> The IRQ core holds the raw interrupt descriptor lock and then calls
> the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
> and write helpers, so the access path is:
>=20
>   raw desc->lock
>     -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
>       -> regmap helpers
>         -> generic syscon regmap lock
>=20
> The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
> syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
> regmap only in the pinctrl probe is not robust: any child can create
> the generic regmap first, in which case
> of_syscon_register_regmap() fails with -EEXIST.
>=20
> Add a dedicated SoC provider driver and register a raw-spinlock regmap
> before the pinctrl and PWM platform drivers probe. Force its probe to
> be synchronous and select it from the EN7581 pinctrl so disabling the
> provider cannot silently restore the broken generic map. Restrict the
> driver to ARM64 Airoha platforms to avoid enabling it for unrelated
> 32-bit Airoha SoCs.
>=20
> Keep the generic syscon DT ABI by accepting any reg window of at least
> one 32-bit register and deriving max_register from its actual size
> instead of requiring exactly 0xc0 bytes.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Suggested-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Did I earn that Suggested-by: because I requested to not include
<linux/mod_devicetable.h> for v1? If so, that feels wrong. If it's
something different, I suggest to add a Link: footer to prove the claim
(and to remind me what I actually did suggest :-)

Best regards
Uwe

--y7rlf3l6ifef2cit
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgAusACgkQj4D7WH0S
/k6Txgf/VwuPpjvElIvx+iSes0piPfWzJaHBUOwdCVQy/NI3FgeVaQAQYHzRQOWx
mZ4bAtOoewEM+KcP0+VlSWWc2y17iZ8SGZpSGKi8DDw+kswvZHKNFFd3mFaExuyz
vhzkdWTZC3AakNsaotWGM/AW0EBTcJg2J7UsScWqcKkwZZQCLvecGfDZvORPfqds
21vorIlKLVP03lZj5PAmhtd1BeFXYf3wEkoVxycnVQjn2vfGF/aYSC/ef1GkLPlo
2ddSxKftd/PDekogoQZwQWHJB2blM2k95FYtiiDsBfmNxj46ZDEnvhjhvshgxHEh
v20B+DcKuxREYjbHdoCzdXd9shIV4Q==
=8rP2
-----END PGP SIGNATURE-----

--y7rlf3l6ifef2cit--
