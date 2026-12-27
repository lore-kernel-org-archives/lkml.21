Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798363574;
	b=QPwM3q8FC7xJqYNMa8Io4dBPlkafsF+OBHI1J6l7/v8lEWou+plmuX2rolvDWS1dReXJ
	 cF8MJ1zmC4dAfnufvm3xigFCx6QlCeduCWxRp2msTOHWA6AxX2NLfGu4bkSb3+Be6QRxQ
	 9EzIeSUYO6GCX8q5qfTTG/igdiJnKeaPK4FMlhJ7DwG9QrmoxqvQIciGijRkmLlqxseVd
	 FRxo41qBMwwzrrRuNanWj2pWtwlV5c847482V8BZcRzzRCrO8+AHBVSS/6ss766/1lmhM
	 5cDyrRMOlWz5jCYgvDuu145EDsBnhGAXq0SMKoB2vz28FN/UWIKCkVCZ0X94G21Rx3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FX6bbWWCzrG19sF1IonrR6fOMKKnj0quDhZejcaP/BY=;
	b=y1WH5+w7JqXG2Mmjt1/ILcee65auO+ynp5gDpdJimPSejScg+8okvn7Q3m6pYSXn7sjl
	 pxep87CLvLlA7uRQMi7Rf0dPqC946NhKK8GFoVwIMHmfS5fbjuWSeqM5rnzcLQWRWcsG4
	 Y7Mn2zcexgboydfEby2GCpd8V4ENtMaAvAWZjF80BKvzeSBAMgQVNVqJ5gX/EF4VjafG/
	 40V37l7sFFx6cR+62f7ctbazBbZMg/PF+ZcDIuLDAMbfiu7UXaAjjF+lVes5QH5FTv05L
	 i1tSqVjkbg65ovBja74EYFTOuJBqbCGW4qy07zXIir7cm+6f5s+H5UTN4rT7FgsLv4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7qgcf1Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22847606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22847606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7qgcf1Y
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8fc7740fcso38796837b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:26:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798363573; cv=none;
        d=google.com; s=arc-20260327;
        b=XZT0yRn/JEeqTbaU3zWXbton9FqlxdtqzTI86+VmNsw7bQ1/ausiZJ5DUYfQ9OoD8t
         Jc+qHZJpnRCxBP5v5e20TgNMYd3dH/sm88qElYMt+huv2R3k+BMV83snGpwfabn6TYjP
         kFwPrL8zl3uKClo6gGL+NmRK1V9Qddo/TMHf32CivAtBdIlk60Aifktb9zDBxa0UCALK
         +tRLbOqy56fjjrDLw3FcRsNYDShRLcyhNCLFiB25EK5vvAuHR1mdXVUkIfYEIef5t2kn
         FU1PwqtHLWfz1afVWxB9NlhMKoJPe5TIoEj515kw6yGSRH3C4A5GdfzTqFgRNORayW8U
         PhDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FX6bbWWCzrG19sF1IonrR6fOMKKnj0quDhZejcaP/BY=;
        fh=JsqVUQmvX4XpwHfAd59mXrupmXggZIdVkfa36Fw8pNA=;
        b=oDPImNtl4oxyprjku6QE/zIIcH0NONFAFNRMXD1VPpB5wYzulD8DggMHQO+wFsQsnB
         r1FxOvxYWOWFCjWu9xwxvILVc+xedneyeHMfpj/QgVFXVWVns2oOFKjlfpiGlvoHXxdl
         mLVuB2uvhJGPldN/RhiodhVYYKz6SfTfWwK7WMkf0kdfyjYa8rEI7IeR/RI0Jl1eNONr
         lMrAPduV5CmOu0KR8STQSnywrcbr7j/ayIoqqbyfKXyJ/9G9ij8ia8vvqoWMyxHCBE71
         DM6gtriZRg/G/dokDllOGE1iVdZXKCD5Nim5JLh8Jt7j2TcV/GdJ7+cd3Rx0xtWcgqXZ
         8RXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363573; x=1798968373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FX6bbWWCzrG19sF1IonrR6fOMKKnj0quDhZejcaP/BY=;
        b=Y7qgcf1YY5rYPtw0rEM/9XjoqNusMJ+YtkAQf3R5B9iJ5yhn7JjnXIALRtoB+C2OUK
         6MPyM3WzgO6KIgAscbgcZCSXJAzqupxb8umtEZ9mZCGy+GhAeCmKgqVpl9n3Oah8YBU1
         5P/fz/8KOIq+Rr5sgXFllBdN6UP9jb2ev1rmNCeFqkQR4EXdk9zalml9ZMvVqo7NZudH
         UkVNPAIu3ElQsfZR7S4vyufXMB+v4oWBTQUzk47nWc6+SGsAdiiIcsWuFhJ6kHbY63gQ
         2wRrfSBxVF7RizYd9LrlU3QYNG7njdvo5FTtsbO7KjQgdD/nR8TnJWXfnbqhELZXed81
         iJcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363573; x=1798968373;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FX6bbWWCzrG19sF1IonrR6fOMKKnj0quDhZejcaP/BY=;
        b=HjJk0f/8Y20Gt4DFnVFtKBDqs26/+DQaZjzTtoxtjHFtHAowOVnO1rJw64hbJ80Ygb
         P66Uf/SxoKPOGUVoeGS/Yaxb1bBqn+kHF7oKN+lJj+AfcavQdodrsj/JGdOHa5MazGC8
         R90IwVy7yAlGp41GPYEj0J2jR1CdYWXzJz9ffp0GHuvSs8C3WfQhbuS4C1x0P5qn54ZB
         bCaQ/Cx1etufE4cC+qgVUHm3UlLMH467x8Z3NIaQUwfa4o40NtDdHBzBwYKUXHOJ7vb6
         98frIb0NKG4Sjr/15x5xD+B9TlIShq8LDLwOlkaVaS1DnCCHX+x0m7iwgClEvIh41cv3
         detg==
