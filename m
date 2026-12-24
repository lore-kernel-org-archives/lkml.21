Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132942;
	b=dpxidFOrMpofV4auvCZeVA1dXz7JuUR1sMEev2wG2k07tzb1FtGkfu1WIgh6ydS+YhpH
	 MfvAHisfKdbK+WXr1u5gkLVg+iyLqPXr5e/MYGXoGvOfw5xZOnyo5+5ViEmIlrock2Z0I
	 J3HC6s0vW1z1oEEnqNmEMcFgMCpN4LfaM+ERzrtZbtlnPy+/gUdMQKHkhZl/kKuHfKl5O
	 kUfzTAC414KgaIgtk1iN2ClqrnBEV84PI/NRPQKlIjsEtkzxhAXEVsNFCjcquNpBuGbCa
	 6qZgv3MGdIzwR+FRDCj82duBCEIaprC6GbtW7Dpghg9H3M61SY4IKWqT4Xd385yVuzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oSI/+ip5ZiV4FZCBjGbzYGnQGx8XupNa+U7tB0FKnig=;
	b=5ccwRFH2C6NMwjavBlVfjxR8tdBxF+kD4qXkuDNqtZ0WvBMunF6nH/zhX+4w/TjcMr+6
	 aDGJLoooilhrlMHKcyFkJLuiQmCuFhcn+kfcUvzh+AfOBKy0QE+Rq/y6D7ko33PAY00bb
	 DzSpml9Kh3Oqru3cP3heV3aII1URnNw2BO7ppHvXn+gJVL6h+W3yd8chozEGLUPsg3/ou
	 WXwK+NuC02h6o9l3Lyf+4We4CvkdH/9/5XwQdEZSDdehMBCwu9Wpi/mB6ps5EbfIDyPJF
	 VKPHNfYnhoRWgtJYP8TbwBekBvUgJXHuJxJAwm7iGN7pNQ82rQCDbzzdanzgmgzwb5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWgiNy2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB48606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB48606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWgiNy2u
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b271e573adso1407677b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:22:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798132941; cv=none;
        d=google.com; s=arc-20260327;
        b=SMhqnbS84I3aAKNP2yI4ECGJ+qw6gr+Nx1wHKYQuVSic9Ws6wmGF2oEi7XdoPIuY3d
         kClWTzQOSiKt8Wk9BZHzMmuXJ4SPTtUX7ikhrqb5e3GLMQNRn3v//rNlbDz9nPcEmkJY
         /mZihSZDkWuwl/8GFRDuSn8wUMJTvwtnsZBc7788ILL41JFLHZI+beMvqfAsnVch7qs9
         tgKJb02YLucIBE5VcPkqme/SItKtw3b9uyTocb7u5Oa1cfM3sg1KwsqFBoaeE8EgrTN8
         0zFG3J3R5YJT3UKZ//C2dObMMVQucZbuf/QnUevywmDKOVkVO4K8RJhHkzv6iXmitCQj
         ybrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oSI/+ip5ZiV4FZCBjGbzYGnQGx8XupNa+U7tB0FKnig=;
        fh=p50XICXbp02SieSVBlZbnu9xAnOAXopBRNQwWWKFNvM=;
        b=PFZcOKn4B2NNUanMLu3HEUIc6VsFmvcp0/oV2vlWvp+KariAtfTpI8gqQ5OHcxhttZ
         CUO1owVhftuwg+wpwnfftb0Tixlj0BsNuXQm1QFPhRGDdiC4i9J5nyHgbKK2KAoYPTfD
         jZd5FlxZCqosPGDR7IJaGX2SjzH9quNBIEmBXheDRrwErjz7fGVAFN4Ema0L12tSQfS8
         NKNYr66KDSLGBykBSUnD9U23uxjsX2cNYofvyHFkGjTqBcy9DZ4ubDSh59BoJrHpHen2
         WP+6aI+YJLA5e3YEokhAQKxrIFxavjDpLAFx+1L6snjHWHuj/ucyGAqGqxrpi5A1Hvm2
         dKZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132941; x=1798737741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oSI/+ip5ZiV4FZCBjGbzYGnQGx8XupNa+U7tB0FKnig=;
        b=ZWgiNy2u/mulgeen5ZeH/zlcmOmxoimq9o4W9I6G8QJCUjjQIpEU30XRh7F0XNsJnC
         0TPjMoHdAXh9w/wvqrzoR4+6AXl5OYN+IyYsXggUHst0FOUO+lADWlSnrjpbpzsn1wJq
         Kwtm1/Qt3YnM+u9bpP4c9cQK0q4VihQZ5VDlmSXpFDZ8vY8WyVor+rNiiqW3CrTl5s/L
         n80br0w/bwEqy5uKfC0rAK1tJbMKWacW6RnYmzv+8mNiIHQvaoHh3Oz6eOLRkKw4kSan
         VERKCGXXjL1dTuyprbeTcPL03u2sh6ytakFy3UlMjpIEjT/VH+m4ncgVRMgHy1fQ+7vI
         9Erg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132941; x=1798737741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oSI/+ip5ZiV4FZCBjGbzYGnQGx8XupNa+U7tB0FKnig=;
        b=Ekdu2Hizt94kHpFqwlyl3Yvmk/e/qH7rzalJNVhEPO6jYQQ114zLcLgMQvwYp2uwRA
         lKugX9qOSUqqf994EIFIlC8Gl7WvEhe7S30jOM+VDh3lEHMxnU+wINTXjjgf5D1NgX56
         Pe8IE5m3ClwK4cQnwP++8ugQMMuGYhwf5U2q8/hylUeuiP3xKniATYQzwi/MxFQiOFar
         afl0q97KQNBoJGoVlk1svPvhCtijWMlUYCRGSQCS9iLzLwuRfGK7YogJT69wyQHLY0vB
         br/RqYl1XfrtxHCC2l3SURtUWsiK1CQfvkemoL7qW+gnOYoNvqHsvelReNqmW3zehfU7
         mgFQ==
