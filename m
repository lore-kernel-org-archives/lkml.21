Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796486249;
	b=mwejnyc2zR5/cueGnvOks6DDMDhEJj4B1GjSV44c4n3/xFVtMV0mmiEobdSxt9IDPKiG
	 7/5VTFG5jovkUBcXS/Ni1Sce5edQfazyzd7MY8H7WARqIZhk0dUr3wm+Wfhv6ouwumxHK
	 YKq3Bd2Emfh5o+Zd8eZMbzCKj2PZkDuEi8zCwWDZ6FEOM6FjpcoFL3vyc7WJ45Gdtn16j
	 PouJb+akPgoObH0iOyS1aQcvIWj+cJVsijWSA2jAJliNzKJ0fsDEdYppgPP/JtTfejEwe
	 /vuS0WhLPhHGV7WLSQuFta1iE7q8iLpEwRXOtCfMAUIn8WCBc40TtNJIKAyV6K6tAVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GqNhnOZCDu27b5lrHGXE+mtJ8lv478DC/fGY8C29Qzc=;
	b=3zAV5I3Pidthp8MoBFlkettouD7qBkcQHQaV4o93XTIj7KQ5snRQi44AC4RXLmvctuu3
	 rDQZ8A395L9hb4ZE34OfvqU7eDo9ubvHS9vgxgR0YXlH1QdjiXQ+iHRaMWdNjSKDQOh1i
	 r3klLPnKWLK/5d34mhF1x0h1McMAPJKdOyVXop43r09GKj7IlA6NO6ZURJORYkK/EF43+
	 ivM+dexXzgqFAQTYvuXC/v/48+Kefm89IYlDEXh7Rh5gifZHNCCpDVmaPLfnzg/8dNg79
	 ZglGz74I5uEVz+RJiNJUujyrJHW5gdnpog9pAIXSLh/PWYx4ThnV/MElfKX7lc4nvRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=boiLBJUe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124AE606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124AE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=boiLBJUe
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2366354a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796486246; cv=none;
        d=google.com; s=arc-20260327;
        b=auTRfFSVWtCEJrSF4q4/CUTIcsGbiFMqT9bkC+bleeHygYG3eXCZE2jZF7O3YRlX+r
         fcOXr/F+rS5GFTeZTNUwX8Gh6lbNMyLaKPsgA1bqktyBlrtD6lIOm87uicfktBi8LBFK
         muHH7rnQup4uUrJA5aOZIyfBO5gHGJwjvQxJXmbMjGV7P/UfkFSBxZXxg3+Tc9emc+JT
         DroJGEedVoPavwfJcLeOdytD1xvvny8epGvESawBB7OeO0Q7CGsIz42GQML743cZtcEb
         W3waL9xUpbaP8YaaMIsD29tzBOeq4smw3wprZweLvCkATvVTZcGiwGhfNrlFFIw0v36y
         3OIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GqNhnOZCDu27b5lrHGXE+mtJ8lv478DC/fGY8C29Qzc=;
        fh=p8i95VGZh4XfCzkC+h2DWnufIok8JmRkl0iOBbbvXSw=;
        b=XHDegBkAJUHSs9QehTSR8M8C+c8Q3LYQgdbB0e8hxJCEEvRjasOtEtnu+ZcgMWZoog
         kxrAnmHT1PJEb8RaI0moVggL8UOO15gUSt/m4taL0bUe8EmEDzSxyS7eDK6B26bzw9aw
         9pmT55OTXWkrg9MSFm10ybjfOs2M8NsIBExLK0I2Wuh7rowTBDg+BwOKnKcGzPrmdL00
         Hj5dq1oIALaxDFjBHf9Hvmw4fPiiXFqIjl595gzuVtUvy4iWMNjR7ROBK5QnUwWOc2NH
         ProhZFYSKIfV5Maqw1FVCEYf1mt5ABDnpm8knhTIC+RGrAogSFRAwRJt0HPecBNBpQKK
         Sz7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796486246; x=1797091046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GqNhnOZCDu27b5lrHGXE+mtJ8lv478DC/fGY8C29Qzc=;
        b=boiLBJUeN5zlQNN4t6hzmjhiT4OsXS4gpCOGPcNPZR7atvzOYZk4phiFGIq0LGlgqv
         3Au7nm78n/h1KipbmIGttw1luP+2rUD2v3BbigFPZlJt85Qx76K9XkhM/3pb+M2Yy8x+
         mP3e0LJHDQAVGCbuumqc4QKWIxNr6rJhfsHLc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796486246; x=1797091046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GqNhnOZCDu27b5lrHGXE+mtJ8lv478DC/fGY8C29Qzc=;
        b=xjqg1RoF4hr8aq3EWAegza40cbwb7PRRmFVgIOIX5VGeLtQZ5NkNxJHnzuepJHW4Po
         +M0kQ7Xn9iXLoz/AgswVrImPuxB2WJtETN+n3DrrnTsHs3mIw6Wemuqb/+Nzza6i8R58
         ML6S3OyKajgo8tWkvRthOpn66CuWN8rkxSMV+FiSMf1COkK4af2Pr8q7kKuCdSx9rTVo
         +sbTSDVPyzEDnt82FDk8l1/ff2Lf9LJhmfwJLsSFlA/ikVZ31nDEBwT2j3bunTF15dK3
         CrVkn0LGVpoxezqhw62O5RW4lXzmPUv+HL47HZDzJKH7CJwpU8SibPv2Ds15ylS+V2ZP
         R9sA==
