Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738760;
	b=m2zp6tqOMnXrilRZD4/iX06zJM60A1SMe88Z3cI6Q9RvV6i4E9P89aL6K0xPm0R9TXEM
	 ETsXP2Se2DG5iXqYCMA19jVeD10X5hvKXPN6qrz0yZKbIK9HtGa/NAqzqhHCK7uPpS8JS
	 Y/anotfEG0gKiuldXTvVZh9zeVpqESNakz05ZNrBtaGEfQxy1N1FJFvlZi/avHE9iOoVB
	 kaZhAiFOx802YTSlyV4vKFlp3mB2qAmsPqU3uyxmAqNhmcLU/Ehp8diG8wYXI0egG2K7S
	 a6Q8Cdw8o62Mizl4GffSiqVEGkink3x6ecZ9DvXxTikELVnvdfUhL4VKaelS3WT4Epg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=H8G/8nq5XcenVQkR64Sw6E08habeypU8KCYWni3HG7Q=;
	b=ds3OAzHxYkT65WuF0hzvHbaqZ6vNlvyGIobTHDpd/kr5HkZcROul/3B9Ndb69q9Bn/0N
	 kGpmRO8vYSSSlBE7cX9zH+p6zd0aUGJbYLKjBl2CedhSnhDFYko5SLsLMllYcAze9MlM6
	 XUUm0vw1GLnhYvh/Pwkm4MuuF7k1oV5tejTK0WY0tpYP8xqmKO9vNo1U81VSrpRk4C1YC
	 P/w5iXPxn1VP3Z+lP5LHjzBGHsc6GvsTPBEG3bdSibpAlwMy/JNSsPRLvJ90qQm3S0FNP
	 4/IPp9XIRxVINUJ6wmaFboHR1TebcyGPXbwta8fQ9f6Tz7M3ByjIZkKVHwMt3WVqnbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjG0Gm+M;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327C7606A684
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327C7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjG0Gm+M
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0458cc9easo46093715ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738759; x=1797343559; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H8G/8nq5XcenVQkR64Sw6E08habeypU8KCYWni3HG7Q=;
        b=wjG0Gm+MOsvowoUv2I9Wjc3+AkdG1Q1R7vFd5n3mmgjFvVhx1iPY9NWWy6wR2S8QRb
         jqfmySX4Bvscf84vC6IuTHZhk/v4mTbHlLLIqTG/ZVSRF8uZfMx9RfZ2Ebd8bZRRB/aS
         J1DKLrsK6VjgtbIRJ6TEGdIZHTKbx25GOQHlYCumRxELW4ltOFNiPO3PuYLXM8g0o4Ap
         m7brf7Mew60NxHqOiP/iWZOLk1D11+UAwt8vPzP0HVa4FOs0ZLdW7T0eZk2RukrBNFdV
         nn9G5LzCYaGCIbt3M9SHCu868gpoCqDvsM7SfqgrFc3rY6ljZNQPoHFBpmjtVNSS6lc8
         IpGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738759; x=1797343559;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H8G/8nq5XcenVQkR64Sw6E08habeypU8KCYWni3HG7Q=;
        b=EHlMpPBksXw+yezREnnydt8YBQretIB8LcpTDCzp+xhVVUwKOtkyncH/7rwaUq6mby
         1U/ABkRIgUwz7bOyxy15HxtPzSfftAgWsM+gb1wvVtiouy+J2QwUUuZZpqXQeGGIahXh
         g48T/ZmmEcCwWZNGdQTVROhxcbjT2cyrvMKmPQjrgTQfKPr5+iuZtwMHZOJMhmRJzLfy
         iBxAWB4rreahJ+nQTHpOY13H4EEZLiAkI7ccuD/iLUBdKq4dhpvIj0f/b9fkXkKGPpY8
         YHFoakoaJBcU9h7qF44x6dTj5hs7QCJD/lcXsbYVLC8HfIG2jK2OheG+54ZQDuZgUYz7
         C/Ow==
