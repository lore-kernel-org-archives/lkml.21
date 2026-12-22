Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797908854;
	b=FWWxaqsH5YYGzzwtyKfpvSu9PHxE9lyAl9+0tsgKbMxvUvy4bT7gm8wI8QjPZjV0cS7d
	 mrvksPltNaaGrHKQgGZO5kTxA3EmJwVqjHhNjtBLsH8Vk/K6f4PBlvV00lrDYiRJklObW
	 eJW9bLrgrcPM4yrPWRl+F9qBkfDWuyZsHFe8+24W/0r7DdVECFwEhMEpMgb7grcaAwEEz
	 8NfDIVI7m9+BEMTbD6+VA6LXNmAf2rIpwQgQZFv9YoPBme51ibotOOcFQ9MHDMoNII6Bs
	 SMLF9xs4K+Wv7rAf6Yrd3SPB/SHNxOkIX8fJH7/UDM3nhImVym3vsUswGfS9Q7tE4sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4Nlv+c0Gm5jBKP00xFdpUeyubQ9VK+kIaeMxd4a0bYo=;
	b=qQSh9qj5mx+opkwArYYRNN8DkoD0Pe2yI+TAbHHdSHt3MPIJIBf4KsZc3Az9YGWnHBdF
	 2cXOerj4oneKHcxXbiUXOCfSdKYIVyD2OATL49bJhyhj5f0MCD0gnSC84lZ3wfxWf7RTQ
	 FrAjUl+7jIVjrD5Cvf9zp3iGrz2YyDsps/CRXAV5NKVnXCGtb8YBMobT1WS5rK7C/FgVE
	 bvq+wgQJr7FS93MGPZ/3kHKhYSyt330ucaBpKE/kZZRZaLPLHuF5DWsa3HJwpZo99PyK/
	 qAEQHMJxa55PeDUQgtgybzFJPYs2JfBdqkIv5rUzwlL1dXQeiQSv4JQWr0KmJeo9zzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=mJgp7ZKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BF8606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BF8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=mJgp7ZKm
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681d486e02cso331033d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:07:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797908853; cv=none;
        d=google.com; s=arc-20260327;
        b=qOjRjVY6FAVCwnhmMW+9dwt+vSNNEIeREQLNo33RujYDfV/iKRfj4IOITHzkON0kFS
         50ge5TU9T6mVOFkWS+bqXj3mQmJ9I/Qee0kuU3N8ekFq67U0y4f+7wLsTSnHCWpUfTD+
         HvnwB4NiDQ26cu5XmQZq1D0WbJC/sTi/Xy2UMUPhIKJ+RI5G8jgdfhf7gibSUImyPxHM
         F/ZEHVo5pOdHgtZ98eVVi+N+I0ujuVqffNqurgxsZiolZ2VO57dyIPmn/ztFk895PcBX
         V9J4XwkFfRha31SCpvKBrAQUdUoPe6QScc8PehUGsimkQoHu6XIdoYYrfeK8dKUzwxX8
         1xkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4Nlv+c0Gm5jBKP00xFdpUeyubQ9VK+kIaeMxd4a0bYo=;
        fh=LtdhyQps9kiCqj35Z51S706CBMHmUAfeh2BB2bgWlqE=;
        b=hNXuFv2jHTP1O5z3riHL26Yr2a8mSFIYK/gthEzHP3tgzFfCD7BgpkdKwL91Hwk5ho
         mF9TAY9E7KLsLaj8fX6BGTOfO84jHiR7DVmGZn4bYD+oBrKOGhNi5dVQde61HlyzLIMk
         kHSL3uors7kyUjciTu5sUiKvBpVq4nsTGeLdKw1lApDKHQ7oh8xrPtz7Jq22IH9msR98
         4Ld4LTU6KI8QgNzbQGRj1fLU2wKlxjuD7pKeYMRGdHkASW0GaWbzk+84WwlBHizrOoI2
         Ms4GcOmbBAYJ6IZ/Xcxb0aV6buuKIp7ZXjHxRnR7R0wpXpBzEn0W91BJqvSMRghqqkXd
         LSiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797908853; x=1798513653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4Nlv+c0Gm5jBKP00xFdpUeyubQ9VK+kIaeMxd4a0bYo=;
        b=mJgp7ZKmhzIGPLC7/Zq8V172Bd16R7p/JazfbIFJiAIgB1CUe2j5HKnfkz5woeB+KH
         9TZPMwI7Dwh151Dua1KQp4q5ZoSa5H7IHB/sD+Fh0OXDQZ7oeL6J+Z/U7TVM+Fac3NNq
         CqQdPp8+ZYlILa2xamHjNjUJNEE2jvu2d3DGxSJaR2YMo1mMl3EVuEhPdN5bE/UmjTBu
         9LL3oBQq9UtppC+NJGk/RXlb5dsT63mCkUQkzFUfzJ9DAYO69udsGSk/dGfCNGV4UyBv
         CAroAxM6vCJm9BPbItVtlPQc/D8uCRM0+WtQLFxMzZnXEkUxXenub49FRFbs4XW3405e
         E09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908853; x=1798513653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Nlv+c0Gm5jBKP00xFdpUeyubQ9VK+kIaeMxd4a0bYo=;
        b=0QzW1Dimqk17Pi1V1ZFVvGLhp/ZdIiL8s++mLDcnxcGdfEm3kuUkPgJDDjbNp+Jefp
         KIIHaw1rTa3S4a4agqgg8hbVOpj/9+Bevn5vJJitXv3VECIATBzirDGkibfj/pZB2PLC
         THzTL78yvHY/u7tqSzluyfV9DNo8xaWNq3795A7APvYva0SbgMmd7ZnEjyslyQzO8O7B
         TrJAaJr9YALK6oJA5EDuR8COxCbXvZXmoD4S75d0dEdzcjl4+Cz4JCcf2KnzmrhYMcqN
         Oeb8ovJ/iYCdB0gTLoxxxUc0qxwyC6GGHmOzlPjWseh04FzcQrsoR5D1oi1l1exU1BpE
         2Brw==
