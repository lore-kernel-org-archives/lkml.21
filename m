Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796788703;
	b=ckZUO8f/TCbVKmVgT+oKdyFu+lvM4PnW73FM1g1B3wRScHvhdbLw0/sV+wzdI6NmFJ6k
	 LqlBq+CbO3qByeXe9auaoWbAptzT9EugbYXN9fBlB8y4IvCr7QGA7z4sT9cAGfrpT/ME9
	 adAmo2BhpoJa92xGWDL9QzShhSGCr+D8TaaFkbn5D4H/DBMrJjQwZAjww58lKFduvJrbc
	 t+z5RNzx3uLekrMLRkxFwRR0Ir0z908S/q65FgQhRwHsQQkMiHZoddHd/NFxYGdLry2CZ
	 08culT7HMh+F8Kt9CTcvBf32elBJeC9It5P9g74qCQ7o/xJzZlqRcyWaBodo2N6n7ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
	b=Am4eH8VnR1aUcP8K+hGNoyCTsUntUJ3Yz/n8/Oh/3NDtI/DzfeXoqPL2be1KcGBPq6Cf
	 DMIT9nkDFHHoWAB8hwAybEyH+dC8plboEq0t/89BPzuJ8kBs0eRAMeUdlFKJHaSvM1oVw
	 vUaveUNaFmjl6XpJWjdUlSrZLRPb+m/4+en3+aGUYVXte6QY7fuGW0y1owhlqZ5y1h0ka
	 oUiHJ6Q/zBjWA6dBbJeepr1b24Hc+8SBOTULkkORJbG2Zjh/EA2UfyBzGF+LOuwnVQyPD
	 L/T5gjsu+4VL4pSnre4lScEqH4dZ9sOBKxpXu0LYDqyqDxDYdgRSic4q3F9Ng5e+6ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K51AlPUB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA18606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA18606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K51AlPUB
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67dc7eb1442so511805d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:58:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796788702; cv=none;
        d=google.com; s=arc-20260327;
        b=abHgTp7XCaDk4PKYclDcsMsubkPEaEj3TZjZO18T5UHyj3/pCCZXQdBnv0sgDZ7syL
         8t6S6ZCPYIyolgIYpqKTeDpqbRRhtz2TLsh0JQILg4DpiTuvI5UP9iuH0maKJgFnZ3AD
         TQpTWh4DU7O3jyNi5NOP2UcctpBOQbvVldFyZrb90H8m8HfqSY5ITyMBc0hnon1Pz4Cd
         qA6H26QHldbafF55licJZ3BZ1nQRLST4t8xLggUmoHIt/1bLtqN1YxZT/aaf5zi1ScH1
         +3wQ2JvuxTYUn5YU6xcOHdNTO5y6VxxMJdGJByiROo2m3kGIbw/2Z/52sosbvM3SdPAR
         /HXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        fh=quBEPN09FzeJuFAENprTqSa4z808OTNmypJpXMFrIw0=;
        b=H3ajWeqVVBG/Tho3s91ipeLlCjsdDASrakNjzp44aC1EduNIgsCA7ZT8L7aMEFTwt+
         Zo2k6hfJsvoNIqoWDxqVHJRHno1Qj2yT07XHX0I5IacRkw/A+CFbYNNHohJcArTL8N51
         ews9xQmeseooSTV01ORhT320VR8p90SJCAXW6kV4mJblM+8MAhW+KnjjOV48h1LDADJV
         l9N48oSgRuoFKDBJXQYQrdMZjS5QoXeYKOhPuC/Geub40qSSZIGNlwlmtdliVyrTuwRS
         NGQ1XH6P91SdMc8HhZcjnSerX17SGsXwENcXpOTjFO/9HXFsr1yQGtGDXGkpbDbhiI1A
         EmcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788702; x=1797393502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        b=K51AlPUB5mcj9Bdm6xgQYBoTLfJ5BGP3PexddQFfqlYRx9056dOShVAAzR7m2McpzW
         B/tg0W+AWR4kdEDigCAjN5mDtH+R//DEXJ3/nyQdyue2VojYe30VBDDXlULW61mTEbsj
         LKPuTfmTDZg04OCA9hrV9D6FAZKf7C549CMLT0OUw+olyCeuyqHg7tQJ/vcwWYchPDWg
         RzsKBYWsRY9BWvELEy/HZ5hsslFIjlDugSEjVkiHGzg1G6nwcbT2D2fhxdcfwSMyehIr
         BBG2Q114tWgqDdVRLVr4nNkOYLx+n5WVl1Wyxj8TeGjA3r/lrH8OTUx2wNqcs+D2//ms
         s4Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788702; x=1797393502;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        b=MG6RkUTuGLD5s5n/BGrn41dEewc0dPW5nBE2LJhvIVWp1pCPkw31G+RVdFgcCwWZNu
         GgMixD+ygt6hV3kDzPeNdIpIIQFHYsnVVD+3yw/NEJtnbeSfsHra8r9JxEo6iMvnZbVf
         f5DoTtxY3zKoW2QAhf1/zBftQ/84RUhxq5fsnc3y5SwJ7oTkbU1REYvm4ucjelz+rbse
         MWseSXM73R/jzcvjqg1Me0aIlUoBoCh8BAvKNdw1E6oJ9XSLXmDXvPDB9xcyiaZdwOLL
         eyiTUuvYOgy+i02vQIGkd6SONv+RBuCDnIffOTn6fnSp/c3bD83f4KB2QlC8TBAXZdKT
         vcBw==
