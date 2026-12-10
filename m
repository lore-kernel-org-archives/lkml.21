Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796881386;
	b=eoISCKe54rstPNY63OONF4bH9K+QBlq4DPAk/bpYcyDo9ZTKZqd2oVwtBSjqcJz4ISAE
	 M5yEYeb0iemXdJZYLR8LoVXwxbXm4JKUrOdrePhEFmvf535Kyprnmx1yWfmQXgmB7Y8VU
	 DgGhDvc/R5uxZzXkEQNSGDycJLUp3NqPGCsdq2+rrkatiBPePhf8yXztAzb+psJQ1N3BG
	 u41nkuURqnOnZSRhU7/4uyt/E7sKF+Y++D3+NisdneN4lC9vXwkgXjuyw0HGyPorB+R58
	 28y/ytOcZksAX+V8ecbqDhFO8xBbhYzwFq2kar/oRs12aXRe5xfkDf87In4/4qo0+kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bpnPRyaPFXAJqrBmKenMd47Pg9agpP8dzqcGpZHTIW4=;
	b=Ixlj3M3F9YWOGxai8oI683VO819ysfaGDMV0qVy9FljxOsxVINLyIzEw2hIBkXzpccnj
	 HRcN/5E281Jm08tHsesTDm4BuW/PXf28Jwv3h4CfUbVnS1m8VeELDnbBMpq1ib5B6XnbT
	 tXVZIDUNmCPa6OYzgbDeSfwe2QnBCkjqU0AU7E76A/xh+wqHUwbtPKjNp6RKaS+lX+jFn
	 sWR46VTy+0D1z+fsamD7wFY/LcvGDV2RXe9zSCNAwHL2UQFjr/dKNkH5gvk4XL9aCJS0r
	 EABViYF1jaEMJ1hBKhLzmbUJM+qrAEk8SqbPg5cuWzLyGgQcQyPeJuASbZocti+AXJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Sb8Dg2ML;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22653606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22653606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Sb8Dg2ML
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so43723766b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:43:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881383; cv=none;
        d=google.com; s=arc-20260327;
        b=OBRRwEJ9qERm8G9FL/iqDxBxBHwD2R9aoGXERq3pWb65JEvi9Jr7abkRY1xCn9W28F
         83ZM4LUXCmNdyevAdUBdIpC/6zfGR11uubZatwE1QJDmbOkble25UWQtkWfFsdhizAvg
         9zdQfcE49d0YpZLxGXt6/JGuyMXhfABYVIKFg0iAB0WWg0q8IDasDMRYJ0AlbUCahr9Y
         WzuGDELwou7EEvyjvtdSQAijIoyxxRGQtpUdhsTvyqfbWySkvNZ/hPwNzpH0ISckAMW0
         UDb4gNQJ5F4TEKUAJUtWYlaxtyksC+8Jir0hIdtYkUYUv7MctBRC0XR5ZaN/cTbJN7J/
         Kxjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpnPRyaPFXAJqrBmKenMd47Pg9agpP8dzqcGpZHTIW4=;
        fh=G4AGpE2NBIToJcdu3bv2pIpfsTZP6LfcVX/ToG8oK/M=;
        b=lJJeVfqk0HB3yLluyZGATrb6/q7bfjekfvP7v0N4ffgMNANbqxijSWf0J76Q52RWMA
         5XeMT88KdlVtpddC/HdFAxenNkdAaVlaqxY2YLl4p99cv1GxBORz2dBocGLs6WYVMPG5
         HSlzem6HfCFLX53EzpAbzwKOO0HPqKhOO2cfwRRrUDvUPL6oQ6ZPYDHyh5idLhryGbdG
         wiKdypDqIox2euWuyWG5JuIRDcyZtj/DUtT3K2ltW1cH1nIqyEUNnEVFW5332DgJV8sn
         ThUgRyWoX/xPdzy5WT5ZaA4Ohw7siMt2M4IFxM1tSZm7IBGJa6qFMjl/xnN1SYcOv44B
         9liQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796881383; x=1797486183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpnPRyaPFXAJqrBmKenMd47Pg9agpP8dzqcGpZHTIW4=;
        b=Sb8Dg2MLyARQxdSJwUwAZCkGT1MRQkWYsK8gYpWonTfAbD9vtsiCahYFnfZ7Kny9tQ
         4qFPnWrhcXAYEh6kDMEgxvf6gdFBaeSxggRvMADjm/oKVffVbcNegMWlD3abyJf/3GnQ
         O5wmVaGBvZbNqx4H9pvVGB/AB6zlieGnMjr5wBhH7jkMRVSPvwInh/8vLA+YfXAjFHII
         2AWLoTn5uZSXvH+AikqFu2kVyRrHDKePBM56fG4Vo0HBhUzLy3Al4vX6NUCf8H1fyrms
         ujb1QUGywLDqN+U9utVHPvPSTFmt6SlA8Xjj8gNr28zTRZHkPOf9VWRN74qsp3MdmhfH
         vR1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881383; x=1797486183;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpnPRyaPFXAJqrBmKenMd47Pg9agpP8dzqcGpZHTIW4=;
        b=2ztN8OLvQ8NU74Wwf8BKB7P5/B5gT/ypAbybCCwbIOEd9SldfsVPjr5JirtcS9W1l7
         lmIz8CtnmnnVo6miRA0MS42DzFJjQLCjsnTIar7vtihZLoXOJlnXggSiO8iUlRHAhm7W
         oWHJSiBW+Tl8LVCH1M8zTflVWdq6qLbFW6OHBlFR3jdMgoEvyn5LMF9a2n0FHXzjextk
         grYxL7VJ3kfUEviVgUX5P2vA4MO9bncAcycwj2OPLRAkg6WuvEoSjT+sewnVMMDmNeFs
         c2C+iPJJOlmFiUNLcQLVaArmyrpjk/jWV7BamTjdzBnhEraX8pE+lYzQJYQwg3XeGHdp
         HqMQ==