X-Forwarded-Encrypted: i=1; AL+hErF2SN93i//yz03G9WF4klBForegXj4kREM2iUuZf6FLpEHVEzwIjvj00STdzPoSEmmxkDxhAuppTOoeD6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+iS5UJH99r+4OIELzpr4F3o6cDjWS0yRsfH2J/K4PY3PH8sSs
	nHHKl0o+1TrQDVCP40zJD/MAl31fLUYmzUxZJm3AwFmSx9V+m54ywnmfW8qoo7RGSroV5VCoKcx
	eb4bNA/H+P+p+mm4dFGQfw+Lf3LTHen7eVPhtlIT1Piw=
X-Gm-Gg: AZFdTZc3iSNw2nGsNmCq2YR8i7MyaZC3RRlPXTr5W1degdbR9QTpRyS1ICQrsbUhoPo
	t5ajkEJDMKy1WLw3HgChSp3YGu1gy1B5BhS2GwYuof2y/i2oC//nxVtSAZApckNe7v7lBpQ4Zud
	OzsVdoNFXJbbqBy8B3nWm8F1w5hIn/oGwvaX6dmIi1w/G/7/BHTGkCGgzqOv9PjSXuUAfQ6ckI5
	9w32rFvdkeU+2pRNo1GuXoMudtDTMM5/qWgdLajtbqQLpwPvpsSP78uMv2vGsVgGAf3WstYm8uj
	jL8ystMyYi+uy+kJpG1McM5wU2YSk820SCldSR0wuLuhF4gKaZBrVZFzPjFXQibLEgHT8EZiESm
	7QOd3RpwjGe4CjSXuHoLz35+Epe153xUy3jMBKhXxeKmsu9Z/ZjeK4u3I4mQ=
X-Received: by 2002:a05:690e:488d:20b0:681:e188:ee8 with SMTP id
 956f58d0204a3-6820eb91f8amr178639d50.61.1797908853101; Mon, 21 Dec 2026
 19:07:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217093204.1095823-1-piyus@presceralabs.ai> <179784952802.3147.13595120127758329537@kernel.org>
