Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242042;
	b=K1eXDmW7AY4v4Fdhor0tpJvjSu+uuKHKFHs//tWvyKyW5nuebsbOcm8DeWzlHbp5ZtY7
	 YjgYuGhnGWhcrJXF9HBfdN3VIZZNJp3I/bQqXhFQNTT3iqTZwJTA8CNL5NOGbJAaL8bBW
	 YHWu90bD5dlgDaUGeHYz9VkIqoVLjAOuTEssfakBWcUhw9TkAU0/0Rnh35WGauQz+hDG2
	 XTYZuRwZXZUswvAbCb5S9VWlkAorodQgfI4RQiA+YDX2xzoEHthvl+dkkgnVvqF/t2wnC
	 eK2BcN1ipbuo2wrAe9z3UPMV9PCtJ5bU4r4HdU7i4EAedoJ/UZPF8jdWvpnBXTosT7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PR4qvwhGXxvjGCvqAyaFQc9XOWBC4krRZe07UWEKAZM=;
	b=mwaUldOlI4Xc2Fm9f8nnq+QCJRIRpDs36dFfkq+g8hxNjiNTDzvh/6Y1ILtdzlFxfali
	 q1B2x5rZ1mJ1gYCgil3MwAJV+DOwcEvs3jVAQsKy58b1bqbAIYm1Sfwqwm8QWsy7EUTpD
	 YqaDlwOvJdofcqSQbthroe333+K0OGTZnyR5FQTCrtSwhaJtULhZLMGbfDL2lSvZho9jf
	 ouVKF3LxiJw3Kna/3kIOXWa9iJ4nbMP4ZtcAkZfh69MQhn2x+f3ldguYJ2EqFQaPzBMig
	 N1lwarSzKX26iAi+HU4fEga+uzhdmfWDZgmCZyjNC6Ueqb/os8cY71FQxrNEo8Gc9Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifJrIyCm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA25606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA25606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifJrIyCm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1409975f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242040; x=1797846840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PR4qvwhGXxvjGCvqAyaFQc9XOWBC4krRZe07UWEKAZM=;
        b=ifJrIyCmnB0woN8ICuEAQeuZalFoZ+NO8EwAb9BcUhastDzvvi+aHrCB6sNb82Zn7e
         9Hv62YZEN/+KAInrhCrbZwAQHGJ+DpiFBMtLWrNdNqxayi53n3DhuhfkqOqALOG8ADYl
         c6qoPLCd6MuSbAlaSiKgFyCJlb6OtelbeZZ5NE1NUo3l49S2E7CqVHyNY7hLefDlsfV8
         t1FUhebict5/Ww+J/Q5mwL1VGwyA/AO8NxNREYB+K6XGLYW1qupa87IVfXmc4vccG4LR
         eASjmN7rLwUDHKYQUWpzF9w5u7k8msb42NK/YjKmB4CbXeKXLYCImBkZklTQfNC1ZXGX
         CMPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242040; x=1797846840;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PR4qvwhGXxvjGCvqAyaFQc9XOWBC4krRZe07UWEKAZM=;
        b=vpO/OrIeT+BR9UzRvwOfECYDcVSZjOxIkEBKDcuEBwzLwNg3dOZnB74v+WJjBO5y3s
         aF/R24KBDIDpqSt6EVxYpiSdtTZeij2sNOHXcsMlci89Yg2+b5O9J/vd2eFW2gQlAL1y
         ewgl22hkKMpWA6gUD54/QeNorI0W1dzhGqHBvz7rHh3DbxAGUkQAJmfwTpK3oHnRqmSZ
         0GnzjSU2LVyTOiFZaYxD7cQuaKyfrQwBkGQBZ4wJlUtTlQyhVo7FmrsiobX/Dzg89bBs
         5++sA+jlzXky8d55F4DUBWjrqshfr8Tj3qwCtO3KrDUc6gju+6hlQrUdgnzmEQvm8EtG
         ZfxQ==
X-Forwarded-Encrypted: i=1; AL+hErHwHD8Sj411bPHMBseimhmrYt5YtK72tz93kcOTxitTqwi41HmJSuq8QjWRcaJgFnT9ycTDXLrZU/JnqQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdriq6zbjukzuLYuDEZ34SHDiZyyxKCxlPFGwZu9dirW8Vxlw7
	A0CyOxiOLhsUG5Xq1jyMEgpHImXFLG+4iBkfY56rcCc17QxxUPUw9SNj
