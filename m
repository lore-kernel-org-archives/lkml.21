Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637620;
	b=MZq4XyprCqNVxWPbGnG0oPugqZgVYJlrEjHGdXYLDjxX1jjdhGZQPJ1OprWKVsRizA98
	 cKYmOIz4Nw0u37jUjAgvRLFIQ9T0/7/SiedzZEUcj0tbomgqrtUQJrS/CCDfuOZSKcaSU
	 RkpnC3+LzxpRSrd0NZ6gfuTU/xL2fg6AHQiVZLUZaEEccUZpqGYm2FptW8IWGAOoL5AeR
	 V8PfAAM1TnZuxNTaqHQ+JvmogEcCsMeBFtt8iCnMxMVFP/A8OYlMe/AhuKrb7ffgOX6k1
	 YOwKywj9C1pDNo4lDkl0n5FtvLaDLSf6Hc6oES/uYpYf6kGarT3wqi4PUqIlfMTVrVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=grNPnJmX1XL/X5B3pCkxQU/bsAwO2xpa/bScX1wXhk8=;
	b=4bGeIZqoTGZzpu3k7+pzsxWPXCVJ8RhiizbUjeTn9NxK9NQLKY/YbB2XjXGCcMRK+qJL
	 1vm/rFFDblp3A2VuU1rHp4QmOxm8hEtRzPcAdvdqpwm1B638r3BfgULB8CEtaDMG5xHS/
	 p7xRUfzooQCBoO+9F3r0SLaDrdnYw2zDYUu8pZoq/BxxgHu4iu+4sdAeBH68j2TDc3ni+
	 LeQARycC9Jh6MJKY6/gO7X6W/eiLhDx6xTDiOLoBSQjMXfb3q6GzsnP8N31nP2me2M99l
	 y/y/9aVYHKzRoxcFo5PFGeLVNGQTf6f8F1H/HM4Wras6nEjN2eok8GJjvDC+a5HfiSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtdMswqe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0503E606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0503E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtdMswqe
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b5f67966adso26480637b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:00:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796637619; cv=none;
        d=google.com; s=arc-20260327;
        b=Yh5ybFT+I57FRPRU73T24s4l1t1FLJl0ergJjJVMSZLbJyyyRmosUD3x+1307239GQ
         BdGwHF98+UpFts/kVvCTct6YVvDMn+qBSet2wX0it4UX7rbe3U6u8PuEjtGsHyqFeeYZ
         HtL9odHmtfJLm8HIOb5xQG3mbNKbwNsaVKJYNtKqsk9uQmaqGOAUEEBbqkIJp3eP/69O
         MKJQaguCK4PrCJjga3hW0TApN6x9L9OYLlPvN6SwzXa/vytKKGw8iBM4BA9ZlU0ye9Y+
         QPswwkdZnCqyv50Qt6jPsYvs41i4ROjpEFonzK3ewcUsubD31mGxkxjIfFpY2b1iuDJk
         xg4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=grNPnJmX1XL/X5B3pCkxQU/bsAwO2xpa/bScX1wXhk8=;
        fh=f6OI2ff8zsTXeMQ7ZzhQ76DJMKW9kTrUxHSD7p914xA=;
        b=iNMwJ5Qb09xjAxdulxBo0BYNY3EA/UlY3Ik4ffLYKGCR6HQf+kVpVSkEjPr9NVhbmV
         v4HXcIGQUIu86J7f1HvSJUIZo+jBSMst0ltkOZm+s+xjo/8/BKt6BhyYgyFsf8AU9Kpd
         lzuZWrPntVjF8+prSqS773kVCMRx2if8DjHOSxH2ofJ09DdRNB+WeFVjPVkiAN9yvmtN
         EXaCo4guO7JHtvFO+HQ/SacRIB/BKxROP4n5TigAEgQ+ZqxVNNH+xQP/oNItxhQTNzvS
         w8gBXO7bVscL6jkjdVs/T+vDCDh1wamDJbAqm59kQr3thvFKu83GotFa4DeJV9R9EHOt
         /sjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637619; x=1797242419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grNPnJmX1XL/X5B3pCkxQU/bsAwO2xpa/bScX1wXhk8=;
        b=VtdMswqevOxxPlpGRhTWz/W7zA0SNh+iRiQr4XbOvaEp3jAuMKFzBipwbpCirc3S0T
         wDIV51i7KSdGJPMWWnat/kMGnDl5QUuIGiogFQfkJ14pphthjRxsoHZMMl0ebFK81YKl
         n5Nks4ZCY4cLLICzyRirsAT2Ru8x/rR2YbLO0cjwgGWbybSzT09cddK3UK/G6NEXfMh4
         /uV3UkXAVgIUYfNu4dvegDgC3eW22bX3TZiYgTrK/bE5iUQ3nWKxa68B2tGf6nPF6k9H
         7QM3Mdzig4/q27rfQO3iDZ3QGZMW/A5S9tgxUnkoVQ0GoewHMD4rg/KRmlJS2N+unmDm
         ikbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637619; x=1797242419;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=grNPnJmX1XL/X5B3pCkxQU/bsAwO2xpa/bScX1wXhk8=;
        b=hTA8e/JajAP8HdKslPx11g4DHQI/HzNVe5cXENcdI9hUpcHVNDmffJpcv6/bVEVZLg
         T8jdWzZvIGievelkzSJuvrSbJE1Z3qco9pNe+DYZumlN4oCvdHhu8NpOAanH7NLos9TU
         lmzHzeB2IvvDpypCzQG4KXF3+7Ao7URyyI2+Uy4E0zckVvz1akcm+xBjQ7LY+5Atp9fn
         Xs7WazcqTKUFP3nwf/GaF6kpiRxX0f9XjBMaXzy+Px3+YPcregCiJfEqT2DVhzGXme7G
         44R0bgUX/43J3Sb8SQU3MeEY6idnSfXCAyApAtaxvdarfvVGPaIxStibxvsJQmXccnKB
         feaQ==