In-Reply-To: <179784952802.3147.13595120127758329537@kernel.org>
From: Piyus Kedia <piyus@presceralabs.ai>
Date: Tue, 22 Dec 2026 08:37:23 +0530
X-Gm-Features: Aa3M54qm25eZMPGyaiL4IRgIOodyce6Gg98Kpk1Lzh3QKU0Al7FFN9s9_DTW73A
Message-ID: <CAEWgk+WeaDBBCvq0__R8TSVi_Ksv9a6AWH=GwfALt8NWifO-Xg@mail.gmail.com>
Subject: Re: [PATCH net] net: fix KASAN out-of-bounds read of
 alloc_skb_for_msg() headers
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org, 
	horms@kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	sd@queasysnail.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sashiko wrote:
> Does the wrapper also need first->mac_len?

Yes.  With v1 the wrapper reached the xfrm decap code with its mac
header set and mac_len 0.  Over loopback, an ESP-in-TCP message that
started in a reassembled segment lost its Ethernet header after
tunnel-mode decap, and with an IP-TFS SA the inner source address came
out as 8.0.0.2 instead of 10.88.0.2, in 2 of 2 runs each.  v2 copies
mac_len next to __copy_skb_header(), as __skb_clone() does, and both
then arrive as they do through strparser's usual clone.  That is enough
for this path, so v2 does not change IP-TFS.

> Would it be better to keep the truesize that alloc_skb() computed and add
> the child's to it, something like:
>
>     n->truesize +=3D first->truesize;

Yes, v2 does that.

https://lore.kernel.org/all/20261222030252.588102-1-piyus@presceralabs.ai/

pw-bot: cr

