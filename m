Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739365;
	b=0P/8WCC5zEBdOiF7U+p/O7ys80MsnjqSF9BuM1Z/wXxZ7QtnRVjPm9u0ierhJ6u8dijN
	 WsbPynxHseT8/8DoONcqb8PIQ9EbLJNbaZvZTOK5F4fxrCOlxgs+RfuXwLizFFJOkCHld
	 3TTSQQpR99iX7HyUq99/PG6J90Ry1lfsEb4XQowhl6KY36P2hWEjU4x6z5HWei1/9FpXR
	 uBNE0QIh6HSujgslSTjPLf31EJIztsdN/9B18gC/XSWTcP77pDNb++bEI6psqxjJkHgAQ
	 CzZhhZPhbIJ2R9qFlP1gfzzZcYq2DFw8u/3skOf2Mj9bkCHebhX0o0FGbzsjjr6K3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=u1fHd7E5umTPF7tnxATeUBYO00QegyW8SdfSpKLwlDc=;
	b=ihCVpHsBpm3GzOLqVjhJu3aiMRWlg9h9+CYbcMmdP/d3OCqFwtsnXscX+NNoYPZby+K/
	 TxAgM/PYGavfkNi2kXddTbOqa6AjVuPS/m481hDNUSaKlJwjfzezuy7EMOntgqAgYCdo9
	 eFjFe0sphrWIxQ7XKlrs9nP1xrzrrNiZiWKsiQwRxzhUSogYTgiHJES6wgScXGeWXlwp+
	 H46xAghKSHWSH5Cu0SVsxX27TURiu98hoVbKBs/Ou7IQ9Qbyg7+AxzYdLnGGTn6MMm/bn
	 ZNUHJTdt9uGb7NnGB3WlN1rr3aGsxoAXkJeHTCaPIl6zXYg8jAthFSkbZiRSAWBFdMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOMJMAVa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A91606A689;
	Tue,  8 Dec 2026 14:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOMJMAVa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A10B1F0092B;
	Tue,  8 Dec 2026 14:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739365;
	bh=u1fHd7E5umTPF7tnxATeUBYO00QegyW8SdfSpKLwlDc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fOMJMAVaW/i/2oQq0Kvmt/qM+iOHKLQXnq4VB+8roQbvrDtsdkDrjqg56SbKsq7Rm
	 Y4yoCivrRoGoI0lZnLwm0SR1uJGaijv6HPDUI1r3HXCHdt6GPNGYv/HyHPp7PdL/z1
	 VFQVSvzA1luC7XCMblK3gQcPBBrMQVFbZKcuLGqCWZGAli1+Dg0UctYbtP5RES8rO1
	 yw6Yr4jhEbKZ2vA6FReReDtsF2rx0ZXEwvfSd0TvIOYFnl8/c01Brs6wrafogXFxWj
	 LrXyWvcj0lHX9PNlTu+jAbgvvkXzTtjhiiwIWSfNSIF2c1NpEKQ/D5934Zr5iBP4uL
	 GM1tSbDUygEWQ==
Date: Tue, 8 Dec 2026 14:16:01 +0000
From: Lee Jones <lee@kernel.org>
To: Ming Yu <a0282524688@gmail.com>
Cc: Ming Yu <tmyu0@nuvoton.com>, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH v10 13/13] mfd: nct6694: Add Host Interface (HIF) eSPI
 transport driver
Message-ID: <20261208141601.GY12361@kernel.org>
References: <20261118081625.2399247-1-a0282524688@gmail.com>
 <20261118081625.2399247-14-a0282524688@gmail.com>
 <20261126195807.GM38590@joneslee-macbookpro.roam.internal>
 <CAOoeyxUKeXh0Npa67X-R39S2oFiBL3uKW7+4DXEAf7SsQVLU6A@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOoeyxUKeXh0Npa67X-R39S2oFiBL3uKW7+4DXEAf7SsQVLU6A@mail.gmail.com>