X-Forwarded-Encrypted: i=1; AL+hErF1GtXlRg8QkzKfgQaW+W3pjxqkinWGFPXKZA1rrGw8D6I0o/eKIVeUrmgJyJU3JyMFdv7iJx4put28ihw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6oUDoyYxuFKZBo6A7wlzMPxRrbiMZW2JSVS7a/bC7duj0gXa8
	80rPGzq5bVfdv1IW0yDvVRdNzodOaKpY+11+2Xbmxlv/qO7KsUjNLcG9qzqLnNHpq3vTyey5b7O
	eVjRG7w4wOd4XxnfhvubIHR1wiLDg2Qk=
X-Gm-Gg: AZFdTZcDaY/wo6MvUcbESB+iV6EHEgEC0/keJZOgEnzr1Qf3MB1hKMq+n8ca7CyNqBm
	3H+AqqJNLNgOuKIKw8SleqyehUb1JoXeNVpC3RozXj331cox7Ex3IN5stjVJ1wRD9ASON2G/p8o
	DL6Ni2yAIxZgi4I697I74uOyXq2rkt/D+eA/+jhNPesHoHkuoLCzCXNCEG9IUDiC202SBFaFnfa
	ytVqLa8kiyzExFxhyT5O4B51nddJVNPOMdOWKoxsADUXyz368CcAg2UOOzUQJV2gl3ycwFS7jWD
	Ob3h1f6MQxr75siMleW3ctGuEyyIm9B/hGBWmYepmgl4zGB1oqfly5euUwjOFF1ifFGPVSCaSTJ
	z6Jfxo1Ng7OpsVPc/NqYK9cLCmn+r2d5prWfb22NfcYYsLl2XkrJBUlgXaQ==
X-Received: by 2002:a05:690c:2f10:b0:8b4:f757:6ff1 with SMTP id
 00721157ae682-8b660d70b63mr44638027b3.40.1796637618875; Mon, 07 Dec 2026
 02:00:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104205108.1041666-1-albu.victor.m@gmail.com>
 <20261105202110.1081296-1-albu.victor.m@gmail.com> <2026112048-dimmer-ravine-ae33@gregkh>
 <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
In-Reply-To: <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
From: Victor-Marian Albu <albu.victor.m@gmail.com>
Date: Mon, 7 Dec 2026 12:00:02 +0200
X-Gm-Features: Aa3M54rddF5VLrpTZGMHqTJUJLmUAKvPr2ugz2x4n8soWF7MKzYHW3QveMQdnF0
Message-ID: <CAE5KA-MjuP6T8UWMhhmPP6yg=YCQrtGXz3zdb3V1aCOHGWYmjQ@mail.gmail.com>
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Dan Carpenter <dan.carpenter@linaro.org>, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev, 
	parthiban.veerasooran@microchip.com, christian.gromm@microchip.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ping on this patch, [PATCH v2] staging: most: dim2: add missing
Return: documentation:
https://lore.kernel.org/linux-staging/20261104205108.1041666-1-albu.victor.=
m@gmail.com/

Is there anything you'd like changed, or should I drop it?

thanks,
Albu Victor-Marian


=C3=8En vin., 20 nov. 2026 la 13:44, Victor-Marian Albu
<albu.victor.m@gmail.com> a scris:
>
> I added a Return: section to every function that kernel-doc -Wall
> flagged. For some of them the comment already described the return
> value in a sentence, so the information was there, but kernel-doc only
> counts a Return: section, which is why I added it. Nothing needs this.
> Let me know if you=E2=80=99d like it changed.
>
> Patch: https://lore.kernel.org/linux-staging/20261104205108.1041666-1-alb=
u.victor.m@gmail.com/
>
> thanks,
> Albu Victor-Marian
>
> On FRI, NOV 20, 2026 la 09:16, Greg KH <gregkh@linuxfoundation.org> wrote=
:
> >
> > On Thu, Nov 05, 2026 at 10:21:10PM +0200, Albu Victor-Marian wrote:
> > > Add missing Return: descriptions to functions in dim2.c.
> > >
> >
> > No, the descriptions are there, you just moved them around a bit.  And
> > why?  What needs this?
> >
> > thanks,
> >
> > greg k-h
