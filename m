Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120925;
	b=Gd+KWia4u8JgUPS6gt/LGUPPWrJu3LgjmF86SFetWT8BxKTg4sek7BN6aiZSrrg2gCe+
	 J15avZLd8vVfHDIGfkUBfXqqdo5/T+7+NIUlFzUwxVKM4pFjETTRWRyvAvDEhuABJXsFc
	 XjeL3DOBI+84oZd/oSpMcC++mqcwe4Zzdwr+YM0LoVvn7jDxTyNExkvWkT+kBMo1XjW1G
	 S7TCQIJ7JKLIeDk0Bg3mPoU1mK6FCnwgktl9f5JJsJhWqvNpSPxGb1A9kHs61h0XmJyzi
	 MB2M7++gu4+TThxHo3W3zrJq4gh7Fjhz/vQ12WXBLhRmZCFBoFX7lvwg6xJ1XD6hrow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2WuBmBGR8qrERMJw6BUwPLqmEbUizXpp7V1pB5LP3/M=;
	b=QWh4eRftLYzQ4txCaTsCrXNHbbe2NJzHQ4hX+u5v++vpwlLYRzvLieV7YZWTvrICjveJ
	 P8OZHgGbnHtoEGg/aa9Z14ZseNkhIk/dt6UVAF6l3UBSdtKIK0qhPpjnXZgjnlLB1AfsC
	 Kkl3ttpZBFbwAU3OMv4aRVOO0dqAfQPQ/LvZl7qxTSE9lGjax0lzM+9UvIH82DyKnxOOJ
	 6ChtPr9CpTcZpXHkW1AOQI4h4M6NmY3SViCe7esir1YBNriXUFYgAYxow6JCXYDueihx4
	 SkXlIGGUgyd0Fj+HZN4mcUQcSx/u81mVp15YOsQqNp0PRdtvuDevWJ+S/ZgLJvY68Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cKRkhp6i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A9B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cKRkhp6i
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c513a854320so908666266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:28:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796120923; cv=none;
        d=google.com; s=arc-20260327;
        b=jt6Gqsdm2o6d6N/6pb6TNgVDDdIAXsF3wLZkazY/a6O6kB0ypjNnpOn5DfjFHyuXw3
         e6Zo+wAU+5jTB5vp2YbcJSotzhjBDjHfyT9hJW5QGxWDdqqI3a2iLruX+w8st7q+Hw37
         +cWMU6oce7YAjj4h4FH4Yh4x5c1WWgw1ndEKpe0WlVq8LQNkvDyOkEf9P3RgE51lhp4P
         JfsG6HOVbeWR1ZD8zCTgkVq4V/OYGi51KRx5NWYuT9jxNwI7PuaGLtRD9gkgsCZgheH2
         i0ofF8ttfbV7xkmcsv40Fd5S2O8N4Gc2nXTJo+2/wYIEXZfIx6YY2zxrHv4wa7Ay1lSW
         Vmbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2WuBmBGR8qrERMJw6BUwPLqmEbUizXpp7V1pB5LP3/M=;
        fh=wqpym5wdywHKX1k4LfSuYEIgziUVveNNjJlYs87qQ4Q=;
        b=qWc6yJJL9nXNWR+QI99TFuO0vQFBzO4Sn/UeUdohAblqtg4LEc8V1ivqJ51CJUE7xS
         issbTdmZ28z4hrD8bU6egzACOkz9R8KtAd/zmGSUSroCNUwAkCofwByDMHQJiWgZNrF7
         z72uXlC/oRxgtBaPVh+euoueHatWoB6/DKBL4sSj8qKJQeS/5Y211iWNYK4cLueuJ/jM
         UHvvNWEvzENRorLHPXPjrccHSQL+qDSNoW3YcaQINak0YlEdTIT0hChadp1CwLNK+BiD
         WVMlN26oV2b54t7HmHLShIstZ+Nzfu8J6hTOcU1wimH0gMe+8oLxkbfamMvxebFrMqva
         hMqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796120923; x=1796725723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2WuBmBGR8qrERMJw6BUwPLqmEbUizXpp7V1pB5LP3/M=;
        b=cKRkhp6igTeLlx1nRXEcfqlSFy0RMhgYxSSsd42bqBZYfztnV1cuRHbtXk8qvJftsj
         4NmQ82mxtySIp3uPqrUWrRnHFjidhTFpEi1WZak8tLXTr/TM0cEq7oNCCPFZY4poacqD
         PUMPnxeQz5krFHWLr1/8dZvDtShUEJurO34Uj+I8CuYgDmXyMicVMeUufYcvCfNp9Bl2
         XaRcVunVcSVJUVX0VpbtIxdkbwf6/FlFuzeWinDHZuZYCHpFNYMEENOTIOrQbaw1BMoI
         U89oU2w0VkCiYw2Kf3f/Yf3v/LZaEx8gBUtGGqkC9PJDXUIV2OrVzRCU4JmZC9QcsFBt
         voBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120923; x=1796725723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WuBmBGR8qrERMJw6BUwPLqmEbUizXpp7V1pB5LP3/M=;
        b=mGtL3FFmZ4/YWqbC1DGgxHiP/0Gs/VG98wWGWJqKQVocq9atoAPZrKwzmHjJkFCG7C
         tHOE7bRGN7e2XQvvv5uKoyMKsRDVQjDS2RLZu3DVEygq7LwXOCFiAV9D7X9nOu942xwW
         3WCHVvFVTrEkdGxJMFEVKeBZokR6dSXQy8aF/i292hkNafuuvkPHVmqXCvx6+oKi8dTl
         IstG0b91HJP+qdjJWmcw/ugwpa3x+WGBlwILC3YQoVCftbzqkwCVj8szD4LQYAsdlsjf
         Ki9HZ6WhRcydJNL48FBPbBThUP8IGw0oqIsqxQo5nyvJaHQYKX74KqduwvGgJmsfVIyX
         MKlg==
