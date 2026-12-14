Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281690;
	b=PhEefVk8TPRDD+bBxlp1t4jdDmLK1dCbOH3L6ZfpFQA0JGfA6ChtgqEt/yEg7q9coG58
	 eiS2F3PT3e+KJraHFAUAov/u0+cZy6I1OIvEsjJEUQO2JL0U7HGhq7OTVkknMD9A1nBwx
	 A2WYek1aXCg9eKSJBvHFK2x/RpzmSYLAgqfjfwroYaZsSZQ1ywbBq9wWxP9TLNV5J4F4b
	 wiA48m9mfPfR6LgEJVlR5WFgrXWDjgxrwU7r/yaZriCECFPYxSDyX1qs4pYecVSf6fIDE
	 2D5THYpPNcxNt/v8x/KSjCn/GLqnHSe85N1taM2RaPA72zggd54EzP31FEW7WCLSJlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
	b=W0rS7WTuAtlUJUTFU7nerV7TWwxQ1x7LO+Y7YsqYSrAL2vi+33Rg5X5KbathjnLZD9Wv
	 K3QTXPDYvmvXB6Odz7ujvKN4nf7P4UM9hs9A9y1h4qUrw8iO5D/q4eDUsFQhY5sO1/69F
	 lW7/vawKMY2lXheB0WlxdfMcNGsbv7PjvKnH3N8BuhwJ6vXUKoXyg1jHls9JY7oiJup9+
	 cpugtMwWr+xDhe4/SD6zg0QZYvblEhEgz2+6+ASdT35jpSvsKKxmHGp5+ewAZ192vNz7l
	 arT0jvwuOh9vL9iUNvd+xxpTxA7X2lXkxQw8mvRLwa716dl5zP9yo7YBtpPXOBhA5nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P91RaZjp;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44A2606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44A2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P91RaZjp
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso656715e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281688; x=1797886488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
        b=P91RaZjp5tkQMesoWa2BcsTvZGPvikGiADW1l6je6r3pFtSV/6vwXvmSVY6rSNYlSm
         Ywnf3vdM4/tMd9iarbRsiB9SfFWlejTq2zVIBYnrU0rPIjZiJeRvKa1J3131gVC0JDaj
         vNGNxl/NtS/kYm4wG/9oHUc8DmRCb9aMEmL+YKc9SYCXTOpC0hVXpPGP+2fmxY/w1dQJ
         2gdvzCPcdPWzffyE0BwUhatT+mOOtD/1KVPggHonzhtcvZe1e3fr8sphE4TZhAUHmwGB
         s15ZfpCs0+kFn0W7mEl2LqzQaS+hgAUQ8nNWgiskTSvxDo116kSk8zDqIK0+sI2rzOzv
         xopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281688; x=1797886488;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
        b=B80f+bSEU9uvqGJGlQ08qqe9bwi+riZCOtGvk0RO/TaJ46oAEy5LbKvAMuAAXHd4ZZ
         Oq7wlnFzcuIWikrMPu6tJHfw+r9pLCJqnCP1W2UrfkdIg640ANsA0fwGWXj+X1RFa7s2
         1/aAQ9yPi9YYRobejPtIhNhlciB3AGeJy+61JcTjsC42N0vmRkVoylIjfVjVUzttYUu3
         ikd8HDTAXvGH2seHyyS87NBT/EznOoPKDVLxMXDG16l48yf5Lh45DpCHg8vNCofr8l81
         rCEd1g8uQbNVVp8R1vBdZzCB1UkLP+xQ3/yU5c91D3jw6RsMSQuZK3Exbodwm5PsT1Nr
         al8Q==
X-Forwarded-Encrypted: i=1; AL+hErEWNpKNnYxWlgK3noLQM5H3CCfKns51Fczs5w+n3DAf6Gwg9nR2WyhUqjSUjYRKRooeXkaq+XielyykNp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RpofGdF4LXWbWgbMsF5HMstNNxdVK9JOL+yETyccbvoJeNmW8
	CbBD18qA/VoO+NU3bMHekyB/nnb9zysA3Dj9rOsZcvdJ4ro5pe11gbU=
X-Gm-Gg: AZFdTZfxehhw2We/jjqPFi0VCF9sdlwUJKXKXB/YKrIc89FX+7WwgUyLdXDCdJy5jeW
	/TAkN0vAlF74Igb/mw3xkHod+m6ZlyoWt2TxUEsp0gydLaLvJ4rtmoF/OYxB8NzEJX1/q79fCQP
	CXI3wCtDkDblePSuVPK+5b1AJyAHwJoP4aAhVcnidehlS+WmEb7vMxy7o708zJ4R48fGry0HSZj
	Gos+WHNvSW85jClvs8/xAulAZY3rX+7WaTfXxAIw6TxC2Rn9BbAYHEpSdir6jsGjGG+1WWL0Y2f
	5OhF7zTvFNwUr7kwihC2AJOcdqpkUrUNtGr+/14OB8STFEf2FL0Iqd8uV8X4fBztMUMAm7mn4Uw
	39kOv8zy6G70b+2TJvtTKy29OzmRegYitccVfDCfT9lH2PzMEK+KJd+wJso8Ith3cG18ULq3I/+
	QsOZfefmRzDwzKOUf5jf6wXWnqmbN6/H7pEtzA//KGmH30l7a39a6K8hmhPzNZmIT/k2J9oX17m
	hDNq1/7vjKb1uPe6MNrJEHedRHarW54LT+0ULPikh6z3eFpgFUahnkfwJ4WZUSdPjyG03/VObfC
	Dblo5RneoknwIJa708ODls7m/IEcMddpFoWVZAJCgJf5qlitl2xKKTUp497f9xIMNMlRnksL
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr100708965e9.17.1797281688132;
        Mon, 14 Dec 2026 12:54:48 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80859f15sm53162835e9.0.2026.12.14.12.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:54:47 -0800 (PST)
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
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Mon, 14 Dec 2026 21:54:39 +0100
Message-ID: <20261214205439.141980-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 07:30:35PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
> > pull-up / pull-down resistor selection (register 0x0d) and enable
> > control (register 0x0b).
> >
> > Expose both registers in the regmap access tables and wire up the
> > gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> > PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
> 
> Ah, I don't think this is the right path to go. The proper one is to
> consider this as a pin control + GPIO I believe. We already made a
> mistake with gpio-pca953x to not converting it to pin control at a
> time, and now the burden is much higher.

I used .set_config here because gpio-regmap recently added it in commit
ab91ecbc3224 for this purpose, and the chip is a pure 8-pin GPIO
expander with no pinmux or alternate functions, only pull-up and
pull-down resistors.

Since gpiolib already handles GPIO_PULL_UP and GPIO_PULL_DOWN flags from
DT consumers, hogs, and userspace directly through .set_config,
registering a full pinctrl device and adding pinctrl DT bindings seems
like a lot of overhead for just three bias settings.

Thanks,
Gianfranco
