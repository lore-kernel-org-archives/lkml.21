Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796789890;
	b=3VJQBBGrTXktt8YwL9VYUPTXURJ8ZVVA1WFF2X4Vu4ZPb6SYClOslbPqEFqjCLfOROuP
	 N98Svi77URjzzV+Hs4/d1EIGDOe9di+VXj9wS/krLt8h79mLhCfHc64lKnZJKMYCbz8Ni
	 3/LeuJSd2HwqBxaxuNp2ECv+Tqlvuoa2U3U7lGBvCl4cjldxsrMDCARvto9kTjPxfB8I4
	 0XZjUevcFg2pafsftCiToECTbrtFdU8g1jC2HhrvgwDYYxD/snYd0OmoebK6pkJqK+Ltb
	 OyrVgwedazG0MHaMEJRIowPVkoqLoUzHeWlz7DCti49Zfgg9WjKdNj5Y6BHSiqc2lVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
	b=YcA92UH+fUakbZP6c24pcLjxDqaCJobufdXsnkeTkyAHCCzWRbqmripyhwwpR1qnFJPV
	 rNPf681izwcnbPRk4LPDLMj/MoNs5Kz6duRmd3xrYLaTgLc9Ounajo6Qc7ksNZg9SZm0a
	 Woas0aco2GPTVQYrToqncxgXyBR0eNWSIrbzcOMonmg7zonHDEKG61G+eNWUA9HFXR+PQ
	 mOsXU1N/SAfweyzaeMe5MDGzu++3+cQMLI1/lRLiccusoZBZ77Z5/28ZCcDhNcKBBtzCk
	 +LdRIfv9XFjnlUnkNGRJyPhVSS56sdHHXI7A+8+XHcVXFE/fC1MfvBjT41H6ICFQ6xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNYmaSqC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87895606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87895606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNYmaSqC
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67be9601f31so410190d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796789888; cv=none;
        d=google.com; s=arc-20260327;
        b=sWE0anO3mIiWKuOTmUcJcU5jTfxzjmuHC1/pfBjweaOAeMR2eTGbjiZIx00zWYnXNF
         yMFn8MIrbmaC+AkZvcC1LC28s2/ckoOeDpD22uI4pEVMczXVSHH6PVEB/nSOfN8F0r2V
         0qToBrGedoq6qRcl2xZzS98ayuJJzAjWdprKUFTiWVbZNx/SPxNvkXm7iXBxJOb2SVLx
         Z5xFFCivCoK1xzuSOkVVkUt1BhEy6tEB0k8J3Arcfpfy9Jlw8NDVIzO9YLQ/H/tAFryv
         JORDEnRSPrLxtawAC5T5R1qDkN4Hsmp6ObrSpIq64qIW+Z01MO7kaEGTEpvnZ2iTb52E
         cDkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        fh=42tzdTpyhxqope27dhWFwat3aqacLLFPGP3X1aSumLw=;
        b=P7B9bgFm73XWg0xYPJJxnoHJUAtLPxtuDdNeafHufRpFkWBudqL+SUXU3hbgpoDjPT
         gsoWEH+UJgO2E3UB7d2qV8ZRAJ5zrULKsQ3Buji2s2I0nLK2gnonk7hTmLzoTPqUgT5b
         hIZdb2bR0juMMP1wzErua4iRp12brWF+lSUFgTD+/iCJRnxBpf7Notzq35mB+PphBWky
         7XLh4gEDvxaUq9DEH0tbD5qC1HoxPwf5TGudMMb5q8zkR90963dZqd5e5LnGzZ3UGBkU
         vslUwjxzBgd3DpaMUYfUxLfWJIT9EbBsf4kT3Q5Rrhz17EWjBS8GtGfLyl4ZEORhY5qI
         va+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789888; x=1797394688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        b=cNYmaSqC+0rzn/ZGTDULSfDZmHzBtvcGYJuswhtvbH/MMKHLV4q9Z1UCSH/S7ur06y
         kLJtBwP5FC2MGtO+XFQFhnOySkZD8V8yb0LyTm6CqT0UnimfJL+gL/cETqByjb5Qeg+b
         42JAEkUrnXql7p8w5eJ+dpTRxrbcJVguYiksJ86IYYxoW0VoQLLmphqfQQwq9o/bjyar
         18l0d1IAwwuGRXffyKDjx+MMvmy0AjxnZuR99LdBGJSuQsdq3nGz+hFtziwpY7PqA5bm
         gEpl6RWJjwBIe9a6hwR0aZsqEiwSVuFdvmTptWeBHJlp/DmIh6+fff0YU7WnZB8lnfB7
         hjCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789888; x=1797394688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        b=Xwers9S3c+A7txtR/diHBW8rZSynNW288ACX7JEBztL7IhOYGHAE2atJLJGUJBLO9X
         932fnguAu557QOOwuVh+BeNkGX/Z7qzpzXDBMca2hv4tzgqxJrzhkkzCEMevW+uXXmXs
         rhCswzwH9Zy8cOkJd1i+Im+xug7aMDHbBIiMkEYH58aolQYpglD4i9ycdwvMpVAvnvXX
         TXTBZxBwcYAezDZb/HB47JwQ0qvMDIgCalrDUPuANWpYJv0k8ZAnNl4nKfQj57BW3QYa
         4ggainqJ3I8bn5gZDUg5f1pY8I3SDXvrb9BHtr2FbgCD9niFqQ+D8rwwk2qiaVWawSFK
         uO9g==