X-Forwarded-Encrypted: i=1; AL+hErFrbzM2098TE8iJEdl6MDKoVg7VCO92Lj3O4b6+2wObQfffcoTxNLaovoE1kMQ9Tq4vybcx7Gml+ij4e/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsrgcFF4+A+K/uS63Uyd0+sGTwNsPEv+9A0GwhYxdzaQaPDik/
	Mskkw2PtCOGR1eFlX7WEaAAEyYzfFs2ju5itiiScy9Il6GvKXcPefBOfB9AxeTKZX4dXqOcDquB
	mQKjzTA9lO9QNjVoWPToPCHbhp44vYIbLtZ9muh1hAA==
X-Gm-Gg: AZFdTZe2mUQS+tgmjozBm0lz4+D1QC8cwmojX3hf8+bvuBuV0XB74fmf6v23nnaviUx
	Mfi65N+W2Het6gV6XICXrMAabMu3w9hYi6ry4/Go2LYBqKu14cFDuJG8hmsJggzwkSyZ+R0hMFi
	VCzbO5pjDy7r+QmBcZyroo3XNIyVMdiDpguc+lCMsvKmxI3rCjdKgQ0sj2NK87ExpelWTnIjtrm
	vI2pV7cLRFUIYqWeULUtWUhZdN++/n0Jz8E9P9oC1tJrxksGc+8mzljySRdDAGqO2ntr+Su8Mr3
	MEKo7+8wtyUbiZDMEdRR9bmT1UwnulXVRUOfAWsN4DEw4RczNgCfDjj79sfNxWIuWen4eEilAIL
	HxfZolpe8lyihsXZy3Vm6cUKVJV7zJq1aE4WaGmh2LQXML4G/CrlhZsfiGNjW8KzAPP4nEg==
X-Received: by 2002:a17:907:60cc:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c55965d256cmr370710366b.42.1796881383272; Wed, 09 Dec 2026
 21:43:03 -0800 (PST)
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
 <20261209-pca953x-level-reenable-v2-2-cc0431b9484c@flipper.net> <axlxJDFl4PtrOx4g@ashevche-desk.local>
In-Reply-To: <axlxJDFl4PtrOx4g@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 09:42:54 +0400
X-Gm-Features: Aa3M54qIDuNQBQpuYpL2bOrR5x3ZKqMpZ8F0bDkISesKgWOvw3GZYgbYwKWt1JU
Message-ID: <CAKTNdwGaZNL0ykkM3uDx_xC_TO0CcWt9Mv3hBGN9cjxzw2w2Bw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] gpio: pca953x: Re-check level-triggered lines that
 stay active
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Potin Lai <potin.lai.pt@gmail.com>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

Thanks a lot for your review.

On Wed, Dec 9, 2026 at 7:18=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:37:09PM +0400, Alexey Charkov wrote:
> > The expanders only interrupt when an input changes from the value last
> > read, so they cannot express a level that is still active once its
> > handler has run, or once its consumer re-enables the interrupt. That is
> > the case whenever a new event comes in before the handler, or the
> > deferred work of a consumer that disables its interrupt meanwhile, has
> > cleared the last one. No input changes, the expander stays quiet, and t=
he
> > event sits unnoticed until an unrelated line on the same expander happe=
ns
> > to change.
> >
> > On a board with a FUSB302 behind a TCA6416 this loses the source's Acce=
pt
> > in most USB PD negotiations, so the sink keeps timing out and issuing h=
ard
> > resets for tens of seconds before it gets a contract. A FUSB302 driver
> > that handles its interrupt in the IRQ thread rather than in deferred wo=
rk
> > stops getting interrupts within seconds of a burst of USB PD messages
> > instead: its RX FIFO fills up and the chip stops acknowledging them.
> >
> > Read the inputs again once a level-triggered interrupt has been handled=
,
> > as a level-sensitive interrupt controller would raise it again while it
> > is active. Do that in the handler itself, as an expander nested behind
> > another one has no thread to run again. Leave out interrupts the consum=
er
> > keeps disabled, which would only spin, and stop once the expander's own
> > interrupt is disabled, as disable_irq() waits for the handler. A level
> > left active then raises no new interrupt, so re-check it on resume, and
> > abort the suspend if it is a wakeup source, as a level-sensitive wakeup
> > interrupt would.
> >
> > Have the interrupt thread do the same when a level-triggered interrupt =
is
> > enabled, so that nested handlers stay serialized and never run under th=
e
> > locks of whoever enabled it, except while the expander's own interrupt =
is
> > disabled and its registers are cache-only: resuming the expander does i=
t
> > then, which also covers the lines resume enables before it. Hook
> > .irq_enable rather than .irq_unmask, as the core disables interrupts
> > lazily without masking them, so re-enabling one does not unmask it. An
> > expander nested behind another one only re-checks after its handler, as
> > it has no thread to wake.
>
> Seems like AI generated novell, squeeze it to the point. All details bett=
er
> to depict in the respective documentation.

