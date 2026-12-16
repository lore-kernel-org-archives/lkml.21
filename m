Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797439691;
	b=Q3Y8QHvl9JZR6X7OfOj0ebKOmcI5qRqZEXfhehHFiYExPh+Uur2bj46PsAwQkdTLHzrJ
	 1Tw+DKOgi747UzsyA8qROLN+nxZaFMn556KQmmu10EU+LirXK2NG0smQJAdIkoMKQk1gr
	 FTJErsw3xMkT81t5M/QNivY2p8AAmqRDGLmGo2Mwkn/d54hGRpTOTx8OKUX5uQGyqo1Ub
	 e4r5k/cCQTBsIsJnY/pwgBxVk9Ky+mpxxyzMBaNQJc2RNCAVrWqfzRan0wYr4Ww0iqGse
	 J4psFH+QGJ/cIT7Qs88UOxrCKyBtEhZnRyFQlIs/5JZXhajL2ykzs+TXJkzqEH0iR0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
	b=5iRbcpFZQBCBzNMqiNp2PlOKZ1h/vOP0liHf8e6vYNyxdAypEcqj1ZOnwftA2qaN3BNf
	 HzizCI7drnqmyrDoPuW3K8pt1fx/YR+whHox5X/UFdYSVpOwi5FmzNklZYaf6XELQc1o+
	 gp3jHk6TS5oarmKl1WotUp14o35vpcZfTBEFpb4sOqdy2VSkrt/1fupNZFTf8AadrW0Wq
	 PyN9pfSqQUtV9kZagO/ZrJZrNQiwCBhVKISBkVO4iGharlk4XnhP36KGO6TFaxIY/FUBx
	 kWqYL6bIgyRRvhFq3+AN7F3a39H4NBPBRebL7iY0ARVKcYOUTphRgby+iNglvBk55VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=bY099J2U;
	arc=fail smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBA7606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=bY099J2U
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5678b92ac1so118874066b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:48:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439689; cv=none;
        d=google.com; s=arc-20260327;
        b=IKG/hSkzwi5XXko07tvcjtgFHk9f/mbkScyQe7kgrbBLgEs8z6IPkPlumw/TyButvO
         rBCb+zJvzh1s5gNwCFgEdKWaCs1JAmkDnlhNFH97B7hg0v3awqlxYGPsbIyl2h3JhpAQ
         PSWOy30E4tN+uIRvXHBL/bYkMhlZLBD3aSMq0HvA+dv/+vi09UDYdOh9ydqwsHPv6pHU
         1Bef+Aj2hGhIRSK8IsetnLb/l3uQ7nOLfp88y91UhspyIOP7AZBLZGNlsYAVcPNs2ygJ
         u/YnMeIywVlr3mL2bOSkhZ/D+ioWDkElledCmu6Oc2ZIc+hn0WJjf+xbJ4hum5oNyp7X
         L9lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        fh=vTD+jKAlCiDXvVDsJc1k12pFuf5Op99lzclJZHIIa1I=;
        b=QnU3Os2H+XRgU/mQFjr61NwtMihuMROkIzTjM8FyCo/7NOdY3UPb3/pgxOYARi3JnG
         obkt8TaS3+yhDsaep4CBYu7xb7mWP72WXX8jqKyHV0pZkgudQoJXoMkeMTb9b1v3sJxY
         WBHPqjx/u2g0ShRc6krj44UMmfCjlXQsFbxCA03AE54qgLZ2Ekh1iY0UsXyPNb5Vu4qJ
         7aPU2wq6zr124GTgdVrxGXMQJ7zLs3jWXARPsRXvA3nf4gibkolEDILfuA01dcD5GjKD
         tBfK+2pt4X1p82a+orKxWKNoVdaeq31ApRKVOX0pRi/+vNU3/s6oiFbEFCt8wgk7XJnI
         nRWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797439689; x=1798044489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        b=bY099J2UG3fWi1UWqzvTiEAVXA2QvZlXMrN/bObCwn6D0XLhIyE/v3r3drRC9o1ovD
         c2INeobBruiMVkobVelbnm2n4SDnFNQlZM4d5k88EAwQGUeUjGDngskvx/mm4sqDx0d7
         lM87rziTvIVm70PoTImlzTfmSYziyGIWUjo6ftXUU9c8wzjNNdHgf2U4N0teVHcixBka
         XKarBk/gzJ6A47jWqV4QefUMxenUYS1vxUuzBdytmASX5qmXsgivOwYnslG6q0jem6ii
         03isJqoLXJyAgCaKXu8OE65NBkwEZHRO6erZxsjTxBCQn+xKm3NGYgTfULUb/xxslonv
         HODg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439689; x=1798044489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        b=FG+aHzyXZsgodNb35+LC6gQ3qUYD0053rMsLfTjHXVp+Uemz3zlAMosYlePwAH9i9x
         36V20PUGFDZJlA7i8rjYfvpSwu0RFtZ+F50j4tz/HUxyTmQGsL/P4cyDviHeCHWZIfiO
         nKbT7WUwM8lj1UyzTi/P0hOxPMsCDC07yvNuoP+bxGO1NCQJJ9EHE7AiDvPQiO9Eecnb
         uddfamKAqmkSvzr5XhqIpqxXWLS5xlPtNTvzYYRBH4AwIrOeHpIZeAK16J7u9CBf0Kmn
         HXb1cl7ypHSz/acU3BP+UhIEA2aKMmibr/jurWIOSi+YfjDS8rDOgDdjwP+DNxB/S0MB
         /c2A==
