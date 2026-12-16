Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797464995;
	b=HeT+ytxrzpy5qIRglabbrqFyqmhL+HgOn8ULd+AsXoMg2s1mSJg1efUNyPr30B5KtBqp
	 Kzr4h2bzbMYK1lGoU7vqksFvO1dwzL30ZdNIA9eLNvN4zhkpRGvyEHsCeYkWvcXCT3vYr
	 56emUOOrPn84Bk6KfH301xWS6rMpizHvXSrF7qpAh3tjXQQZHgeB+kLlJOIO3Z6gGCRNc
	 lpWzXwl+cwVm9/rkR2A1A0JDznoeCPirfrcxopTl5UjVRJKN5itZtAPfAQR/z5vncJMYF
	 C8SvGL5a4i/ZN+9s+ki07a0augWEds2j74MdqMXbXxhJx6K9JHPlBZv59osRBomyiXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
	b=n7b1htQWCNzI+5UqKoQ7CnEo5EfdGPzs7Odn829gnRB9HBqZ0tTyAP3/ioYZpLwuaQgP
	 Qu3HYyH90xQibhFNrBsxJtUB8ZX6nU+lQ15W2uvYjaqo/svNGUPPnll/KoKcNCkyAGqN3
	 qmiwoN5772S9VV+CDFcvTRsvspkOQU5vAkIZnIW+NayYUMORCRV9lWewTTg8foljDDCff
	 UrTKorpFaUfIjsHaTawEn93OMoFQAj8HsTS7YAynOnDocIUmmCgiNW9OD/Wm4kjJN9Q+H
	 hGfrigDh+IzJOo4kCYYI0Y/r6VMx3PU8iKkHDhmSwnFyfmwQNrarRw+75nFBLiBnkzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=WytLGWOy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D19F606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D19F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=WytLGWOy
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-68081eb31cfso135065d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797464994; cv=none;
        d=google.com; s=arc-20260327;
        b=SxAX6GrLy38mLDI1xQx0T/B1Vste78wDqi0J9WqRz0ZTqn1pDc1itVDbnAZghe4TLE
         cD4Y8FZi/9rU3FYZcPlX1+WgxZ3pOWAUesJ2hTOgJf3EE00YHCp2z4g/LsvQfZTBz+xX
         X4Gj4wS/gUfzhZ1/KvuCeddpqlkUvjd9xLBuM9ERhkkHa2E9WsujGLf7vJf9e9CXEIQ9
         xTeFlAdk1XiIZdjxLgqeRUcV8/c+rPUiJr3srFHFYsCbM5SXK1Ip+5jLYOzJ4W/nAEAx
         bvADO8AS7LDEqkIdWggDWaXZ+G35zz5kPmWhVtyXD9tNC6wQgt0YYQi0Z36p8GhPMPI6
         FLbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        fh=C5UAv+jcB3Re4XDFONOFdUqEZ+HIC05yHfn7Cdw8lLc=;
        b=TH6PeYjajrGA2pbNvEccJqAcwI0vPNCYe5WeRjnbeAgD6rdMN8o0Ez7HN3HQr08L2q
         rccVM/JtaSS5WHsqT+/H7iQRMqyEdoVUhMkieep2LzTuCYuA2Ef4KpSm131H4keWpEWx
         HsBtmjZ2kDRVQodoNr1naTMkei6+OItlGUUEF79DoWO1wSEOYAIj0Zyk/qnX0YbOGzRg
         STROCXZgfNP/MonvHqDFC7b8Vn/F7ikc2Tci8l2BRwSyVSDFaTCZlW+TpG+XfDG1Jtmx
         w4vAoQgrHgMIhgW1NPTXy+Rn37ko7nok37+LbJksdNhHyvtyuOWJaMvRIUoCGjrUhzWF
         1FXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1797464994; x=1798069794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        b=WytLGWOyEUNqPkvFjzgQZ7oBjwVUAR9ziHiTULuwIXcmPlwQ20k8a7/paB3CxdM886
         m8eVTbKiAhSp7TagWPSqyca8R/+LWoznYzl7437KhmiZ/lAMkd+3W0WGL0DAS2x7CNIx
         yj152Augtb7h1jFhT0+DXl0AAUVdOpvkFX5CmOaAHc0bcMoLL9X5WzWu4U5G5Uv56uHV
         /WOpuCiea7GyPGPQ4K9bs5BLeAR3IUX5cOCq95MW41USBpGnw34n1bsqYbTLzOAz6OUW
         SYC1+75+jU7fXIEYl9ObCwfyNmmuaZCp889uIgf333XVwxcPcIFaski9GX8YU02hW0Ot
         X7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464994; x=1798069794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        b=XZGfyp8XsTDtE8lvVIm+Cg/OMRfVgC7+kiW4yb2a/1HQN8NNWIwoOz8zZ8fhQqpQh9
         yXe76997J+1kTsCymBHXV+9JQW3c+oYzPlXqmfyL8LRtQ4LDdxYpcRxvzzYkzbWBVVdy
         gOkbiYGMuaPcnuXhefNlm7X1nOGHghu7wD3JV6QvZwkOVcpkMSdWJsfGX4TR61Nxjj2k
         1n89h5VUXcasaL+HY4ZGJl9t8UEqZvNUl6ftEgGy296ZdfWYB+PRmh8XzwT09kxJop0Q
         /uQfg2CwQaRm1kBvwq0/8N8nv3kymPgnhtMfamCRn3KQSNULj6YEwQ1knHwN+e8MQufj
         Bfcw==