On Fri, 27 Nov 2026, Ming Yu wrote:

> Hi Lee,
> 
> Thank you for reviewing.
> 
> Lee Jones <lee@kernel.org> 於 2026年11月27日週五 上午3:58寫道：
> >
> ...
> > > +#include <linux/acpi.h>
> > > +#include <linux/bitfield.h>
> > > +#include <linux/bits.h>
> > > +#include <linux/interrupt.h>
> > > +#include <linux/io.h>
> > > +#include <linux/iopoll.h>
> > > +#include <linux/irq.h>
> > > +#include <linux/kernel.h>
> > > +#include <linux/mfd/core.h>
> > > +#include <linux/mfd/nct6694.h>
> > > +#include <linux/module.h>
> > > +#include <linux/platform_device.h>
> > > +#include <linux/regmap.h>
> > > +#include <linux/unaligned.h>
> > > +
> > > +#define DRVNAME "nct6694-hif"
> >
> > Don't define strings like this.  Use them in-place.
> >
> 
> Will fix in v11.
> 
> > > +#define NCT6694_POLL_INTERVAL_US     10
> > > +#define NCT6694_POLL_TIMEOUT_US              10000
> > > +
> > > +/*
> > > + * Super-I/O registers
> > > + */
> >
> > ... and this is a multi-line comment, because?
> >
> 
> Will fix in v11.
> 
> > > +#define SIO_REG_LDSEL                0x07    /* Logical device select */
> > > +#define SIO_REG_DEVID                0x20    /* Device ID (2 bytes) */
> > > +#define SIO_REG_LD_SHM               0x0F    /* Logical device shared memory control */
> ...
> > > +static const char * const nct6694_chip_names[] = {
> > > +     [NCT6694B] = "NCT6694B",
> > > +     [NCT6694D] = "NCT6694D",
> > > +};
> >
> > Remove this.
> >
> 
> Will fix in v11.
> 
> > > +/*
> > > + * Super-I/O functions.
> > > + */
> >
> > Isn't this obvious by the nomenclature?
> >
> 
> Will fix in v11.
> 
> > > +static inline int superio_enter(struct nct6694_sio_data *sio_data)
> > > +{
> > > +     int ioreg = sio_data->sioreg;
> > > +
> > > +     /*
> > > +      * Try to reserve <ioreg> and <ioreg + 1> for exclusive access.
> > > +      */
> > > +     if (!request_muxed_region(ioreg, 2, DRVNAME))
> > > +             return -EBUSY;
> > > +
> > > +     outb(SIO_REG_UNLOCK_KEY, ioreg);
> > > +     outb(SIO_REG_UNLOCK_KEY, ioreg);
> >
> > How does this work then?  Is this self-incrementing?
> >
> 
> No, both writes go to the index port. The chip only enters
> configuration mode after 0x87 is written twice, the same as in
> nct6775-platform.c.
> 
> > > +
> > > +     return 0;
> > > +}
> > > +
> > > +static inline void superio_exit(struct nct6694_sio_data *sio_data)
> > > +{
> > > +     int ioreg = sio_data->sioreg;
> > > +
> > > +     outb(SIO_REG_LOCK_KEY, ioreg);
> >
> > Remind me, why aren't we using regmap?
> >
> 
> The Super-I/O ports are shared with other drivers, so each access has
> to be wrapped in request_muxed_region() and the enter/exit sequence.
> That's why I followed the existing Super-I/O drivers, e.g.
> nct6775-platform.c, nct6683.c, w83627ehf.c, it87.c, gpio-f7188x.c and
> w83627hf_wdt.c.
> 
> If you'd still prefer regmap here, I'm happy to rework it.

Obviously this only makes sense if all of the drivers are using Regmap.
I won't ask you for that level of rework as part of this submission.

-- 
Lee Jones