X-Forwarded-Encrypted: i=1; AL+hErG0iSvDCuPcjiExV59tESGsQmbJ7JdQGpUJsEOjtqskad40hLQ0Rr1liqCbNPnOYMJh8w6hAuCEFQ2SnF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQue2njc3Z9SwDAQEG6cid958oRxi5R7L3d4zwz9+bpujEJ3UZ
	6bVPp8xa77vgeb3mqBf4AyWApEm8KwWBHPKNLRo52k259IeeTMVfRdKGS8XVN1MEzC0nWuvJDNy
	GY/Y3+VQ/aQREZFcphDtbcSPU/uTGvco=
X-Gm-Gg: AZFdTZfNUh+mgXNPknExW6WwwJuuY1gt+5xY2kUg1kozVxYM9f1kABdZnzEV0CxdQ4k
	yAw9pIbZSLmss1kARzEJBqDDLpwkGuida9NeYcG4jJDi4sEL/IiWeTsHMV0vNCcHFd3TiExntDz
	e0cjxlpG+JMvvftG2YRhfzV0E8F3a38RL6l8MeeICofv9TXrck0IwKx48Z62QyPYM3SWsbyExji
	lVa8XO1Gwoq6eNlY/NSgBurbtg2lvGletj6RiQYv/o1g5Y860gIakeCaeAHzJbUNU5PpB8kgTDM
	D+2XDqVxDLF/s+yP00ZO2+cZ1YCFTtRm/XU4XU7DKdNG9AwqcbndRZU4TdkEpp9OZmKIME7pMp7
	QdDjAe6m99vyyR2w8PhqBhRCa+qe9PRGqCzwo2w==
X-Received: by 2002:a05:690e:1906:b0:67d:bb23:6312 with SMTP id
 956f58d0204a3-6802db0743cmr759655d50.33.1796788702421; Tue, 08 Dec 2026
 19:58:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208024238.1413089-1-jmaxwell37@gmail.com> <179678470348.3148.12969625267797208673@kernel.org>
In-Reply-To: <179678470348.3148.12969625267797208673@kernel.org>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Wed, 9 Dec 2026 14:57:46 +1100
X-Gm-Features: Aa3M54r9vSOXT_Gi1QKg6wE4obwszRBmW0DnuZicmr4zh-ceXwAGMbawufamChE
Message-ID: <CAGHK07ANOT5D3_TE9_x8LpqOmBcBbpb-DPEdMjpquFVxR2TB-g@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
To: netdev-bot+sashiko@kernel.org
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

I'll respin v3 that checks for non-zero txq before modulo just to be safe.

pw-bot: cr

On Wed, Dec 9, 2026 at 1:51=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] net: mana: missing zero check on num_txq in mana_select_queue()
>
> --
>
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/ne=
t/ethernet/microsoft/mana/mana_en.c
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
>
> [Severity: High]
> Can num_txq be zero here? remove_queue_kobjects() sets
> dev->real_num_tx_queues to 0 during unregister_netdevice_many_notify(),
> before the synchronize_net() that follows it. netdev_core_pick_tx()
> only skips ndo_select_queue when real_num_tx_queues =3D=3D 1, so a value
> of 0 still reaches mana_select_queue().
>
> There seem to be at least two ways to get here in that window.
>
> On Azure, netvsc_select_queue() calls the VF's ndo_select_queue under
> rcu_read_lock() whenever vf_netdev is non-NULL.
> netvsc_unregister_vf() clears vf_netdev with RCU_INIT_POINTER() and
> does not wait for a grace period. A transmit on the synthetic device
> can therefore race with removal of the MANA VF. net_failover has the
> same shape.
>
> Separately, packet_snd() and tpacket_snd() hold a dev_hold()
> reference across sleeping allocations and then reach
> __dev_queue_xmit(), which picks the tx queue before it checks IFF_UP.
>
> With num_txq =3D=3D 0 the early return is skipped and the fallback arm
> produces a non-negative txq. txq >=3D num_txq is then always true, so
> txq %=3D num_txq divides by zero and oopses.
>
> Before this patch there was no division here, and
> netdev_cap_txqueue() quietly capped the bogus index. That makes this
> a regression introduced by the wrap.
>
> Would changing the early return to num_txq <=3D 1 be enough, or would
> you rather guard the modulo itself?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261208024238.1413089-1-jmaxwell37%40gmail.com
