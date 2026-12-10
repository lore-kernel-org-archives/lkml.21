Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796882766;
	b=GqydAtGITkrfBC/QgFnFAoYSuvOsj83+O8qrBE/rp4rJORi+Pfp1mTnqP59qIMlwzGZ/
	 URaAHZFVjIHHXVO4ddDaPYyxRFK7jQoBOc1wiURzw0hHwPYCYFYU8DW23unP6OsCQaDCr
	 lLZyqZMaWxPI8KII/FORYx7f82EssVgnEbjQjKo9yMDMba5I4YBfVMyfVgmqaUOkOetv9
	 977/+T+2bjJB0pKzYbg5MQ+zCxlR1Nn51AhfKGkJPdNYjAY2qFaCzialQ28HJKFFCFG/n
	 5+XA51y6NQHHzzzRNE4TO905ShMqdLjOPMiArmkOSAjUa9czTDrvWNGTokYu5zsSYnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
	b=nFHjjx9+c88MmRnOoV7YYpR9XkStt4/8FaP4olG5HlSsxkJb+zZBsRrfh4GV07lVCNYQ
	 SVRebb67FarpPAH6OBCHso/ylFntQfLhhJK00USDWN98XO+E93aI355Io5Tp93yl6K3o7
	 xjvZHqj1bYOhXrg/PsCp6bjeqjGhfUYLogj7/xvj1GvxpI7IpXO7GqTQpN34S1Gz1EYMU
	 B1AS6Zz3d1uAEG4IJuojQqVO/4jh1FXeED7ogEAlkKmHcRhayGDTH+402OvQDVYpFtp/f
	 9IbQmfeIyV7lwFRQGhAnF4rHVvJhKO04FiF2IUIxpvoUySPh0uz12qfRjCdW4G/ikYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=nIaM8I05;
	arc=fail smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C66E606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C66E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=nIaM8I05
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5273da69b9so269380966b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:06:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796882760; cv=none;
        d=google.com; s=arc-20260327;
        b=X05JJUfaHyeNJzzGZFd9/KwM+m+NlXtQq7Ia+Yj/5XU4YZEs+R2SlluHOEmylgtNSQ
         RDwCwE6wMKNCn2dagp6wOjKyfRD5kgS4QX49BWgM7o8yyNNOyD8LTHEFx4xTQGzX8nWf
         iYjv/N859UIOZv645+feeg5cQe+LgdwidOroTVktBHHmWkwqgH/2SEmQ7AjCA37uBD7E
         WBqvRRg4e9LkRQliOF8PiXk7Nc7EKSHKtZhHZborsS4PmXC50sHa+U0WGePxz2wudPMu
         LdTab2tffJzZZIMV5zPTyoemeBHR7h0mdpO9k2/eV3CQ0Pq7QV/iwBcKhFdg1u0zlPMi
         z+eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        fh=55OCZi7nWX60gn1C7g5vyrbdVmTzJdt9RIxhxfeUFKY=;
        b=gra0JvzguVsJ8iJlkQKcDmQ1gxRYd1WderZmSw9WjbsrfpqqPbyCk4zGXcFHOHpJNc
         abJdMLuTXugUyzOdgdJLZ237UJmsIzuOCAX7l730dzn+kV1d2L/2I3612tpc0Tk0xfOV
         0QloYnh1OJg6+JMEgdhCXkng7ywIxaueUtlg2PfSW6T8y59rjC9q/KL+JYC5bUFCj5x2
         l3Ew18A3Pa/g34VllEO/iUUu9R2rF1CgaZOU/oOPFgM6SfTB9OlqUDyh8KfXAgh58FxD
         2rYbeStGar+4phbr8TPji0i4PNQcpF0Cknb2I6sCr4xZ3caUaDzgMWWnGqeOhiNy+ybu
         1F+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796882760; x=1797487560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        b=nIaM8I05uw6xmMnl1MVU/Lt9vJAhpJJZOxNeNelwV7A2kRItf7n/XHVagyjBdsKAkO
         7yAYDribC4oNsZIeh+s3KeRnGmzViS6oghSSf3ChobFe+IiAfNq0/1K4uEbJfHp7LVDw
         PWnsHiNYgNml2wgIQgGnMgxBp+SIkykunU8/9kXJCwZkCTR19zIZT1e9rvoZi8FGVrHD
         pXpJxhcPHWO3P/aYMwArcPB/7hPebN1auhqj3MzKImAZ6emY57D3J9/0dWZlU7y6QwvU
         ygD9dei81ntF0FODgw/SJolDh3MA83QFN/JWs19oi08k4mEvvjiGrV5u0H2uunf3vNkI
         3iHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882760; x=1797487560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        b=wOjpPwuCZkiMoCBB+SFNjfRZCjltpuNvfTYkMVEGgiZi0LuiE+84++N3/UtHJtYivZ
         9Lanr94U3gd22PqbFNGVJiV6STfA/iFXUATXa2TZxuJkbOeXnDEs8fUsqPkSGn8QGw1u
         r2DuHWDyJP9Lj+NiF2Y/tM3y+/Rko4Vf9T3anTljklgfav7HVaZ6Lq2g24NCFWJ24gG4
         svXbqQdpg0z3BeGwtCyVJHDoikbzrgljqByDd3ggTY46Sfhx+vcsgcxalTBh67Jy+KQX
         fKbBxdPINEY2eVOpApYEeYiLWxFsFfRXmqnlSIkNsYcGMp2+UzoFimPr2TIeJcO1nzBL
         Qy4A==
