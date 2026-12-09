Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840367;
	b=TUzN48i05+ZuGG6NJYgpOwC+RUktQowrn4CdbiS2Dfeuh9ExmZGXT+JkrNjAjUkF3sYg
	 cWIxajiZ0sgtI3GzTvlo2tjATn5oD8YB1wbp53UYo1LoGJpA96SWxO57+vXztG70LwmRt
	 EkpzU/nch9ZYBM9RtGXBWv8SUhsn4XDQp/ffDHGPrdbFxlHEst5IzbMw25pnQxsetwMF1
	 JtZCR4w6N3ThHFxuUcxlYSRjELQVlYNsMEALJVcmMhNRLEp4wjWHJ8FqAl6s6ulH2Obbo
	 Ed0S0lfkO/2EMCVujipMAh1e28D6UJtE6UXSDZ2b7Yq9bAJ9WFYDy0oEMkOpjJinKCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840367;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aeyDVh0sxCbrlUOvsaAIvb16bZYxEqL1825xmxXycgA=;
	b=nKumN+bISdXCtjZZNhPAKZTQa7VZrVyP3VU0qZ5TiAih+qaFg7wAriFvo131tTQdrqD6
	 oN0Cfi1ec8WD5xkjB5yppCxAKIbvPP3NBmksP8Rszww/Gw3k1kv+L+DjM8yBWE67dqVJb
	 wgO9hA7cqXYp1qnITfSnEBxl+haUq/GKyMXCbPn9gYghbvXY/amfmVQZ219zEwUJG5TQm
	 79jMUCw3Z16awyV/uBnPhchZvZYJKeX5tBthenI6pXGXMyzS3xumJoyHh6P78sYwfFvKP
	 txZRevHSY3UL6tlOenAUW1GK2OgJgp4Uu+eFwmHd7SFQ+MMJsH1sjJvSuGWtEmfTVJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fpndk8jc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75928606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fpndk8jc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51A1B1F00936
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840367;
	bh=aeyDVh0sxCbrlUOvsaAIvb16bZYxEqL1825xmxXycgA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Fpndk8jcFVfq0oRq0UXvCVzle5c0M+bn+GZfB14No+v0eagOi9wT6ecWNRCvVmWY+
	 TNSQRNseVjJNjvCEYcqLvgwpYLZjHkTah970D1Xp46UiF35c9eWHGKnpzLFMSb+CQw
	 ek1vwsEYvLQv/li6NqwDQKQXwZfk/U7vBp3QB8fMuVIFDpW8qzqeUoNUoSPEPZJqmi
	 iDOr0OTVPO+V/SvSwgNgj5F7BO16fW5cgYu7Ybxm7Gwo8rn9+lzFFWhNhI12iJ80cQ
	 7MrRjRZQKsXfNBTwP9ORDSbuNqdC+fGXSCKIGB+ZnbnoASKJHjoaEiuhsk9aldKb8m
	 8VEhIY33JVVMA==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a574bffso191172966b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:19:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEY6w3KpGDTsZc3fxv13UjJNhuebs1egIOy8Z/awZ50IShFARkTQ4NIjTP3o+Ij+be+j/lpQqrDIeMVRZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkSrc5p2KuEkYK+E3IGUBtZEuKj7RnnZnv4ra+8rvIh82jT+wl
	flwVHkRcw+Rvrg4VCT1x8SB+jV3LuDQwFaQ+uHbPr/hofQrV8z/L1BA2xTj2pvuW1BxBLcth4+P
	jocLiXrM+P5PWY/Mo07Ng7txIya9JVxg=
X-Received: by 2002:a17:907:3da3:b0:c31:fb29:a137 with SMTP id
 a640c23a62f3a-c55965f282fmr272460066b.21.1796840366333; Wed, 09 Dec 2026
 10:19:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com> <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com> <axjegZk9ga61L2n3@google.com>
In-Reply-To: <axjegZk9ga61L2n3@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 10:19:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
X-Gm-Features: Aa3M54oOMAWbFuWNMpcwYS1O_nAEIFxXWopRMxGZygfr8C2_PZ8q_KytLY5xDxI
Message-ID: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred compaction
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:58=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/08 20:30), Yosry Ahmed wrote:
> > On Tue, Dec 8, 2026 at 6:03=E2=80=AFPM Sergey Senozhatsky
> > <senozhatsky@chromium.org> wrote:
> > >
> > > On (26/12/08 22:47), Yosry Ahmed wrote:
> > > > On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > > > > This is a follow-up to Chris's shrinker removal patch [1] and Bar=
ry's
> > > > > Pixel 6 fragmentation numbers [2].
> > > > >
> > > > > Removing the shrinker avoids mid-swap compaction stalls, but with=
out
> > > > > any automatic compaction we risk regressing memory footprint on s=
ystems
> > > > > that do not run a userspace compaction daemon, and on systems tha=
t do
> > > > > proactive swap-out without hitting memory pressure (no shrinker
> > > > > triggers).
> > > > >
> > > > > Replace shrinker callbacks (now removed) with deferred threshold-=
based
> > > > > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > > > > configure or disable it).
> > > >
> > > > It's unfortunate that we don't have sysfs knobs for zsmalloc to set=
 this
> > > > tunable there instead of doing it in zram/zswap.
> > >
> > > Yeah I also agree that zswap should have sysfs knobs, just like
> > > zram does :)
> >
> > Zswap already has sysfs knobs. I was talking about zsmalloc. If
> > zsmalloc has a sysfs knob for the compaction threshold then we don't
> > need to have sysfs knobs in zram (and potentially zswap), right?
>
> Sure, I understood what you meant.  I need to think about it.
> Primarily the concern is that maybe a completely different
> sysfs path will require some SElinux, etc. policies changes,
> but I know nothing about that.
>
> I am not opposed to the idea.  We traditionally had everything as
> zram knobs, but maybe we can fork out zsmalloc-specific ones.

My main concerns are duplicating the knobs between zswap and zram, and
if we somehow allow another backend in zswap again (very unlikely), a
zsmalloc-specific knob could be problematic.

What if we start off putting it under zsmalloc's debugfs directory?
Then we can promote it to sysfs once we hash this out. WDYT?
