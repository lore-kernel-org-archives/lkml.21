Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889416;
	b=gr0ctOrGSpExq2pJxH1xNMa2XDDq9hhJxzokObDyAFircKfyzOvV+5qbBpx8qhGrBUPy
	 Xeu8OKsbvPJgLZP55FFacsk7GZCuwN24XwLCEemqCO9YNfZITG3M2WbICAuWV5/WDhrU7
	 gVe4nxn1iaEo0c0ymgjt/vhnmmoGxG0jUO89Eii5pg1Ml8fXgQo0J7+H7iKC2CrQSHiGW
	 yFNJs+vFHUIhp08USIOwKX+3JaFtwgFpQ+PJf3QjVWRKpem1XEu+9w2E0cJCACyFgHJKt
	 V46D+xW0P3n4Q4EBsGKqkYHKSwyEPBI/EYPvuywJBeTRKkaU05pIc+EJ9UHcLZHRcyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
	b=WVduLibsvPV1T8+BDuy2lS/Z8Pz/nGU5sQxmFpX8oTZKkVaQyL4wjlSb2I50ZKlrV+Vz
	 Lr3o47YfEJm+8MVTvAWLzAOI6wDCEbX4TwKHGL1fGCSWOMVMjRsk8wU/qAy33xGO3t8pf
	 tliXq794m0a2no8t0dTvfKvZY6VDkmx4t9VKhWmdbg3UCzrD4QGfoA1IAm1wIms4tdgFm
	 H3xgF+ZRqi0/YUgEQI5VVcXNN0JFCsRtJ9LSBwEaznk8mCc39oKminV+Zz571VeCNm8+U
	 OpEoyNG2BoIs+FBU4z0ijuRtPTF5EqBTiCghyCHKnzCHTtQRdaU60tAhKgVoRLqCgPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=anoHD1cC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039C6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=anoHD1cC
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so398874a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796889414; cv=none;
        d=google.com; s=arc-20260327;
        b=jKsgnCWzhAbBaZwbw/tCX/9neiNEtEL643E+yRPNi3EUx/BXrnb0c2PAWoDfFKbXLZ
         et0+9jyyu1ss9AVC7RNv3InRW/eEoEOcKyRBtokpxCs3pUYXEfLcWpfU60U2WP8z8mQc
         Qv6Hh7Lk8o8sdqRbvV4Q4RKvxUwH4DFjvN0lExFa6cvUVMW65j0fFxfCbRyCeHGYffdm
         MRJxwppou15lip7KDbEcnfBOF4ve+lk7IbktaG/mK0D6PRN7yKkFFJ0NFLJax8jtmpMD
         e5TZFTaDZU0q7dIXyNla+VPyfdr1gxDdcHAbBlcNs/Zaaf8NMZp0NMnkfnICc4HnGWUk
         m9Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        fh=DAtz9jncFG+qdExtGbhOOufFpaTTnNFLeFeJa28I1q0=;
        b=JHL9ZaZuy3Y4NqxOm4Uh9BNqMCBh4Nj1HYFd1FJKJ0taBbRASS4Nh+aeA1xuqFwdPL
         p99ALS2Vmi0gXHreEKW9FRd2XNffOO2JelAZxL9H2jIkQ+3lf9FBfgU3Hjpts0rjb8mq
         VnQAVzc27qIZ87kty3XKWi7Slhcstc7zScNrcdEoC9CN2rHKyp+iIP1S3fXxX7nzQYHl
         n6optMRGu9tHyqe/p2W1B6j/W3NJjR5ujDsDcrn454t8UqiaPJGAbXJlIFkLWJCrGJWX
         tZals1c3Gyb7M0+/ajeB3E42ixVvO5QMkKQEAnH3ReBKtPdH8UpkCATUwG9P1jUlHkIs
         pEIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796889414; x=1797494214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        b=anoHD1cC/X60EUfQu8f9XVn37WUTSVCCB8SN4v3aGInHLvlwuAiEfyspmXBVGDfECD
         4LqflT7klSQIzJJ+GMguynIN5KqDBJ1O411vmJD1ylE0G5y1izEaFN3uiW6OKAxWAuRW
         3wI2zERVp82KpJPITUydl4+CXqZSIp9j5KwdM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889414; x=1797494214;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        b=k3O1Warp7+8rHuiQ4zQvDPglike3IOTgHe6bqnvrrthSxexwH133ywqEBilvEe32mP
         rA6Fb6d44EqBTaagibCQkVhOSqTJgsHxT5smr9vzBSOwPtv751QUUGP7Iv4Ag+TnMHWt
         g6Z8TkA9Sf0e7b61p5cGfYvptkVKeYDTJf6cA2E5IssU0Jd7e7oIKR1RlJ1yppcGAAZE
         HSzCbtOUJP0DeYhORNTdEtGiGNfFhXjyu5IQrTN/oqm45uAHEVuwYLuJ6ho11qvg1oXn
         JcKkw+JZaklfeSzCSsg2j7SHPQ1IHSINoILggTR1El9A3syHlzG/tiijncf5bO2LBG5k
         T/YQ==
