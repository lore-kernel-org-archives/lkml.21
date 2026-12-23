Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033760;
	b=OFJrsk263Dqu3VaWSGfBU1erFHuhDhvmZ7YevYe3OKnYFkOaWCLxlbwG3WxYCNtoUinn
	 VtfGXKlVdtq2vl715OZ1ZfSX+y7mteYuIIz/QXhaEbXxsYFSFL1wVeCR9imRk6o9AkAjv
	 3gvF/0jJhi0/hA2Fg2/uK0dSd6DA+DYCUnRlS+xB4uZArShFivAc0sE09kQJwGGzEffm6
	 Nz7rC+JrrR2IUt3oamPiBxPbpbi3T9M9VaH4wUkp5v9qrhMvpl/63yXY7v+rRufYWZEeW
	 FfmYJX4LG6KWYqWvnfiZedVqxAI9NYkSAfaLJ8GqaRlvtes0x8b4ho463kOFfhXvtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VsR7q7Fmuzphs1oe3AWY8vRAwI62Qgs8qzqtSprS3Pw=;
	b=hPC4GPhvEQ4iL3wYKdKrhh2+S4ipwYS3KsIuatE34/ggHXkH+7m7Nz3d4zaGBJ1N34Nc
	 0Brmjs6QJKlwRdYW2yOZKFdFW+V/jTYwxQgUPSPDaH0HEJU67Q1laYmARMMjku94tAKQn
	 KiCyYHq6LgnT3G7sDohKqoYAUAw76vXSTffUaLogRFp23OYTZkPQ1XmQ8LyXUVWDiBwsL
	 CGrtTHrLZ7/9AJazBjJWc7+Ubbh9HZQ3za9Wm32BChxmujjyIXyWx8RCSDCjs40/spBbg
	 QsVKxb/mueX0v0SVsjn03mCU7iTvHj3Ec4PPU9CfDVdB5CGz8qwOrlyo/3QCEQcbgPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=snIX944x;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FEC606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=snIX944x
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1715392f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798033758; x=1798638558; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VsR7q7Fmuzphs1oe3AWY8vRAwI62Qgs8qzqtSprS3Pw=;
        b=snIX944xvcT+pBwGrtKqcm+kBW1haae2zr14YR38RzOMCkbp8bBcQztic3fgS6UxE7
         G8gRw4uKptjNFMqApuLcZZK4GuxNPF0eVQBfxkLg9Di3HkC7hS960dhgSyLATAVoqRwy
         VfYKSvEdKOD0AUBfN9YIawjFzVnHTdycbEZTU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033758; x=1798638558;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VsR7q7Fmuzphs1oe3AWY8vRAwI62Qgs8qzqtSprS3Pw=;
        b=s2u0eML+2IRYIk2TAlJYlQqPSaX1ZurLuWd523xiifsVKGwE4GXD+pifNdGIJNAWTu
         umYrr4zYueoEdWJxhfDqV/SBh6vOKfSMobOP35VRl9oubdmASdKHQ5q0az5wiikiDpa2
         +N40oULFLKhwuRo+eBZMl1iN7U6o1Dko7uCCa0+bSiL1FO1D3H8EYemkH/Ym5a65f4cf
         buXfrmd7vBSjcxoW+09BhLc4qDbilIUsCILdozu4EjVyxWZAgtOrIMBdW4n56U35ecMs
         Ns7tJi5RkTDjrQ3H8bqlgKVWqzILfRQpgnGCwUq7anprK37YeraH3httKPDFDySsQaH0
         PWeQ==
X-Forwarded-Encrypted: i=1; AL+hErE8Vjw43PmD6u/bRgjsoHVlJZZCc5ApfWYVYjrEdJWn1zLxwsMVZ9039X/eiLzp9XuWqP+mfFM2M+NXjxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUcR+BfaRdUwqfCzpCkrMk1MFfts/Y5C6ET50GSNPzihPYBkID
	390FVe/OJZ2hDtE/YYQWPbfl+zQuVem4Q/cltLwu862XtLdYZaIxPKDcP2h0VtXXAIs=
