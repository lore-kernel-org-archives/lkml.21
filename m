Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269904;
	b=AIsMvu3pzmwe7xqP0acCpQZiIvP4mS5c8zVnomF/7Fg6d0nQ15NWHKBScC7srYeQN6rm
	 QfWERmIP2yvoiJyWvnKdqs6J7qZHLctMxZwQ1c+8D19Hkhr2pDKEVO+LPXDbAtPU+Zfz+
	 +quy3nc9qgggV/RlK/OqEQuCHe6lfiLZMnEIijKoTBbJ5QJb+pH77+s3BlmxofKKWe+g9
	 Z7BFFpo2i7QtFexI0tDymqyzrglGg1NOoV+KbeSFj3vsJhA1yMz3STfGQGjOhE0udc9kh
	 TuMpdT8xK1z3awotgaXALQyLjhrwtE2SsX4+9JwBUylqUYB7UUdA9yMWCgJ/AVJfRUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
	b=P0Jj2QufNRdPOnqzWC8cUZ1iUZ5GzrDrsolZl104Z5NrCbyD/WwlnxmWzM7n5/Z6/uQm
	 Z7QyWwzj5b7f9kk/gGG6Crlz77kwopW5pBZny6Z0OAE2q7I3G8ck42LNUJEk0etIRZe4P
	 GrWJzUw3br/v2GnpRmNWZcawefcT7HyP56qHZbGbcTDbpMNrfR67W06I69pl7wCwKgjcs
	 mlvBPggoVFavcV2bzbgwydtUR+Rzv3QQ7SX3aIfMMF0vGuTLsx2FiVb+/Oax917SGCF6p
	 +q8qpiIP1fEvGKyMVvttPty5RfKGfwCQnqBufBFFWfyOV1zqzKumTWmXWqqViZw3s6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+PrMMyO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0617606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0617606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+PrMMyO
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be1e468a8so2248997d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:38:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269903; cv=none;
        d=google.com; s=arc-20260327;
        b=BO75L53wX0RtVSIPfK1gqiCXoDdp4r+IlPhWNH5EBMAOlyND1pJ5GFvqY3W7v6KXRv
         j9OVDp+IcBKT42WZW2E2jqv9Le0M3TkvK1LHYDpMkxvlEkoLsN0q62cLl4RsNnuhUbJ7
         WNzgFq0i7T3sqW/I729r4GAI0BxniVf49BKQO2MyZNgxUh/BBZ9yU2C+ej67Dq2h8Uet
         pHLCMtZpOteRZnqrev+zapkHrGFUSffnu3ZYjC1LT3PF+PCZmmjSYsdVeEQxW3emEguh
         qhBQ2HcChDt60xXKGNtV8aBrn6t9hPDTtMTvQ5crVBTaSHe17/TB7S095vdZWfLkAU2o
         FDiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        fh=NkTFTo2eF1uZHbuIlh8eXXvMX5aZkNkl19dNc1CIxAE=;
        b=P86PUclm8JpJsIaxU3dfaQUulguEQgy0C/MjVW6CtvQSk0Gq1Iet5Nd9aYGQes3oN+
         24i+z6Cr0z5IPk0jZYeGomCl9VNCWQ9xcYz49nj1+oR1qFwMGjEj7UfedJhJbjTySYol
         4EP0iq+azE35e0b+aSLimQIdwsFCK49qfkVtOz6yAk51SXw0mPLES8dQLXci+9550xF3
         xijc/0k8B1uWEv1HuN4NtjaZR9ZR6zCUiIE+xjKAHk06GnzlYCCy8MFFOko+T7IYjNCe
         e5Rzw/97ERZCKxfDLmNGGtw/kMTVaFTWyNFWNXInX9OvGb5tb2BtC8YBiKcOgGRkeIeo
         RlOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269903; x=1797874703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        b=q+PrMMyOZiEfBwSGXd3nrSFxmkms1g0EN3UV2sSR1oyLUq8MdzScxqdj1dDFyP0WjQ
         pp+N8lx1a1fG6Susth0yaDGBmRoXWWgkVeVSFlZR5JcdalgDOSa2O1QjwyXKZ3KW6hwf
         W5v8M0SA+Go6SQ5Qeke8iUeQa0b3Nx/IL9pmOKPAc7W8XbQsUuh5c/Ar/nM4R7s7+VB2
         CS4K5nAag5Ii/IJKkLmf/0S9qYna2oUUNtsFIvqpt+lQXAPoc2R2ntRaqhXbpdDCj8wP
         wttl0tyYePS0/wPExE/sy1QVtlkvVm7AcSxWoRlsUkacRiQ8KzZo2Nr8lijdf8voyymV
         5Now==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269903; x=1797874703;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/eMPXt9PE1ER+GxzZLvHx6fnI5QyYOoqjXw+8vAjHg8=;
        b=ebowsDmifIchuJDMqDhv901osgW15kSeYaD0S5GXuqm2r+8K4wtVXTGGrfUGATIQ6E
         fDnMotxoHmMmlUGHy9BfNCb7YipE5dyjkIoHsKDp+PrSWhIQcTaOyR3d8e8OEe4uPQJT
         x7rN0iYTenhlx6GKXon4o/KhFwOGHI9hTHOPxsvhWD5fFdwgAOYpGV8bthXuVEyq3cCd
         YzNZ2D6sRyFxUFTBNavfcMWx6Nm7jOW/qWxJVFnzDnvErBN9ygdpHkJgkzOEEeiKtBrJ
         f/LeVPGQeTHeITyd3T5/nsGnZqQ0Nme6FSxAGaYEq1uVSExuH1p9VHrn6SX2GxNcwgk4
         ty1Q==