X-Forwarded-Encrypted: i=1; AL+hErHWWlCb45aTi2WCP7hYeLsqa+YVhTNmMcAjfX9ER074UH6ECUY9GIyyGUh11TgvzahM0Yw2hHAIUn5Jul0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTPFh8bvbP7XXiBsIOFBArTHcVKTs8tRkP3hgYi6Zh4CZbnvZX
	lQnpMvmfEChpaff1AacgbAWSmhfEviHr6CNNiNQO1aTtM0lQ5++fB9FgQOW4f+QWY0MHVEOdfCu
	9o+B0g3fCHG8gFGkRl+Elx1WBn/lxLYPhMTrvFfA3EA==
X-Gm-Gg: AZFdTZfBf6RYWANhxVbW0+XAVgXDMV/jMEJniBzPos+to3Rn2GP1pIrWDexiTmVBX2K
	ATH0fj45DhOak/nNkIuUlkF3AJbrb8HcPfoQdgKiC1C5mR5XRm7QGbIaodaGr3KA6iIcXvMWjkl
	IPHQPnc+kkRwDgdYawsXgHk8nak33NTTueOwrxB1k7w1e2ZEZ6iEWVwiaIsL9iTYcKlKF4okTEx
	GT86hHdBpJcoN7HMX/fvDXpo3Jltm6+CdsSfCF+b4mD/zVzyjA7G4zVALPi+QeHpH0HWcRgdUQW
	AUz413s3Tyy5D6aIghRF9BUVfSnSAgUP3+VFXfw5IpFsqq1K3B4KC6duvcyHkfWa5RB98oxsffU
	qgBLrYY3w7zkpg84DYckbTORT+MJVqUfOU6uSHIMpvdfRfRSdwPy4BrCCJR9Jy06BAj2YdqHbyS
	UtdJ6h4tP2u1pINJQGaZ6kEHE0+J11tckE9i2q0rRsEU/j3g2t+wKDps2oEayHbx5GU40IOKAVh
	ibO
X-Received: by 2002:a05:6402:2350:b0:6ba:6f67:b56a with SMTP id
 4fb4d7f45d1cf-6bcc1f2b435mr2718491a12.16.1796486246420; Sat, 05 Dec 2026
 07:57:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119133557.3214802-1-piyus@iiitd.ac.in> <willemb.186fd6e73558@google.com>
 <CADq=QSzh7SpcvsebW8Qxs-9WajWafeAt28FOA1jYCQHHHnSikg@mail.gmail.com>