X-Forwarded-Encrypted: i=1; AL+hErELi5qej46YBP1+6D+EYI77sDEeVwTaHeIr7Zv4E2eeqzWaoFqgE0GBLKJ4zMzKAGJh9jW/uzOfBnVBKqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOHR6P8aPNOfKwAsLwHkRx3hdwBB1pUsmDTtjeoua47oJU3gjO
	Tn8+aSUAE2mLDd5acRJVIFzxC9bsdsxnIitZ2txY0gNeHizYEEVheI/lc/HpmffwQaIt2jcik1B
	gmUJfhpUEqcGK4HQfJJo5h8y8obY/m2o=
X-Gm-Gg: AZFdTZfusGJ0zKYEXJ5GH+IbmqPQKIpjUzcYdwoI9o6p5ojK33+5JNc5G0+LPDFIFdy
	FkRQs5cZoNC+m80AXMTQ7uQzi+hJsu8j/v9mrHm6WiYnpixEj3+jozMCHK1yj3A24odN82It2Fr
	YFZQMzsgWgf++RiXWRCiDJNQs+gD/gGcdREn8ck54LbR6eIeIzO6dfIleTRKLN+WeGJcraFgVAm
	YxjOkxV5n5zP7T/J9nbgXKV6/ZiGhAkRJyLcBOlZfJkz3Z/2lJgRDq6q+FV/D9nKiX8+t0VCg5i
	OUznY8pmIup0+IBBFLtTLpuHAih3Za0o0kYaBBxvooLfofkIA+suW8eTEsDjBKcyRF/RneKnPVE
	dp8M6hJgHXsCQif3yIkPUsXCBmwGiA1O5Y1QReA==
X-Received: by 2002:a05:690e:4147:b0:67d:c50e:5686 with SMTP id
 956f58d0204a3-6802da5a50fmr416707d50.32.1796789888396; Tue, 08 Dec 2026
 20:18:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208024238.1413089-1-jmaxwell37@gmail.com> <5ea041e3-6dea-4ff2-ac73-224df9857661-hamza@kernel.org>
In-Reply-To: <5ea041e3-6dea-4ff2-ac73-224df9857661-hamza@kernel.org>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Wed, 9 Dec 2026 15:17:32 +1100
X-Gm-Features: Aa3M54oK515GtZ9WufAzkfHg19cjoGT6zGetHlQO4baQUBWyQpwiE6gpn_4b67U
Message-ID: <CAGHK07BwCW-kVkQ6yS=hyGZFwAXKPgudxoVsEXSHxsR+i2iOBA@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
To: Hamza Mahfooz <hamza@kernel.org>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	dipayanroy@linux.microsoft.com, ernis@linux.microsoft.com, 
	longli@microsoft.com, gargaditya@linux.microsoft.com, 
	hamzamahfooz@linux.microsoft.com, linux-hyperv@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stephen@networkplumber.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:12=E2=80=AFAM Hamza Mahfooz <hamza@kernel.org> wro=
