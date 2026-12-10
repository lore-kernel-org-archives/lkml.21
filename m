Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882000;
	b=1bSeU5Fv6K8b+RzAUYCKSAUqN1RHXJYXTRtlrOPseGbfyL3izrAEi6hmeXUt+lc3t83J
	 8E0dJNOnAX2MH7ypjs4ibJWSPdjJEK+ibrPKlkMw9X7TEZ+ysYlRF5z2MNvniFER1+U2K
	 TzA9BWVK2tWr8xG1CLGLdnsRIfjxEuUAWNGzUXcuo//t0g0wIO9qRfaQlpNinYqhY13Uc
	 FKS8sZyUzz/uAyjPta+GvG4w9+I0lFPu/qI37i/WKZswI1o+Et8KgjeE2RNN9XKcVgA/G
	 8UlaCSIdISTzuclhRdE9tnmpqqonRYkOCf8hoqWcsajlBYfGR/3cS/yqSOgsRLHVkRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
	b=MbDMlaD9OuWuIBRSj0r2AruuWVFK0IVAc2Ed5nM1FLxhRoH38FxqpXqHKVVfTkb+vli0
	 fAc1IlRPt5qk8B2LDplJJtCSAGqypw83Mb8a2gtnQfLpXDcaoCx9NkSIZ6ScJY88bb264
	 0n1yEfHhWYdmF+u5mA64ZYBKOH6EBiAQA/MfTin3rVlVztprv45wcASoXGjPUUv36WxxO
	 Zu1fj2GNHzq6Q1N7QpnjfQh8RpsAxBNYPoR3tv+uiBQNjsOJHAHErHwy//KjLE+rWomYv
	 djzBszVAp5Bq8jjSNF23SdeXARhdtBh3wdRGGgtYm6PS/KiLMB9/hMvTXPprIl7XKZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qs7LimCn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8099F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8099F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qs7LimCn
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55435ba668so269010366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:53:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881999; cv=none;
        d=google.com; s=arc-20260327;
        b=qAYHeBo+lGHtuWkViGQ3F3tMTDNn/X+RGDHdrTCMyjzLwQYhJZuBuVFl6IQHfjasd5
         JNX7q3Wz1Je2BIA7zF5r5Vio5L7gEKcHtnEKbDiJV7YdGD28SNOAaFSSIK1fsXWy74SF
         /xTr7xzsz4K5X1x42PKgcrcnEncVw4O1+ov/9/mxA9dKGkQsNZpx/LpLsI91KYtF7qhL
         dKM+z9v7NWt7xAjC17LhO3SSF80HaWDBpiJYYCbudMSbdEp7aZYlFf/tNohI4W2p4FTj
         WWbgriNzup1eqEya3wN8mVXvz+DBvec2vsbCLjir6MiQKRXZRbmTSAowrxcRPUfUgYG8
         gQ3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        fh=01Tpd/sldQVp3ePJlMjwetvONYDN9+ExWpvtd0pS8iM=;
        b=jvD4sXrCkzubojeVWPpq+iXATNKSaxxBrFz1Hbdj11M097ccEqC3NfcclPrY1y9c/x
         eua9DbtVXdFrZzNBHUFeOtxpyztCRws5XJIsv6GA0Oi+BKMs4qUjCPLThr/8zbTaO+/5
         Tgu8mE9d9E9XdGr5lG2+WJkQ2BIzVEBHOet9I0wWop0pLqVkIFPKUSUfpTZtxMBMJcBR
         6VaMwflgxTTS7aq+KOFdSCJCV8iLaQxuc4IVzbhpmFu5Vq63I6nwGJndlIwyjv/vb08T
         BFO4vuOu3ap9ca8dYvhnvtGaa9sponQKc12DT9jfbzZonLQpArPUwoOnFg4x/MspI+qk
         2x0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796881999; x=1797486799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        b=qs7LimCn8Jy1JMnOLBYmu1Wpwxhhu3Fvac2Wk0AAFBHJU88Bed2x+ribr+Ihts+CaH
         cEcHrKfd6xNlh4VMbACje6+GtpHPov+t+5XdYCQikejVcJefYpXrCjG2Vly4RdnnFxX+
         m0DXNVXve6n9TVeslY+IgvjBPZWai/sS3HDMoPIO+YFWgs2CQmXIq89UPvMVB/0VGF1m
         0QZeWlR1apET25L7XfMI72yi6Q1rkRvvFayrnfHoj7s8YqMtG2jn+5WIc0kfyf66NUAE
         845bq6cpc8jc+uihxF+YioyAv1v8Pl2ij6EvMb8iXcnthECbnquaNz1vtv90GSjLlpgT
         4T7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881999; x=1797486799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        b=oK2bl6IZ427uJXHApMRNhnPljO7cz8u9sc/8KWUFtgNxeY/8H/iX2P0oB5Ph+r94g6
         rSWxAGtJWbpcpdu+eecfak3IXcsodO6aXTbrsriJcmQIAHO3PPsy+bHr+ymRqMWw7IWE
         j2TDvoLJFZcXz2d2r/lf5HxC226zvYPO81zqLKZtKyIm1pl6wEPJ1HH4XGYpI/EumD35
         UG4dcwT2Z7vs1wHt+6of2zg1HqPpQhHEwhfP2GKqmUufNTCC9aHaYF/3e3PpRlZRH0es
         wakySJpCYmEZvk/KUT+a4/xo6FbmYkGhwxmYtNpBWYftaobAkPHla7Xy6VtsC5Db0FXR
         J2cA==
