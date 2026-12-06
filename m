Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598644;
	b=HNyaKqf2Bggzf79CR5+kyNQn61J8NDwIw1ODpmBDe6x7lVp0nW82cPDFblQJBzOMatG7
	 nZAYP9qZ3SztnTDSypb3vqxsN+aUe/I2lUpp5NkNrjdopVQk+2kbQyVo5RuA1kmHAs1yZ
	 2SiVNMZISjuUZpeKqh6C79XgvCKhjjYANhjvS+i75bfBdrfowXG5JZSjrLv0K1tsD7tOy
	 61s0KL3GVp/vKwB2saVabo6QdDgFRAxEtbEpcQ8+e+E0AUAPTCxTlDiTFms+L7H0zCJQV
	 UgzmZAplklwFYrCpcghsW2ATJXyjU9XbJt3VStI9r3KenTlY+QFaEz/oJw5PwSM7BXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=;
	b=hU4vkYGIrB5MCDcTUomLZZ+Cj5BN+o1YCrATe00AioGRHFyLUFAkwlObuFmQrK2rt4IK
	 FS/97hbB0V8fIKMETVlhgvjOQy9L7vEs44ld7VOJ3oMDJ0xO2x33kP7u5HMTf2wN8iwK8
	 pkNgqYECWPnGYWx1hV1qDonJtT4cnv9T9ME/ts7FQ7q/JEm+O1tebqsDpKibNcSAJCV85
	 MK18VzaO9SyxaZrOvKbe6QI6sfVHT6S8JfdyCIGtuedaX/t9bjS5UUZGPu/Se+iO7VglQ
	 yeV4uyahpWtwnHzmFHoipHdKgbGA1218aAfBUTN5xLYDRmQmwQ0xJsIbKMBval/1m0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BNbfifNr;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7106606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7106606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BNbfifNr
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbe8f1fe67so18924115e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796598642; x=1797203442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=;
        b=BNbfifNrG21BYXWkIkxQnYwF1T9R/ief4xo7yUSV/Mb1nDnVEFDhdi1UnGFCezL0RQ
         t5b7ci1wFOiSCOBycrxiUmqpUgS/T/uYA9NeITDIeB7mkITBE+IXtGLE1lBEu5ELq1ov
         2WNhK7i5wYhox6NPUjUSc11WC5azjWPyWytTdA2a2KlbTkkhzuuUAyWBO8tsfWflb306
         ILktc9kg9GVvEYs21uanwF0bwh0XhMUbj12CG3npYooJWZhEMzFxOVHkzlWeOIwqyKXb
         8FawiCci+7yxEKlEHW5/xkc6n/Ongibt9Q3+oNIKIbUEEENcUb0kfdna5SwsCy4qqxfM
         2xsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598642; x=1797203442;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=;
        b=tAbQxFd6YMLuSGYWW2KQOO+8NzFQNO4Lak3LO81VKw6biGr1CbZiYTNulJYh9cqP1t
         RApSPJ+7BQhQ6lunGgzrLri8ZnhRk7BMNUdKmA+oW9IZ/kCdjw2oEhHpn3Vc63tgTDQG
         UMr1ec2aukg2GKVr77S+4Lt2IBRPGCSApeHH+VEC6XSvbvld5z/vZbBBdtkKV11/EW5U
         8ElT6fXqX47LlC27Qq/Xg/aaYMicXMUIEFz2UY1qzT0T7wjUcCzHfWtfD4AJc3XMIXQV
         kxrX2kc+/Dl46zK0m2Pz3TrCF9adJ2BGENKdXhUhwiWMaX97+GWG226ZZPyaU4Zvj7cP
         4ygw==
X-Forwarded-Encrypted: i=1; AL+hErF2LS7AlgpewG8E1+WLwCqa22x+Q21mWBTELbtKjQ0ltNPgRr8Mi070gFwcXR/Kec8U7ReId/svmCvDNSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LJ6JDKLT09jl21hI+cY5G0BIR79JSjrDtHGvPcZjLI4SeJASo
	M3vxYct4eqCG8j6X9Eui/rWZoyFfUUezlIzhhvZsbGGDHfooF6WMQ/5dGV965wXYf/jArejus3W
	3OWWjavEXVLrgYvOXkg==
X-Received: from wmmi24.prod.google.com ([2002:a05:600c:4018:b0:4a1:f37f:7f0b])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1f92:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bbeb850f9cmr182105955e9.10.1796598642131;
 Sun, 06 Dec 2026 15:10:42 -0800 (PST)
Date: Sun, 06 Dec 2026 23:10:41 +0000
In-Reply-To: <CAPTztWao+-mqpXtYBav=OO+6xf3-E7SgNpGar9bxeAsw2_Yo8Q@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <CAPTztWao+-mqpXtYBav=OO+6xf3-E7SgNpGar9bxeAsw2_Yo8Q@mail.gmail.com>
Message-ID: <9huzy0a29f9q.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Frank van der Linden <fvdl@google.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Frank van der Linden <fvdl@google.com> writes:

> On Thu, Dec 3, 2026 at 9:58=E2=80=AFAM <tarunsahu@google.com> wrote:
>>
>>
>> Hi all,
>>
>> I would like to start a discussion on whether migration of movable
>> memory to CMA area support is useful for others or not.
>> Under high memory pressure, unmovable kernel allocations can trigger
>> OOMs even though the CMA area has plenty of free memory. A C
>> reproducer and a QEMU runner script are included at the bottom (Credit
>> goes to AI).

...Skipped

>>
>
> This is a known issue - I sent an RFC patch last year that aims to fix
> this: https://lkml.org/lkml/2025/9/15/1735
>
Thanks for sharing, I will go through this and respond in sometime.

> My version was aimed to a specific scenario. Rik played around with it
> a bit, making it more generic, but I think things died down a bit
> after that. Or Rik decided to go a different route, my memory isn't
> quite clear. Maybe Rik can chime in here.
>
> If there's still interest in doing this, happy to help out.
>
Sure, I will come back. Thanks again for sharing.
~Tarun

> - Frank