X-Forwarded-Encrypted: i=1; AL+hErGhcBTH6tPmXn6z8glh+trYvuBmHu7+3o7E3vJz27E64GuIKmpZrQZpClcESx60wz5LSAX/Im2Q4nVbO3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3zkEc+5yI2EWdsHBnN4kHpHgG8jtS8CF8rwNqyGy/E7O97VDh
	p8EKFmJRW3x/pciCJYTJ7QnyNtJNJsHwWFWv2CvS4RcgDgnqM/s0/yiPVn0NqJw9XmrrwVVY0ak
	Umrv0q7pT/LYCHh7mLM6LVko8wBsXnzg=
X-Gm-Gg: AZFdTZepAwHzvMjC64NN9ysSJnVXtpu0vkuoJrBgAgZIddsHfe+YfajJ7j9meEZ/PsS
	zXaVu8eS2eadKo7SQ5g7YogdP48wIwuth/3IhjkXXZefQSDpP3VlPB8TNtcjx1DjhmiP6H4ZSrR
	we6UrwebEZ36KeRX1rfl1YA6B0JUvRXFr5oFRbXMMnWvbnRrSL71DnSFyQOAioh3JI5K1j+HFtW
	oLCTpnyhrbmgXfBPV7X3JESrWaVcgG0N/efWxQn1D5XbWdJEHCvbgzdBtXje9MU3peoV7o6nViu
	c9BPjO3DuuFyTOaDmvEbUh92vm+YXCyuo/0qDAKByDjHO7nVnGA3lCBA/2Gjzj1jejlCwHvnXmd
	oSoWnH6bvA/9I79pOvh1UcY30P5ApeoxYtvMtRZ+t2pGAl0a/GrBd0sF0sJSNNw+wriboXQO255
	2FgSir0lctiHw1h+w=
X-Received: by 2002:a05:690c:30e:b0:8b9:139f:e474 with SMTP id
 00721157ae682-8b919320a49mr51544887b3.31.1798363572824; Sun, 27 Dec 2026
 01:26:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220132659.75794-4-bestswngs@gmail.com> <179799675894.179043.17587769658767716755@kernel.org>