X-Forwarded-Encrypted: i=1; AL+hErEC5Ud6VfI8WXpBtpVFEWlBmuipruN9rEA0wnvVYB9hHiu50ZUV8Vhp/9SHBM8ged2hsGevjVBB/Jq5A9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/smeZR51r3dQ3D+FaPoajV5ueGbEXwtvqgIFcEoTjv5TMeROAV
	PV0adqnhE3bDvw4RsG7A8eVXsUVdFyyOfFPLkBb2pxCGHnRbUQ9klVC+jA9+7RpwbrgPzF+w5gq
	ydq+Z2To8qSgJBB1akv8FiAWQOHDU1BpsLxlNZMn1cg==
X-Gm-Gg: AZFdTZdeCj9oNuHmwN3ljgq41ZRYdWRJHIBZDRpRsplATSFkgsOVdilHBEi+b5Qjh1b
	TI1Pl8FqP29xXCHQ7M8XRhqgD3QP0mCQ6XD9t7O9eRP75Dtq2bcqnvrr5Q6lrOXnkrCRTwNULX6
	H/NHXIxIRH24faF9t4RusMgwzrzVfJmOGSKAW71SwzPewVEn8yWsmjOyOKDd/6C1Mi+D9St85mK
	niYgIyyGUaYxGf7nmElxk7LMbZssx26UfJWY3ytvBw0bH8ibU1YVg4EpYFah95OumVjsyZY5uO/
	jcAQgVxfsgkmszsMWWMJy9bKmAJzbCMzbnkdoZSkxoGUESdBwPCLMZF2gVOP6z6W4Pw2VNDg/EY
	nnSP3GJqVY6tg3kcL99Y3eYeRg+OXieFqo6yRez6rrO1ObdRmvdqwbILcPzKg3z/YVSRPnQ==
X-Received: by 2002:a17:907:7294:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c55965d50a6mr358453566b.14.1796882759746; Wed, 09 Dec 2026
 22:05:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
 <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net> <axlwCzshsLmEfqYA@ashevche-desk.local>
In-Reply-To: <axlwCzshsLmEfqYA@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 10:05:51 +0400
X-Gm-Features: Aa3M54rjtTVn-J7LoRT5jJFGq-5uMRND7rIg72qgDCa2N3HSPoluvpbt26CiL5U
Message-ID: <CAKTNdwHDvgXceeHi55Y4hB2CwqewsxWUCj2+KgWHm-c8x4geeA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Potin Lai <potin.lai.pt@gmail.com>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:13=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:37:08PM +0400, Alexey Charkov wrote:
> > pca953x_save_context(), and pca953x_restore_context() when the register
> > sync fails, call disable_irq() with i2c_lock held. disable_irq() waits =
for
> > the interrupt thread, which takes i2c_lock to read the inputs, so an
> > interrupt that comes in between the two deadlocks suspend, or a resume
> > that fails to sync the registers.
> >
> > Disable the interrupt outside i2c_lock instead. It still stays off for =
as
> > long as the regmap is cache-only, and should the thread run on the
> > restore error path before it is disabled, it only finds the inputs
> > unreadable.
>
> Can you use disable_irq_nosync()?

I could, but it wouldn't improve the situation much, because the
interrupt thread would still fire and hit a cache-only regmap, all its
reads on volatile registers would fail, and it would keep the
interrupt line asserted. Only the deadlock would go away.

My patch 2 also relies on the synchronous wait semantics for its
suspend-abort decision and for avoiding a data race on the
irq_level_active bitmap.

Best regards,
Alexey