X-Forwarded-Encrypted: i=1; AL+hErEyjVcGC2jRiiiRESzfP19hQwwP+Pg3/A6BrSRhjd7PmmqbXlJfizLUvYoJGir2s3Lisfa7E/BKdu1v9N0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpqtIy7EogoSXzL6smDIDSCwbPQS7xgH/984OYGRAb/qJYtJmT
	1LXdT1xhCtNFisoaGwCuTRVGjPW9kpoTLZqk3e8LpSeJGCoKLVHznvcBaMe/DCjsll8FfKwAgsE
	tuuW0Qi5znWrnheM0vTwnPK06gNzcIO4=
X-Gm-Gg: AZFdTZcoIa3BA9LYq+MeIhtvdAOtv41iZR1B4+qCPaoFZ45x/TxpGPYS0R9AL6T8iGd
	hpMz1qyzT5+sMXueIaCgmH9lJzP+qVw3ELoJVHHDs8ks+v/b1OSTC6jjwclE1o0egM9lrSA0/o2
	KOiAdK+9k5cCV5T30lCUnz6gE7f+m4Ix0VGgzbKzyzV/9K4QE6mvNUumsWaAEvsceEHClTnGYSL
	XJ/K9a+wlIRQlUdw+c+xW79byIsP7Tvku/jqHHLiDy81i+z2UF85o4DDL5c1p74VL5cq9epgeCL
	T1JtF4xiY8TChnu1Rgfzu9pH9bVOK8VfYF8Ya0W3CsBZTITdG6FpFKCi6V4Tor/hzF3JctGfAj5
	XmG9y+x2p1xOK2hhSUls23o86Dr9479iee3d9Z1mkBcGj1DUpao7YoPESFrpvNsDq7OSY0WBsnO
	xBCTDGjFt9DzHT5KJI1/ZvKeX6XtVyr3kucSOP5VkAzoLRxU4GIOK8ZfTSI+dK
X-Received: by 2002:a05:6a00:3d0b:b0:8f2:2d0a:c739 with SMTP id
 d2e1a72fcca58-8f274c655e4mr8890297b3a.13.1798132941207; Thu, 24 Dec 2026
 09:22:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224100620.33781-1-nsvatoslav515@gmail.com> <950bd8d6-3fbc-46bf-901d-4dbe494840d1@gmail.com>