X-Forwarded-Encrypted: i=1; AL+hErG6iZRpzwjThn70GUohiAgvTjTffwk6XWdBKSd/wOnebvcEz5JLhRQ0XRftyj9gQR5QWuGZGm+CdMQGQqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCOop+IOWUaRL6tb57WyQUK+GXLcXVFrkSeOHf7CwUFyoKdij9
	OCFPW/uiL9FHqMBMCPQlFhyd6hgx2w9Ntzta1haBYbGcY/qB5sFHGXdHI96Bd0/I/Ex4uVyipmv
	76K0ChqTIi1934shxUxl1f817dsaL/a49sa7t8R0ADQ==
X-Gm-Gg: AZFdTZc7Munh2MjD17KjNL9dGcmi7uv8dKRtuDfqXOAfVt9/pa6JRiPghZP7PQzUygJ
	+dQtlWdLZAtUfQczt0GQ43kDFgHQZ6iBPQLnpWnHcZUsHQYSQztCnhIuiVx68qY8PRcKEOBvJlM
	6FLqO0N3CApvcioJUkbOXyDhB1exAEVb/VsOw3vM42mKs7TaOBXB2zITruV3MxIvJK8gnqJf6CJ
	CrYdW1kC/LeyNM5AhlSvg0XvKkN7UnPixS5tWiSrvf4kM0atk4zxR9RgV+fgPLbnVMwcMcYwqE1
	YrH79zYr/K5/e6MbAVEoeO3kLMKe2XxTpfWDOVo9a81/jO+jp8KjAogflja2rr5buAObH3Z8Adl
	FAp135iHAVpW+UroopNQGHveSNelj0L1wZaaugFVWPfU9CnM5ftl4rs1Ddz85rcxNfVvtxg==
X-Received: by 2002:a17:907:a4ca:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c559645612emr396623166b.11.1796881998957; Wed, 09 Dec 2026
 21:53:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net> <axlveP__WUTct3uJ@ashevche-desk.local>
In-Reply-To: <axlveP__WUTct3uJ@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 09:53:10 +0400
X-Gm-Features: Aa3M54oyTtsvJfnla_-kHj2_g4gwSYafvDB3DS11GK1C4lguKNIjQizK9wfEXCY
Message-ID: <CAKTNdwHWELc+E310BjvfesTPqqnFPhP4uhPje4PSeKK_hT3uGg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Potin Lai <potin.lai.pt@gmail.com>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

On Wed, Dec 9, 2026 at 7:10=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:37:07PM +0400, Alexey Charkov wrote:
> > The pca953x-family expanders only interrupt when an input changes, so
> > the driver's emulation of level-triggered interrupts misses a level tha=
t
> > is still active once its handler has run, or once its consumer enables
> > it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
> > USB PD controller goes through a TCA6416, this loses messages in most
> > USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
> > thread [1], the driver stops getting interrupts altogether after a burs=
t
> > of USB PD messages.
> >
> > Patch 2 makes the expander read its inputs again after handling a
> > level-triggered interrupt that is still enabled, and when one is
> > enabled, as a level-sensitive interrupt controller would raise it again
> > for as long as it stays active.
> >
> > Patch 1 fixes a deadlock that is already there: suspend calls
> > disable_irq() with i2c_lock held, which waits for the IRQ thread, which
> > takes i2c_lock to read the inputs. Sashiko found it in review of v1,
> > which made it far easier to hit, and patch 2 relies on the fix.
> >
> > Patch 2 does not cap the rescan. A consumer that returns IRQ_HANDLED
> > with its line still active storms on any level-sensitive interrupt
> > controller as well, and a cap would drop a level that is still active,
> > with nothing to retry it for an expander nested behind another one.
> >
> > Tested on a Flipper One with the FUSB302 interrupt going through a
> > TCA6416: Ping floods from another board at either power role, suspend
> > to RAM woken by a single Ping and under a Ping flood, and USB PD
> > negotiation with an iPhone 17 Pro. With a 50ms delay added after each
> > nested handler to widen the window, v1 hangs in suspend under a Ping
> > flood, and v2 does not.
>
> Do you need to add anything to the documentation?
> Documentation/driver-api/gpio/pca953x.rst

Not that I can see. The documentation file describes the hardware and
the driver's intent; my series here only closes a couple of gaps at
the edge cases of that intended behavior. I believe implementation
details are better explained by the code itself.

But let me know if there is any particular aspect you had in mind -
I'd be happy to expand on the doc, too.

Best regards,
Alexey
