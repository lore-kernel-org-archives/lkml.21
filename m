Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798533495;
	b=Q1KCPJJViJg+Q05Nued9tGrBYhypiY0y0NYMQhxjzPNSW+9oeLAEhexpv8keVrzKV/Mw
	 GVWBUEBjeoiZSvaQyQJTHRlRqAk5V+KCMjrq+YtY7QGKzngW8hB867yPH3mKqLdOZeEjU
	 Oqg1iaHqml1iu4uZdCULQm2jnn0M4Vgn0dVWECJ8/ZX2Ww9dES6vXiTc6H3FNn79QydIh
	 R8ClbB3njwosb7x6bqQuQOYZKwmDFynNg+9FWfnk2e9puKhXyR2SWKggQENn55xYTFhsR
	 5P8VxWdC/zrvfuLxCNDpb6IUXikfZCpspfkwJwQnmjRmuvUJ8zttgyWERzH/5hTONJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
	b=ijjY2yfpjJkVsfbmyyoF12+Mp+W29qtk52XOrdFF8UBsif8iRU7hdqfW0Wm+V4bDH2H0
	 k2nAg+pDbq0V+Ol3hyoaz5SicZj0n1uyDn99K6xVcOKq7ylnh/XS0pmByOjVAXvgvByHn
	 P8BYXimxN3RXwope28XbwOP/ncOUUdms99UEY41AdlH9rmOA2Grex3oOFCfOg9+H9EbEA
	 PHttdtlMUSa2N8acVcCJt42gwvh8b+OMC/PvSgKhiyfJk8FMPaHV0whF+Amrc1n5UaCY9
	 C5ovQkiRYp9zm8gqJPRxkRdXGIT94mS9KApodEefP8UlaVqt2fXB8sLuMKqDtaSfiTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9uBn7DS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC503606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC503606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9uBn7DS
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566cf8359cso919431666b.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798533493; cv=none;
        d=google.com; s=arc-20260327;
        b=gIKRZ1A5SdIUnRUhJKl+s5e7BRAwQbH1pCbJCggpwi5upCwl9pl1XrIbdSOU2Bw1bt
         Vr48IPdPVJd02Tb44+RX4LGyo93CqF8w4imtxTYbYuGq0c5p29rYS+WvxFwHniRQ+rZW
         KsKQjHLoIWRrAXD0nrMvDDH/u4XE15QW5AfXXf97lAK0eW86/FHTrHV25WWXpdC1Vmu0
         OVM+9hzFEnQXJU16MhgdpPwJbLHdMmd8Pl8Aw+v6nj4VejTkjm0Y0DiKGNM1igxB6kBB
         Pz3XN8zE/nkz13pGYpUopqv6qi9r72LFvCbO+khFIqhDLxPF4eaXR1GUogPm0VHxuLMk
         lbQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        fh=RJZb/w3mwkkaNjcZwteQmY7hQP7BkRLqNm1CCVZKxIk=;
        b=ZDATXK3LipqN6UsI9BQHhRhYYsqYaUBEktFiLCMei7DToOcqEp/sZ4VbVk/Ky9KWWq
         q6INh+uR7Mo+uROILH5u0TpifFJhdx92ccAxA4mHGr/4oHCz0+R0lKB4HI9Zvg5OHAVP
         PjOgm3GDw6VQ993IzOgzGAFdssK4y0maXQ6yDwkkYlcEttV6vG6w36rIOXErgz4JxhuD
         aeF4IfY9X8hLY3uDUHfl55RbOMMGg9HuppKfkKzfipL9XQ4puMvzmEzQzVfhhE3o34vT
         bxaCdVa0IV7h9Uux0aeelK5uOMdUi37iiKeukQ5KarkrLxIuSKlmW6eMVjtPgigVMPMm
         Xo/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533493; x=1799138293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        b=L9uBn7DSBk7c5neEIDE+6D4LUsTkX2hQnRZJ7e9s9yE5qnXYXYxVPOL7sLwDa3kvJu
         7hklHIgupc1YsMrEqlzVjyd8v/0fjKmJ0CxDTxo4Q+fGKg0htWhUwKFmJySa4uGrT8v+
         WQTrAV1tKUH+9jM8JuCAphUtDr5JE6V4aap6rL3RjpUIuATSQ6izrm0pCHSwWYV1NdTA
         4mKCgd/rniiFciFv7upmi11hGCS4gcH+xISttlw2sR7D69wnQyeB9khfrxDjm1wIHx3r
         91GRGmarZMvtHW22Hvz64h86KdKyGr4Ff+b0YJNKJSPNiCt5vBgGYnjvZJ7orzSMJqkg
         5Zkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533493; x=1799138293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        b=xZRNHWiK4mXoze/WHoSmfASuwYzfaMbemG8BU5WoVumtqv0LiG0L6NiF6Z5Oe23QFq
         aisDZ+4KZbw+uLajjHkETFKjqw/6GqSL7S31AVu3BJccMFwRnv/fKHyczBI97L40JdT9
         4nJnFjQA8McpFWGZT2Hqs8ZWLQSmnZKLZ4bj5nkfdgBwwJE2RpnqJBnm9IbgyRjHkhZ8
         xswyJ4t7CHKd5conDtJYqOXvY23+sG+ReJqWN9fIrDrVIjAFNMwFLcVvZtF8gaz1WKqw
         pIak6kX5QIYgK6ZljPTVli9ZUHSduvWyjjw5212+LNCXiJX9LPulKaCht97YDSG6gYqI
         F/lA==