In-Reply-To: <CADq=QSzh7SpcvsebW8Qxs-9WajWafeAt28FOA1jYCQHHHnSikg@mail.gmail.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sat, 5 Dec 2026 21:27:14 +0530
X-Gm-Features: Aa3M54oyhCu2gDjW761bT8U3b_31dTHszLOHPojcAd3xrfPSzW61gf0Y_i1mWjU
Message-ID: <CADq=QSxmPFdnWPAudC+cBqLkT9vRVPqX_arA4G3Hsh=ZFW49Bg@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: act_csum: bound the IPv6 jumbo payload length
To: willemb@google.com
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Cong Wang <xiyou.wangcong@gmail.com>, 
	Jiri Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	netdev-bot+sashiko@kernel.org, kapil@presceralabs.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Willem,

Thank you for the review of v3.  This v4 is no longer needed: the bug
has been fixed in net by

f544de87c3ee ("net/sched: act_csum: reject over-long packets before
adding the offset")

from Jun Yang, which is the same root cause: the jumbo payload length
wraps when ntkoff is added, so pskb_may_pull() passes without pulling.
I have checked that it also closes the header stores discussed in the
v2 review, not only the UDP-Lite over-read: with ipl <=3D skb->len -
ntkoff and ipl >=3D hl, hl + ntkoff is within skb->len before
skb_try_make_writable().  So please drop this patch.

For whoever handles the stable backport and the CVE: the commit
message describes a read from a short skb.  As we reported on
2026-11-12, the read is reachable by an unprivileged user in a user
namespace, and because the checksum is written into the transmitted
packet, it can be turned into an exact read of kernel memory beyond
the skb.  On a bridge or a mirred redirect, the sender need not be
local.

Details: https://lore.kernel.org/r/20261112075159.3552470-1-piyus@iiitd.ac.=
in

Thanks,
Piyus


On Sun, Nov 29, 2026 at 11:14=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wr=
ote:
>
> Hi Willem,
>
> Sorry for the delay. We have submitted another patch by condensing the
> commit message and incorporating your suggested changes. The link to
> the patch is as follows:
> https://lore.kernel.org/all/20261129173755.1896739-1-piyus@iiitd.ac.in/
>
> Please let us know if this is OK.
>
> Thanks and regards,
> Piyus Kedia
> Kapil Vaswani
>
> On Thu, Nov 26, 2026 at 7:06=E2=80=AFAM <willemb@google.com> wrote:
> >
> > Piyus Kedia wrote:
> > > tcf_csum_ipv6_hopopts() takes the payload length out of a hop-by-hop
> > > jumbo option and stores it unchecked:
> >
> > >       case IPV6_TLV_JUMBO:
> > >               optlen =3D xh[off + 1] + 2;
> > >               if (optlen !=3D 6 || len < 6 || (off & 3) !=3D 2)
> > >                       /* wrong jumbo option length/alignment */
> > >                       return 0;
> > >               *pl =3D ntohl(*(__be32 *)(xh + off + 2));
> >
> > > tcf_csum_ipv6() then hands ipl =3D *pl + sizeof(struct ipv6hdr) to th=
e
> > > per-protocol handlers as the extent of the packet, so a 32-bit value
> > > chosen by whoever built the header reaches the length they read.
> >
> > > Both guards downstream fail on such a value.  In
> > > tcf_csum_skb_nextlayer(), ipl + ntkoff is an unsigned int plus an int=
, so
> > > an ipl just under 2^32 wraps to a small number and pskb_may_pull()
> > > succeeds without pulling anything, while ipl < hl stays false precise=
ly
> > > because ipl is huge.  tcf_csum_ipv6_udp()'s UDPLITE arm then admits a=
ny
> > > 16-bit length, since ul <=3D ipl - ihl compares against ~4.29e9, and
> > > csum_partial() reads that many bytes off the end of the skb.
> >
> > > The same wrapped ipl also admits out-of-bounds WRITES, and the plain =
UDP
> > > arm is not exempt from those.  Nothing downstream establishes that th=
e
> > > transport header is present: skb_try_make_writable() only copies a cl=
oned
> > > skb and returns 0 without consulting its length,
> >
> > >       return skb_cloned(skb) && !skb_clone_writable(skb, write_len) &=
&
> > >              pskb_expand_head(skb, 0, 0, GFP_ATOMIC);
> >
> > > so inside tcf_csum_skb_nextlayer() the pskb_may_pull(skb, ipl + ntkof=
f)
> > > that wrapped is the only length check there was.  The one remaining
> > > guarantee is the loop condition in tcf_csum_ipv6(),
> >
> > >       } while (pskb_may_pull(skb, hl + 1 + ntkoff));
> >
> > > which covers a single byte past the option chain.  The handlers then =
store
> > > through the returned pointer at offsets that byte does not cover:
> >
> > >       tcf_csum_ipv6_tcp():   tcph->check =3D 0;          /* bytes 16-=
17 */
> > >       tcf_csum_ipv6_icmp():  icmp6h->icmp6_cksum =3D 0;  /* bytes 2-3=
   */