X-Forwarded-Encrypted: i=1; AL+hErFwVKI7NfpszWt8vRqzjmhoHz0lc1HkXg3aPCcbYdM1OVE4Nuk9EKgWZigdM8tElmBIDuud7wZfyLaR8sQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9AaQ01iUo52Y+WfSJCwhHtPpnlCiWq7PuRniqNr7jKrtcxA4+
	PIPYGKwJlAM6JyT0LOwGwtA6qveet9yjuGVElJlKWRigEJhf1jwNi1oTqKZMs7VtuZCVsj5tHlf
	A8SEmoLf2Jgtj1Cjl1umri12rSh/I2LBZ5rdcoegzFw==
X-Gm-Gg: AZFdTZdiZlgq/32VT8K7GUUqQNa1u5GBAmxGb/YymjBr+kcZ9Tz3Evqi599TjMoDgWg
	Jym1ScymBF//eVBkHOvslAISS/VyTlTNy7DDS+SAHluJMmKcToOV/zTn8D8vZ8gUOrYsC7D2xb4
	BJ1FOWOSHhWAOOrvJjxgckYcJ4lfKn1n6KcLmhS4aK65wN8tW4eCmW8lfGPdDOkyicwAjpMR+so
	4oYDqWtD3+2TGMz8iHK7K/B/SWj+vsPQA4MZ6WA+sGTv6abYsL0gdCO3p5nC3bXWdTQfcUyYLrB
	Tpzoy/9YAEnYx7R+Tb9qU45/chQFo0O5L2zBUOSJ/ZQBcMYx3Vo6aClvYCoGhgKH0nK6Xbjl6tm
	eaQMMUKMl0x793Y3+nPVrEij/Im9HIYhyVxOQD7RPwY9VJBF9Hn7iKMi7CG1oxn4vc6EL9GYDZI
	gwnbH5EO5Z/fmrieL5x/NZi04b2h86pILcbvc2zVjY3yzZ4H3F6egNdIg=
X-Received: by 2002:a05:6402:1ec1:b0:6b8:ff75:9b45 with SMTP id
 4fb4d7f45d1cf-6be65f5fb70mr2823544a12.24.1796889414354; Wed, 09 Dec 2026
 23:56:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210075114.2258219-1-piyus@iiitd.ac.in>
In-Reply-To: <20261210075114.2258219-1-piyus@iiitd.ac.in>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Thu, 10 Dec 2026 13:26:42 +0530
X-Gm-Features: Aa3M54peSHmLkB8Cgk6u35nBq1UeWBpjoL6PWBtWLQfpbOxkJHrDM9zLwtyy_Tk
Message-ID: <CADq=QSzCTddCJF=X9oU-cHRWqOxF=ythOA8D++CZ38JBcCpqNA@mail.gmail.com>
Subject: Re: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-out-of-bounds write of
 the mac header