In-Reply-To: <950bd8d6-3fbc-46bf-901d-4dbe494840d1@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Thu, 24 Dec 2026 12:22:09 -0500
X-Gm-Features: Aa3M54r_DwbNiLb5y7Llye1CRowKVNH453Glx4hMm1kzdgc8hn3IEeF6dNQxPU4
Message-ID: <CADvbK_cz5Jfcm4YiVrnsZ6BSPjmsx=QtmF1-EOdWMLJBUc2KKg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next] net: quic: add initial inet_diag support
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
Cc: Svyatoslav Nikolenko <nsvatoslav515@gmail.com>, quic@lists.linux.dev, netdev@vger.kernel.org, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:38=E2=80=AFAM =C3=96mer Mete Kaya <omermetekaya0@=
gmail.com> wrote:
>
>
>
> On 12/24/26 13:06, Svyatoslav Nikolenko wrote:
> > Add initial inet_diag support for IPPROTO_QUIC (261) in net/quic/diag.c=
,
> > implementing dump, dump_one, and get_info callbacks alongside the
> > autoload alias (2-261) and a hidden INET_QUIC_DIAG Kconfig option that
> > tracks INET_DIAG && IP_QUIC. Export the six hash helpers in
> > net/quic/common.c via EXPORT_SYMBOL_GPL() so quic_diag.ko can link as
> > a separate module.
> >
> > Build- and MODPOST-tested with CONFIG_INET_QUIC_DIAG=3Dm,
> > CONFIG_IP_QUIC=3Dm, and CONFIG_INET_DIAG=3Dy. Module metadata verified =
via
> > modinfo (alias net-pf-16-proto-4-type-2-261, license GPL, depends quic)=
.
> > Not runtime-tested yet because quic_hash() and quic_unhash() are still
> > stubs in this tree and bind()/accept() are not wired up, leaving lhash
> > and chash empty.
> >
> > Signed-off-by: Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
>
>
> Hi Svyatoslav,
>
> Thanks for working on this.
>
> > ---
> > Since the tables stay empty on this tree, I couldn't test this with
> > live sockets yet. I know Xin's repo is further ahead. If you want me to
> > rebase and test it there, just let me know which branch.
>
> main in https://github.com/lxin/quic works for that.
>

Right, that's the branch we're actively working on, so it's better to
develop there at the time.

The modules/ folder follows the same directory structure as the upstream
kernel tree for QUIC, so it'll be pretty easy to adapt your patch for
net-next later.

> >
> > A few things I wasn't sure about:
> > - Should the six EXPORT_SYMBOL_GPL() lines in net/quic/common.c stay
> >   here, or go into the patch that adds the hash helpers?
>
> I would keep them here, as diag.c is their only user.
>

I'd suggest not exporting these directly. Instead, export
quic_sock_lookup() for searching and dumping individual socket, and
quic_get_sock() for dumping the socket table.

You may need to tweak the usk parameter check in quic_sock_lookup().

quic_get_sock() is already used for /proc dumps in protocol.c, so you can
just follow a similar approach in the diag module.

Thanks.

