Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989541;
	b=YYdQcy5Fu5C2MXbTdQaXn5EmWwgdyGv6MYDLa4Pj+Tz7UHLA+0vHvebFgZbZBvtLVCbP
	 5ErGQI7rubcUd9JJ6gxhMxyEfTJCkjrKC2vHFq9DuYs3TEmcvTZp5opTpmpuFLHCsdo1A
	 ih33wi4TX1UBjVjMK5a/BtbryveNrARgA8HDcTXdr9fBlQ+os27W9XCQkV90pq6KsH9Qy
	 gnhOqdN+FIOBK0NMpNQIvuTh37I/zfMAQKrp7QeXfYoKH4TR3I8iMn+2JJ0iAm3pQkGlm
	 VtljJTfsPFxN/5tyt98Zv6WChxAqRg26KNdYzug/kuFWpTfkViC1BnpgfffQdghKJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989541;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f7Oi2VU29VEOxVu5vVtP0yO9atW8ypM08g5NucaU90g=;
	b=YpeoiFNReoYrWkd5GqEB6KXwnsz15imtUVgWCKoYN1m7hMHTOkpyhs8htrnYLStLLN3f
	 L7geyTmfrg+pLpsBeRFwcmpiN9cYE3WVYXTblcG++p/Eh5V0IUuY14A7uKd8nWDoBsbvb
	 b+OyRHGqP2tO59n/QWtp+ZqE8exI7wHGTsz0sB37yg54+2qiuibn/Jzs9bXpZIgL2WmG9
	 gsEnMSQ6o2IR7DrK4F2dEayuLaYXkszGYCc2DIcJTOZUprW1Ipbb5xGkE8X2m7FphSqXV
	 gOpmODD7ImMfJ2qwZ90rWalcSLQ4xR0A/evq/EZyDzUcvzZ5UixAEFQRmBI1L5B/IFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F7C606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F7C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cddc250d815so3668319a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:59:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989540; x=1796594340;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f7Oi2VU29VEOxVu5vVtP0yO9atW8ypM08g5NucaU90g=;
        b=XC4GSt5z29YNd4hHOHqwJSh3gSy2d2UOKWNyqtObsT25MKEJaxfqlyW0p5KXWEX40h
         8ZbPRG3Tgqg2Tj3akVMr4N+AtEjqCZo8ZEUAC0SP7HvovNRgW+ejwBgfAjTmdqv3hQXR
         8it9W5kLgQKTuY9BvdWoPqTQ60tel8Cc27n0/AxNvjfBTSW2irkGBTrLQFgjKPYmPiUH
         w9dLXRQamesIuBPyFvYXHA2IX5t6FO0CzlXF+EafIloaA7WCPO5kjL5lscN85DWEUHSK
         VRlFIl8wy/5O4yCoajO9FuCUgagG/GNaKVL9rTZqfTKlVfrhaolcHPQRT9efFu2s309n
         AUaQ==
X-Forwarded-Encrypted: i=1; AL+hErGUOSXt2k2He3eeIbhoJM7gqlu+BEo96CR+Kd54y6g9lbnjHHHUoS6Dpf+1jn97RiXYU3dh16rh4vJl4Ok=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RxqkVl/mM1VS7LhxrZiWl0PamA0SIqM8z31ppP6Z3rBVq4b9+
	bc9ADvD9moVEAO4HpCqr+OcU5LTYzEIH7Ag5UworHA4Qb59MHY+M16Sd/do4jkp+
X-Gm-Gg: AZFdTZf4e7enxJqUfb2NIbYzF1VoY15MAsREJrHra8HH4WnDyeHukDwKV4uvTgNJznI
	ZzXBD9scVzLuvZLSfHBz56x2WOrSVkW/5z2c6wG755wF5zkeuxZVfi6CuGq7ruO0c/E7pa+Vspi
	WoAhf3Kljno+/4lgqEN9NCpx5I6x5JTEbEQ5tGMllJ4Ee+t0BHOI1aQxyyaa/6thXUqrf6l2uMU
	8YIxn5j83jPN0Fk4Erl/k0/rLyv1xjKCKlt3lnW2AgXH93m1UIubd09+DJrAJxnZfnGZMzpRld/
	KXfLupVgc9SWFA3IGA0DtxOw/BXBVO8Od2uvrLJw8azI68LVGkY+WMMwgfdon0NBInwWK4o5eoh
	WoEy7RwEuAXmseH5oLyC6pnpMR4h+Nto6fBi2IDcD5OaukYqbw3XhI1hS4vZO47Obtc1Z8Ja5Di
	bxdhewoF7jhln7io41ic1yLcwd8VlCksxOwWT+wG0oG53or5WxiEqNNRJ60u9EfBaVVPJ8yKjhr
	z6GSU+naJvbIMEt2cZOOZfRV2VwkCDL8LilbuA9jhkMZMQwy8tUWl1LWBWzWnc40HMEXVLdlmsT
	78GDTOdoKOAi7M+oSa8a8qxAtiJzd8dWlyShfjcLxh3B4uYlVC4qJeS4alBlP113JsAxHZes+Lg
	9gAXAPtWykr1hlJ+sTTQRJ95dCLsuBov8xT6yVJ+wC16+
