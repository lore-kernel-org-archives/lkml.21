Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281048;
	b=jHlIgO2lWuuZ/Kb1ZAM82lNAPhUtDoAHOlu69zLj/r3hh2pzTgVtVdM2AYf1aPj3uZQe
	 6tUTjClU7ye5mXUUXGHXqcqWCqE56WcZSOkm+lSN/4UfjdVdF1+KsM/geiR2ym4Cf/FW7
	 thLfC9tuMtw8V7yU7XAqKZDbnAsA4hQ+Pw7b9yi1gSsAQbnNN3VDlOftiXXxC3QJ6CH1x
	 m+g6AdSdLt93OZG1gZxlz+TFqUTyr9G/YMI6UpTv3hVO+smNa5yf0w9pkn+9mS+OPNqbM
	 vviYagU5ThSx8SBD0Cj9poDNM5ErzypWnMkbC63AmzXJo3TaeUFbi/dHmmEtsB585Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
	b=Qim38mQ4amF0KVaEgW9VCk4bWQh4lHW0EXpn8NhOic/k4aVU0EOLgq6XM9z/bsMUWU8D
	 2BQ+NoyznAjP2WqiLIhIS+N3kyEI1Qs51MyKM3VQURL6d5pvubNPo0+CchQ3rTcl7ygkV
	 z7RTL1uhItoafSpnJ7s71oiUM7iHJB+wkY7l67cAIsnk/armEaKnnasUFPpOtqhBc2PJV
	 nbbtoH0ArOk1ScpbeYdQAVHAT57xfWmvADC/PhRFSTFXtNe63i49dfTzI2tIrSA4i+hyD
	 +8GaQg1tkw5OXc2Zz67QL6sbiXeLvEWLv4q7UKeqLr/XeOmYxZSz59ykpYxV8ZUGdRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqPhxHpj;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED543606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED543606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqPhxHpj
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so665775e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281046; x=1797885846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
        b=AqPhxHpjc9sZLCS5z2rAXMjGkRq1SZOdLDHXHCKLsVyd0jgArrHYLQMkVFxtWwDjP3
         NN6LPrvUTytJW1kJJpisgweDQFR/E4j0bDS7uw9Y/4grj5Oajxe1r7Wpaa9fSvIiJ+YD
         CNdC8br65z9Lowil4uuqDanOdIqRqmA5hRGgzqFs1JRVQGc4uNKC295G495araGcK/ud
         cgBeDioU4/e+aOEjnV5jXoS/dYE2MV0BHQy9x/9S8i7Wuf1N0H60kI8X55l/6PoD09U1
         v7vfQyylXBzQ4mfoTgRJA5Zf4qluzmdV5LAujM2DHUEOuJWZPaLvdgD8RTfcAgA2Rcz8
         wKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281046; x=1797885846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=prMBYYDD2hm0B5v4Q//8O9Cv2SitcmqPxIxE+WlJMi0=;
        b=NLkxYYtV/zvl2Mfma5TU4M1quPkeRwKRaqRRG4c9InETk3AaQ9RjVDqfg/oVx8FT2A
         V7dxJ4hAeJ2x5Mi3v+FzJ55M8i/swpyGzQc0sozMBBRuhp0UV4I0c934RKdSrzsOMsVH
         9kZrfluTWEXedgLTa43pHVzoXQT377ydkyxMCRsV7wLwYiOnmraEeUNWyq/n2VeJFcro
         VS++x2VkFs0AFY9M1qtD9Cq9sd+5mAGRYk/yXk8OkmMYStK21MT+aXlXw45r5PSw5qkr
         Es6xUpkeVqTapDxs9Mg1wpkrdmKN3WkhnUGG8HARei2e4s8hXUdQFx/p90DoTqZhIiqM
         2J8g==
X-Forwarded-Encrypted: i=1; AL+hErH/GOrP/IKjXoNV3s70/Bo/IIXKcbshQTEYCLvnwms6KjF7AymRs/iy0I7poHmwU+9qttifIoA2imDC+l0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tm7ia85FFB/EOtQcF2xa4UzO0FAYp+8r/WuDzMC3y2bXkNDSW
	KYqGJ1y0Arsa25wCotghPT/j8WK7r/SoDMPsKeoXX0jSvAdXWWXjb3E=
X-Gm-Gg: AZFdTZe3zGb/KhECtONHg5JbNspUXYvRiutzuDmFvHUQ57C0HUOCLo2as4V3Jl2A0fE
	/p47+rq23iUBJH/iwI4IL0uFKiMIR9qJIV0GmG6WOgvxCGIK6iLb88Mh7pOqwLBH1xeMG6WKukT
	aCU7Ag0ReVAvU25pm+DqWnKfDSgzTWg61qJ+0EHzl7Wh9k0eykf9mVVcg5cuQhYRh0UGU+OwAON
	UlEknnDaxlVwD3WZYCBwkuvfbigMiRMY9PRK4Lz91QnFenLeNImYSyf4OOXPq0t3dMDBz267ySq
	lwIDhn/62PmFsULLQE0ny4+2kHvPAVdZjYjQ90v3CTc52DzCUZfyCfzkyZznuxpJAGTaLDurB0U
	0CWVt8nHGz90cJcoqucwufPwGt5e/yC0n6e5CnXGX1RBp6xf9yrkxKk895iBIRjBjSXSTJ6/LQz
	C6SlhtvinKDatQIVsfaKgGi6fCha3701ih0uLhAO9qEVMJKIVzACmaU3o9Cj8fRHPaX+c34wPmS
	sd/BWnSlVz0wbVjunnd5PenrniNOq+tutyKCHLJj2AMePjFjNOgSkVFeAN+3NVwUo8vXEVo8tsi
	jZ0KgzTejEyAxV2Ca/PkI/lQauoqgao9OcrPvh3v+3Pt8p8+yOgmlfsHZqGVC2GbTbPnn52Z
X-Received: by 2002:a05:600c:3b2a:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd84dc6bd7mr65342555e9.27.1797281046349;
        Mon, 14 Dec 2026 12:44:06 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186db3dsm345371f8f.3.2026.12.14.12.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:44:05 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and reset GPIO
Date: Mon, 14 Dec 2026 21:43:45 +0100
Message-ID: <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com> <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Andy,

On Mon, Dec 14, 2026 at 07:28:37PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > Enable the optional vcc and vddio power supplies and pulse the optional
> > reset GPIO (minimum pulse width and recovery time of 150 ns according to
> > the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
> > regmap and reading the device ID.
> 
> Since there was no support for it, just use reset APIs and reset-gpio
> driver instead.

Good point, I had not considered the reset-gpio fallback in the reset
core. That also helps on our board where the reset line is shared with
an audio codec. I will switch to the reset control API in v3.

Thanks,
Gianfranco