> > - Is leaving .idiag_info_size at 0 okay for now since there is no
> >   struct quic_info yet?
>
> Yes. struct quic_info is uAPI and deserves its own patch.
>
> > - In quic_diag_lookup_one(), unbound sockets (sk_bound_dev_if =3D=3D 0)
> >   still match when idiag_if is set. Should dump_one be stricter?
>
> Yes for link-local addresses. QUIC keeps the scope ID in the path
> address and does not set sk_bound_dev_if, so idiag_if is ignored there.
> With two listeners on [fe80::1]:7000, one on d0 and one on d1, dump_one
> returned the same socket for either interface, and even for an ifindex
> that does not exist.
>
> quic_get_dev_if(sk, quic_path_saddr(paths, 0)) returns the right index fo=
r
> both cases. Comparing idiag_if with that, and reporting it in
> r->id.idiag_if (it is 0 now), fixes this. It needs one more export.
>
> > - Would you rather wait until quic_hash()/quic_unhash() land?
>
> Probably.
>
> >
> >
> >  net/quic/Kconfig  |   4 +
> >  net/quic/Makefile |   3 +
> >  net/quic/common.c |   6 +
> >  net/quic/diag.c   | 341 ++++++++++++++++++++++++++++++++++++++++++++++
> >  4 files changed, 354 insertions(+)
> >  create mode 100644 net/quic/diag.c
> >
> > diff --git a/net/quic/Kconfig b/net/quic/Kconfig
> > index 4df97f08ad67..caf7aeba7c95 100644
> > --- a/net/quic/Kconfig
> > +++ b/net/quic/Kconfig
> > @@ -35,3 +35,7 @@ menuconfig IP_QUIC
> >         kernel's dynamic debugging framework.
> >
> >         If in doubt, say N.
> > +
> > +config INET_QUIC_DIAG
> > +     depends on INET_DIAG && IP_QUIC
> > +     def_tristate INET_DIAG
> > diff --git a/net/quic/Makefile b/net/quic/Makefile
> > index 0f903f4a7ff1..2e94be6ba914 100644
> > --- a/net/quic/Makefile
> > +++ b/net/quic/Makefile
> > @@ -4,6 +4,9 @@
> >  #
> >
> >  obj-$(CONFIG_IP_QUIC) +=3D quic.o
> > +obj-$(CONFIG_INET_QUIC_DIAG) +=3D quic_diag.o
> >
> >  quic-y :=3D common.o family.o protocol.o socket.o stream.o connid.o pa=
th.o \
> >         cong.o pnspace.o crypto.o timer.o packet.o
> > +
> > +quic_diag-y :=3D diag.o
> > diff --git a/net/quic/common.c b/net/quic/common.c
> > index e13848f5a72d..95089ba3d802 100644
> > --- a/net/quic/common.c
> > +++ b/net/quic/common.c
> > @@ -36,6 +36,7 @@ u32 quic_sock_hash_size(void)
> >  {
> >       return quic_hashinfo.chash.size;
> >  }
> > +EXPORT_SYMBOL_GPL(quic_sock_hash_size);
> >
> >  u32 quic_sock_hash(struct net *net, union quic_addr *s, union quic_add=
r *d)
> >  {
> > @@ -51,16 +52,19 @@ u32 quic_sock_hash(struct net *net, union quic_addr=
 *s, union quic_addr *d)
> >
> >       return hash & (quic_sock_hash_size() - 1);
> >  }
> > +EXPORT_SYMBOL_GPL(quic_sock_hash);
> >
> >  struct quic_shash_head *quic_sock_head(u32 hash)
> >  {
> >       return &quic_hashinfo.chash.hash[hash];
> >  }
> > +EXPORT_SYMBOL_GPL(quic_sock_head);
> >
> >  u32 quic_listen_sock_hash_size(void)
> >  {
> >       return quic_hashinfo.lhash.size;
> >  }
> > +EXPORT_SYMBOL_GPL(quic_listen_sock_hash_size);
> >
> >  u32 quic_listen_sock_hash(struct net *net, u16 port)
> >  {
> > @@ -68,11 +72,13 @@ u32 quic_listen_sock_hash(struct net *net, u16 port=
)
> >
> >       return hash & (quic_listen_sock_hash_size() - 1);
> >  }
> > +EXPORT_SYMBOL_GPL(quic_listen_sock_hash);
> >
> >  struct quic_shash_head *quic_listen_sock_head(u32 hash)
> >  {
> >       return &quic_hashinfo.lhash.hash[hash];
> >  }
> > +EXPORT_SYMBOL_GPL(quic_listen_sock_head);
> >
> >  struct quic_shash_head *quic_source_conn_id_head(struct net *net, u8 *=
scid,
> >                                                u32 len)
> > diff --git a/net/quic/diag.c b/net/quic/diag.c
> > new file mode 100644
> > index 000000000000..0f768edb82c4
> > --- /dev/null
> > +++ b/net/quic/diag.c
> > @@ -0,0 +1,341 @@
> > +// SPDX-License-Identifier: GPL-2.0-or-later
> > +/* QUIC kernel implementation
> > + *
> > + * This file is part of the QUIC kernel implementation
> > + *
> > + * These functions implement quic diag support.
> > + *
> > + * Written or modified by:
> > + *    Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
> > + */
> > +
> > +#include <linux/module.h>
> > +#include <linux/inet_diag.h>
> > +#include <linux/sock_diag.h>
> > +
> > +#include "socket.h"
> > +
> > +struct quic_diag_dump_ctx {
> > +     u32 slot;
> > +     u32 num;
> > +     u8 table;
> > +};
> > +
> > +static bool quic_diag_addr_equal(const union quic_addr *a, const union=
 quic_addr *b)