Yeah... v1 was much more compact, but it drew the ire of Sashiko the
Allmighty, and then the crowd of local mini-Sashikos kept kicking me
in the face until I gave in and made an offering in blood to each of
them both in the diff and the commit message, which grew it quite
noticeably. Oh what fun it is to write a kernel patch these days, hey!

I'm almost missing the good old days of 2.6.38 (but not the lack of
b4: b4 is awesome, as are lore and lei).

> ...
>
> > struct pca953x_chip {
>
> >       DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
> >       DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
> >       DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
>
> > +     bool irq_level_recheck;
>
> Why is located here? Can these two lines be swapped?

Fair point. I've been growing this struct incrementally over the
course of my local iterations, so it's just a historical vestige.

> > +     DECLARE_BITMAP(irq_level_active, MAX_LINE);
> >  #endif
> >       atomic_t wakeup_path;
>
> Also check what `pahole` tells about the layout.

Will do, thanks.

> ...
>
> > -     bitmap_zero(pending, MAX_LINE);
> > +     /*
> > +      * The chip only interrupts on input changes: rescan while handle=
d
> > +      * levels stay active and enabled. Stop once the expander's own I=
RQ is
> > +      * disabled, as disable_irq() waits for this handler.
> > +      */
> > +     do {
> > +             bitmap_zero(active, MAX_LINE);
> > +             bitmap_zero(pending, MAX_LINE);
> >
> > -     scoped_guard(mutex, &chip->i2c_lock)
> > -             ret =3D pca953x_irq_pending(chip, pending);
> > -     if (ret) {
> > -             ret =3D 0;
> > +             scoped_guard(mutex, &chip->i2c_lock)
> > +                     ret =3D pca953x_irq_pending(chip, pending);
> > +             if (!ret)
> > +                     break;
> >
> >               for_each_set_bit(level, pending, gc->ngpio) {
> >                       int nested_irq =3D irq_find_mapping(gc->irq.domai=
n, level);
> > @@ -1054,11 +1101,23 @@ static irqreturn_t pca953x_irq_handler(int irq,=
 void *devid)
> >                       }
> >
> >                       handle_nested_irq(nested_irq);
> > -                     ret =3D 1;
> > +                     handled =3D true;
> > +
> > +                     if ((test_bit(level, chip->irq_trig_level_low) ||
> > +                          test_bit(level, chip->irq_trig_level_high)) =
&&
> > +                         !irqd_irq_disabled(irq_get_irq_data(nested_ir=
q)))
> > +                             __set_bit(level, active);
> >               }
> > +     } while (!bitmap_empty(active, gc->ngpio) &&
> > +              !irqd_irq_disabled(irq_get_irq_data(irq)));
> > +
> > +     /* Stopped for suspend: re-check on resume, or wake up for them *=
/
> > +     if (!bitmap_empty(active, gc->ngpio)) {
> > +             bitmap_copy(chip->irq_level_active, active, gc->ngpio);
> > +             chip->irq_level_recheck =3D true;
> >       }
> >
> > -     return IRQ_RETVAL(ret);
> > +     return IRQ_RETVAL(handled);
> >  }
> >
> >  static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
> > @@ -1402,6 +1461,16 @@ static int pca953x_restore_context(struct pca953=
x_chip *chip)
> >       if (ret && chip->client->irq > 0)
> >               disable_irq(chip->client->irq);
> >
> > +#ifdef CONFIG_GPIO_PCA953X_IRQ
> > +     bitmap_zero(chip->irq_level_active, MAX_LINE);
> > +
> > +     /* Lines enabled or left active over suspend; set by the irqchip =
only */
> > +     if (!ret && chip->irq_level_recheck) {
> > +             scoped_guard(mutex, &chip->irq_lock)
> > +                     pca953x_irq_level_recheck(chip);
> > +     }
> > +#endif
> > +
> >       return ret;
> >  }
>
> Seems like some refactoring is needed to make this change clearer.

Well, it's just "keep rechecking while any of the level-triggered
lines stay active after their handlers, and also recheck on resume as
something might be asserted already". I'll see if this can be
expressed in a more straightforward way.

Best regards,
Alexey