X-Forwarded-Encrypted: i=1; AL+hErGr+pTrDI5jYVnSVDtt5MMKabL75MP3A+HvMLmgAkJDpUS2CbBfbYA61qYLY6j+uY3PVULcPGgHgKcMEks=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaDeY1V2Oji1fjucccVkdfSHzM+AbSRuUpBMoDVr4+9dwOsGzq
	iQaJYFQS4sKbgzhwALgypgMETuYygat06wZ6l5CuJalymT82rDadyVm4v4GwGaYZKC8uPxg8Bnd
	XWKAG8dEkYJkGPl0KuP9iLBFTpSwWaUA=
X-Gm-Gg: AZFdTZdWZMxz2CRRixfEH7YG7p+WGVGZDReBWMJUQ+ZjKL16zHdIceX7N8HuPiaLrLY
	pSnESIHrNBou8+2mWkt0zGH2O38I6fnIyu3DzeSbXOROwvv9RV+5z8AWeokuazSbX7U0RQM9Q+k
	8olAf/c20QGh+OD0lBKDqJbp3mHeUQCM22p4rXZNS9kVYIZV8YFm6BS4DzaqlrpPSonxdfryJd4
	jjphZMaxFN0n9TCT1uigE11ktvuUyph5JTt2zerI1q7OuwK6aUZ6rnKcpD+5vM8sjDRFEmZYgdH
	QAy+86Ib99LaH2KqNgWXDLtln6DyjGEJxIKV+2z1go2p2jSRvhkgehtUQTtYNoIdctKQRwpXVhM
	OTiPPjYYGCfgfnEtgbRSQ5RmiR7Au2jH5x3dSO+ugKno2D4221YcqOn3QiNXxxqbiSthnW+7gIq
	rQzzDfFwN6HOvUul+0a2eUaN26mBwgoUi93zYA6yfi4GBW5IAUROVyttgsjkm83yveoSULEWFyl
	Y2R6YctRNfrIjA2nDwy/o4nmQlbCAvz9lGlfYNUJcTyo5xPolKIHYfSRlmc+hRZ3ZTVw/dZH0ht
	40/RRJI=
X-Received: by 2002:a05:690e:138a:b0:680:80db:5bd2 with SMTP id
 956f58d0204a3-68080db5d25mr1583547d50.63.1797269902924; Mon, 14 Dec 2026
 09:38:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:37:45 +0200