X-Forwarded-Encrypted: i=1; AL+hErEe7PeereHd5RM1zJDVEQBP5RiFFLOZ0OEEBAv8m0S2GvmwJab6MnaSKAlhmDzMzr5GQz8QwiGmK+S2vkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6z5JYrnBN6RzF7LS/F1nlf05RLXMxD+HkOSY8Oom7A8UwpPYn
	dTe+h2rhSEmvL9Ym/OiBuBWAmghUMgcSQ3Vu4iry9SeLcVGz2/FC22fR5w6aMbh5DGdaHF9O9FI
	9obb3f69Z12H7dcYlqvwrDVQhTv0h2V2qfHFJ0iK5PA==
X-Gm-Gg: AZFdTZf7Agk2KQNjOZ+zL/lf6WeEhctW7jgX1bcnQ2WqUWapMlNxEzEND6qucTqj4wq
	NE7mFLgWH2mpIpay+6ZN69IqSiDedpZpyjz1dMZwxtj3pf7/0dLuq6yDt46rLRaGnvzfv0lyny2
	kMRZCIDxWUE+upk9TC1Pm91uM1SjIdLJoA7fPU42VqAt4wam7bgLItJCwdaALxlCdZJ6uwstLoV
	Vr574X/0+g+nBkfK+u0V8dodIpMJKvj661PMnJ3QrTp7iFpvld7GdoQGJYD368ePYU0a0Y8K877
	RUsE1oGuPzt9cGEi1/9Got7J/3Wse5UhpeIxx9W+nfbRe6J9e7KivPWj68oRbQM1q1CxPsVst4/
	DmTnV9aQ+BXOkZybXVUFsS6veH3r64qh731wqOeX8diqyOK3VFjyY1kh3CRnWrZ/LnIK3wH8nC7
	77mQLRwbWwD4tFdw==
X-Received: by 2002:a05:690e:1686:b0:680:a710:b0f1 with SMTP id
 956f58d0204a3-680bd5ac871mr46915d50.55.1797464994516; Wed, 16 Dec 2026
 15:49:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
 <axjS0mZGabl_AzvD@google.com> <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
 <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
In-Reply-To: <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Wed, 16 Dec 2026 16:49:42 -0700
X-Gm-Features: Aa3M54qrqItQrh_Dd25VF1jkLvFmr24HYyamc8FSaggAziVGJatU4JC1WI2RD4Q
Message-ID: <CAAv61uR3OxFGyEkLMV7dhc6YNU9HVktS=+Snm2Au-Qsd2E7-yw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:32=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
>
> On Wed, Dec 9, 2026 at 7:52=E2=80=AFAM Kalash Nainwal <kalash@nexthop.ai>=
 wrote:
> >
> > On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google=
.com> wrote:
> > >
> > > On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > > > compute_score() scores a listener bound to a device higher than an
> > > > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() ret=
urn
> > > > the SO_REUSEPORT pick of the first socket that beats the current be=
st
> > >
> > > This has been raised multiple times, and I have local
> > > patches to address this and related issues more cleanly,
> > > so let me post that.
> > >
> >
> > Thanks Kuniyuki, I am fine with that. Could you please add me to your
> > patch threads so that I can locally test your patches in our local envi=
ronment?
>
> Sorry, I noticed that I forgot to CC you just after sending the series.
>
> Please check this.
> https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com=
/T/#t

Thanks! This patch fixes the issue for me and my testcases are passing
with this.
I will keep an eye on when this gets merged.

-Kalash