X-Forwarded-Encrypted: i=1; AL+hErF/qCNjrnwvsYapr0yjF8faUb+hzubvvFDXTl+7SPiz3iYm3GP8RpdzpzOK8x8UcwKVcb4/vgBlNbZWStU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhs+Zb+x4VZdt9OCG6DlTSmbrv75iktoF0bUd2TUdDQV74Nq0l
	ak/4QFc34uVEygJYk7klZzUup52MCrgaOJdlfuJVSvEEuyHzi13cMvAp0Y4CTGGPnQNNWEapKY/
	ICc3/GjM444H/S5qDwDUxQKhK6iL6b+I=
X-Gm-Gg: AZFdTZcHUwd18cG1QlfznEUnXiaCHCBsb7IbvLlh6htPhNwB7mecDy3wm0XKImGUa1A
	h1wnjt60SkyPaOR+6ARlxNV4jLghT4L9q8+w0oWACAFSYhb6K4oSEDxJQ8M3DadZGA7PZoC6b0F
	sXVVqC3EZ2Qo+pqwRUV/WEcbvvNDOJGfowhojwXcZqZCuDOFgarFQyG+nDBCufJX6WiwDX1tHr4
	VsV4Fg3alllnxl3gR7xlyQaJRUSaeRHMHQK9J7uqKCSX84ffnen/rNUa3T3wQW7jSjPQUdddaNX
	tytEFmN0uzE5y6+ke49SlHUoG0ZQR5IM2PUMusiyQGWNnN3a8kPyAmwuVkRJ1dAZ9qiwaacmgDp
	oNKsCfCQ7rwMKJFeRWfCC5ulSwP/48jJjEhA6RvRMOScz1w930cQJu9tHzoE=
X-Received: by 2002:a17:907:d27:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c59ea82955bmr1336592466b.46.1798533492907; Tue, 29 Dec 2026
 00:38:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113084852.32727-1-fyhsueh4linux@gmail.com>
 <20261113090229.32838-1-fyhsueh4linux@gmail.com> <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
In-Reply-To: <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
From: Feng Yi Hsueh <fyhsueh4linux@gmail.com>
Date: Tue, 29 Dec 2026 16:38:00 +0800
X-Gm-Features: Aa3M54r3ZUJXjId74PiqMcj93MuGlUjEInU7mBngS0ZDRGYxDy3oDs5GcE32ggQ
Message-ID: <CA++nQiJ4rbA=-rrVk1iXFsqb8zKWHE3rGdCN_Pf2QfjPF=V-5A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] Input: keyboard: Add Nuvoton MA35D1 keypad driver
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, ychuang3@nuvoton.com, 
	schung@nuvoton.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, u.kleine-koenig@baylibre.com
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Thank you for the review, and sorry for the late reply.

On Tue, Dec 1, 2026 at 4:39 AM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> On Fri, Nov 13, 2026 at 05:02:29PM +0800, Feng-Yi Hsueh wrote:
> > +obj-$(CONFIG_KEYBOARD_MA35D1)                += ma35d1_keypad.o
>
> Stray space before the tabs.

Will fix.

> > +     bool running;   /* protected by input->mutex */
>
> Why do we need "running"? Input core pairs open() and close() under
> input->mutex on input_device_enabled() transitions, and suspend() and
> resume() both check input_device_enabled() while userspace is frozen.
> The only case where it makes a difference is if clk_prepare_enable()
> fails on resume and a later close() or suspend() calls
> ma35d1_keypad_disable() again. If that is what you are guarding against,
> please add a brief comment; otherwise please drop it.

The running flag is needed only if clk_prepare_enable() fails
during resume, as you described. Without it, a subsequent close()
or suspend() would access registers with the clock disabled and
call disable_irq() and clk_disable_unprepare() a second time.
The extra disable_irq() would also leave the IRQ disabled after
the next open().

I will keep the flag and add a comment explaining this case.
I will also remove the unnecessary running check from
ma35d1_keypad_enable().

> > +static void ma35d1_keypad_release_keys(struct ma35d1_keypad *keypad)
>
> Input core already releases pressed keys on suspend, freeze, inhibit,
> and disconnect. Only plain close() does not, and scanning keycodes[]
> against input->key here will emit a bogus MSC_SCAN if two matrix
> positions map to the same keycode (it also checks input->key and
> keycodes[] outside input->event_lock). If you want to release keys on
> close, dropping the synthetic MSC_SCAN would be cleaner, or you can
> just drop this helper and let input core handle it.

I will drop the helper and rely on the input core to handle key
releases.

> > +             while (events) {
> > +                     bit = __ffs(events);
> > +                     events &= ~BIT(bit);
>
> Making "events" an unsigned long and using
> for_each_set_bit(bit, &events, 32) would be cleaner than iterating with
> __ffs() manually.

Will do.

> > +     keypad = devm_kzalloc(dev, sizeof(*keypad), GFP_KERNEL);
>
> Please use devm_kzalloc_obj(dev, *keypad).

Will do.

> Patch 1/2 adds an optional "resets" property to the binding, but the
> driver does not handle it at all. Should probe acquire and deassert it
> with devm_reset_control_get_optional_exclusive_deasserted(), or is there
> a reason to leave reset handling out?

There is no reason to leave it out. I overlooked it.
I will add optional reset handling using
devm_reset_control_get_optional_exclusive_deasserted() in v3.

Thanks,
Feng-Yi
