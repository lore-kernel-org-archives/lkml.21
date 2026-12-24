Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100115;
	b=CmcwqRwFVxbNVAaQ/9gamvjcmiYuGmg5cHRyli0YGpfY9J2PK60eB6cf1IWU/ekn4gps
	 +uxLidyF3TmAiBXI5nohsrsaKBN6TirjYRrQ0QdE0ODIwOn3Ms27UyUNqV8GYTLfliQti
	 YGTC95V7VA2cm5kQfLUPVgHy8Mu6vtWz6QtqkjrhkP8KTkGbfCq530CYyYJ+VVbJn0Ru3
	 J88touAwGKH/iX+1dewqk/AkglAk0pmGRcT9vYbEtC4ccyrHQXufCDG0/qopS70xhTnYs
	 vpoXviKYQcRP1JA/wbJUXNXehJIepalkn0fAvljvTNgH9S422alJNo/+cEz5PuJdcIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
	b=xEdxamuVXKSb4vTuRbY6x2RMCCgdjTl4S2VRDkns8wCr8QE256uLqB9p2cJQZko8x426
	 7QhwunMcm0VvnvOtRn/JeHJr7XyqHfR96c/WQDh39WIDnR6hblK3R82yxbFgbB0QM6kMv
	 bBZDWcs0BlvgGzjaslQEFvCvzsnzXHi2wEFBHs30FcSKib2TTPQ38MVv7hyox8vVydF7N
	 RH9Un5IvsJWcqvSnkKItDhdPG7JdC3m6erwCcw3/HPBDVN1+vIz/4ZIjqaGavps7BShUS
	 YHwyvEStNonFV/GQsV2kc+VQ7xB5tLMOCxHOEAYAYMN8y8FzpTMwnUY3mJRWGL5yq6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5qCBW85;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C006606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C006606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5qCBW85
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5588e01920so444117266b.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798100114; cv=none;
        d=google.com; s=arc-20260327;
        b=DiIinccGbF/K9cQIUfdZE6nr0SHhLLlZI+c1/sqO29j38TFvr+bAZletXT5XMzbEHU
         WkpT3+wieSalKNrOzaDvOKPJArs4gne5sCiC52mWh9FBnvvgogcoMrmTL4aRCxKEKJvN
         8SR8JUiIhaEZqw3uq2PAS7zcZpvG8aF/rsPZvXAxsWES++3EnUbFQfQygicY8A9OBSUd
         ZcOduikrfqr0lz1bEVXw2uaCOk4taPaGDjxtRQptw6i3W33xypwCMKZFlW722KKOYlZ3
         Qp8JWNrMO4MKeYSg7x0CHM5EvtllC2zQjD4kddkXXhQ+qVWmFb5gFzCgbGREKFDJb/PE
         qmdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        fh=mgbE3s1zZaH39JqsU76BEcLsE14h74D9qxqTXiTLYDg=;
        b=FfwxqboacZaIO3QhlUWbwR2p71sqlodOFCFlccDX0kN0k8AK+BUCwn3xgWPSC5jUS+
         gN4m38piLtNkj3iQre0h+edkIXbJTZIb/S3WHntCvLojyJJTAEl13aUa2eUS7rDD8I6P
         i1dxUT+mWFCu0EeEupn0YmKVby4DGD8F0VfwvjzyYjtqa9mzp4PNUPA9WEOx4chiZb/w
         y6AQlM80hCYqHvDxf1uYWJyJ/AM5jaoKy1mY0ND/EoeEuJmp97K8tmLUi7qXs/GTgbaS
         ZFEkiKbIgKSq4fYNfpFa2XJom1gstWA+Fo0WKq6hv1C4ZSHs9XXKukZzTkzq4JHK4H/v
         PyGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100114; x=1798704914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        b=N5qCBW85ZPpHLs6+v7OntSw1U14KgGfyD8wdCq/TFo0ie1AI3Wxrlq2CgrK9KL8vIz
         TjhxRqqnvvBXjzjX2a8N8xLB8eD6JUw4MYCzHaiaFAoi1l3i5rFm6AD9NiItXkePvuSL
         EQJC1WaZMOsDqVI6Q6mzwlE2dTzrR6/59O27i/mZWIPqNVSbPzoei9jBpwwph2PbL1k/
         7Dh0mTsnzRSq7bW7OhoHlzr+9ighg3n3sIfIXmSBMHWqtz7oonh6Ty1SmZr7y13c+/ud
         LPIRiZF1svOp8HhQ/DNzaESx4KQON1x1FxH50n2j3sEuZK196BzbxpVOn6ZwvP/F9Ekj
         OGzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100114; x=1798704914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyn+rspP3K/OhIULuvHVB5tOBsISJTG6P9xhEkUIyks=;
        b=Q2+AjTazI4yFc40o0DPD9ko5yNr8ZV+UxrV/S6LNha3xnT57r22ah1rScRk/yY6xWI
         At89KDI4670C2w6k0lQMZoMdsJ1BVRRvqH9kBWqdulNE3fJDR/T2HQLs9qTN8ZfFvgX/
         VcAlJKJ3yb/8jJRbXjjFedpnv0NIsJ4aWqe1koOXLpF5tymMKGnjYpt8jimq+5rjetUS
         zrY5sgdoRyBd4MwE7taL017hJAj8GIFT+8RHCXH5ATWRySb8H7J+EG3jTw1j35ZOfzKQ
         z8Oxca/gAeXDIEmM7qRJ00YVHfYZ8X3HDfKbDSlOibuyORvNw5jCWgT38noeGczn/+XX
         e+eg==