> > +{
> > +     if (a->sa.sa_family !=3D b->sa.sa_family)
> > +             return false;
> > +
> > +     if (a->sa.sa_family =3D=3D AF_INET)
> > +             return a->v4.sin_port =3D=3D b->v4.sin_port &&
> > +                    a->v4.sin_addr.s_addr =3D=3D b->v4.sin_addr.s_addr=
;
> > +
> > +     if (a->sa.sa_family =3D=3D AF_INET6)
> > +             return a->v6.sin6_port =3D=3D b->v6.sin6_port &&
> > +                    ipv6_addr_equal(&a->v6.sin6_addr, &b->v6.sin6_addr=
);
> > +
> > +     return false;
> > +}
> > +
> > +static struct sock *quic_diag_lookup_one(struct net *net,
> > +                                      const struct inet_diag_req_v2 *r=
eq)
> > +{
> > +     union quic_addr saddr =3D {}, daddr =3D {};
> > +     bool listen =3D !req->id.idiag_dport;
> > +     struct quic_shash_head *head;
> > +     struct hlist_nulls_node *node;
> > +     struct sock *sk =3D NULL, *tmp;
> > +     struct quic_path_group *paths;
> > +     unsigned int hash, seq;
> > +     bool match;
> > +
> > +     if (req->sdiag_family =3D=3D AF_INET) {
> > +             saddr.v4.sin_family =3D AF_INET;
> > +             saddr.v4.sin_port =3D req->id.idiag_sport;
> > +             saddr.v4.sin_addr.s_addr =3D req->id.idiag_src[0];
> > +             daddr.v4.sin_family =3D AF_INET;
> > +             daddr.v4.sin_port =3D req->id.idiag_dport;
> > +             daddr.v4.sin_addr.s_addr =3D req->id.idiag_dst[0];
> > +     } else if (req->sdiag_family =3D=3D AF_INET6) {
> > +             saddr.v6.sin6_family =3D AF_INET6;
> > +             saddr.v6.sin6_port =3D req->id.idiag_sport;
> > +             saddr.v6.sin6_addr =3D *(const struct in6_addr *)req->id.=
idiag_src;
>
> QUIC keeps a v4-mapped address as AF_INET in the path, so
> quic_diag_addr_equal() never matches an AF_INET6 socket that uses IPv4.
> For a listener bound to ::ffff:127.0.0.1, dump_one returns -ENOENT.
>
> Converting v4-mapped saddr and daddr to AF_INET before the lookup fixes
> it, for both the hash and the comparison.
>
> > +             daddr.v6.sin6_family =3D AF_INET6;
> > +             daddr.v6.sin6_port =3D req->id.idiag_dport;
> > +             daddr.v6.sin6_addr =3D *(const struct in6_addr *)req->id.=
idiag_dst;
> > +     } else {
> > +             return NULL;
> > +     }
> > +
> > +     if (listen) {
> > +             hash =3D quic_listen_sock_hash(net, ntohs(req->id.idiag_s=
port));
> > +             head =3D quic_listen_sock_head(hash);
> > +     } else {
> > +             hash =3D quic_sock_hash(net, &saddr, &daddr);
> > +             head =3D quic_sock_head(hash);
> > +     }
> > +     rcu_read_lock();
> > +begin:
> > +     sk_nulls_for_each_rcu(tmp, node, &head->head) {
> > +             if (net !=3D sock_net(tmp))
> > +                     continue;
>
> With that conversion, this should also check
> tmp->sk_family =3D=3D req->sdiag_family. Otherwise an AF_INET6 request ca=
n
> return an AF_INET socket with the same addresses.
>
> > +             if (req->id.idiag_if && tmp->sk_bound_dev_if &&
> > +                 tmp->sk_bound_dev_if !=3D req->id.idiag_if)
> > +                     continue;
> > +             paths =3D quic_paths(tmp);
> > +             do {
> > +                     seq =3D read_seqcount_begin(&paths->path_seq);
> > +                     match =3D quic_diag_addr_equal(quic_path_saddr(pa=
ths, 0), &saddr);
> > +                     if (match && !listen)
> > +                             match =3D quic_diag_addr_equal(quic_path_=
daddr(paths, 0),
> > +                                                          &daddr);
> > +             } while (read_seqcount_retry(&paths->path_seq, seq));
> > +
> > +             if (match) {
> > +                     sk =3D tmp;
> > +                     break;
> > +             }
> > +     }
> > +
> > +     if (!sk && get_nulls_value(node) !=3D hash)
> > +             goto begin;
> > +
> > +     if (sk && unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
> > +             sk =3D NULL;
> > +
> > +     rcu_read_unlock();
> > +     return sk;
> > +}
> > +
> > +static int quic_diag_dump_table(struct sk_buff *skb,
> > +                             struct netlink_callback *cb,
> > +                             const struct inet_diag_req_v2 *r,
> > +                             struct net *net, bool net_admin,
> > +                             struct quic_diag_dump_ctx *ctx,
> > +                             bool listen)
> > +{
> > +     u32 size, slot, s_slot, num, s_num;
> > +     struct quic_shash_head *head;
> > +     struct hlist_nulls_node *node;
> > +     struct quic_path_group *paths;
> > +     union quic_addr sa, da;
> > +     unsigned int seq;
> > +     __be16 sport, dport;
> > +     struct sock *sk;
> > +     int err;
> > +
> > +     if (listen)
> > +             size =3D quic_listen_sock_hash_size();
> > +     else
> > +             size =3D quic_sock_hash_size();
> > +
> > +     s_slot =3D ctx->slot;
> > +     s_num =3D ctx->num;
> > +
> > +     for (slot =3D s_slot; slot < size; s_num =3D 0, slot++) {
> > +             num =3D 0;
> > +             if (listen)
> > +                     head =3D quic_listen_sock_head(slot);
> > +             else
> > +                     head =3D quic_sock_head(slot);
> > +
> > +             if (hlist_nulls_empty(&head->head))
> > +                     continue;
> > +
> > +             spin_lock_bh(&head->lock);
> > +             sk_nulls_for_each(sk, node, &head->head) {
> > +                     if (net !=3D sock_net(sk))
> > +                             continue;
> > +                     if (num < s_num)
> > +                             goto next;
> > +                     if (!(r->idiag_states & (1 << sk->sk_state)))
> > +                             goto next;
> > +                     if (r->sdiag_family !=3D AF_UNSPEC &&
> > +                         sk->sk_family !=3D r->sdiag_family)
> > +                             goto next;
> > +                     if (r->id.idiag_sport || r->id.idiag_dport) {
> > +                             paths =3D quic_paths(sk);
> > +                             do {
> > +                                     seq =3D read_seqcount_begin(&path=
s->path_seq);
> > +                                     sa =3D *quic_path_saddr(paths, 0)=
;
> > +                                     if (!listen)
> > +                                             da =3D *quic_path_daddr(p=
aths, 0);
> > +                             } while (read_seqcount_retry(&paths->path=
_seq, seq));
> > +
> > +                             if (sa.sa.sa_family =3D=3D AF_INET)
> > +                                     sport =3D sa.v4.sin_port;
> > +                             else if (sa.sa.sa_family =3D=3D AF_INET6)
> > +                                     sport =3D sa.v6.sin6_port;
> > +                             else
> > +                                     sport =3D 0;
> > +
> > +                             if (listen)
> > +                                     dport =3D 0;
> > +                             else if (da.sa.sa_family =3D=3D AF_INET)
> > +                                     dport =3D da.v4.sin_port;
> > +                             else if (da.sa.sa_family =3D=3D AF_INET6)
> > +                                     dport =3D da.v6.sin6_port;
> > +                             else
> > +                                     dport =3D 0;
> > +
> > +                             if ((r->id.idiag_sport && r->id.idiag_spo=
rt !=3D sport) ||
> > +                                 (r->id.idiag_dport && r->id.idiag_dpo=
rt !=3D dport))
> > +                                     goto next;
> > +                     }
> > +                     if (!inet_diag_bc_sk(cb->data, sk))
> > +                             goto next;
>
> inet_diag_bc_sk() reads the local port from inet_num, and the local IPv4
> address from inet_rcv_saddr. QUIC sets neither, so a filter like
> "sport >=3D 5001" returns nothing for a listener on port 5001.
>
> This is a bug in quic_set_sk_addr() and not in your patch. I sent a fix:
> https://github.com/lxin/quic/pull/191
>
>
> > +                     err =3D inet_sk_diag_fill(sk, NULL, skb, cb, r, N=
LM_F_MULTI, net_admin);
> > +                     if (err < 0) {
> > +                             spin_unlock_bh(&head->lock);
> > +                             ctx->slot =3D slot;
> > +                             ctx->num =3D num;
> > +                             return err;
> > +                     }
> > +next:
> > +                     num++;
> > +             }
> > +             spin_unlock_bh(&head->lock);
> > +     }
> > +     return 0;
> > +}
> > +
> > +static void quic_diag_dump(struct sk_buff *skb, struct netlink_callbac=
k *cb,
> > +                        const struct inet_diag_req_v2 *r)
> > +{
> > +     bool net_admin =3D netlink_net_capable(cb->skb, CAP_NET_ADMIN);
> > +     struct net *net =3D sock_net(skb->sk);
> > +     struct quic_diag_dump_ctx *ctx =3D (void *)cb->ctx;
> > +
> > +     BUILD_BUG_ON(sizeof(*ctx) > sizeof(cb->ctx));
> > +
> > +     if (ctx->table =3D=3D 0) {
> > +             if (quic_diag_dump_table(skb, cb, r, net, net_admin,
> > +                                      ctx, true) < 0)
> > +                     return;
> > +             ctx->slot =3D 0;
> > +             ctx->num =3D 0;
> > +             ctx->table =3D 1;
> > +     }
> > +     if (ctx->table =3D=3D 1) {
> > +             if (quic_diag_dump_table(skb, cb, r, net, net_admin,
> > +                                      ctx, false) < 0)
> > +                     return;
> > +             ctx->table =3D 2;
> > +     }
> > +}
> > +
> > +static int quic_diag_dump_one(struct netlink_callback *cb,
> > +                           const struct inet_diag_req_v2 *req)
> > +{
> > +     struct sk_buff *in_skb =3D cb->skb;
> > +     struct sock *sk =3D NULL;
> > +     struct sk_buff *rep;
> > +     struct net *net;
> > +     int err;
> > +
> > +     net =3D sock_net(in_skb->sk);
> > +     if (req->sdiag_family !=3D AF_INET && req->sdiag_family !=3D AF_I=
NET6)
> > +             return -EINVAL;
> > +
> > +     sk =3D quic_diag_lookup_one(net, req);
> > +
> > +     err =3D -ENOENT;
> > +     if (!sk)
> > +             goto out_nosk;
> > +
> > +     err =3D sock_diag_check_cookie(sk, req->id.idiag_cookie);
> > +     if (err)
> > +             goto out;
> > +
> > +     err =3D -ENOMEM;
> > +     rep =3D nlmsg_new(nla_total_size(sizeof(struct inet_diag_msg)) +
> > +                     inet_diag_msg_attrs_size() +
> > +                     nla_total_size(sizeof(struct inet_diag_meminfo)) =
+ 64,
> > +                     GFP_KERNEL);
> > +     if (!rep)
> > +             goto out;
> > +
> > +     err =3D inet_sk_diag_fill(sk, NULL, rep, cb, req, 0,
> > +                             netlink_net_capable(in_skb, CAP_NET_ADMIN=
));
> > +     if (err < 0) {
> > +             WARN_ON(err =3D=3D -EMSGSIZE);
> > +             kfree_skb(rep);
> > +             goto out;
> > +     }
> > +     err =3D nlmsg_unicast(net->diag_nlsk, rep, NETLINK_CB(in_skb).por=
tid);
> > +
> > +out:
> > +     if (sk)
> > +             sock_put(sk);
> > +out_nosk:
> > +     return err;
> > +}
> > +
> > +static void quic_diag_get_info(struct sock *sk, struct inet_diag_msg *=
r,
> > +                            void *info)
> > +{
> > +     struct quic_path_group *paths =3D quic_paths(sk);
> > +     bool listening =3D quic_is_listen(sk);
> > +     union quic_addr sa, da;
> > +     unsigned int seq;
> > +
> > +     if (listening) {
> > +             r->idiag_rqueue =3D READ_ONCE(sk->sk_ack_backlog);
> > +             r->idiag_wqueue =3D READ_ONCE(sk->sk_max_ack_backlog);
> > +     } else {
> > +             r->idiag_rqueue =3D sk_rmem_alloc_get(sk);
> > +             r->idiag_wqueue =3D sk_wmem_alloc_get(sk);
>
> Minor: /proc/net/quic uses sk_wmem_queued for the TX queue. It would be
> good if both showed the same value.
>
> > +     }
> > +
> > +     do {
> > +             seq =3D read_seqcount_begin(&paths->path_seq);
> > +             sa =3D *quic_path_saddr(paths, 0);
> > +             if (!listening)
> > +                     da =3D *quic_path_daddr(paths, 0);
> > +     } while (read_seqcount_retry(&paths->path_seq, seq));
> > +
> > +     if (sa.sa.sa_family =3D=3D AF_INET) {
> > +             r->id.idiag_sport =3D sa.v4.sin_port;
> > +             memset(&r->id.idiag_src, 0, sizeof(r->id.idiag_src));
> > +             r->id.idiag_src[0] =3D sa.v4.sin_addr.s_addr;
>
>
> Same v4-mapped problem here: the message is AF_INET6, but only the first
> 4 bytes are written, so ::ffff:127.0.0.1 is reported as 7f00:1::.
>
> With the fix above, inet_diag_msg_common_fill() already fills in all
> addresses and ports correctly. The address part can then be dropped, and
> this function only needs the queue sizes and idiag_if. I tested it with
> all of these changes, and my cases pass.
>
> Thanks,
> =C3=96mer Mete
>
> > +     } else if (sa.sa.sa_family =3D=3D AF_INET6) {
> > +             r->id.idiag_sport =3D sa.v6.sin6_port;
> > +             *(struct in6_addr *)r->id.idiag_src =3D sa.v6.sin6_addr;
> > +     }
> > +
> > +     if (!listening) {
> > +             if (da.sa.sa_family =3D=3D AF_INET) {
> > +                     r->id.idiag_dport =3D da.v4.sin_port;
> > +                     memset(&r->id.idiag_dst, 0, sizeof(r->id.idiag_ds=
t));
> > +                     r->id.idiag_dst[0] =3D da.v4.sin_addr.s_addr;
> > +             } else if (da.sa.sa_family =3D=3D AF_INET6) {
> > +                     r->id.idiag_dport =3D da.v6.sin6_port;
> > +                     *(struct in6_addr *)r->id.idiag_dst =3D da.v6.sin=
6_addr;
> > +             }
> > +     }
> > +}
> > +
> > +static const struct inet_diag_handler quic_diag_handler =3D {
> > +     .owner =3D THIS_MODULE,
> > +     .dump =3D quic_diag_dump,
> > +     .dump_one =3D quic_diag_dump_one,
> > +     .idiag_get_info =3D quic_diag_get_info,
> > +     .idiag_type =3D IPPROTO_QUIC,
> > +     .idiag_info_size =3D 0,
> > +};
> > +
> > +static int __init quic_diag_init(void)
> > +{
> > +     return inet_diag_register(&quic_diag_handler);
> > +}
> > +
> > +static void __exit quic_diag_exit(void)
> > +{
> > +     inet_diag_unregister(&quic_diag_handler);
> > +}
> > +
> > +module_init(quic_diag_init);
> > +module_exit(quic_diag_exit);
> > +MODULE_LICENSE("GPL");
> > +MODULE_DESCRIPTION("QUIC socket monitoring via SOCK_DIAG");
> > +MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_NETLINK, NETLINK_SOCK_DIAG, 2-261);
>