X-Gm-Gg: AZFdTZeHQoK3F4Rg9iNBepWatnNuGITw/8o4u7C8HTYgYrmT3p+np8hZF9NexfiOTy6
	L3+0mRY0ubHpyND6ycNvpxidJ9D61f1izxH/EOGGhdWonVr/7R7UaxpNK3VeGM4aVvivX8Zg+LF
	om1E6nQb/BnJPjADapCe1zI+netymGlYO6jFSeDWTAOvk1lIb3x5OueMYE1F+t5vx5UsgcsU0j5
	9sERWqxt90UhI89kr9XmHDvZclyyp+DVBDq/edfSlVJN1L2tNSX0rvoHMkWXGwxhtBeGGR702RU
	akWzeC74HUhpruvTFcR9G0mnSGScy15WKBOM2Nws48+HHv6iM3Y3dhPGyXvr5nkRBVVzxDhKoEm
	UcUr3C/apVdmQFqNElGJVFBoUHdheskl4XTEWy8op+BVU/kpSIfkgmmT2hfBbHQ4BPXV6IDvShj
	HNKTwBlCDu2f0OXftPQU/MyMoHRQc9JLMMPMjSSDxVRlZaQ3xvv8Hu8B504wwO9HDLtbVYGSsue
	svtjAdDeMhcNcgK6SXpbxYUmiOkmTOH4KAJJQ+NMcTtIjcZiFobiB+mhI2ovJ+MFnmJrHdK1m4V
	RM0kmaN2GxExK+oe7Wuz/6DnLi6LYm8k+43D5bDh
X-Received: by 2002:adf:eb48:0:b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4e4e894188cmr8994200f8f.54.1797242040075;
        Mon, 14 Dec 2026 01:54:00 -0800 (PST)
