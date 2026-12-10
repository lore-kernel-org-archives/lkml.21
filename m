Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866469;
	b=RCWDYpC4Tx6VGr/SBrFhOBU2C6UUm72L0tS4WchBcmOyg96+2UyXf5rRPxYSIm0Z87A5
	 9HFr0J+nS6Za7vY66hkjcExgOqRI01ITahZQ26RoHRb1fDb/GpwIBVaoU+oQUhfhVGn7L
	 MZo5+P6em8T/xBekfCNAgDM7Jc9xcpUfIExaEok/q5h+f5yES5EbbmrM984tVOX+vzKxR
	 FEQ7/odIRmlHmVvDjiOCCZ6QG5yjc+FI2KzOdycU970bxnWe5KA5vvy4mUjt9uV0U5sCF
	 tloPmw+8e6BbzRT7EmtXOyfr+6TEmxzDKcYFk0yKj5MK6l2raMB1niNj+h6AtM4UQOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866469;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7QTBU1PqI/bPtDcJH0HMMZ7bWJ/tfFRujVcBalMnujA=;
	b=DkIJKqjABJSM7GBGQ+veZ9GX5fbKLX/rqc7+vx4dwq7QEz8uPINCtBpvTN4OaByD/TcW
	 TLPBBLmt007P+7IDV38+xNVEFcO6ytXl636ZJsL3WSS1mvd9PQabyi7LdSaKQyBurpVe3
	 g/RkSZiPjqFKN3EcpzAF0H+TBVVrLCDCcaYyh7Xna2TvMw6HReIHxDlGPeuL+oBYmSJYF
	 yL2LtysVm4TG14KbOw6/mIicR+nyLjl+NzE+RoDYav3Fez1I2z+9b4jtoLvMlgiFFWw7H
	 YMRxYk9X3GN/OltLJ+/k/jCUpuuJGCMP9kNC+Gz32HL2iFQ6a/aGuc/GoGdXTFCGdDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbYX1Yq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F03D606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbYX1Yq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6018E1F00936
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866468;
	bh=7QTBU1PqI/bPtDcJH0HMMZ7bWJ/tfFRujVcBalMnujA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DIbYX1Yqe/TWfm5U6XDyAXfpUsjM4eGPBZweObBuTc6Y72IGAQyRyuIuqpDVFG34O
	 q9LbDidFrFjHOb/QN8pUl6FP0CxpNfv3qUqC4gC0Sl4Rj5Tjbmenc4iokkVuJxKkyS
	 dMwTORnN70y2IqTsQbNdD3yebIyJ54kN59qO3pAlRxQ1t6K+qEioalQC2DiM2iRf08
	 MG+raQ7PZf2ep5RPHr/xStOQSXInAdi6HeNL4pZ9aaxVQUjaL32IYO0VAxriAxQDt8
	 CDO/dwrh8Eug/+XvGfYHkEPOe4zyMNLppg1rlwv/acU/Rj+Rl45keWpVsHOWX2yoed
	 fWwpNZTUhbi6g==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a574bffso247299966b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:34:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxQhwRU2yNe2GHqgHhGUs2VWVXaNUjNsW4CiL3fNbCHhCHVtg8SZK+t3KX8GvaGOwo3btiiFWHnfmQ1n8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHc4B0eopzaREh7I7PJe7cJWeFUSBsajCz1+Zj6yFw3yRzEznv
	2Gf+88P3pyfxpRvUW0bqAFU3B7HyD8mPjsaS/3t4YkN8HGarcZtr7jRT8k8uhUpy4ped7EqaxZM
	s/Hpp3nAkXPOWo6QdqP/s62ZUU8HBeD8=
X-Received: by 2002:a17:907:7291:b0:c52:53ea:2383 with SMTP id
 a640c23a62f3a-c55966e7e93mr342285066b.42.1796866467341; Wed, 09 Dec 2026
 17:34:27 -0800 (PST)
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
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
 <axjegZk9ga61L2n3@google.com> <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
 <axoA8280qlc5-gcN@google.com>
In-Reply-To: <axoA8280qlc5-gcN@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 17:34:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNh+jqk0gwUq8n=W8OE8McM-MJh-Wr1zP=Mqo+=DhttvQ@mail.gmail.com>
X-Gm-Features: Aa3M54oa3-tl6NQuDWYlQ20Jzfdju1Y04O8QVsuR-g9NEM0GmGlEZ3_uqlHwTzY
Message-ID: <CAO9r8zNh+jqk0gwUq8n=W8OE8McM-MJh-Wr1zP=Mqo+=DhttvQ@mail.gmail.com>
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

On Wed, Dec 9, 2026 at 5:33=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/09 10:19), Yosry Ahmed wrote:
> [..]
> > > Sure, I understood what you meant.  I need to think about it.
> > > Primarily the concern is that maybe a completely different
> > > sysfs path will require some SElinux, etc. policies changes,
> > > but I know nothing about that.
> > >
> > > I am not opposed to the idea.  We traditionally had everything as
> > > zram knobs, but maybe we can fork out zsmalloc-specific ones.
> >
> > My main concerns are duplicating the knobs between zswap and zram, and
> > if we somehow allow another backend in zswap again (very unlikely), a
> > zsmalloc-specific knob could be problematic.
>
> Sure, there are some benefits.  It's not off the table yet.
>
> > What if we start off putting it under zsmalloc's debugfs directory?
> > Then we can promote it to sysfs once we hash this out. WDYT?
>
> I think many embedded setups don't enable debugfs as such, so it
> likely is worse than new sysfs path.

I assume not everyone will need to tune this, at least not rightaway? :)