te:
>
> On Tue, Dec 08, 2026 at 01:42:38PM +1100, Jon Maxwell wrote:
> > mana_select_queue() falls back to the RX queue recorded in the skb when
> > the socket-cached TX queue is unusable:
> >
> >       txq =3D sk_tx_queue_get(skb->sk);
> >
> >       if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues=
) {
> >               if (skb_rx_queue_recorded(skb))
> >                       txq =3D skb_get_rx_queue(skb);
> >               else
> >                       txq =3D mana_get_tx_queue(ndev, skb, txq);
> >       }
> >
> >       return txq;
> >
> > The bounds check only decides whether the socket-cached value has to be
> > recomputed; it does not validate the value that is returned.  The
> > recorded RX queue belongs to whichever device the skb was received on,
> > so when a packet is forwarded from an interface with more queues than
> > the MANA port has, an out of range index is returned and
> > netdev_core_pick_tx() complains:
> >
> >   enPX selects TX queue 43, but real number of TX queues is 32
> >   enPX selects TX queue 42, but real number of TX queues is 32
> >   enPX selects TX queue 33, but real number of TX queues is 32
> >
> > netdev_cap_txqueue() then forces every one of those packets onto TX
> > queue 0, so besides the log spam all affected flows collapse onto a
> > single queue.
> >
> > This is easy to hit when traffic is forwarded out of a MANA port.
> > Other devices may size their queues differently and end up with more
> > TX queues than the MANA port has, so the index recorded on receive is
> > out of range by the time it reaches the MANA transmit path.
> >
> > Wrap the queue into range, the same thing the generic path does in
> > skb_tx_hash() and that mlx5e_txq_to_ch_ix() does for mlx5e.
> >
> > Clamp after the whole block rather than only in the recorded-queue arm,
> > in case mana_get_tx_queue() returns a txq greater than num_txq.
> >
> > Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Netwo=
rk Adapter (MANA)")
> > Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
>
> This looks good to me, but it really should Cc: stable and target the net=
 tree,
> with that addressed:
>
> Reviewed-by: Hamza Mahfooz <hamza@kernel.org>
>

Thanks for the review I'll send v3 to the net tree and cc stable.

> > ---
> > v2:
> > - Make comment accurate for current kernel revision
> > - Snapshot real_num_tx_queues into a local, so the bounds check
> >   and the wrap can't see different values if ethtool changes the
> >   queue count underneath us
> > - Wrap after the whole block rather than in the recorded-queue
> >   arm, so the mana_get_tx_queue() path is covered too
> > ---
> >  drivers/net/ethernet/microsoft/mana/mana_en.c | 13 +++++++++++--
> >  1 file changed, 11 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/ne=
t/ethernet/microsoft/mana/mana_en.c
> > index 95bf153c3e1a..937a2d356a66 100644
> > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > @@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *n=
dev, struct sk_buff *skb,
> >  static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *=
skb,
> >                            struct net_device *sb_dev)
> >  {
> > +     int num_txq =3D READ_ONCE(ndev->real_num_tx_queues);
> >       int txq;
> >
> > -     if (ndev->real_num_tx_queues =3D=3D 1)
> > +     if (num_txq =3D=3D 1)
> >               return 0;
> >
> >       txq =3D sk_tx_queue_get(skb->sk);
> >
> > -     if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues=
) {
> > +     if (txq < 0 || skb->ooo_okay || txq >=3D num_txq) {
> >               if (skb_rx_queue_recorded(skb))
> >                       txq =3D skb_get_rx_queue(skb);
> >               else
> >                       txq =3D mana_get_tx_queue(ndev, skb, txq);
> >       }
> >
> > +     /* The queue was recorded by another device, which may
> > +      * have many more queues than this port, so wrap it
> > +      * into range like skb_tx_hash() does. Also take ethtool
> > +      * txq changes into account.
> > +      */
> > +     if (unlikely(txq >=3D num_txq))
> > +             txq %=3D num_txq;
> > +
> >       return txq;
> >  }
> >
> > --
> > 2.56.1