X-Gm-Message-State: APuU4Z+T5KOe0BHhZerX8+JTcxiLIR2lqRWKzY6iebITWE2UH3AyE1LI
	nu8MlReVg+saEWmXzHq4TMOZdzdx9NqEg8Dmr4CGhSReCfdvCmAPgAoCZrZcu76R29vfh6lfw84
	g7e/TBzHKDv3JmNnMuwtgpiJALDi5TBl/Ouj3EXuN1g==
X-Gm-Gg: AZFdTZd4hVbiMRxNFDYl5JsbsW6rtTMPjpZSir773lP/l+IPANn8XD5L51bqh3h0rvA
	SoQdNyRI9CXattXXgt4e/WNzNHrADTc9BHYd1jKTlQ7wZyuYmSooIwSDWnOgD+J+vcou5Z+NCE+
	D4CaJ3/MTyQJX7kRkmE6QfQYln+8DUSPRayJhWqYvwL/z/gFjviqAID8VJNaEEEEP3D2cYq42Fq
	45AONaEKXXeNOOF6fy9G+MGcjwzA5p5YP+pHYZ7U8uh71W6AzgzusF90REPNSGy4OmF9QaXsaji
	dMERzlZq26oiJ/xNsKRYJoYBv/Cw9Mh/pLQjJh51bG2jJlsMwFQB7qc+MKofS5cVOpodKwnLtYs
	q+/d4w2VIsRo88KkuwgCTQPm9/05R5AkzvH3JbYiGA2oInPzqibonXSBIy7kKElCNQ4Yu6A==
X-Received: by 2002:a17:906:d328:b0:c3f:153a:865f with SMTP id
 a640c23a62f3a-c513ab0350cmr2266887966b.40.1796120923575; Tue, 01 Dec 2026
 02:28:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126152458.742942-1-marco.crivellari@suse.com>
 <20261126152458.742942-3-marco.crivellari@suse.com> <61d55bd46d48bcf8ca03aa7ce517d000@kernel.org>
In-Reply-To: <61d55bd46d48bcf8ca03aa7ce517d000@kernel.org>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Tue, 1 Dec 2026 11:28:31 +0100
X-Gm-Features: Aa3M54rqkiVsquHCXolUqPV3J37gTgWfunJTZ_yQ-BUbI8KDeXBNSP6p5hihkFs
Message-ID: <CAAofZF5X2rq0ZOE2vqo+hiCB_7b90QGVp3wwB_ZJnTHoX29HdQ@mail.gmail.com>
Subject: Re: [PATCH RFC 2/3] workqueue: Offload WQ_PREFER_PERCPU work from
 isolated CPUs
To: Tejun Heo <tj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Frederic Weisbecker <frederic@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Michal Hocko <mhocko@suse.com>, Breno Leitao <leitao@debian.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Tejun,

On Fri, Nov 27, 2026 at 9:54=E2=80=AFPM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Marco.
>
> On Thu, Nov 26, 2026 at 04:24:57PM +0100, Marco Crivellari wrote:
> > Many WQ_PERCPU users don't need per-cpu execution for correctness, they
> > only want cache locality. For them, running on an isolated CPU is just
> > noise for the isolated workload.
> >
> > WQ_PREFER_PERCPU covers this case. It implies WQ_PERCPU, so by default
> > the workqueue is a regular concurrency-managed per-cpu workqueue. When =
a
> > CPU is isolated, its pwq is backed by an unbound pool running on the
> > housekeeping CPUs instead.
>
> If the need is just affinity, wouldn't an unbound workqueue with
> WQ_AFFN_CPU do? The only material difference between WQ_AFFN_CPU and a
> percpu workqueue is concurrency management, and the pwqs that get switche=
d
> to unbound pools here lose it. If concurrency management isn't needed, is
> there any point in this mechanism?

Yes, that makes sense. So maybe we can use WQ_AFFN_CPU with strict affinity=
.
Even without CM, users may prefer better locality when the CPU isn't isolat=
ed.

> > -     if (is_percpu_pool(pool)) {
> > +     if (wq->flags & WQ_PERCPU) {
> >               obtained =3D pwq->nr_active < READ_ONCE(wq->percpu_max_ac=
tive);
> >               goto out;
> >       }
>
> Why does this switch from is_percpu_pool() to testing WQ_PERCPU?
> Concurrency management is tied to the pool, isn't it?

Yes, you're right.
But i did this for another reason; maybe it would have been better to
explain it instead of the
comment I put there.

The Workqueue marked with WQ_PREFER_PERCPU is also WQ_PERCPU. If the CPU
is isolated, this workqueue is backed by an unbound pool, and
node_nr_active[] isn't
allocated there. So the "if" above wouldn't have been taken, which would ca=
ll:

    wq_node_nr_active(wq, pool->node);

Triggering the BUG_ON():

    BUG_ON(!(wq->flags & WQ_UNBOUND));

With your suggested approach, this is no longer an issue anyhow.
I will drop Patch 2 for the next version.

Many thanks for your review!

--=20

Marco Crivellari

SUSE Labs