X-Gm-Features: Aa3M54q4DFFwz1bLm5nTN-R8NZSgNN8-ZeOrZ_a7Epn-W3NbRaY6ZBBBMlA4gX0
Message-ID: <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> The FXL6408 and PI4IOE5V6408 GPIO expanders feature an open-drain
> active-low interrupt output, per-pin interrupt mask (0x11), expected
> input default state (0x09), and clear-on-read interrupt status (0x13).
> Because interrupts are triggered when an input transitions away from the
> programmed default state in 0x09 (and must return to that default state
> before re-triggering), only rising or falling single-edge triggers are
> supported in hardware.
>
> Implement an immutable irq_chip and linear IRQ domain hooked up to
> gpio-regmap:
> - Keep lines masked while updating INPUT_DEFAULT_STATE (0x09) and clear
>   any initial input !=3D default_state mismatch in INT_STS (0x13) before
>   unmasking, saving any bits already latched on other active lines into
>   irq_pending so concurrent events are never dropped.
> - Mark DEVICE_ID (0x01) and INT_STS (0x13) as precious so debugfs dumps
>   do not inadvertently clear RST_INT or pending GPIO interrupts.
> - Add a suspend callback that disables the parent IRQ, programs the
>   wakeup mask, and puts regcache into cache-only mode, preventing an
>   early level-low RST_INT storm in dpm_resume_noirq() if power was lost;
>   on resume, clear RST_INT, keep interrupts masked across regcache_sync()=
,
>   and clear POR/transient latches (or preserve wakeup events when power
>   was retained) before restoring INT_MASK and re-enabling the parent IRQ.

I believe this is AI-assisted text. Please, try to rewrite *all*
commit messages yourself.

...

>  #include <linux/bits.h>
> +#include <linux/cleanup.h>
>  #include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/device/devres.h>
>  #include <linux/err.h>
> +#include <linux/find.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/gpio/regmap.h>
>  #include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/irq.h>
> +#include <linux/irqdomain.h>
>  #include <linux/kernel.h>
> +#include <linux/lockdep.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/pinctrl/pinconf-generic.h>
> +#include <linux/pm.h>
>  #include <linux/regmap.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/seq_file.h>
> +#include <linux/types.h>

It's a bit too much. First of all, create a prerequisite patch that
follows the IWYU principle.  With that, some of the headers will be
gone and some will be added. This makes this patch look better (and
previous ones that add some headers).

...

> +static int fxl6408_irq_set_type(struct irq_data *d, unsigned int type)
> +{
> +       struct fxl6408_chip *chip =3D irq_data_get_irq_chip_data(d);
> +       u8 mask =3D BIT(irqd_to_hwirq(d));
> +
> +       switch (type) {
> +       case IRQ_TYPE_EDGE_FALLING:
> +               chip->irq_default_state |=3D mask;
> +               break;
> +       case IRQ_TYPE_EDGE_RISING:
> +               chip->irq_default_state &=3D ~mask;
> +               break;
> +       default:
> +               return -EINVAL;

Where do you lock the IRQ handler?

> +       }
> +
> +       return 0;
> +}

...

> +{
> +       struct fxl6408_chip *chip =3D irq_data_get_irq_chip_data(d);
> +       u8 mask =3D BIT(irqd_to_hwirq(d));
> +
> +       if (on) {
> +               if (!(chip->irq_wake & mask)) {
> +                       chip->irq_wake |=3D mask;
> +                       chip->wake_count++;
> +               }
> +       } else {
> +               if (chip->irq_wake & mask) {
> +                       chip->irq_wake &=3D ~mask;
> +                       chip->wake_count--;
> +               }
> +       }
> +
> +       return 0;
> +}

IRQ core has a reference counting on a wake IIRC. Why do you need all this?

...

> +static int fxl6408_irq_map(struct irq_domain *domain, unsigned int virq,
> +                          irq_hw_number_t hwirq)
> +{
> +       struct fxl6408_chip *chip =3D domain->host_data;
> +
> +       irq_set_chip_data(virq, chip);
> +       irq_set_lockdep_class(virq, &fxl6408_irq_lock_class,
> +                             &fxl6408_irq_request_class);
> +       irq_set_chip_and_handler(virq, &fxl6408_irq_chip, handle_simple_i=
rq);
> +       irq_set_nested_thread(virq, true);
> +       irq_set_parent(virq, chip->irq);
> +       irq_set_noprobe(virq);
> +
> +       return 0;
> +}

Why can't you use the gpio-regmap IRQ domain facilities? Yes, you
might need the MIchael patch series to be applied for that, but that's
fine.

...

Can't you split PM amendments to a separate patch?

...

This code reminds me a lot of gpio-pca953x, are you sure this HW is
too far from that family of I=C2=B2C expanders?

--=20
With Best Regards,
Andy Shevchenko