X-Forwarded-Encrypted: i=1; AL+hErEPtRE6AmPrCksAJQhGyFO4euLElSX2LP8F8UlaqxoDhB5u3WokWNf2Q6px+05bQgadLMIK6pT+WroJ7X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYmce4EuAQiPgEfn8hibYwOmTGrNjma4FVWGcjRcK+3EaAoMi8
	cv+CR7eQuonr1WtChlKhLzPrI/blsVlFGQcdtVWCliYLIyU6+Ydh1cOHmawDllh1S2owePK0/u2
	EllEu6vzpX4oLmapPpe1Vcop+kLYYaViqdGJKWA8dx28cRuA=
X-Gm-Gg: AZFdTZdfkWIKgx5q4I2HrBQUKW9eCuDnKXWjdFtWVLwb+4/0cw01dWY+oaQdGsag4Pj
	OOzaUZIDOYQRCS2PVbZKbTMso2f/abi4PZPKDgapjpzEqI1ShRHdba3san3AO2pl3Mg6+omjmQA
	pnF2xqqmIL1WuLN3/p0mfqzR443bz185k+P+OcUt7TXYepKmYzRH0n+X43w1qm2MfXUFanyZMBI
	gpl6XW4NxSfyrbJGpJYSS0YZzOo+3j8Nyfw3KCw3ZitDMMHm5GaxZwGP8gSJkhmyu0H2SP1tA6E
	Dl6oMl6jmbFaFV2cvx2SYnpATADCu9aLD6zhPa8+oOkktfLcLNmmtI54q8a84+JNUo05N4YKZzV
	MhGtrrHheLuWhEg47qQMt2c8kE3R/6rL8gpjEzDVHjLbU1w8u6/zWM4ef45Dsnl6nxLGGMvD9Ea
	YprGnrfVc8xXAN
X-Received: by 2002:a17:907:3ea5:b0:c56:5a5f:fa38 with SMTP id
 a640c23a62f3a-c59ea80c655mr523351566b.14.1798100113443; Thu, 24 Dec 2026
 00:15:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
 <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
In-Reply-To: <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
From: Anh Quynh <quynhanhhh75@gmail.com>
Date: Thu, 24 Dec 2026 15:15:00 +0700
X-Gm-Features: Aa3M54o6eHVz_7zeLzLjqVtKhHi0CjvXVVY7pxsDVi-9X8S7q3Z-rfjedoLKJXw
Message-ID: <CAOzJNUT8NytyE3=TX6dXoZ0XjKKcoTzw+r+s_RvcJVLzSLmeQw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in
 device-stats reply records
To: Janis Edvarts Lacis <janislacis06@gmail.com>
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, 
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lianjie,

I independently hit the same issues in __virtnet_get_hw_stats() while
reviewing drivers/net/virtio_net.c (ethtool path, reachable by an
unprivileged guest user via ethtool -S), and posted a series for them
earlier today which I have now withdrawn after Janis pointed me here.
I went through your applied series and it covers everything my draft
did:

  - 1/4 rejects records whose vq_index is outside the requested
    queues, including the per-queue netlink path where the rx/tx type
    also comes from vq_index (my draft only handled the ethtool path),
  - 2/4 zeroes the reply buffer, closing the heap info leak,
  - 3/4 keeps the record reads within the reply buffer,
  - 4/4 reports a failed stats command as an error, which my draft had
    missed.

