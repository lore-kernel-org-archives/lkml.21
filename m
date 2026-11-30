Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063683;
	b=xDL+sucJYy34ZIOX8Ky7EBBWLblPJjfuaDScCL9U51350GmiBf7TcXeSAgBLhztEYGQP
	 SOQizmosMDWE1+/cBkLah68GiApSOo20wXh6wMHDqMnop+8cwxelvs5Odlj2STVDwj0UJ
	 VAIWcCqT0IuODKflVRrT6bel7fkK0D1TbKzjBcNJvzEW7BXpBmk8gnLWwB8CULFIO20hl
	 NlNXh0jO1ca48iM0jokqO7/6lmxnpd55ECMjtT0NrnozFTClWpfWOPJ03ZQvwTfpJS2Yq
	 /bst9IlqRY0mcXXGh+/gL3kQ63/+B49X/uyjmwvXV4kKIiT0hiPbxHNm7e9KiE4qvZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
	b=ZgE6RXXUN800BKfEUpjJrgZ4ewUUsiiiWqUz9Cq31jKRHDEinYPmdt2FMhxn82Bl89vQ
	 OB1wbxYEIvw8MEepgEx9gYxH29taPsoVvXiJa7jm3YtZCs6yp48laWLAuWwlDciGmeu+C
	 7gTqhjw+NNKkNxGB2kN1TDg5p/pNe5Tf5V5hNQqF8IDp34YtiLrDbumCzKa5NQjBDaSTG
	 5rTzTuUASYFVKiiSKp0J488NCaaiRRL7Q+Y2JEXvdWLkjdGWm1t1+/6A3wfXoA9RZSPx9
	 L6+/MWL3ohkX5UGB8dIs6zUndOXAeYDERzI9g0p7Yia/SYPJCyrvr7tksi+QpPZ/2pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlqiWiSH;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21DA606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21DA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlqiWiSH
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso83560595e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063681; x=1796668481; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
        b=ZlqiWiSHr7MBxwCTGgwTFlcCEMmZaT5lcRTC9l7w5oGLYbJZL2UBZzgHehvOdBii0L
         fmHTH6EvMI6MOblC1ssfuf8nIT+UQ/CVaxF5URE9jRZRg20sOkgz7ERHASrWnlMlseyy
         sM4wZ9oCWahSWpIxvVRLVfigLqVgbqedmUE9idiLoUuZVFtsutmglXMrFBk8+EvSMqVO
         PKxKd0f2mEIomgxdD/JTr/iuruN8yYdZprsRgCr+N5/qu92FPOwSqPrvqqFqx+kT6Y8+
         dyJSMUKKqmsif8b5vPGQxMiDy2+lmh9xdLGsCr3USbVF92b6ZhuaW37YyYC+D+Y88mPL
         vX+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063681; x=1796668481;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVs4ZebmZ0K//svSTdl4wtpEdBTUcT1B0LNgEkpVNjw=;
        b=TmCy8s/OgK808gHFV9V8XxFq8vlqJ8rKzbk5xm9DWYl4sqYr001HWDDfky6AsDSjAX
         9KiAppVNY4Dcs7aIrPm2UI5ULZJTvajdpAJ+tSGlYXjFCeJpYdXgLNSa7QaqO6TGLwYx
         iNCM1ECNY0QTg7Dk5hpRhl4Czbeye0LSQ5iQergmY4evNEl+yEmZaSJp7VeypeYRGlHt
         ejRZCxHnsuLyPUxjrf1ueYmW6LFw9YxP2df2EKXhWXOWwc7aMqDyrC07pLufmrXjtOOO
         +37/Gv5YxWimQ1GaVAi7pSs4yggOojX/opuSxluhxrA8YpSs2G/JZ6XY9Yf3NxmaKOHJ
         YT4A==
X-Forwarded-Encrypted: i=1; AL+hErF9q5xBswbly3qTPu+r1ZrW9rahxocxPV2ew9Sg0VCix7IS/LeOqwIz/+VgkmdozDsjjtTdSDF41nUmxfw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mMv7Fi7fOziws8GqGvzVkbepHBKoTTEX2Da5tqa5uUmIXmoH+
	J8AwvGSTzSbGRP9ULctRjQliJsg+vIqFIhs31QWbYfVr64o1P7cKajAZ