> > >       tcf_csum_ipv6_udp():   udph->check =3D 0;          /* bytes 6-7=
   */
> >
> > > In tcf_csum_ipv6_udp() that store precedes the ul tests, so the plain=
 UDP
> > > arm performs it and only then returns on ul !=3D ipl - ihl.  It canno=
t do
> > > the long read, but it does write at an offset nothing checked, and th=
e
> > > udph->len it compares is read from the same unchecked header.
> >
> > > Measured on 7.3.1 with a print added to tcf_csum_skb_nextlayer() for =
the
> > > purpose, driving one 49-byte packet (40 + 8 hop-by-hop + 1) through a
> > > clsact csum action with TCA_CSUM_UPDATE_FLAG_TCP:
> >
> > >    ihl=3D48 jhl=3D20 hl=3D68 ntkoff=3D14 ipl=3D4294967282 skb_len=3D6=
3 data_len=3D0
> > >    headlen=3D63 hdr_end=3D82 oob=3D1
> >
> > > ipl is 0xFFFFFFF2, so ipl + ntkoff is 0 and pskb_may_pull() passes wi=
thout
> > > pulling; ipl < hl is false because ipl is huge; and the 20-byte heade=
r the
> > > function hands back ends 19 bytes past the 63 bytes of linear data.
> > > data_len is 0, so there is no paged data for the store to land in.
> >
> > > These writes do not produce a KASAN report, which is why the harness =
that
> > > found the read above never reported them.  The overshoot is at most 1=
7
> > > bytes past the end of the linear data, rawv6_send_hdrinc() allocates
> > > length + hlen + tlen + 15 so there are at least 15 spare bytes, and
> > > __alloc_skb() puts skb_shared_info "exactly at the end of allocated z=
one"
> > > - inside the same object, immediately after skb->end.  The store ther=
efore
> > > lands in the tailroom or in skb_shared_info, where no redzone is pois=
oned,
> > > and corrupts shinfo silently instead of faulting.  With a one-byte TC=
P
> > > header a 49-byte packet (40 + 8 hop-by-hop + 1) gives skb->len =3D 63=
 at