Received: from foxbook (bez183.neoplus.adsl.tpnet.pl. [83.28.37.183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d64600dsm10280115f8f.56.2026.12.14.01.53.59
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Mon, 14 Dec 2026 01:53:59 -0800 (PST)
Date: Mon, 14 Dec 2026 10:54:09 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Oliver Neukum <oneukum@suse.com>, Alan Stern
 <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison
 several urbs at once
Message-ID: <20261214105409.60cc0af2.michal.pecio@gmail.com>
In-Reply-To: <20261211163351.63686-3-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
	<20261211163351.63686-3-ms1qaz@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 17:33:47 +0100, Mateusz Sikora wrote:
> Drivers that keep several urbs queued, such as cdc-acm with its 16
> read urbs, kill or poison them one at a time. usb_kill_urb() and
> usb_poison_urb() wait for the host controller to give back each urb

Technically, they wait for the host controller *driver* to give back
the URB, which waits for the host controller to guarantee in some way
that the unlinked URB can't execute anymore.

> before the next one is cancelled, so stopping them takes one round
> trip per urb, which on OHCI is a 1 ms frame each.

And on xHCI it's undocumented internal race conditions in some HW,
particularly with periodic endpoints. Not a bad idea to avoid that.

> Add usb_kill_urbs() and usb_poison_urbs(), which block all urbs in an
> array, unlink them all with -ENOENT as usb_kill_urb() does, and only
> then wait for each of them, so that the host controller can give them
> back together.

I would say: so that all unlinks can be handled together efficiently.

> Blocking first keeps an urb that completes while the
> others are being unlinked from being resubmitted and then waited for on
> its own. usb_kill_urbs() unblocks the urbs only once all of them are
> idle.
> 
> The urbs are unlinked from the last one in the array to the first, as
> usb_kill_anchored_urbs() does, so that urbs submitted in array order
> are not cancelled while a later one can still transfer data.

That's behavior change for every caller you are about to add.
Is it correct? Is it necessary? It it a bugfix?

The "correct" order will not be achieved anyway in most cases, unless
you also add a "begin at this index" argument. So drivers using this
either don't care about the order (seems to be the case today) or they
must build the array dynamically in correct order, and then they can
handle the reversal too (my bet: no one will ever do that).

> 
> The following patches use the helpers in cdc-acm and usb-serial.
> 
> This patch and its description were drafted with an AI assistant
> (Claude) and reviewed and tested by me.
> 
> Suggested-by: Oliver Neukum <oneukum@suse.com>
> Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
> ---
>  Documentation/driver-api/usb/URB.rst | 11 ++++
>  drivers/usb/core/urb.c               | 88 ++++++++++++++++++++++++++++
>  include/linux/usb.h                  |  2 +
>  3 files changed, 101 insertions(+)
> 
> diff --git a/Documentation/driver-api/usb/URB.rst b/Documentation/driver-api/usb/URB.rst
> index a182c0f5e..e08c2e66f 100644
> --- a/Documentation/driver-api/usb/URB.rst
> +++ b/Documentation/driver-api/usb/URB.rst
> @@ -185,6 +185,17 @@ that if the completion handler or anyone else tries to resubmit it
>  they will get a ``-EPERM`` error.  Thus you can be sure that when
>  :c:func:`usb_kill_urb` returns, the URB is totally idle.
>  
> +To cancel several URBs at once, for example all the bulk-in URBs a driver
> +keeps queued, call :c:func:`usb_kill_urbs` on an array of them::
> +
> +	void usb_kill_urbs(struct urb **urbs, unsigned int count)
> +
> +It blocks and unlinks all of them before waiting for any, so that the host
> +controller can give them back together instead of one after another.  It
> +unlinks them from the last one in the array to the first, so URBs submitted
> +in array order are cancelled from the back of the queue.
> +:c:func:`usb_poison_urbs` does the same for :c:func:`usb_poison_urb`.
> +
>  There is a lifetime issue to consider.  An URB may complete at any
>  time, and the completion handler may free the URB.  If this happens
>  while :c:func:`usb_unlink_urb` or :c:func:`usb_kill_urb` is running, it will
> diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
> index ec302a61c..a3d4a4308 100644
> --- a/drivers/usb/core/urb.c
> +++ b/drivers/usb/core/urb.c
> @@ -815,6 +815,94 @@ void usb_block_urb(struct urb *urb)
>  }
>  EXPORT_SYMBOL_GPL(usb_block_urb);
>  
> +static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool poison)
> +{
> +	unsigned int i;
> +
> +	might_sleep();
> +
> +	for (i = 0; i < count; i++)
> +		usb_block_urb(urbs[i]);
> +	/*
> +	 * Order the writes of urb->reject above before the reads of
> +	 * urb->use_count below, as in usb_kill_urb().
> +	 */
> +	smp_mb__after_atomic();
> +
> +	/*
> +	 * Unlink from the last URB to the first, as usb_kill_anchored_urbs()
> +	 * does, so that URBs submitted in array order are not cancelled
> +	 * while a later one can still transfer data.
> +	 */
> +	for (i = count; i > 0; i--) {
> +		struct urb *urb = urbs[i - 1];
> +
> +		if (urb && urb->dev && urb->ep)
> +			usb_hcd_unlink_urb(urb, -ENOENT);

These checks seem redundant; usb_hcd_unlink_urb() performs them.

> +	}
> +
> +	for (i = 0; i < count; i++) {
> +		struct urb *urb = urbs[i];
> +
> +		if (urb && urb->dev && urb->ep)
> +			usb_wait_urb_idle(urb);
> +	}
> +
> +	if (!poison) {
> +		for (i = 0; i < count; i++)
> +			usb_unblock_urb(urbs[i]);
> +	}
> +}
> +
> +/**
> + * usb_kill_urbs - cancel several transfer requests and wait for them to finish
> + * @urbs: array of pointers to URBs describing previously submitted requests,
> + *	entries may be NULL
> + * @count: number of entries in @urbs
> + *
> + * This routine does what usb_kill_urb() does for each URB, but it blocks
> + * and unlinks all of them before waiting for any, so that the host
> + * controller can give them back together instead of one after another.
> + * The URBs are unlinked from the last one in @urbs to the first, so if
> + * they were submitted in array order, none is cancelled while a later
> + * one can still transfer data.
> + *
> + * When the routine returns, all completion handlers will have finished
> + * and the URBs will be totally idle and available for reuse.
> + *
> + * The same restrictions apply as for usb_kill_urb().
> + */
> +void usb_kill_urbs(struct urb **urbs, unsigned int count)
> +{
> +	usb_stop_urbs(urbs, count, false);
> +}
> +EXPORT_SYMBOL_GPL(usb_kill_urbs);
> +
> +/**
> + * usb_poison_urbs - reliably kill several transfer requests
> + * @urbs: array of pointers to URBs describing previously submitted requests,
> + *	entries may be NULL
> + * @count: number of entries in @urbs
> + *
> + * This routine does what usb_poison_urb() does for each URB, but it blocks
> + * and unlinks all of them before waiting for any, so that the host
> + * controller can give them back together instead of one after another.
> + * The URBs are unlinked from the last one in @urbs to the first, so if
> + * they were submitted in array order, none is cancelled while a later
> + * one can still transfer data.
> + *
> + * When the routine returns, all completion handlers will have finished
> + * and the URBs will be totally idle, and attempts to resubmit them will
> + * fail with error -EPERM until usb_unpoison_urb() is called for each.
> + *
> + * The same restrictions apply as for usb_poison_urb().
> + */
> +void usb_poison_urbs(struct urb **urbs, unsigned int count)
> +{
> +	usb_stop_urbs(urbs, count, true);
> +}
> +EXPORT_SYMBOL_GPL(usb_poison_urbs);
> +
>  /**
>   * usb_kill_anchored_urbs - kill all URBs associated with an anchor
>   * @anchor: anchor the requests are bound to
> diff --git a/include/linux/usb.h b/include/linux/usb.h
> index 825f03b29..98d701d07 100644
> --- a/include/linux/usb.h
> +++ b/include/linux/usb.h
> @@ -1816,6 +1816,8 @@ extern void usb_kill_urb(struct urb *urb);
>  extern void usb_poison_urb(struct urb *urb);
>  extern void usb_unpoison_urb(struct urb *urb);
>  extern void usb_block_urb(struct urb *urb);
> +extern void usb_kill_urbs(struct urb **urbs, unsigned int count);
> +extern void usb_poison_urbs(struct urb **urbs, unsigned int count);
>  extern void usb_kill_anchored_urbs(struct usb_anchor *anchor);
>  extern void usb_poison_anchored_urbs(struct usb_anchor *anchor);
>  extern void usb_unpoison_anchored_urbs(struct usb_anchor *anchor);
> -- 
> 2.54.0 (Apple Git-157)
> 
