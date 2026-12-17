Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476970;
	b=SA6EREom99XWIBxRSs4pEeNbyZSNLzAFgpjTzK51VFv82ss+zPJZ+pNSxBW7LbWwwmTf
	 59dllz3495ieC4gGEd8sgP4nHOoUFg4/1RAw2qAZthFTRd7SXuvGR3dQe23F7mdzPWW5T
	 BPmNZzIcNC5MWIqmPEMyL55TMWOzXdX+vbui/qQxft8rPg60L8mqu9MFOkHetEeVXYixR
	 ldxUeBLnmACnMc/EDBmm5/HzqNdZHjr2Bko9g2nwYZzNCZMDu/8eKcJ+SYMNZxhJGMNhi
	 kPm7hrQj6oB34Lw74MRYsMcgyqpj8mgnjf1+W+qO10ys5S00jT30cT/ciJKOloH8euA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
	b=Mc+bJuvxW/np9a0Lc7LoMTEXxtU1jUKe0vzFnSUo5Y/qEOCKDezt2cmIISlDj5WFTZFN
	 4sIGB/BN0YK+R0IYCIx22g93wJdF9rpnSqdqoUjj7YcmRRnT1B7UMZHHb1WPAVJMc/jJ3
	 l0ngecox/0fFVWoasxHOVOtIQF5iwMJ+t1ZjoipHIuPgoRfsBvgqg9OKV5krYcu5qYsX1
	 6iwupe9XwFE8EPFTUUPY6ZAE4RKBEMHwALGQB5yLBMgSkBpJlcox/iMqaYGDzkdCeTVGJ
	 N67aROIa9OE8rhiR+4vRYsmw1hNcp145NRW6V+QOE2P5Hf+T3z3m9uPN2Q5msYcoo3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7ugtD99;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1282606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1282606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7ugtD99
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4c5d8c7f326so116409b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:09:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476968; cv=none;
        d=google.com; s=arc-20260327;
        b=pa3AxHsXOJwIPgtNOYQcLdJ7djaq3ArRI0nhIELCKcwdQb0vHD27+IF/VmOS/I50wQ
         c3eYqofvcoCt46l3MnbR7pbvml6JwIefhCXaA7On3qkNYA8xeMq34XGrfLzIcExNdA+r
         Nc83zfYjbYpoxKV+lSnfPtZG7R2i7y68wp7L2ZSq6bWWsBuUPK+CYuM0/ATD3Pl1/Hga
         odDRmKLyI6HsACbn3J97vS+SEpcnGCkpOsv+QyHhoZ2MLFbtD7wyYcc+YSFvWVEtay3z
         N6N/oN+av6ob9aMh1iogEDPmCuy7GK6rZ0s5UamSx0+wADH4MfR235QDS+QF0Pzi0SFd
         /D6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        fh=kUd9O0Ex5YXUAq9q7m85I4WfMU3GLsrYbRJJSlTGNg8=;
        b=VuuLkrNmOslU01s8olrk1jsEZq4zGjSl716DS22wPwmiSunqJ4gBzyYhzQBo8HEnMK
         oenS8SLPmC1vQzbwd1XPg1uFMqLMGXlbN6BjpfE9NTF3y/ae5CsetWsTj//FdbyPM9o7
         00MggIyZ9YGaUhy8KsWl51nkihO/nIDpKceCGtCPuy5qWUV94Akyt1BxFS06QXilzm6x
         paDqFsTBqncodrTA9/7o+ATR/SOYvvn1ViRoQeV34DybyokaJNYUt8QKcIN0npvh1qs/
         hHi7+YvjMlpdeI2zK67aXaqeOqrDe8hosX6uuKLrrkyJIWzVlq9xbbo4rnC7Yw1UAxeC
         fqbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476968; x=1798081768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        b=c7ugtD99voVRNUS89BeLGbS1keSciKCwCVr/1n90LC+JyrSzF3yn2bsUvMlvsOhvIn
         5h9nyFsnVt6h+2XsiCRwbYftS+M4RC25arE6mZpaI6TUKvyRNCu2roDaCqajfKaNFgs0
         gsjIPsVrIUpc8XKR29VZsPeylnqbs2o/ssV30PSbhYGryVzDI4tDJ11DVJdbuBAs8bSl
         65nqUwIbM83s0JoY++yazRtLpluLTiPWeyX+vk/LcWQWWI9kH+Jg/0T5SPTBaXb18MQm
         PNEq+gYdM9g1ohMI07da1V58+2f9sd1p/jMXcvK99u3QFwcRd3cy8MZNU54MHtjwaXu1
         FJzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476968; x=1798081768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        b=ClWnIOdI0WooY7A229Mzsorfk5kzgSxIsu0wL9jh4u7fJLE31xvh5ys+1UAdpNF9pb
         97nYOtCf1x37yi0qAvdGN3Wjbf1/ns1ODQKkMPESYpRIf+sHxATxDgT+GMRHGsIDbNPh
         vY5EADMPBDKXghG2fezCFSFI9FCrG4aDl8JmkS7SIO/lLqdmm/nqj6lzuo70eOvMjZWW
         yRicLsXo2cZgqZFzkLXod9ZLFkgjT9YZIMxogkkmAdsFYRokBR3s/b8+NRBSkWiqEcV7
         gIjS7b1w6UCw7F3Z+y1VMXIQVwiWZWZB+IaKiy2slEmgruzPLVaMTDGULfbP1TN4GAIB
         9qgw==
