Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798480587;
	b=PEtNJwhEofVnSgO9X522smKVZ6qzWHJVnioNqC/c/yQev2SdkSueXYi9f5l0YQw1BYIf
	 j7EbsqLjaA701bRjJ56QMzSkOADefyggZImbrN7guN0MRRw09c9+NXAip3pQG0itEXUiu
	 eoWiOSOpPPvVcjoi66H4R4Xqhel/IUGH+r7LOW9wPK83hoQK5sngjU+G+akaqH2+7XNpq
	 MSj+59b1air9byr4uc2swZSS0VllBTmi9E+DMKw2EbgNz3PoQtRmTsl59ha6PvCQOZrAY
	 FkpAPfp2YfOIm19qcvyl7LVVm9Nptu2+zy25CtK8RurLXj3uOSfZHJwa+CxZV+f68yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
	b=ikRb3E8jzUm2M3vYRCuq6P2kqpRhT34y0z3OnIcM7d99O+Wsr95cc6/FPe7a0ZAtalot
	 s79FbQWvKGgNPM1RYp3t/9zAncLXVLMOk3qL8YgEFhUPsv11UooBBcuyn/JkVfWam0M0i
	 Gc3yJTbcerW8sp/Yo4zP8mW57vHvdWAnXCX55sHGzs79H5lp1RNKxoafbV19dj1zsdxl+
	 hnXz3Wzjj7HUgvxmXssKJ+NMS4bivZsqEt2kEpifEPcr1VQW8pl6QTHGeQkoaYBRkAQ7J
	 yWT3v3Ggn24TxstZwANB+Ufs5smV9Go+lz7e+nq78pmMJZM1gvOFs8bvrWAuDs28q7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqSbiTGU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF679606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF679606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqSbiTGU
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so46521457b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:56:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798480586; cv=none;
        d=google.com; s=arc-20260327;
        b=klbmamBIg/VjrcZVgDBWB0ggXPTIPqi4ntmQMKbKzsFvQuDcOlX+6uzEiAXWJM0GDF
         tTHLgNTi7p3S7P+ix0FHU0pUFoWGVBeRxWILKmwgZUploYC+azryvf6EZPHDzVuTlFMz
         VDyUeWOco/QmFQde2sxwPAW5UStMzLmriaWl7XtjsSTyu9td9acUagb/UHWQYsdM4rS1
         ClzdnZ3+yFDBrdVx7TG0DFR+H0g17+1EjbkM0asLanh6s/IdxDIK4Zh0haHvuTebhA7O
         zQ3Q7o106rgwU/tZu+l8n+etDm2zJu2eInyGkHs65Utp4YiYcTFftwA/KYHY9g+HGklK
         9wog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        fh=rWWkRqQ5yLGkY/fqO107ZVpE1h6abGf+z2E7zFC3oTU=;
        b=SUrNJNpLTc/idbY8uXjn/eOj2g06KadNymgMtClL9EjlCFYz+fMbZTevuyhoU+ZiZn
         Qv3DhAxa5/fpUducXNTdgmaGagZ9MmEyolYTMYXAsB5r63axTSBy4cLTYTNpRSY1/9cF
         4YW1oy1iFaMoyS4BQ29pLXHGQQnuVGNCQfg6uiAro7lVR75Rsd0UmX05U2nQiQ6sBbte
         pNIFWPcPbxsFoamh/QJ8Ki6JTMzmxettFRqmhoNnV74b2jBfyeUXmGBLpZ9OvnwfeQqg
         Fqxp/XCiuyBgvHCqZJgMBhN6zgYtESOYFtJReBdS2bSjsAxAPl2iGYqw0K8T4tSwTEfa
         qoMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480586; x=1799085386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        b=ZqSbiTGUm9wziNjveUPkcpB0CQpPFY4RcdMkalS+AvQqLVD73Ru5WvXbjUWjUTx8Zt
         2YCDUEvy3laXtTEXA4mpL2GS7vNDYE3w6xoLG3h2UpUYBCiPjQsxQ0DMfv/0zWRf4oTk
         6JjhwjAdBpbTMJ5nsyoI9xBEU2Jf4aAK4SbyPCVWbWnYZ7uEi44yu4/DY2rMjG8mnxIn
         oB5JwoEwocS+OJi8+/jNf8/dNmWQnD4idVnCfTbWnA9uBRK9t3RF98ZNQ0ySOPhNEL/J
         DgtsXm0uOMMo7MkdOnH3gdDrHs+7qMfH1bLXuBvC9t4TPh2tJKeKmc1W6vmOMRM/hF8l
         +xPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480586; x=1799085386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4j8c7sjaEPjlSUnQsQr6P2FBfnaGn9WtwLq084acQA=;
        b=b3asrbWAqSlBle98Cqdhwv064VkrRnjWWWHfAsJVkgmqUzALCP9JDLd+U/c7Oy6a/5
         kHE0pvHuqGEbkhcDgQjVpoT/MsssrDAldJRg7I/GaAL9zEnVeCG1ujGcJtP5t/K/xQJa
         4slUb2HtXRjfsGR4hcwUePcyswZFFadPP4u4xTB/2evsGm3UT9kYDbhUOLvJb9DH37Jt
         7Msbdyu88IzSk4gSCaVUrPXFiztYJ/RxN5aZUoxeLp1/cKgAUk4XWQNyBRSEXIc0z2qr
         qtF7EBY/Any3xIL1La51/oymsYYF0stP6daOXVmi2Tg+vxllh7rNX4eWrsCqvX116Mvb
         Rr3g==