> > > clsact egress, exactly what the loop condition establishes, while
> > > tcph->check is stored at offsets 78-79.
> >
> > > Three more paths take the same unbounded ipl.  tcf_csum_ipv6_tcp(),
> > > tcf_csum_ipv6_icmp() and the ul =3D=3D 0 arm of tcf_csum_ipv6_udp() e=
ach do
> >
> > >       skb->csum =3D csum_partial(hdr, ipl - ihl, 0);
> >
> > > with only tcf_csum_skb_nextlayer() in front of them.  When ipl lies i=
n
> > > [2^32 - ntkoff, 2^32 - 1] the sum there wraps to a v in [0, ntkoff - =
1],
> > > pskb_may_pull() succeeds and ipl < hl is false, so ipl - ihl arrives =
at
> > > csum_partial()'s int len as the negative v - ntkoff - ihl.
> >
> > > Whether a negative length reads anything depends on the configuration=
,
> > > and that is also why a KASAN fuzzer does not reach these three.  x86 =
has
> > > two implementations of csum_partial() and the config chooses:
> >
> > >       arch/x86/Kconfig
> > >               config GENERIC_CSUM
> > >                       bool
> > >                       default y if KMSAN || KASAN
> >
> > > With KASAN the kernel gets lib/checksum.c, whose do_csum() opens with
> > > "if (len <=3D 0) goto out;" and reads nothing.  Without KASAN it gets
> > > arch/x86/lib/csum-partial_64.c, which has no such test:
> >
> > >       if (likely(len >=3D 80)) { ... }  /* signed, false when negativ=
e */
> > >       if (len >=3D 40) { ... }          /* signed, false */
> > >       if (len & 32) { ... }           /* bitwise, runs */
> > >       if (len & 16) { ... }
> > >       if (len & 8)  { ... }
> > >       if (len & 7)  { ... }
> >
> > > The first two tests are signed comparisons and the last four are bitw=
ise,
> > > so a negative length sums whatever its low six bits say, up to
> > > 32+16+8+7 =3D 63 bytes from the transport header.  With the payload_l=
en
> > > 0xFFFFFFCA used above, a 16-byte hop-by-hop header (ihl =3D 56) and
> > > ntkoff =3D 14, len is -70, whose low byte is 1011 1010, so the 32, 16=
, 8
> > > and 2 blocks run and 58 bytes are read past a 20-byte TCP header.  Th=
e
> > > folded result is written into tcph->check or icmp6_cksum and transmit=
ted.
> >
> > > So "action csum tcp" and "action csum icmp" setups were exposed to a
> > > bounded over-read of up to 63 bytes on kernels built without KASAN, w=
hile
> > > the 65535-byte read reported below is the UDP-Lite case specifically.
> >
> > > With payload_len 0xFFFFFFCA, a UDPLITE header claiming 60000 bytes an=
d a
> > > 704-byte skb, KASAN reports:
> >
> > >    BUG: KASAN: slab-out-of-bounds in csum_partial+0x103/0x1f0
> > > lib/checksum.c:119
> > >    Read of size 4 at addr ffff8880259642c0 by task syz-executor/13111
> > >     tcf_csum_ipv6_udp+0x19e/0x250 net/sched/act_csum.c
> > >     tcf_csum_ipv6+0x63c/0x780 net/sched/act_csum.c:549
> > >     tcf_csum_act+0x34d/0x480 net/sched/act_csum.c:601
> > >     tcf_action_exec+0x109/0x390 net/sched/act_api.c:1161
> > >     tcf_classify+0x13d/0x440 net/sched/cls_api.c:1875
> > >     tc_run+0x31a/0x460 net/core/dev.c:4491
> > >     __dev_queue_xmit+0x1a7e/0x2390 net/core/dev.c:4890
> > >     ip6_output+0x280/0x400 net/ipv6/ip6_output.c:248
> > >     rawv6_send_hdrinc+0xb90/0x1170 net/ipv6/raw.c:663
> > >     rawv6_sendmsg+0x10d3/0x1260 net/ipv6/raw.c:908
> > >    The buggy address belongs to the object at ffff888025964000
> > >     which belongs to the cache skbuff_small_head of size 704
> > >    The buggy address is located 0 bytes to the right of
> > >     allocated 704-byte region [ffff888025964000, ffff8880259642c0)
> >
> > > The packet above is generated locally through a raw AF_INET6 socket w=
ith
> > > IPV6_HDRINCL and leaves an Ethernet device, so skb_network_offset() i=
s
> > > non-zero and the sum wraps.  Installing the action needs CAP_NET_ADMI=
N in
> > > the network namespace - reachable by an unprivileged user through a u=
ser
> > > namespace - but SENDING the packet that reaches it needs no privilege=
 at
