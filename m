Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282470;
	b=kzrX5Xg1CdYHtmj0U+Gax4DjC2ANTFbb+bMVbVBB/z7JWB7jtDAWl5i3Caxu2yDO/SC9
	 9fdkTgC2SlhJmqBq6HfHv1hhNm1BG3zaif5mSPnzze/eha8sKnkWC25JRvfX3ysTxStng
	 7IQKatET8TIs5d7kwoL+4lrp3Dr5z+yHtaXOP9sx7PI9w8nF8sk9Ypn5tnGipdSzL10l6
	 LblogoQzrKTfON0yKtaMtioPxh+Wl0a4JV6Y5yGhqi3OgHEVGKbSNFhhgbVmTmEscfv41
	 YZaM8PrsFQJbWpmBWLqEuEUIPwt4M4CYRe0KIF6UKlSs0zQbW1YSqJIoTS33huFzLag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
	b=uzBKBGQ5WCJ1PW2M1zr2fFGBoL/7GdMrMUiYIWHd+j7UU9KmaRDoCE7UHQj7+lkyWMLf
	 GB6lhNYHnsuU41nWLCyD1CmwBz21gf2Lk6tAtnzh/jKfo4lvJ7aTYEv2cbKemuz1YCkRz
	 9gV2MrMay1g+i1nq7Copi5t/oLeOyi2Yf222FrBO6l/8lnUVEjClK9F57kbNckLvgrWfV
	 wYtsvQWnYkWkHT7VODHhy3YewTLl/POgAY1T2K2Lc/rzOdS9eMUPeJvpXK/2Rvvt7TGsx
	 pE3P+qaSckwGnPTY6rpULKDASMcuJ4MAYjAJ+ml+gR3qi9BtLS4CSGPVxTllIJSjjtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eqq4Bxxw;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B95D606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B95D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eqq4Bxxw
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc36889656so666045e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282468; x=1797887268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
        b=Eqq4BxxwbpSAanmIajBBYU4MTJ7oeb978PlbZUFMteQv7zgZPO5qcwi+5BLivLBpNj
         OelKiWYFkvPWb+95UW2PlgqjuVNJhrfCsCe4XO3xI+5jZ5wmLATEFM6SjVZzM05UaZAx
         121jec1mrAuyL31D/TGPsmsf6uKu6oe/wosrh735Gy5X4Zbc/vpezlJBUdf/h8AFK5yL
         zj0HLb6X57QLVxshZqbxpbVnpx48nknU2NjJ/F4MWC9K6LMYDwJwoVkxYoL/cG60HDA3
         8UMa9+pGqHAJ7C6VqR9S982aULuBqFsy4r0nlrkT256PGxz3lzExo0vkJNAisPQ9GbMF
         hAkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282468; x=1797887268;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haAFn4T1u64pxUBgeShiAUSaTmJJr7O1MBjvPfpL0bM=;
        b=JYMHU6+isfPtZRh4pLNXgvir87+z1FMr4IxxYPq0TT/oZYm7SKE8CSiE814f1lvIh6
         gGagst22X+NHiwlcsZjnQP3vSbmoKamGMW/hWf+8x+hsacsWmC2HseLzYntOmaS7WkSP
         FWZn6ePVA5yG0R9E/TzHacg+8L+7zwknAL8KyB9eaKUZITtjo4e6ps/8R5C3TzB28CZr
         MVOoanBu8GUeSxdCxYSJqsN+iTmjzzkzYF+Ap49dgmOtEKeHitKZEJ04XqipnQqVGURI
         OK/RuYmiI0hEpkUyA2oh3XA6E3WXdlxpRtnfsSzyhCSl5KoGL8yS3yXvhpXgAc0YydJ/
         LO4w==
X-Forwarded-Encrypted: i=1; AL+hErHA/fzzDk2fy3YhON/fR/i7aGmimOLwppyI2mNKSd0lmszqoSETzPqFgRNsDtS3Xt+JsaHvXamt+ngs8hA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J7W+QODbxkmpgOmPXyrfg0Lbr+dJLk7K6+5rXlK6rsUmRYPfJ
	HQVXRCX3faOeK3muQ7HJszhge745amk1rghOKdHN4EERYuvAGzsPYG0=
X-Gm-Gg: AZFdTZcXS0t8HkmbdYlgVno5YVojrpxz/62WOMS0335Xxuq/RB8cl1VdH2J9OsLfrqD
	p24+IpHvxz2qdgfgIQIbpSmhUfSl6PrUPLLFCabZCcw5RyVUI2OrrhiHWAuJIm+eB/baghzVmdZ
	ysMXjaLDLFqevk23DSQIoN5Ew4nAqAz88l5GNOodf1Er+WBQklHO8eDS/d6zo5MV5N8gpR2HpA3
	1RFBU7NLPHehQNs8v2mHLAvNj7YJjNk/kk3MuS94Gqzud5QNa/zVF3SL1yS8Y7Jd5x6dfo7Iagr
	iuDh+DgfLTvFX3QjECM5oHPwwbiFfnqptDqgGPGz6GoHl+kLb08OUXt2Z95A+M2RopqoAeCaRVl
	RTvmJEj9qWoYupUzLP2x4IUcarTJJZpt9Vp8w81npB7FJXP6L/JOoT/K4RmPkBBnQ1paseA1pIk
	JqfApMT6Nqv8HVpWaVX49igeVuS+KZu+bZp7sKrLFWi2/3/iSQ1C8b+yqxxZSdN2l6e1n4Zpdg7
	YH2WSAwxB+BB37XrYz+DhQFpHrxpyOfCWVwYnxPmuBe6diWIHTpl89tgeAJ0oUsw3UNeWtmajTD
	TOjIN00k7EilXm0oHpk2VEPZOQAZXoMsixPyVvnghoGcEEc71JJE9m4FG3vPdMNy1uS0/jo=
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr108037065e9.7.1797282468343;
        Mon, 14 Dec 2026 13:07:48 -0800 (PST)