X-Gm-Gg: AZFdTZdLruEDRAq8kuZDiv/SwSTvC6z9VCq3oFr3OZFX5ZLJ8Buj3Af0g8hs2frCjHZ
	Gh0tLy0WZlGaA/HfZEmk2tVSvoAR9LfUlLe8jeBaamuwicy01DzQrSexaYzA0Aw0QTMc3o4uhap
	6H55NxQbeJiarnHsu3EDvCSw0C8Co3TBo8G/7n6iC82Pi4RxWK0YSvL5R6FeHzzGYupoFpR/gIn
	2KFibBS+LOstX9iFrlXJKAyOdkNQYMdb/cRJiub4/2YmGqI+eGN2fnbbnmjT+SBEUrgmvcee5bE
	OVoaNV8kCvHIIu039XQMXZICDUY4taw30xiF4BVF54KkN4TNhAL62nLcP2GCOvPuFWvRYDDUBdo
	qIgGf43p03M2Zl+tRWW3n8d415BwkK0evCwj/LKuZBdUmLjDnZ5dqbZmQl2mLkfZI/Zj21TfdvZ
	/t+uYMvKc5o6yczLNjbZb6bVsvgYpzxtikOVKMx8gV6Ux/ielXNsDh/ZwoAQ+ku8MIuIWutAyXL
	x8v5B+e3UTp9IC3g19Vh5t3hjSCMYcUgvmcrzfjRXftR79nyN2ujB8EO0w8Nrh5pbOiA8s8dkT0
	7njEM9C1RJ1PqNPkfNLcfLhe7/VT4Rzps6AAh08lIbSnVGBNvIZKHp0o8ofPgsRK3uZaY/VS6P0
	lbwZBWG5wLatioAEfdtV2UUl4wvvm6DGMBZEkZOFtIRAOEtdT4LD7zYlgeqOlnMcdA0Ziv70Uo4
	2FAjaBs7YUPBhAgtIXEh2AS4Uoo3ThqVcl4dGaQXgjNTGzlOkjNZcCPPZoO3L8EbDmGVagZfqNp
	14bs38T4zli
X-Received: by 2002:a05:6000:2681:b0:4ef:dbab:1696 with SMTP id ffacd0b85a97d-4effe8c38c1mr10359356f8f.18.1798033758296;
        Wed, 23 Dec 2026 05:49:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm30351628f8f.44.2026.12.23.05.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:49:17 -0800 (PST)
Date: Wed, 23 Dec 2026 13:49:08 +0000
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayvRVLTTPVdunAjR@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <ayk65K650irphmo8@chrisdown.name>
 <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
 <ayrHA6xJEcxwqcbu@linux.dev>
 <CAGsJ_4z60W1+MTZE7PeA3Nnh9=3v38fP51etnb6EWJmXbGE-9w@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4z60W1+MTZE7PeA3Nnh9=3v38fP51etnb6EWJmXbGE-9w@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Barry,

Barry Song writes:
>My preference here is motivated by a real latency concern. In fact,
>the long reclaim latencies associated with full memcg scans are one
>of the reasons Android-18 is pushing to move away from classic LRU.

I agree with Shakeel's point, and hopefully we can satisfy both (but most
importantly memory.low semantics must be preserved).

Ultimately stopping at the target doesn't change when memory.low gives way.
That still happens only once reclaim has failed (that time without
breaching it).

So to that extent it may be possible to make shrink_all() stop once it has
reclaimed enough in v2, if that would work for you?

>While we certainly need to fix memory.low, I don't think we need to
>rush into adopting a particular solution. I'd rather spend some more
>time exploring an approach that addresses both concerns.

Sure, there's no rush. Stopping early leaves two problems:

1. Each walk starts at the root, so the same memcgs always pay first.
2. Without THP, direct reclaim still averages is about 4x slower than on
   mm-new. Most of that goes on trying every priority twice before
   overriding memory.low.

I'm happy to look at other approaches if you or anyone else has any in
mind. Let's pick this up again after the holidays. Have a great break!

Thanks,

Chris