Measured bounds with all stat classes negotiated and curr_queue_pairs
=3D 2, from a userspace mirror of the parse loop:

  - ethtool output array: 71 u64 =3D 568 bytes; reply buffer: 328 bytes
  - one record with size =3D=3D 0: p never advances, the loop spun 45.9M
    iterations in 2s before being killed
  - record vq_index=3D5 (TX): first write lands +32 bytes past the
    output array
  - record vq_index=3D0xfffe (RX): first write lands +3,145,312 bytes
    (~3 MB) past the array and faults there

For stable backports: the size =3D=3D 0 loop alone is reachable by an
unprivileged guest user with ethtool -S and needs no capability, so
2/4 is the one I would prioritize there.

I am preparing a boot test of the series with a modified device model
and will follow up with a Tested-by.

Thanks,
Quynh Anh

V=C3=A0o Th=E1=BB=A9 5, 24 thg 12, 2026 va=CC=80o lu=CC=81c 13:27 Janis Edv=
arts Lacis
<janislacis06@gmail.com> =C4=91=C3=A3 vi=E1=BA=BFt:
>
> On 24 Dec 08:42, Quynh Anh wrote:
> > hdr->vq_index of a device-stats reply record is not checked against the
> > vqs the driver asked statistics for. vq_type() maps every even qid to a=
n
> > RX queue and every odd qid to a TX queue without any bound by
> > curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
> > queue slot in the output buffer:
> >
> >       offset +=3D num_cq + num_rx * vi->curr_queue_pairs +
> >                 num_tx * (qid / 2);
> >       ...
> >       ctx->data[offset + i] =3D le64_to_cpu(*v);
> >
> > The output buffer is sized from the requested statistics
> > (get_sset_count()), so a backend returning a record with a large
> > vq_index makes the driver write 64-bit values read back from the reply
> > far past the end of the ethtool stats buffer. With all device stat
> > classes negotiated and curr_queue_pairs =3D 2, the first write lands up
> > to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
> > to 0xffff) and the value are fully device-controlled. An unprivileged
> > guest user triggers it with "ethtool -S".
> >
> > Only accept records for vqs the driver actually requested: 0 ..
> > 2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
> > when control-queue statistics were requested. Records for anything else
> > end the parse, the same way a malformed record is handled by the
> > previous patch.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 941168f8b40e ("virtio_net: support device stats")
> > Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
> > ---
> >  drivers/net/virtio_net.c | 14 ++++++++++++++
> >  1 file changed, 14 insertions(+)
> >
> > diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> > index b2bf34a..9692950 100644
> > --- a/drivers/net/virtio_net.c
> > +++ b/drivers/net/virtio_net.c
> > @@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet=
_info *vi,
> >                       break;
> >
> >               qid =3D le16_to_cpu(hdr->vq_index);
> > +
> > +             /* Ignore records for vqs we did not ask statistics for.
> > +              * vq_type() maps every even qid to an RX queue and every=
 odd
> > +              * qid to a TX queue without any bound by curr_queue_pair=
s,
> > +              * and virtnet_fill_stats() uses qid / 2 as the queue slo=
t, so
> > +              * an unvalidated vq_index writes device-controlled value=
s past
> > +              * the end of the output buffer, which is sized from the
> > +              * requested statistics.
> > +              */
> > +             if (qid >=3D vi->curr_queue_pairs * 2 &&
> > +                 !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
> > +                   qid =3D=3D vi->max_queue_pairs * 2))
> > +                     break;
> > +
> >               virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
> >       }
> >
> > --
>
> This series seems to conflict with
> https://lore.kernel.org/netdev/20261116092445.3391334-5-lian@is.s.u-tokyo=
.ac.jp/,
> Could you check whether the issues addressed in your series are
> already covered by that series?
>
> About the patch itself - the comments in both patches could be
> significantly shortened. Much of the explanation is already covered
> by the commit message.
>
> Per documentation (https://docs.kernel.org/process/maintainer-tip.html):
>   "Instead, comments should explain the non-obvious details and document
>   constraints"
>
> Best regards,
> Janis
