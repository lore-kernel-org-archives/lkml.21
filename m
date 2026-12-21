Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875949;
	b=yEKlW1ScjoLODVK6HWI7TCY3Um8xJbJr1sMjQQaZGbkkX6YH/Q2zd9DsAdprHIl/VS6a
	 BR9OCzi0lEM+4ftVPMloW2k50tc1+yYxpkzk3Qmfr7ueJqUKTvXB8LuENZOfxaGiD/2qZ
	 GnXoL03qXcMK79P5M+oPMC8i6QFN/4AKBY0SJorx3m+JBKS2NWnXG35t6oytE6jwSXGT7
	 y32Z05L/zrXlNKTjGrfbRal4MfIVxbmlNfVnmSV86fF7I5t9mOVBodsTe8LUI4FBv634Y
	 nONtMWG14ks5I6Uj69W4H62RLQMtLxGoUFbIvrIOk4hjwSS9fpHUXozAMTVYu8U+RXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
	b=cymV69Mfjz7nBw4ww+3d68IGZ5BcC1Su5KKVNDQlIA4l/VV0/Sgz/Y8hjrw2wj326ooy
	 gZDJG/Js5wEAeB3rODrhZ6ST3O+HtX2QwhabwZGrWSua4TqD7cs07ZgZbo1kjdp7BA9Yq
	 fA3opRCa6VshTNPYlERw9NLhEy7TrmLtcl2cN9n3GTg6P3ZSufVjOs47Ir4d7KLdcwuqW
	 OoaZz14A5tnp4yFmOPJLMhD1T+gMiFax/lD3UlM1rFxibY2TBm25eu4yQbOUZk9gwUiZl
	 3HKqHaiv5bVqGw3dCRCQRxD+39r9q1rawWLDIijWIl6oWyZUhvRV6aUebVrkGpkRUKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c06VpHi7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952EF606CC75
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952EF606CC75
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c06VpHi7
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55abbe80d3so1830566b.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797875947; cv=none;
        d=google.com; s=arc-20260327;
        b=KqrNnI1rxhxqteW8ZRYZckOaxe+lDylx6G77kBQdM3Aot1uiclyEaXFqsRR6T3ER4G
         kHj0Q4AC9FMUWERGQybeZe5iiMC3W+UDBRpuroP9QE/onUnIueON4BP1LSepjQ5BgpXZ
         Nzeh6jSk7NAbPak0DQjvvxmOFNFdGWek8CeluLjr6KKETk+1bmgQ/c3uBgJt+mhW7UNs
         i74zgL2Ga0diQP5uuRgHIaWC+y5IDw21835grAqy1BjS+aLiXwChwaERds3IIuB3GWqC
         18RfPLJ8g70/ba4HQyV3liC+GSuVXVHaM44L2FSGMZpgxYGZ7MlHmuz7QMnZb5fuZXrh
         8q/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        fh=J2tHgmQuY93H95cPyCFyqvNCJSINJXEVNGZK+MOlEUQ=;
        b=R1CX+aoTCvE0FHptomsrUe5Zu2pidB3n1WaHQGU5v8JV2uK/qlgrzOmsO/wji8Z057
         ebm+tElf+P7kcVK2kKaVxjO62vi3uAxHJbqOBDAe1gyk8RQd8uDRWpHUZwt6OqL77G79
         alxJMLo/HPF3D/dSgPZYfdvZzNO/SA0eEEzue+MdwnmA0Na09MeCBHmwr1VmGeAe1iE/
         nIw8jQEMU508njlPxcUWht1N2/DLGMk9C/R+r24/LhB300eEFHz677g1mu5woNg55VUe
         8HuEjRzDaT1C/xVZw+4qqsF+/Fxon7K8yxKH1fqXCMTgGqmwxPrrmrH1xPMDCxPQHPWv
         PdhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797875947; x=1798480747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        b=c06VpHi7SKFAb2KfOQjU8xK7pl76dy+7pTunh5Y/PhpGFGue76bYrNW2xsmeIRYVLc
         AwDZkJvAE3SnreTJpgBBDJmgcf0BKuWndHvmxEivvBfJbOLqcJwamS3s0Kx1hDAEF2jl
         XBlClUX9uCeJ1q/8k52uB1BLEwfvTH/lKUW2jCJgpQrk4QpAN+F5or9X+rNfwB2GY8kw
         ZNHgUVOovsJkOgpVIx0f6S73BaDRFEpPaZmn6KnLdF5coRIDe1cLbQ7dU3Otk8p9NWJd
         yvQF1a42MD0Q3S+YUJoFP4NtG+hEIkdRRLrY5RMDmifFK1e+Kuy35Qymcjf6onwWHI8J
         nSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875947; x=1798480747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        b=ZCIuFUQtppKTrezKOYBnhuFDmEz/90RJ+1FmHI2t40WdvutdgPpaRBjOX0AWOVXkGb
         7d4jqZi94lw+eqyrDytMaemvj4X/qZfoD8whzuQ4v++IrRGsu6ZrBayuBWaUNvA89uc0
         7JjWuJ/h+OZMv4zaPbLyWHwggGmgSqROunJzu6EJbBgAOznNYqb6kJrgnkfqOlpcSUNl
         FtBmAy1EOq/RW3+GaiMUvi2gS3w7t9Rw0fCrbReS95eBFzGSizoXpiG7bDSZ2BlpFIQ8
         Igtg2GHVaDYnRFZavNCs3FrMcXiwsHfUmXaTOyYeYpsEfDFCvsR09y+llJbT2YfOupi9
         mWtw==