X-Received: by 2002:a17:90b:2f8c:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b41c9612cdmr28572627a91.58.1795989540435;
        Sun, 29 Nov 2026 13:59:00 -0800 (PST)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com. [74.125.82.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm50780230a91.1.2026.11.29.13.58.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:59:00 -0800 (PST)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so13854586eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:58:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHJSWhndqq3feJpGoLe8/lGbvc+dUBg+plYhyf06orZT9DDUaNzPYdwvLdLKDu6WYsZZK3RB86bbTI69r0=@vger.kernel.org
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id
 5a478bee46e88-3856fb6a672mr35426187eec.14.1795989539346; Sun, 29 Nov 2026
 13:58:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-omap-mcbsp-tdm-slot-v2-0-3e3aae215952@telaak.dev>
 <20261123-omap-mcbsp-tdm-slot-v2-2-3e3aae215952@telaak.dev> <ca701bc3-7651-4cde-9694-5d48d540e27b@bitmer.com>
In-Reply-To: <ca701bc3-7651-4cde-9694-5d48d540e27b@bitmer.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Sun, 29 Nov 2026 16:58:48 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7X8nnLmQgBN91a05kd6aTZXAxC63pAf2DULemwfGjYrA@mail.gmail.com>
X-Gm-Features: Aa3M54oviliFwPbzX0s9q7PkushjzBH1u-DJ63XdA-LUkFx6BIsdbKQtMtoDgRQ
Message-ID: <CAPY4CJ7X8nnLmQgBN91a05kd6aTZXAxC63pAf2DULemwfGjYrA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] ASoC: ti: omap-mcbsp: Implement set_tdm_slot
To: Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jarkko,

On 11/29/26 3:04 PM, Jarkko Nikula wrote:
>> + /* Rate and sysclk the slots were configured for */
>> + unsigned int slot_rate;
>> + unsigned int slot_sysclk;
> Is there need for slot_sysclk tracking if omap_mcbsp_dai_set_dai_sysclk()
> would reject changed frequency whenever mcbsp->configured? Now it checks
> the mcbsp->active case.

Good point. I added it because set_dai_sysclk() only refuses a change
while McBSP is running, so the sysclk could still change between the two
directions' hw_params(). Refusing it while configured covers that, so v3
will return -EBUSY there and drop slot_sysclk.

>> +static unsigned int omap_mcbsp_slot_sysclk(struct omap_mcbsp *mcbsp)
>> +{
>> + if (mcbsp->sysclk_fclk && mcbsp->in_freq != clk_get_rate(mcbsp->fclk))
>> + return 0;
>> +
>> + return mcbsp->in_freq;
>> +}
> What is the case when mcbsp->in_freq != clk_get_rate(mcbsp->fclk)? Does
> it mean below omap_mcbsp_dai_set_dai_sysclk() is called with incorrect
> FCLK frequency what SoC is not using? Maybe mcbsp->in_freq !=
> clk_get_rate(mcbsp->fclk) can be validated already there and return
> with -EINVAL?

Yes, that's the case: simple-card's mclk-fs calls set_sysclk(cpu, 0,
rate * mclk-fs) in hw_params, and clk_id 0 is
OMAP_MCBSP_SYSCLK_CLKS_FCLK. McBSP has no MCLK output, so that value is
wrong for it.

v3 will check it in set_dai_sysclk() and drop sysclk_fclk, along with
omap_mcbsp_slot_sysclk(). I'll refuse it only when slots are set: as
clock consumer McBSP ignores the sysclk, and a board using mclk-fs for
its codec would otherwise start failing hw_params.

Thanks for the review,
Joseph