X-Forwarded-Encrypted: i=1; AL+hErEo5DTtiQROIbKoxbyL4d7PfGgiNaSIxZQlR81NmS14VMqcfR6A1lehgwPLlX3e1c1mnHekBA2aO4Y5l9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBIO0NCJapM9kcxbECkY59ZJxkIlLR1rj/8cS6Qb7UZiHo8aj2
	TRxvyKnMvegcvTXvd6uHHFec2ORtIfFjBsv0r8yI+GxEHT9moAVxflfptWv+4JhP5//EafKH8cN
	ncqx7OxUUhox+uuRtGZx1luX2lvMx3g==
X-Gm-Gg: AZFdTZecTL5+XU1KuzX8yjlsoIFWBBDQy3y9SR5PU6iOW2UCjhhlcWQoyWBrAbGcH8A
	Rcp/nvmNMg3JfOPsiiD4jebG6xasVeYs2XAEytHTnszdfM7If8cYFU0MejR7+FflWiGik/PkVrA
	tgg7/m7D6vREytd8F9D2gJ6wyDzKN+A5jWFp/i7b1PlEEyT/d3CuuGReEumE7ruvLg9R3mvn4oN
	OUjHaII7tvZqEAptMEH69gVBOpyK+Ow6kILNokcgl4If8Ju9VdQ+cBHpsvR0Fr546WP9lz4MOqJ
	/xB52pTqRVqSUwY5RBu6uuA7jtmrQ6hXIhhHwhSZ/W8617OTK2qbKIsChiV91SW7B2EATcT7VRs
	/7ilHzUfRw6arfUhCERArIplt3gR5ii5xD4RQX/q/9GA3okaLZP+Oc4SQ
X-Received: by 2002:a05:6808:1a28:b0:573:bf91:b218 with SMTP id
 5614622812f47-5826f2a764cmr315908b6e.2.1797476968484; Wed, 16 Dec 2026
 19:09:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216061803.397-1-dangyuyan0427@gmail.com> <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
In-Reply-To: <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 17 Dec 2026 11:09:13 +0800
X-Gm-Features: Aa3M54rqWTPZv41W_WfJCrYjlDdsvn2RYR7bLdabJA1tn1OA8nN8eAHjO0PGn_U
Message-ID: <CADCevRYxDzpgnnq=AENpYnuxkdPpfKU+TGnKx24PYUJza6Xpyg@mail.gmail.com>
Subject: Re: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: philipp.reisner@linbit.com, lars.ellenberg@linbit.com, axboe@kernel.dk, 
	drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

done

Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com> =E4=BA=8E2026=
=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=A8=E5=9B=9B 06:23=E5=86=99=E9=81=93=
=EF=BC=9A
>
> On Wed Dec 16, 2026 at 7:18 AM CET, Yuyan Dang wrote:
> > In drbd_create_device(), create_peer_device() allocates a default
> > peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> > adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
> >
> > Tested on linux-next (next-20261211), corresponding to the DRBD 9 rewor=
k
> > series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
> > and multi-peer", Message-ID:
> > 20261211175147.688458-16-christoph.boehmwalder@linbit.com).
> >
> > Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
>
> Thanks for the patch. This should really have a "Fixes" tag for the
> mentioned commit (and also the netlink commit, since it fixes something
> there too).
>
> Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and m=
ulti-peer")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
>
> Otherwise, the fix looks correct.
>
> Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
>
> Thanks,
> Christoph