X-Forwarded-Encrypted: i=1; AL+hErEIcYmgP9v7S2GgDc4EYXWG1D8E6vvyYHeLm4yQvrXYucoRoNKNdl0xDY8Ro4umNfH0X/7qKkFYkD53xzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyuFSgz7ZfaR2BYDW0eCeJqmWis8J2EZzkcz8g2l8E0OBHGJhR
	Fhsl76jj+AMTBrz9NKf3wzYhSNCoPGVuuGj20zDLabkcfKg+FfGMPArVmsZSz68W7OrkLeIrPmw
	h+oiekczAWDUqiQQx+NLjB9H1Xrw9+So=
X-Gm-Gg: AZFdTZeGlDs/ulYKwC2NxbQQMXTz7aKpP3eFVn3pkhtn9DJdPWkBaS+DIw50OxeNKvF
	tXME5vGa1SYk68BQ+idzj4AS0GvUEO7gNpC8Q5wDKOsiVphTNhvjzHPKLRM4OF7J+IpwPt/214+
	9hXNWIPoo1+ZPU0SVDB4gRA7uCUNqutj3NwEza4swPWGWODbJqjcGeHdidXsyf/ah33ix8EUjbN
	TBs6LQ5/pOvpBPG+htspv8yDQPTowMUTobEDUxbxdMwWGUd9lEH07Bp6KHMQqmg3PmJO5GxHyaw
	8tsC1gnDvI1EpcJbkBhG2G8BfXsyq0jwWRC9ycyGhypb10fkzmKjc6DDDN7gLwOkMflJEx0YPbH
	Q+3U9C0uD0W4vZxtLfY6OvACNbAfOg+iWpvixtnI4PQtARWBxxoAbndOlSan/TMQZK+psjePvJB
	4ImCVjNZcHtMIOdMk=
X-Received: by 2002:a05:690c:6e83:b0:8b8:f063:b9ef with SMTP id
 00721157ae682-8b919297de3mr69815217b3.47.1798480585689; Mon, 28 Dec 2026
 09:56:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223191903.2113888-3-bestswngs@gmail.com> <179840003731.179043.10983153048550509504@kernel.org>