X-Gm-Gg: AZFdTZcggrh7yHAK6orn78Xday1hFMLTqR1sC8pYBfp64iY3OEAxhRF5KXhgmNmbrtu
	ezEaKsB7br20472kMYEgjQPaL4ZB6JD5jj4eXm7Uf+Ptj6x1UjvSrnAJswM4zgKs8coYEBdmqzR
	9TfTF/6d0zMbHkGClNVA5at6VrQe2kuF4m9f+M/YZ4exr/MVCVovAGrw9oDxsK9aDE09XVH3SXK
	q0oCdRpzi2eYccX2+sm9nD0UwQkkp9cJBg9YEumQst+ABL169KfouRVk0fMIaJ0RHy6sY8hcCcn
	DRx28F+dPilsWUifegLIUX8v6MC1oEaixdGR27dMLgVw1o+wc/d5eR7KdrYHIFDkPWr1ld21fxc
	KpwzZOlHH5S5iXOCsp7oL9pes0ABDGmhTindootjEqTw80G3J/IyIFeYUzhXtl4+eO5XxLLzlSN
	qgA+62R0iG05EchoLSvuPkI3+NF8wpCJ40zBKjHIVnJKcddxQcJNNl6W0hjbp/nxpJ/1/5OYj9k
	UCJ9XUUBsTjBkwJuUmLTwQkUXl2AVGqcx4PaWqHrX/Zfmz1dDqsYdjbE3eqwJrX8Q7agUmw/HMl
	KHHjHg8R8fR7j8ngSoUII2yZe+4l12p8W749MFBXQCsLfxtoMJhuK7+Llm5mptCjziW/bgyQZRp
	BzmTDJZXNMIRH25/FgKpBJM332QD7JmySrRnVGtByyKIjuQXdBOXxR8KH5riOZylrXwzqT1wDc4
	qxrYvDDkpgLLhLeLlGxA1/HjcFWQ40om2xtfevnfdp81QT0ROcry0XEOqE/gMsrnCNy/AdKXzmC
	C6pZu8+Oojo469qZU8zGu5Ms4naFbLvIZDdzyumNWTReYG6wq/FPI7ySWsSdJc=
X-Received: by 2002:a05:600c:1d09:b0:4bb:73d5:ab33 with SMTP id 5b1f17b1804b1-4bb88816acemr757140435e9.22.1796063681282;
        Mon, 30 Nov 2026 10:34:41 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm55307773f8f.45.2026.11.30.10.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:34:40 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: sboyd@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, wens@kernel.org,
 samuel@sholland.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, hppiscas@163.com
Subject: Re: [PATCH] clk: sunxi-ng: r40: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 19:34:39 +0100
Message-ID: <E9sceydKQmmEBvRPbNattg@gmail.com>
In-Reply-To: <20261130132638.83998-1-hppiscas@163.com>
References: <20261130132638.83998-1-hppiscas@163.com>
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

Dne ponedeljek, 30. november 2026 ob 14:26:38 Srednjeevropski standardni =
=C4=8Das je Pengpeng Hou napisal(a):
> ccu-sun8i-r40.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_R40_CCU does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.

This sentence is a bit convoluted, "Select REGMAP_MMIO instead of
relying on other drivers to enable it." would be enough. Not worth a
respin on its own though.

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 17de4c857b1f ("clk: sunxi-ng: r40: export a regmap to access the G=
MAC register")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
>=20
>  drivers/clk/sunxi-ng/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
> index 6af2d02..82e7322 100644
> --- a/drivers/clk/sunxi-ng/Kconfig
> +++ b/drivers/clk/sunxi-ng/Kconfig
> @@ -122,6 +122,7 @@ config SUN8I_R40_CCU
>  	tristate "Support for the Allwinner R40 CCU"
>  	default ARCH_SUNXI
>  	depends on MACH_SUN8I || COMPILE_TEST
> +	select REGMAP_MMIO
> =20
>  config SUN9I_A80_CCU
>  	tristate "Support for the Allwinner A80 CCU"
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>=20
>=20