On Mon, Dec 21, 2026 at 4:08=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] net: alloc_skb_for_msg() omits mac_len, breaking XFRM decap and
>   IP-TFS
> - [Low] In net/core/skbuff.c, alloc_skb_for_msg() now allocates a real
>   head buffer for the wrapper skb (`alloc_skb(headroom, GFP_ATOMIC)`,=E2=
=80=A6
>
> --
>
> net: fix KASAN out-of-bounds read of alloc_skb_for_msg() headers
>
> When strparser wraps a frag_list skb with alloc_skb_for_msg(), the header
> offsets copied by __copy_skb_header() point into a head that does not
> contain those headers. This lets espintcp hand stream data to xfrm as an
> IPv4 header, which can end in an out-of-bounds memmove(). The patch
> allocates the wrapper with the first skb's headroom and copies that
> headroom in, so the copied offsets point to the real headers.
>
> > diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> > index 8ac7ad1378a12..9891b22769d06 100644
> > --- a/net/core/skbuff.c
> > +++ b/net/core/skbuff.c
> > @@ -1642,12 +1642,20 @@ static struct sk_buff *__skb_clone(struct sk_bu=
ff *n, struct sk_buff *skb)
> >   */
> >  struct sk_buff *alloc_skb_for_msg(struct sk_buff *first)
> >  {
> > +     unsigned int headroom =3D skb_headroom(first);
> >       struct sk_buff *n;
> >
> > -     n =3D alloc_skb(0, GFP_ATOMIC);
> > +     n =3D alloc_skb(headroom, GFP_ATOMIC);
> >       if (!n)
> >               return NULL;
> >
> > +     /* __copy_skb_header() copies the header offsets of @first, which
> > +      * point into its headroom.  Copy the headroom as well, so that t=
he
> > +      * offsets still lead to its headers.
> > +      */
> > +     skb_reserve(n, headroom);
> > +     memcpy(n->head, first->head, headroom);
> > +
> >       n->len =3D first->len;
> >       n->data_len =3D first->len;
> >       n->truesize =3D first->truesize;
>
> [Severity: High]
> Does the wrapper also need first->mac_len?
>
> __copy_skb_header() copies mac_header along with the other offsets in
> the headers group, but mac_len lives outside that group and is not
> copied. __skb_clone() handles this with C(mac_len) right after its own
> __copy_skb_header() call, but alloc_skb_for_msg() leaves n->mac_len at
> 0. With this patch the wrapper therefore has skb_mac_header_was_set(n)
> true, a real copy of the Ethernet header in its headroom, and
> mac_len =3D=3D 0.
>
> Before this patch that did not matter much for espintcp, because the
> wrapped message carried a bogus IPv4 header and was dropped at SA
> lookup. Now it is decrypted and reaches the inner mode decap code,
> which trusts mac_len.
>
> In IP-TFS mode, __input_process_payload() in net/xfrm/xfrm_iptfs.c
> saves old_mac from the outer skb. For each inner packet it builds with
> iptfs_pskb_extract_seq(), it then does:
>
>     skb_set_mac_header(skb, -first_skb->mac_len);
>     memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
>     eth_hdr(skb)->h_proto =3D skb->protocol;
>
> With mac_len =3D=3D 0 the mac header lands on skb->data and nothing is
> copied. The h_proto store then writes ETH_P_IP or ETH_P_IPV6 into
> bytes 12 and 13 of the decrypted inner IP header. Those are the first
> two bytes of the IPv4 saddr, or bytes 4 and 5 of the IPv6 saddr, so
> authenticated traffic is silently rewritten after decryption.
>
> In tunnel and BEET mode, xfrm4_remove_tunnel_encap(),
> xfrm6_remove_tunnel_encap() and the beet helpers call
> skb_mac_header_rebuild(). With mac_len =3D=3D 0 that moves mac_header ont=
o
> the network header and copies 0 bytes, and the h_proto update is
> skipped. The decapsulated packet loses its L2 header, unlike the same
> message arriving through strparser's usual skb_clone() path. AF_PACKET
> taps and anything else on the rx path that looks at the mac header
> will see this.
>
> Any ESP-in-TCP peer whose message starts in an skb with a frag_list
> can hit this. That is the same IP-fragmented or frag_list GRO traffic
> this patch is meant to fix.
>
> Would it be enough to add something like:
>
>     n->mac_len =3D first->mac_len;
>
> next to the __copy_skb_header() call here, so the wrapper matches what
> __skb_clone() produces? Separately, is it worth having
> __input_process_payload() skip the eth_hdr(skb)->h_proto store when
> first_skb->mac_len is 0, or is the alloc_skb_for_msg() change
> sufficient on its own?
>
> [Severity: Low]
> Does this assignment lose the truesize of the new headroom-sized head
> buffer?
>
> alloc_skb(headroom, GFP_ATOMIC) sets n->truesize to cover the wrapper's
> sk_buff, its skb_shared_info and the new head. This line then overwrites
> it with first->truesize, so only the child skb's memory is counted.
>
> The headroom depends on the rx path. On NIC rx it is link, IP and TCP
> headers plus NET_SKB_PAD or XDP_PACKET_HEADROOM. On loopback it is close
> to MAX_TCP_HEADER. So the head can be anything from a few hundred bytes
> up to about a kmalloc-1024 object.
>
> The only caller, __strp_recv() in net/strparser/strparser.c, installs the
> wrapper as strp->skb_head and only adds to it later:
>
>     skb =3D alloc_skb_for_msg(head);
>     ...
>     head->truesize +=3D skb->truesize;
>
> Consumers then charge the socket using that value. For example,
> kcm_queue_rcv_skb() in net/kcm/kcmsock.c does:
>
>     if (!sk_rmem_schedule(sk, skb, skb->truesize))
>     ...
>     atomic_add(skb->truesize, &sk->sk_rmem_alloc);
>     sk_mem_charge(sk, skb->truesize);
>
> and sockmap charges it through skb_set_owner_r().
>
> As a result, the wrapper's head memory is never counted against sk_rcvbuf
> or the memcg and protocol memory limits. This path is reached when a
> message starts in an skb with a frag_list, for example IP-fragmented TCP
> or frag_list GRO.
>
> The alloc_skb(0) overhead was already left out before this patch, but the
> patch adds the headroom-sized allocation to the uncounted memory.
>
> Would it be better to keep the truesize that alloc_skb() computed and add
> the child's to it, something like:
>
>     n->truesize +=3D first->truesize;
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261217093204.1095823-1-piyus%40presceralabs.ai