In-Reply-To: <179840003731.179043.10983153048550509504@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 01:55:49 +0800
X-Gm-Features: Aa3M54obTZe3qZYTcxSjVbDKwMC7Wxf2FDV799WG3D4D9rS23Kul4pTDoxgfZI8
Message-ID: <CANgPUi2CvvEib2fe87hJ9otRT0FvE3Zd2jeQWLGYL3LC+c=cow@mail.gmail.com>
Subject: Re: [PATCH net v2] net: mpls: keep transport offsets valid across
 label changes
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, co+b3e1928dd33a1bd6@bugs.sh, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 3:33=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch rejects encapsulated GSO skbs in skb_mpls_pop() and
>   mpls_forward() because "simultaneous tunnel and MPLS GSO is=E2=80=A6
> - [High] The new skb->encapsulation && skb_is_gso(skb) check also matches
>   ordinary, non-tunnelled MPLS GSO skbs, so valid packets are dropped.
> - [Medium] The patch claims to "keep transport offsets valid", but
>   skb_mpls_push(), skb_mpls_pop() and mpls_forward() set a stale=E2=80=A6
> - [Medium] The patch moves a stale transport_header up to network_header
>   without ensuring that a TCP header is linear there.
>
> --
>
> net: mpls: keep transport offsets valid across label changes
>
> This commit moves a transport_header that sits at or before the network
> header along with network_header in skb_mpls_push(), skb_mpls_pop() and
> mpls_forward(). It also refreshes mac_len in skb_mpls_pop() and rejects
> encapsulated GSO skbs in skb_mpls_pop() and mpls_forward().
>
> > diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> > index 5562950060c80..82f861f064cb2 100644
> > --- a/net/core/skbuff.c
> > +++ b/net/core/skbuff.c
>
> [ ... ]
>
> > @@ -7162,6 +7167,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 nex=
t_proto, int mac_len,
> >       if (unlikely(!eth_p_mpls(skb->protocol)))
> >               return 0;
> >
> > +     /* Networking stack does not allow simultaneous Tunnel and MPLS G=
SO. */
> > +     if (unlikely(skb->encapsulation && skb_is_gso(skb)))
> > +             return -EINVAL;
> > +
>
> [Severity: High]
> Can this check in skb_mpls_pop() also match plain MPLS GSO skbs that were
> never tunnelled, and drop valid packets?
>
> The GSO unwind helper sets the encapsulation bit unconditionally:
>
> include/net/gso.h:skb_gso_error_unwind() {
>         skb->protocol =3D protocol;
>         skb->encapsulation =3D 1;
>     ...
> }
>
> and mpls_gso_segment() calls it for a successful NULL return as well as f=
or
> errors:
>
> net/mpls/mpls_gso.c:mpls_gso_segment() {
>     ...
>         segs =3D skb_mac_gso_segment(skb, mpls_features);
>         if (IS_ERR_OR_NULL(segs)) {
>                 skb_gso_error_unwind(skb, mpls_protocol, mpls_hlen, mac_o=
ffset,
>                                      mac_len);
>     ...
> }
>
> tcp_gso_segment() returns NULL when it only has to validate an SKB_GSO_DO=
DGY
> skb that the device can otherwise handle. For a TCP GSO skb from tap or
> virtio_net that gets a label pushed and is sent out a veth or netkit devi=
ce,
> the sequence looks like this:
>
> validate_xmit_skb()
>   __skb_gso_segment()
>     mpls_gso_segment()
>       tcp_gso_segment() returns NULL
>       skb_gso_error_unwind() sets skb->encapsulation =3D 1
>   the original skb is transmitted, still MPLS and still GSO
>
> peer device:
>   tcf_mpls_act()
>     skb_mpls_pop() returns -EINVAL
>   the action returns TC_ACT_SHOT
>
> Before this patch, skb_mpls_pop() accepted these skbs. The OVS pop_mpls()
> path reaches the same check, and mpls_forward() has the same condition.
>
> Would it be better to test the tunnel gso_type bits here, or to have
> skb_gso_error_unwind() restore the original encapsulation value?
>
> >       err =3D skb_ensure_writable(skb, mac_len + MPLS_HLEN);
> >       if (unlikely(err))
> >               return err;
> > @@ -7173,6 +7182,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 nex=
t_proto, int mac_len,
> >       __skb_pull(skb, MPLS_HLEN);
> >       skb_reset_mac_header(skb);
> >       skb_set_network_header(skb, mac_len);
> > +     if (skb_transport_header_was_set(skb) &&
> > +         skb->transport_header <=3D skb->network_header)
> > +             skb->transport_header =3D skb->network_header;
>
> [Severity: Medium]
> The subject says this keeps transport offsets valid, but is the result a
> valid L4 offset?
>
> After this assignment in skb_mpls_pop(), transport_header points at the n=
ext
> label or at the IP header. The same assignment in skb_mpls_push() and
> mpls_forward() also leaves it on a label or an IP header.
>
> This stops the unsigned underflow, but for a non-encapsulated GSO skb wit=
h a
> stale transport_header, the two consumers named in the commit message sti=
ll
> seem to compute wrong lengths.
>
> In net/core/gso.c, skb_gso_network_seglen() now counts zero bytes of L3
> header:
>
>         unsigned int hdr_len =3D skb_transport_header(skb) -
>                                skb_network_header(skb);
>
>         return hdr_len + skb_gso_transport_seglen(skb);
>
> so when mpls_forward() calls mpls_pkt_too_big() on a GSO skb larger than =
the
> mtu, the segment size is underestimated by the length of the IP header.
>
> In net/core/dev.c, qdisc_pkt_len_segs_init() only rejects a negative offs=
et
> for TCP GSO:
>
>         if ((int)hdr_len < 0 ||
>             !pskb_may_pull(skb, hdr_len + sizeof(struct tcphdr)))
>                 return SKB_DROP_REASON_SKB_BAD_GSO;
>
>         th =3D (const struct tcphdr *)(skb->data + hdr_len);
>         tlen =3D __tcp_hdrlen(th);
>
> With transport_header on an IPv4 header, doff is taken from the first oct=
et
> of the source address. A 10.x source gives a length of 0 and a drop, whil=
e a
> 192.x source gives a 48 byte TCP header. skb_gso_transport_seglen() reads
> doff from the same place through tcp_hdrlen().
>
> Should the real L4 offset be recovered for these skbs, or could the commi=
t
> message at least describe this limitation?
>
> > +     skb_reset_mac_len(skb);
> >
> >       if (ethernet && mac_len >=3D ETH_HLEN) {
> >               struct ethhdr *hdr;
> > diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
> > index e2e5da8d757b8..7ea37016a3e11 100644
> > --- a/net/mpls/af_mpls.c
> > +++ b/net/mpls/af_mpls.c
> > @@ -400,6 +400,9 @@ static int mpls_forward(struct sk_buff *skb, struct=
 net_device *dev,
> >       if (skb->pkt_type !=3D PACKET_HOST)
> >               goto err;
> >
> > +     if (unlikely(skb->encapsulation && skb_is_gso(skb)))
> > +             goto err;
> > +
>
> [Severity: High]
> Does mpls_xmit() in net/mpls/mpls_iptunnel.c need handling for encapsulat=
ed
> GSO skbs as well?
>
> It is the lwtunnel MPLS push path. It has no check for
> skb->encapsulation && skb_is_gso(skb), and it overwrites the inner metada=
ta
> that the tunnel set up:
>
> net/mpls/mpls_iptunnel.c:mpls_xmit() {
>     ...
>         skb_set_inner_protocol(skb, skb->protocol);
>         skb_reset_inner_network_header(skb);
>
>         skb_push(skb, new_header_size);
>     ...
> }
>
> If the route to a VXLAN remote uses encap mpls, a TCP GSO skb gets there
> through:
>
> iptunnel_handle_offloads() sets skb->encapsulation =3D 1
> ip_finish_output2()
>   lwtunnel_xmit()
>     mpls_xmit()
>
> When the output device's mpls_features lack UDP tunnel GSO, as on veth,
> netkit or mlx5, software segmentation then runs:
>
> mpls_gso_segment()
>   inet_gso_segment()
>     skb_udp_tunnel_segment()
>       __skb_udp_tunnel_segment()
>
> That last function pulls to the inner mac header and does:
>
>         skb->mac_len =3D skb_inner_network_offset(skb);
>
> inner_network_header now refers to the outer IP header, so for VXLAN over
> IPv4 the offset is -36, which is stored in the u16 mac_len as 65500.
> skb_mac_gso_segment() then uses that as its pull depth, segmentation retu=
rns
> -EINVAL for skbs shorter than that, and validate_xmit_skb() drops the pac=
ket.
>
> mpls_xmit() isn't touched by this patch, but commit 48d2ab609b6b from the
> Fixes: tags is the one that added these assignments there. The commit mes=
sage
> doesn't mention this path.
>
> The segmentation failure was only confirmed for UDP tunnels. ipip skbs, f=
or
> example from ipip_tunnel_xmit(), don't use the overwritten fields in the =
same
> way and may still segment correctly, so a plain rejection in mpls_xmit()
> could regress them.
>
> Would segmenting before the label push be an option here?
>
> >       if ((skb =3D skb_share_check(skb, GFP_ATOMIC)) =3D=3D NULL)
> >               goto err;
> >
> > @@ -425,6 +428,9 @@ static int mpls_forward(struct sk_buff *skb, struct=
 net_device *dev,
> >       /* Pop the label */
> >       skb_pull(skb, sizeof(*hdr));
> >       skb_reset_network_header(skb);
> > +     if (skb_transport_header_was_set(skb) &&
> > +         skb->transport_header <=3D skb->network_header)
> > +             skb->transport_header =3D skb->network_header;
>
> [Severity: Medium]
> Can moving transport_header forward here in mpls_forward() cause a read p=
ast
> the linear data?
>
> Only the 4 byte label has been pulled at this point. For a non-encapsulat=
ed
> TCP GSO skb with skb->len > mtu, the MTU check that follows reads doff at
> transport_header + 12 without a length check:
>
> mpls_pkt_too_big()
>   skb_gso_validate_network_len()
>     skb_gso_network_seglen()
>       skb_gso_transport_seglen()
>         thlen =3D tcp_hdrlen(skb);
>
> As an example, take a tap user sending an MPLS frame larger than a page w=
ith
> a virtio_net_hdr using gso_type TCPV4, NEEDS_CSUM, hdr_len 40 and
> csum_start 20. That guarantees 40 linear bytes, and the label stack start=
s at
> offset 14.
>
> If act_mpls pops three labels and mpls_forward() pops a fourth,
> network_header is at offset 30. skb_mpls_pop() only ensures
> mac_len + MPLS_HLEN bytes for each pop, so nothing extends the linear are=
a
> along the way.
>
> Before the patch, transport_header stayed at offset 20 and doff was read =
at
> offset 32, inside the linear area. With the patch, transport_header becom=
es 30
> and doff is read at offset 42, in uninitialized skb head memory. The valu=
e
> then feeds the MTU decision.
>
> Should this path make sure the TCP header is linear, for example with
> pskb_may_pull(), before mpls_pkt_too_big() is called?
>
> >
> >       skb_orphan(skb);
> >
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261223191903.2113888-3-bestswngs%40gmail.com

I will send v3 to address them.

pw-bot: cr