Received: from gm-5411 ([94.32.51.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm85705e9.4.2026.12.14.13.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:07:47 -0800 (PST)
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
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
Date: Mon, 14 Dec 2026 22:07:31 +0100
Message-ID: <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com> <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 07:37:45PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
[...]
> >  #include <linux/bits.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/delay.h>
> > +#include <linux/device.h>
> > +#include <linux/device/devres.h>
> >  #include <linux/err.h>
> > +#include <linux/find.h>
> >  #include <linux/gpio/consumer.h>
> >  #include <linux/gpio/regmap.h>
> >  #include <linux/i2c.h>
> > +#include <linux/interrupt.h>
> > +#include <linux/irq.h>
> > +#include <linux/irqdomain.h>
> >  #include <linux/kernel.h>
> > +#include <linux/lockdep.h>
> >  #include <linux/module.h>
> > +#include <linux/mutex.h>
> >  #include <linux/pinctrl/pinconf-generic.h>
> > +#include <linux/pm.h>
> >  #include <linux/regmap.h>
> >  #include <linux/regulator/consumer.h>
> > +#include <linux/seq_file.h>
> > +#include <linux/types.h>
> 
> It's a bit too much. First of all, create a prerequisite patch that
> follows the IWYU principle.  With that, some of the headers will be
> gone and some will be added. This makes this patch look better (and
> previous ones that add some headers).

Makes sense, I will split the header cleanup into a preparatory patch at
the start of the series.

> > +static int fxl6408_irq_set_type(struct irq_data *d, unsigned int type)
> > +{
> > +       struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
> > +       u8 mask = BIT(irqd_to_hwirq(d));
> > +
> > +       switch (type) {
> > +       case IRQ_TYPE_EDGE_FALLING:
> > +               chip->irq_default_state |= mask;
> > +               break;
> > +       case IRQ_TYPE_EDGE_RISING:
> > +               chip->irq_default_state &= ~mask;
> > +               break;
> > +       default:
> > +               return -EINVAL;
> 
> Where do you lock the IRQ handler?

genirq takes chip->irq_lock via fxl6408_irq_bus_lock() before calling
.irq_set_type(), and the flow handler is set in fxl6408_irq_map(). Or
were you referring to something else here?

> > +{
> > +       struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
> > +       u8 mask = BIT(irqd_to_hwirq(d));
> > +
> > +       if (on) {
> > +               if (!(chip->irq_wake & mask)) {
> > +                       chip->irq_wake |= mask;
> > +                       chip->wake_count++;
> > +               }
> > +       } else {
> > +               if (chip->irq_wake & mask) {
> > +                       chip->irq_wake &= ~mask;
> > +                       chip->wake_count--;
> > +               }
> > +       }
> > +
> > +       return 0;
> > +}
> 
> IRQ core has a reference counting on a wake IIRC. Why do you need all this?

You are right, genirq already refcounts wake depth per child IRQ and
only calls .irq_set_wake on state changes. I will simplify this to just
update the wake mask and call irq_set_irq_wake() on the parent line.

> > +static int fxl6408_irq_map(struct irq_domain *domain, unsigned int virq,
> > +                          irq_hw_number_t hwirq)
> > +{
> > +       struct fxl6408_chip *chip = domain->host_data;
> > +
> > +       irq_set_chip_data(virq, chip);
> > +       irq_set_lockdep_class(virq, &fxl6408_irq_lock_class,
> > +                             &fxl6408_irq_request_class);
> > +       irq_set_chip_and_handler(virq, &fxl6408_irq_chip, handle_simple_irq);
> > +       irq_set_nested_thread(virq, true);
> > +       irq_set_parent(virq, chip->irq);
> > +       irq_set_noprobe(virq);
> > +
> > +       return 0;
> > +}
> 
> Why can't you use the gpio-regmap IRQ domain facilities? Yes, you
> might need the MIchael patch series to be applied for that, but that's
> fine.

I just saw Michael's v4 series on the list adding .create_irq_domain()
and .remove_irq_domain(). That also solves the probe/teardown ordering
race that Sashiko flagged on config.irq_domain, so I will base v3 on top
of Michael's series and use those callbacks.

> Can't you split PM amendments to a separate patch?

Sure, I will split the suspend/resume changes into a separate patch.

> This code reminds me a lot of gpio-pca953x, are you sure this HW is
> too far from that family of I²C expanders?

The irq_chip bus lock code is inspired by gpio-pca953x, but the register
map is completely different from PCA953x/PCAL6524. FXL6408 has registers
only at odd addresses, inverts the direction bit with 1 as output,
boots with outputs forced into High-Z and a reset interrupt bit in the
Device ID register, and triggers interrupts by comparing inputs against
a default state register rather than input latches.

Thanks,
Gianfranco