To: Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>, Christian Hopps <chopps@labn.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

There is already found a patch here:
https://lore.kernel.org/all/axkEtM72cUrTcx3k@gauss4/

Sorry for the noise. Withdrawing this patch.

Best,
Piyus

On Thu, Dec 10, 2026 at 1:21=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wro=
te:
>
> When __input_process_payload() puts an inner packet into a new skb, it
> copies the outer mac header in front of it:
>
>         skb_set_mac_header(skb, -first_skb->mac_len);
>         memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
>
> The new skb comes from iptfs_alloc_skb() with only
> XFRM_IPTFS_MIN_L2HEADROOM bytes of headroom, 80 on x86-64.  Nothing
> checks that the mac header fits, and it can be longer.  For example,
> when the ESP packet arrives through a pim6reg device, the mac header
> covers the outer IPv6 header, its extension headers and the PIM header.
>
> skb->mac_header is a u16 offset from skb->head.  If mac_len is larger
> than the headroom, the offset wraps, and the memcpy() writes mac_len
> bytes about 64 KB past skb->head:
>
>   BUG: KASAN: slab-out-of-bounds in __input_process_payload+0x4d0/0x13a0
>   Write of size 248 at addr ffff888048ff4f58 by task poc/9634
>    __input_process_payload (net/xfrm/xfrm_iptfs.c:1151)
>    iptfs_input_ordered (net/xfrm/xfrm_iptfs.c:1296)
>    iptfs_input (net/xfrm/xfrm_iptfs.c:1733)
>    xfrm_input (net/xfrm/xfrm_input.c:705)
>    xfrm6_esp_rcv (net/ipv6/xfrm6_protocol.c:119)
>    ip6_mc_input (net/ipv6/ip6_input.c:640)
>
> A user in a user namespace can trigger this.  We did it with a pim6reg
> device and a hop-by-hop header in the outer packet.  The bytes written
> come from that packet.  In one run they landed in a live struct file.
>
> Make room with skb_cow_head() before building the mac header.  If that
> fails, drop the inner packet and count an input buffer error.
>
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>
> Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egres=
s) handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested on d70570cf8003 with KASAN.  Our fuzzer's program sends ESP in
> GRE in GUE, with 40 bytes of IPv4 options, to gre0 as root (mac_len 84).
> KASAN reported in 15 of 23 runs before the fix and in none of 30 after.
> Through pim6reg, as uid 65534 in a new user and network namespace,
> mac_len 96 and 248 gave reports before the fix and none after.  With
> mac_len 96 the inner packets are still delivered.  Ping through an
> IPTFS tunnel over veth behaves the same on both kernels.
> Reproducer available on request.
>
>  net/xfrm/xfrm_iptfs.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> index 76272b0a1829..deffdc00c1e4 100644
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c
> @@ -1155,6 +1155,13 @@ static bool __input_process_payload(struct xfrm_st=
ate *x, u32 data,
>                         skb->protocol =3D protocol;
>                         if (old_mac) {
>                                 /* rebuild the mac header */
> +                               if (skb_cow_head(skb, first_skb->mac_len)=
) {
> +                                       XFRM_INC_STATS(net,
> +                                                      LINUX_MIB_XFRMINBU=
FFERERROR);
> +                                       kfree_skb(skb);
> +                                       data +=3D capturelen;
> +                                       continue;
> +                               }
>                                 skb_set_mac_header(skb, -first_skb->mac_l=
en);
>                                 memcpy(skb_mac_header(skb), old_mac, firs=
t_skb->mac_len);
>                                 eth_hdr(skb)->h_proto =3D skb->protocol;
> --
> 2.34.1
>