X-Forwarded-Encrypted: i=1; AL+hErGqyqi50mnVLRd9u6TSJKQvdn1eD/4z8JezWACgRi4TdPv+iaGowK1FSekhvwoeiBLg/BIvoGpnyiF8O6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG12NtvrClFx4TsLiWg6N2vcE4hXSzUn8lfAszPfJ40NyyfcF18
	FMgK/BexQjhBgn29tpCzIr4uM+ZvNK5GJA2ENB26rOOPol1X5APH4IIh/1JQebntHYe3a4UwcHf
	A3HIzFn2+5Ax8nxgnoeLq3p+NWXgz0xIGRdsPO4I/UQ==
X-Gm-Gg: AZFdTZeyvY6AGG5wZ2peLG8mFqIDrjKANNQLO1BVnMvVsXVNMkTSm8xsQybSRSbDGuX
	DT7nXa7EFr6J385pqT7GWaxER8GuJLf0JhWGYOF/GX7vzwQXQ28HdA3+0/rsYNZF2qW03JKIxq3
	qoVw+GllN1CT/eqooMH7mEwX181QbqUZWlGs0Vo+px+uF/E17o8/xsUcq52nuttVo+vLoMCt3SX
	JCZD+fJppHjq3W2OiAoDA27x/kjR7z1WDcpyolsf/OP24JOAwZhsTDwU4J1plWh2e9vbbf6UGau
	NRbANKPoFce+ZKUGOhUNW20dfpZuweI4unHRA+c578hT7bWnapOkShueZzAwg+4sHmgNmvb5L8I
	mS92bPY7479hfdvUFKxpQLkKX3ExRR9iCzd+uwBcop3730eFpGW1KtBw9hki3cewzAEmLbaJefP
	KAzdFVrAjVI283LaWj
X-Received: by 2002:a17:907:7b85:b0:c53:8d44:8acf with SMTP id
 a640c23a62f3a-c5675029b0dmr237664566b.27.1797439689467; Wed, 16 Dec 2026
 08:48:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215134256.1953484-1-rmustafin@cloudlinux.com> <179743181323.3136.10687788406212516070@kernel.org>
In-Reply-To: <179743181323.3136.10687788406212516070@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Wed, 16 Dec 2026 23:47:57 +0700
X-Gm-Features: Aa3M54r_1I96tCiSjF3dDVOfHY6BRrDQVGVrPYTt46yNP89ZgJpZ3IkEhV8v0Tw
Message-ID: <CAG6=z5u4YS+yYdPZKgHA49iCtQ7sertAM7HgqBzFEcu9c9Pcew@mail.gmail.com>
Subject: Re: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too
 big checks
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 9:36 PM <netdev-bot+sashiko@kernel.org> wrote:
> > -     if (toobig && xfrm6_local_dontfrag(sk)) {
> > +     if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
> >               xfrm6_local_rxpmtu(skb, mtu);
> >               kfree_skb(skb);
> >               return -EMSGSIZE;
>
> [Severity: Medium]
> The v4 notes say that keying DONTFRAG on skb_to_full_sk(skb) alone could
> report the tunnel endpoint address to the sender. Doesn't
> xfrm6_tunnel_check_size(), on the same output path, still use that rule?
> [ ... ]
> If a segment is larger than the bundle's dst_mtu, the sender gets
> IPV6_PATHMTU with the vxlan outer daddr (the tunnel endpoint) and the
> outer xfrm MTU. Is this the same leak the patch says it closes?

This is pre-existing, and this patch does not change
xfrm6_tunnel_check_size(). A UDP_SEGMENT sender through vxlan gets the
same IPV6_PATHMTU with and without this patch. The commit message is
about the xfrm6_local_rxpmtu() call in __xfrm6_output(). The GSO case
needs a separate look.

> > -     } else if (!skb->ignore_df && toobig && sk) {
> > +     } else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
> >               xfrm_local_error(skb, mtu);
> >               kfree_skb(skb);
> >               return -EMSGSIZE;
>
> [Severity: High]
> Can the same oops still happen through IPTFS? The subject says this
> fixes "the too big checks", but only __xfrm6_output() changes.
> [ ... ]
> The v4 notes say this was raised in two earlier reviews. Would it be
> simpler to add a NULL check for skb->sk in xfrm_local_error() itself, or
> to add the same skb_to_full_sk(skb) check in iptfs_is_too_big()?

IP-TFS has its own output path. A separate patch adds the
skb_to_full_sk(skb) check to iptfs_is_too_big():
https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/

A NULL check in xfrm_local_error() would stop the oops, but a forwarded
frame would be dropped without an ICMP error.

> [Severity: Medium]
> The commit message says that before the patch "a local sender could get
> the tunnel endpoint address". When sk (the tunnel socket) differs from
> the frame's owner, the frame now reaches this xfrm_local_error() branch
> instead of the rxpmtu one. Can it leak the same address here?
> [ ... ]
> The v4 notes list this case as unchanged, but the commit log reads as if
> the leak is closed. Could the log say that this patch only closes the
> rxpmtu side of it?

The sentence is in the paragraph about xfrm6_local_rxpmtu() and covers
only that call. The outer address in xfrm6_local_error() is pre-existing
and listed in the notes: a UDP sender with MSG_MORE through vxlan gets
it with and without this patch.

Br,
Rustam