X-Forwarded-Encrypted: i=1; AL+hErFGcCkiZY8DGE+cDkVUMUZ5znHPQv9dryPl7dj4ajfUWlguyMlOCls8uLLnL0s01J+1483jURCQ5KGrLQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVBt0QiCfSgu8enrzT5hoWdeYJSz/hV2ZifTh9tol2eQVZXOBO
	dKcQ5h5fczCCpslTO+Q3EuRD3uTfPg/UAFU8Jl7g9VonSYH5STQbJwmx
X-Gm-Gg: AZFdTZc6E8WKwEozq6KyK6ryaTnORY16eVHCR2OBAjFb8LbXFAX6R8oX1S2YPeo+ikp
	qqF5amlbfDu6zThMAnOe7vOhVsUf8ycG4U0W7ZFzusVw5Ece/5lGlNhoCBzlp5d5/iJ8H1/vS1t
	Kgp7fbVpphNwKsSUsq0lHQVDQ8g3HgYMjMVbAXEx1Q7k/rVEeGhp0YSGerQoO7B18Mzg3pkKdKN
	clRFUn/L22v9iMj5r6PJ10wFfCSjdzcEMS1uLqEJl1GajaU7lUNiSOr/yaG14Aoo4Jsr67m2IOb
	4eV6Vsrqj5hewX9SL2wy3PAjAmOKuYHpk9VmHNJ0vJpNHSVDT6674TlxJQUadx6IatVkYQJRKMK
	CgIemdTowOoDjkIfalvoRfrCW/k2K5aSnfGp0bNDp4AFbM2Mr/UOODdUOAwta5OgUMimsPiDaJS
	gODL7/th1vDIZi1RcBIdLbLvQBv0UDQMdKBcZRS5LUBn2s1Q0VpBEaRLMy5vjRDQ6AMXqFFVyrY
	cYq/UTxdJK42KH2q9jygWl4CQ9iDcuX7KpvYptYYYnH4XQc6+dmokoLcbjIz3v/QYviJLWAtX4N
	xQ+XY7m+fvRPzvH5eqfM6AAWt0hoHMXWWQIBVV09j10f7DvGI80GbsSjpQuV
X-Received: by 2002:a17:903:324d:b0:2e2:dd98:59e8 with SMTP id d9443c01a7336-2f1b9eb4cd3mr129535905ad.3.1796738759290;
        Tue, 08 Dec 2026 06:05:59 -0800 (PST)
Received: from gmail.com ([220.85.166.190])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e842sm71303605ad.4.2026.12.08.06.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:05:58 -0800 (PST)
Date: Tue, 8 Dec 2026 23:05:54 +0900
From: Youngjun Park <her0gyugyu@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <youngjun.park@lge.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap
 priority
Message-ID: <axgOwnOPFp1GHCCB@gmail.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-2-youngjun.park@lge.com>
 <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>

On Tue, Dec 08, 2026 at 04:25:48PM +0800, Barry Song wrote:
> On Wed, Dec 2, 2026 at 4:48 PM Youngjun Park <youngjun.park@lge.com> wrote:
[...]
> > +static inline short swap_tier(struct swap_info_struct *si)
> > +{
> > +       return si->prio;
> > +}
>
> I'm having a hard time understanding why a priority is a tier and
> a tier is a priority. Treating the two as interchangeable seems
> rather counterintuitive to me.
>

Hi Barry! Thanks for the review.

Up to v10, a tier was defined through a sysfs interface. Here the
helper simply says that a tier is the set of swap devices with the
same priority.

As I have defined it, a tier is one group of swap devices with the
same service speed. Devices in a tier are used round-robin(possibly changed when we introduce interface)
, and ordering exists only between tiers. A swap priority already works
this way, so each priority is a tier.

If it still feels counterintuitive, could you point me to which part?

> Would it be possible to drop the tier abstraction entirely from
> the code for now? We could simply have something like:
[...]
> This would make the code more intuitive. We can always introduce
> a proper tier abstraction later when there is a concrete need for
> one.

After working on the swap tier concept through v10, I settled on
defining a tier by the priority itself. I think this also lines up
with the per-priority allocation queue from Kairui and Lian.

My use case would still work without the tier abstraction. But I have
been proposing it as a use case of swap tiers all along, and I think
the current proposal fits it well.

What do you think?

Thanks,
Youngjun