> > > all, and the sender need not be local.  A bridged IPv6 frame arrives =
at tc
> > > egress with skb_network_offset() equal to 14 as well:
> >
> > >       __netif_receive_skb_core()              /* skb_reset_network_he=
ader() */
> > >         -> bridge rx_handler -> forward
> > >       br_dev_queue_push_xmit()                /* skb_push(skb, ETH_HL=
EN) */
> > >         -> dev_queue_xmit() -> tc egress
> > >         -> tcf_csum_act() -> tcf_csum_ipv6() -> tcf_csum_ipv6_hopopts=
()
> >
> > > Such a frame never passes ipv6_rcv() or its jumbo checks.  The only
> > > bridge-side check of this option is br_validate_ipv6(), which calls
> > > nf_ip6_check_hbh_len() and runs only when br_netfilter is loaded.
> > > act_mirred redirecting ingress to egress pushes the MAC header back t=
he
> > > same way (skb_push_rcsum(skb_to_send, mac_len)), so ntkoff is mac_len=
 at
> > > the target device's egress there too.
> >
> > > So on a bridge, a VM tap or a container veth whose port egress carrie=
s
> > > "action csum", a remote host, guest or container with no privilege on=
 the
> > > host can send a jumbo length of 0xFFFFFFCA and reach the UDP-Lite rea=
d,
> > > the TCP/ICMP over-read, or the header writes above.  The folded check=
sum
> > > of the out-of-bounds bytes is written into the packet and transmitted=
.
> >
> > > Fix both ends.  tcf_csum_skb_nextlayer() now checks that the header i=
t is
> > > about to hand out is itself pullable, rather than inferring it from a
> > > caller-supplied ipl that can wrap; that check cannot reject a valid
> > > packet,
> > > since ipl >=3D hl and ipl + ntkoff <=3D skb->len together give
> > > hl + ntkoff <=3D skb->len.  With it, the same packet is refused befor=
e any
> > > store: the print above does not appear and the action drops the skb, =
while
> > > ordinary traffic is unaffected.
> >
> > > And bound the length the way nf_ip6_check_hbh_len() already does for =
the
> > > same
> > > option: a jumbogram carries payload_len 0 and more than IPV6_MAXPLEN
> > > bytes, and the length it claims must be backed by the skb.  Once *pl =
is
> > > bounded, ipl cannot exceed skb->len, the sum in
> > > tcf_csum_skb_nextlayer() no longer wraps, and the UDPLITE comparison =
is a
> > > real bound again.  The bound is skb->len - skb_network_offset(skb), s=
o it
> > > holds for the bridged and redirected cases as well as the local one, =
and
> > > it closes the writes with the reads: with ipl + ntkoff back inside
> > > skb->len, the pskb_may_pull() in tcf_csum_skb_nextlayer() is again wh=
at
> > > establishes that the transport header is there before anything stores=
 to
> > > it.  That subtraction cannot itself wrap, because hopopts is only rea=
ched
> > > after the pskb_may_pull(skb, sizeof(*ip6h) + ntkoff) at the top of
> > > tcf_csum_ipv6() has succeeded.
> >
> > > The [BUG] report for this, with the KASAN trace, the reproduction
> > > conditions and the impact, went to the list as a separate mail and wa=
s not
> > > threaded with v1.  Both are linked below: the report first, then v1 a=
nd
> > > the
> > > review of it.
> >
> > > Per Documentation/process/generated-content.rst: the out-of-bounds re=
ad
> > > was found by an AI-driven fuzzing harness, developed
> > > jointly by Kapil Vaswani and myself, which exercised the csum action
> > > under KASAN on x86_64.  The root-cause analysis, this changelog and t=
he
> > > patch were written with the assistance of a large language model,
> > > and reviewed by hand; the before/after testing below
> > > the --- was run by us.  The analysis of the TCP, ICMP and ul =3D=3D 0=
 paths
