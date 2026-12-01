Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130868;
	b=MyX2QKF7PMdQ0FLf0lD4Vxdc0iETqpBhK8KsezCld7kLyu4EF9KdK8er9aF6VRf4BIIA
	 FbpZwiYb033ZKqfbcurJE8YwBc8GHgdPSpx36I/KLfYN3h+8O+eQi33UVGh19JAj0PtZY
	 jzr2SwofcgWeEYwxo97yZYLLqATy6x4X0UdZoXPVsAhHk0IBDibD6BnMw2p3kNbDjEeo+
	 aBcsK5wJa6PIO9+vrvKDq9KDz8vp/cqSn8KgDWL+eQDDf/+94trbMlVjRp2A+z/BbzFot
	 Qt6WhzPmwuqxdDJvogLZHfbpVcmwbuL4ooxs6hwaLWXbRYZ7hbazbZvTe/9Y1aT7Xig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130868;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=38BfFgAyLUVP+xAiZQa9Qe90D6VwH0OFfNEJcsNDU/8=;
	b=oJcQdIryX5R5ziMfI1LZELIYWqahEBWIcZ5w7doDW6324PXuIRmCBLZPjHXFICMb+pRC
	 4rBTlT59PeFzS3U5Gdg6k4VAkzdyrOSxITMMhBHhzEV+IUDKndjX9xs21EP2ZN9yf+kVb
	 WAoHi6+H2HQCPRlHZrSEesyCGNpQj+60J8JVvxfvQyVRaViUvzVJsR1QIbz2HB8irhMIe
	 bBZJIIXAHImzuJHhdhPW+z49x57OWqfJiVxmJ8oAOBp/YkxE1r0lfElqQxMO10A6wKpaS
	 WfNhz0Y3EGwdSGY5+6S+2ijsErn/H8ufFTGUxKoGZC5A8MdxmMEt7Ed63UeoQaTzOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlNVzbe6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C138D606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlNVzbe6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729931F00926
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130868;
	bh=38BfFgAyLUVP+xAiZQa9Qe90D6VwH0OFfNEJcsNDU/8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dlNVzbe67H/ZmfyvVczBrGERCUl206mG2HJ5RzB1Y+fm53HOjM6aw1Qy/hVpspGmU
	 a6kZLMquQpAJMDrajRiXyZFrFULYOSHeVZzTXIwdMdb1Dl0isSKbijde8XBEwiv1zP
	 mwu0sn8QdupZKcBV1kKzfov+VFOKn7CGxHIDKp6AYOPCfX7oS9uYv8ZvXtagRPi/ko
	 LvexX1wV+JOPis9hR5+1QRlRVXSWFzUPnpBixztK8zzk6CotLeQh7Qx2TpDHV36Fca
	 z1lzbx3jfJkVjYdr1/JP3k638AcZAsgt01q+JYIa+o8LXromchmGsjGIC7OltsMU/B
	 wo6+GzCrxE/4w==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1759705966b.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:14:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFpkQv1eejxxxrajCHD6zbvDAWk4LSZFqusUkixGQXGsNIwmk4UoJf5O/ZjccWHK8ZJpmA5F53wu5fV14M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zkYYsA20Mytbwc++PXBg0pOFji85pLswXE9CCQ3m5GlDgepG/
	UHTLyZpSyD5ZB7AhQPD5uK/JRKBPza3a2ZjnOR2JPnKHCpD1lfTyNEdFFhebDP3wd2XzgBf86Fi
	mB5t2fOq0yy7Uj6c2IpfPAJnAbDKW4p8=
X-Received: by 2002:a17:907:c07:b0:c50:c04d:cbb3 with SMTP id
 a640c23a62f3a-c516adc890cmr2415728166b.0.1796130867342; Tue, 01 Dec 2026
 05:14:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=OUt4=wqDLiPvYuiTnkpuZYnszkuNQScNR93hHhVPRRGA@mail.gmail.com>
 <CAO9r8zMMGem-LTJQseT5xSSBjfr3UX2gzG_ftpw6+KF8m9v5yw@mail.gmail.com>
 <CAO9r8zOY1E7gCYnJZAfKvyHcbj8e2WVuXMqsaPGPsKR4-9itsg@mail.gmail.com>
 <18e53459a8013078.3137322e32332e3235332e313736.12c7b6.0000sendgmr@google.com>
 <avVVRYkIAQnLC_Yu@google.com> <18e8fb5c1c4d127f.3137322e32332e3235332e313736.289d37.0000sendgmr@google.com>
 <CAO9r8zOtL4t5pwQOE=SAWeg=k2TkhtNXgV6CJJGNTwuTebKpBQ@mail.gmail.com>
 <18e8fc17375582a2.3137322e32332e3235332e313736.2a6db6.0000sendgmr@google.com>
 <av0L2-OtxcWpQ09m@google.com> <18e9058097a70f62.3137322e32332e3235332e313736.3e9981.0000sendgmr@google.com>
 <aw5X4jq174p6GMti@google.com>
In-Reply-To: <aw5X4jq174p6GMti@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 05:14:12 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOz+fzXJjh-P4oE9oQxgFv2HENn1H05Cj=BOFpyGqoDDQ@mail.gmail.com>
X-Gm-Features: Aa3M54pambJzj9DwVr1qLkccJSmJ3kV19_8nSOnak31H9I7ccWB11o1Z8brLGq8
Message-ID: <CAO9r8zOz+fzXJjh-P4oE9oQxgFv2HENn1H05Cj=BOFpyGqoDDQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: zsmalloc: make shrinker compaction budget-aware
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Chris Wiseman <chriswiseman@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:17=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/11/18 03:19), Chris Wiseman wrote:
> > On Wed, Nov 18, 2026 at 11:25 AM Sergey Senozhatsky <senozhatsky@chromi=
um.org> wrote:
> > > On (26/11/18 00:27), Chris Wiseman wrote:
> > > > Nhat / Johannes / Sergey - good with a 2-patch series that just rem=
oves
> > > > the zsmalloc shrinker and adds the unlocked zs_can_compact() pre-ch=
eck
> > > > for manual zram compaction?
> > >
> > > If there is no shrinker now then does unlocked zs_can_compact() matte=
r
> > > that much?  I assume zs_can_compact() is now called only from externa=
l
> > > code, so it's not expected to be executed nearly as often as before, =
or
> > > is there some other reason to make it unlocked?
> >
> > Ha, fair enough - started this whole thread trying to shave 70 us off
> > the shrinker and somehow talked ourselves into deleting the whole thing=
.
> > Definitely not worth adding lockless reads just for the occasional
> > manual zram compact.
> >
> > Happy to drop the pre-check and just send a single patch removing the
> > zsmalloc shrinker once Nhat and Johannes are good with it.
>
> Nhat, Yosry, are you fine with zsmalloc shrinker removal?
> If so, let's land it.

Chris's data shows that the shrinker doesn't help save memory because
zswap tends to fill the freed slots anyway, and it actually hurts page
fault latency. So yes, I am fine with removing it.