In-Reply-To: <179799675894.179043.17587769658767716755@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Sun, 27 Dec 2026 01:25:35 -0800
X-Gm-Features: Aa3M54ouh_gXUx77I-eLb-gpXVcjYPcbd_S2gh-dDFXDEmw1-q2C-PV8OljXJOQ
Message-ID: <CANgPUi3oYjXJ9m-2sLpwr4P=L70cpQhWZ-__hTgbxus-eZtuGA@mail.gmail.com>
Subject: Re: [PATCH net] net: neighbour: reject invalid skb network offset
 before __skb_pull()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:32=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 0 =C2=B7 Low: 3
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [High] The patch treats a symptom, not the cause.
> - [Low] The Fixes tag names 1a37e412a022 ("net: Use 16bits for *_headers
>   fields of struct skbuff", May 2013).
> - [Low] The new invalid-offset drops in neigh_resolve_output() and
>   neigh_connected_output() use SKB_DROP_REASON_NEIGH_HH_FILLFAIL.
> - [Low] neigh_network_offset_valid() was inserted between the existing
>   `/* Slow and careful.
>
> --
>
> net: neighbour: reject invalid skb network offset before __skb_pull()
>
> This patch adds neigh_network_offset_valid(). It is called in
> neigh_resolve_output() and neigh_connected_output() before __skb_pull(),
> and drops skbs whose network header is outside the linear data. The
> problem it targets is a negative skb_network_offset(), caused by a
> truncated 16-bit network_header on a netkit device created with
> IFLA_NETKIT_HEADROOM =3D 65535.
>
> > Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct sk=
buff")
>
> [Severity: Low]
> Is this the right Fixes target? 1a37e412a022 made the truncation
> possible in principle.
>
> The trigger that users can actually reach is the unbounded
> IFLA_NETKIT_HEADROOM parsing. That came in with b9ed315d3c4c ("netkit:
> Allow for configuring needed_{head,tail}room").
>
> With the tag as written, stable would take this into trees that have no
> known trigger. The netkit commit is also not referenced.
>
> > diff --git a/net/core/neighbour.c b/net/core/neighbour.c
> > index ae2db3912454a..fe6e485f709ca 100644
> > --- a/net/core/neighbour.c
> > +++ b/net/core/neighbour.c
> > @@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
> >
> >  /* Slow and careful. */
> >
> > +static bool neigh_network_offset_valid(const struct sk_buff *skb)
> > +{
> > +     const unsigned char *nh =3D skb_network_header(skb);
> > +
> > +     return skb->data >=3D skb->head && nh >=3D skb->data &&
> > +            nh <=3D skb_end_pointer(skb) && skb->len >=3D skb->data_le=
n &&
> > +            (size_t)(nh - skb->data) <=3D skb_headlen(skb);
> > +}
>
> [Severity: High]
> Does this check close the bug the commit message describes? The same
> unchecked pull of a possibly negative network offset exists in
> dev_loopback_xmit():
>
> net/core/dev.c:dev_loopback_xmit() {
>         skb_reset_mac_header(skb);
>         __skb_pull(skb, skb_network_offset(skb));
>         skb->pkt_type =3D PACKET_LOOPBACK;
>         ...
>         netif_rx(skb);
> }
>
> On the same netkit setup, loopback clones reach that function before the
> original skb gets to neigh_output():
>
> IPv4 broadcast (RTCF_BROADCAST) or multicast loop:
>
>   ip_mc_output()
>     skb_clone()
>     NF_HOOK(NF_INET_POST_ROUTING, ..., ip_mc_finish_output)
>       ip_mc_finish_output()
>         dev_loopback_xmit()
>
> IPv6 multicast:
>
>   ip6_finish_output2()
>     NF_HOOK(NF_INET_POST_ROUTING, ..., dev_loopback_xmit)
>
> With an offset of -65536, __skb_pull() computes skb->len -=3D 0xffff0000.
> That wraps to len + 0x10000, which is still >=3D data_len, so BUG() is no=
t
> hit. skb->data ends up about 4 GiB past skb->head.
>
> On receive, skb_reset_network_header() truncates the offset to 16 bits
> again, so ip_hdr() and udp_hdr() still point at the real headers in the
> headroom. The checksum is treated as unnecessary, because
> dev_loopback_xmit() sets CHECKSUM_UNNECESSARY or the skb is
> CHECKSUM_PARTIAL. udp_recvmsg()->copy_linear_skb() then copies from the
> wild skb->data to userspace.
>
> Could an unprivileged user in a user namespace use this for an
> out-of-bounds kernel read, which either leaks memory to userspace or
> oopses? Two examples are a UDP broadcast with SO_BROADCAST, and IPv6
> multicast to ff02::1 with the default mc_loop.
>
> br_arp_send() has the same pattern before netif_rx():
>
> net/bridge/br_arp_nd_proxy.c:br_arp_send() {
>         ...
>         skb_reset_mac_header(skb);
>         __skb_pull(skb, skb_network_offset(skb));
>         skb->ip_summed =3D CHECKSUM_UNNECESSARY;
>         skb->pkt_type =3D PACKET_HOST;
>
>         netif_rx(skb);
>         ...
> }
>
> A bridge takes on a port's needed_headroom through update_headroom(), so
> a bridge with a netkit port looks exposed as well.
>
> [Severity: High]
> Would it be better to fix this where the oversized headroom comes from?
> netkit accepts the full u16 range for IFLA_NETKIT_HEADROOM, while the
> neighbouring scrub attribute has an upper bound:
>
> drivers/net/netkit.c:netkit_policy[] {
>         ...
>         [IFLA_NETKIT_HEADROOM]          =3D { .type =3D NLA_U16 },
>         [IFLA_NETKIT_TAILROOM]          =3D { .type =3D NLA_U16 },
>         [IFLA_NETKIT_SCRUB]             =3D NLA_POLICY_MAX(NLA_U32, NETKI=
T_SCRUB_DEFAULT),
>         ...
> }
>
> netkit_new_link() and netkit_set_headroom() then store the value without
> clamping in dev->needed_headroom and the peer's needed_headroom.
>
> With headroom 65535 and hard_header_len 14, LL_RESERVED_SPACE() is
> ((14 + 65535) & ~15) + 16 =3D 65552. That does not fit in a 16-bit header
> offset. skb_reset_network_header() states that invariant:
>
>         DEBUG_NET_WARN_ON_ONCE(offset !=3D (typeof(skb->network_header))o=
ffset);
>
> So every builder that calls skb_reserve(LL_RESERVED_SPACE()) and then
> sets header offsets truncates them silently. For example,
> __ip_append_data() writes the IP and UDP headers via ip_hdr() and
> udp_hdr() inside the headroom. The bytes at skb->data where those
> headers belong stay uninitialized.
>
> Anything that runs before, or instead of, the neighbour pull sees this:
>
> - netfilter POST_ROUTING: NFQUEUE or NFLOG copying skb->data to
>   userspace would expose the uninitialized header bytes.
> - the dev_loopback_xmit() paths above.
> - helpers based on csum_start.
>
> The commit message says "device paths that allow oversized headroom need
> their own fixes", but the patch is still Cc'd to stable.
>
> Would capping the headroom so that LL_RESERVED_SPACE() stays at or below
> U16_MAX remove the need for a per-packet check in neigh_resolve_output()
> and neigh_connected_output()? The cap could go in netkit's netlink
> policy and netkit_set_headroom(), or centrally wherever needed_headroom
> is set.
>
> Several terms in the helper also look redundant:
>
> - skb->data >=3D skb->head and skb->len >=3D skb->data_len always hold fo=
r
>   a sane skb.
> - nh <=3D skb_end_pointer(skb) follows from the skb_headlen() term.
> - The second check inside the do loop in neigh_resolve_output() repeats
>   the check at function entry. network_header does not change in
>   between, and after dev_hard_header() the offset is positive.
>
> [Severity: Low]
> This isn't a bug, but the new helper now sits between the
> "/* Slow and careful. */" comment and neigh_resolve_output(), so the
> comment describes the wrong function. That comment pairs with
> "/* As fast as possible without hh cache */" above
> neigh_connected_output(). Could the helper go above the comment instead?
>
> > +
> >  int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
> >  {
> >       int rc =3D 0;
> >
> > +     if (unlikely(!neigh_network_offset_valid(skb)))
> > +             goto out_kfree_skb;
> > +
>
> [Severity: Low]
> The new invalid-offset drops here and in neigh_connected_output() both
> end up in:
>
>         kfree_skb_reason(skb, SKB_DROP_REASON_NEIGH_HH_FILLFAIL);
>
> include/net/dropreason-core.h documents that reason as:
>
>         /** @SKB_DROP_REASON_NEIGH_HH_FILLFAIL: failed to fill the device=
 hard header */
>
> On this path neither neigh_event_send() nor dev_hard_header() has run.
> Should a different drop reason be used here? As it is, drop monitor and
> kfree_skb tracepoint users would see a corrupted network_header reported
> as a hard header fill failure.
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261220132659.75794-4-bestswngs%40gmail.com

Agreed. As Ido noted earlier in this thread, I will drop the neighbour
check and cap IFLA_NETKIT_{HEAD,TAIL}ROOM in netkit_policy in v2 with
Fixes: b9ed315d3c4c.