X-Forwarded-Encrypted: i=1; AL+hErEDZpISlrnxgqy0I5jTx6QTfJppDCESxX53FOMYXBzRSZV6aj+3Qwyt5XwbUEnJ82u8PJtOtpv50hUYZdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh6Fm7wHWzxrd+h5MM7moUavy2U+bCe0afdpKBrWVSw36r6g/l
	CYS7tGJyJyTyRmEO+mJmKlZVzCyhNZrvajVkyNKILUO1ptgjOWsnNBvHR5qjE1km8Vc/kcgqpAS
	eNG9wZVZzJpsKyyOGIRsh/TLq0ceIN1gunUFhIAWtIw==
X-Gm-Gg: AZFdTZfn3KeS4dh06zRoXK7EpF1jXcfD3+D11Ks+nO59ruDnAoN5ZHHDEMxsZKBJ2zJ
	bcHt0xtMISP6YxJtzFsu/G67oDKr+ioHTeLN4YPqxONRltLO3bbbsRmMlAjsFZqltpALUOMr1Qg
	7XmE/AzObSDraVVKcfsYHDSlcazIas7mmdaetvenyaRvEN6D/fQAFMsM4Eioa3BTQDYsQhjBmyx
	J+3HSCTvDQkun4mJVvX/vwEuxRTpx0wjVTk637F2GiRRMfYaia1RkBG3DJCN50bFHVJvOEJOkx/
	mtYIht9X++nj+tfmO6zYjnj8gDS0seJhYHqrVKzYWGkVjY0F4pcLyuy2gYXfQW13xgDykPuRmG5
	ziXWd1+JIWMLH9V3gzPTy2I5i6orCx4sLQWvsSzbFkStdlriFLl6VFFBBkoB2hiBzse9tcbQEkl
	FJvyyVM+NoDFlXDA==
X-Received: by 2002:a17:907:3e20:b0:c59:9709:f357 with SMTP id
 a640c23a62f3a-c599c1fe8a7mr420570366b.3.1797875946769; Mon, 21 Dec 2026
 09:59:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-1042-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-1042-sashal@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 21:58:50 +0400
X-Gm-Features: Aa3M54pZbGK-Xj8D0PZi3a4wB54-e167Y8LqdI0rynaDpHa_w0PSOGqr2qGB0hk
Message-ID: <CAKTNdwFvm8yJ5aP3e5Vek5ZSNFS1JQLCmWmGZNVrrvFrNJ-FvQ@mail.gmail.com>
Subject: Re: [PATCH AUTOSEL 7.3] power: supply: bq27xxx: add support for BQ28Z620
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, sre@kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:45=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> From: Alexey Charkov <alchark@flipper.net>
>
> [ Upstream commit 5d32ee3bff8bc943095d04e801e1b45f1c695753 ]
>
> Match the BQ28Z620 under its own chip ID so that code touching its
> relocated data flash can tell it apart from the BQ28Z610. Reuse the
> BQ28Z610 register map and properties, as the standard commands the
> driver reads are unchanged.
>
> Keep the 10 mW scaling of AveragePower() even though the BQ28Z620 TRM
> lists it in mW: readings on hardware match V * I only in 10 mW units.
>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> Link: https://patch.msgid.link/20261002-bq28z620-v1-2-bdcc10d42519@flippe=
r.net
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>
> LLM Generated explanations, may be completely bogus:
>
> **Backport `5d32ee3bff8bc` to the checked-out v7.3.6 tree.** A gauge
> identified as `bq28z620` currently has no matching driver entry. The
> candidate supplies that entry and reuses the BQ28Z610 implementation
> already in this tree. A three-way application succeeded across all three
> files, and both affected driver objects compiled with Device Tree
> support enabled. [Verified v7.3.6
> patch](/tmp/bq28z620-review.kCpsu8Y9/bq28z620-v7.3.6.patch)

This patch is purely new device support, and nothing in 7.3 should
rely on this support being present, as far as I can tell. Doesn't
deserve backporting IMO, even though it's trivial.

Best regards,
Alexey