> > > added in v2 came from addressing an AI-generated review of v1 on the =
list;
> > > the Kconfig and Makefile behaviour it rests on was checked against th=
e
> > > tree by hand.  The out-of-bounds writes and the bridged and redirecte=
d
> > > sender paths described in this version came from addressing a further
> > > AI-generated review of v2; skb_try_make_writable(), the loop conditio=
n,
> > > the store ordering in tcf_csum_ipv6_udp(), br_dev_queue_push_xmit(),
> > > br_validate_ipv6() and act_mirred's mac_len push were each read in th=
e
> > > tree to confirm them.  v3 adds the pskb_may_pull() check in
> > > tcf_csum_skb_nextlayer() that the write analysis called for; the jumb=
o
> > > bound
> > > is unchanged from v2.  The before/after above was measured by us.
> >
> > > Link: https://lore.kernel.org/r/20261112075159.3552470-1-piyus@iiitd.=
ac.in
> > > Link: https://lore.kernel.org/r/20261112075445.3555341-1-piyus@iiitd.=
ac.in
> > > Fixes: eb4d40654505 ("net/sched: add ACT_CSUM action to update packet=
s
> > > checksums")
> > > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> >
> > Please reduce commit message size.
> >
> > > ---
> > > v2: changelog only; the code change is unchanged.
> >
> > >      v1 said the handlers passing ipl - ihl were protected because
> > >      csum_partial() takes an int.  That was true of the kernel it was
> > >      tested on and not of a kernel without KASAN, which links a
> > >      csum_partial() with no len <=3D 0 test.  v2 states the exposure =
of
> > >      tcf_csum_ipv6_tcp(), tcf_csum_ipv6_icmp() and the ul =3D=3D 0 UD=
P-Lite
> > >      arm, bounded at 63 bytes, and why the sanitiser hides it.
> >
> > >      Bounding *pl in tcf_csum_ipv6_hopopts() already closed all four
> > >      paths in v1, so the diff is byte-for-byte the same.
> >
> > > Tested on 7.3.1 with KASAN, in a single-VM qemu rig, same .config and
> > > same image before and after; only net/sched/act_csum.o and the relink
> > > differ
> > > (kernel build #2 unpatched, #3 patched):
> >
> > >                jumbo length  payload_len   before            after
> > >    variant A   0xFFFFFFCA    16            KASAN, VM lost    ok, exit=
 0
> > >    variant B   0xFFFFFFCA    0             KASAN, VM lost    ok, exit=
 0
> > >    control     none (PadN)   16            not run           ok
> >
> > >    before, variant A: Read of size 4 at addr ffff888024cb6340, task 1=
1851
> > >    before, variant B: Read of size 4 at addr ffff88805fe8e9c0, task 9=
555
> >
> > > Both faulting runs reach csum_partial() through the trace above.  Aft=
er
> > > the
> > > patch both programs run to completion with every setup step succeedin=
g and
> > > all four sendto() calls accepted, so the packets do travel the egress=
 path
> > > and the action simply refuses the length:
> >
> > >    ntkoff=3D14 pl=3D0xffffffca ipl=3D0xfffffff2 ipl+ntkoff=3D0x000000=
00 \
> > >        ipl-ihl=3D0xffffffc2 ul=3D60000
> >
> > > The control is the same program with the jumbo option replaced by a P=
adN
> > > and
> > > a UDP-Lite length of 8, which is inside the packet.  It was run on th=
e
> > > patched kernel only, since what it is there to show is that the patch=
 did
> > > not break the path: the walker still accepts an ordinary hop-by-hop o=
ption
> > > and csum_partial() still runs over the 8 bytes the packet really has.
> > > Only
> > > an unbacked jumbo length is rejected.
> >
> > > Reproducer: not included here.  This bug was found with AI assistance=
,
> > > which
> > > Documentation/process/security-bugs.rst says to treat as public; the =
same
> > > paragraph says not to post the reproducer publicly.  It is a short sh=
ell
> > > script plus a ~40-line C sender, tested, and available on request.
> >
> > > Conditions it needs: a clsact qdisc with a csum action carrying
> > > TCA_CSUM_UPDATE_FLAG_UDPLITE, on an Ethernet-type device, with the pa=
cket
> > > locally generated so that skb_network_offset() is 14 and the sum in
> > > tcf_csum_skb_nextlayer() can wrap.  CAP_NET_ADMIN in the network
> > > namespace,
> > > which CONFIG_USER_NS makes reachable by an unprivileged user.
> >
> > >   net/sched/act_csum.c | 25 +++++++++++++++++++++----
> > >   1 file changed, 21 insertions(+), 4 deletions(-)
> >
> > > diff --git a/net/sched/act_csum.c b/net/sched/act_csum.c
> > > index 5fff52a8ca90..eab8cdf6745b 100644
> > > --- a/net/sched/act_csum.c
> > > +++ b/net/sched/act_csum.c
> > > @@ -138,7 +138,17 @@
> > >       int ntkoff =3D skb_network_offset(skb);
> > >       int hl =3D ihl + jhl;
> >
> > > +     /* Three distinct requirements, and each needs its own test.  i=
pl is the
> > > +      * extent the callers read to, so it has to be pullable; it has=
 to cover
> > > +      * the jhl-byte header; and that header has to be pullable in i=
ts own
> > > +      * right, because ipl + ntkoff is an unsigned int plus an int a=
nd a
> > > +      * caller that has not bounded ipl can wrap it, after which the=
 first
> > > +      * test passes without pulling anything.  skb_try_make_writable=
() does
> > > +      * not stand in for that: it copies a cloned skb and ignores it=
s length
> > > +      * argument otherwise.
> > > +      */
> >
> > Same for code comments
> >
> >      [severity: medium, confidence: high]
> >      Checking !pskb_may_pull(skb, hl + ntkoff) does not actually protec=
t
> > against
> >      an unbounded caller wrapping ipl + ntkoff: whenever skb->len >=3D =
hl +
> > ntkoff
> >      (for example, a 70-byte UDP-Lite packet with hl =3D 56 and ntkoff =
=3D 14),
> > both
> >      pskb_may_pull() calls pass and tcf_csum_skb_nextlayer() still retu=
rns a
> >      non-NULL pointer with the wrapped ipl, allowing csum_partial() to =
read
> > out
> >      of bounds. Conversely, when ipl + ntkoff cannot wrap, the second
> >      pskb_may_pull() is redundant because ipl >=3D hl already implies
> >      hl + ntkoff <=3D ipl + ntkoff <=3D skb_headlen(skb).
> >
> >      Instead of a second pskb_may_pull() and a 9-line comment, check th=
e
> >      arithmetic directly (also making hl unsigned int to match ihl/ipl/=
jhl):
> >
> >          int ntkoff =3D skb_network_offset(skb);
> >          unsigned int hl, total;
> >
> >          if (ntkoff < 0 || check_add_overflow(ihl, jhl, &hl) ||
> >              ipl < hl || check_add_overflow(ipl, (unsigned int)ntkoff,
> > &total) ||
> >              !pskb_may_pull(skb, total) ||
> >              skb_try_make_writable(skb, hl + ntkoff))
> >              return NULL;
> >
> > >       if (!pskb_may_pull(skb, ipl + ntkoff) || (ipl < hl) ||
> > > +         !pskb_may_pull(skb, hl + ntkoff) ||
> > >           skb_try_make_writable(skb, hl + ntkoff))
> > >               return NULL;
> >
> > --
> >
> > pw-bot: cr
