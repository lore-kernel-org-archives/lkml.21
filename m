Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864176;
	b=5K1ySR3Spry1ItRPFK2KNSycrtL/zCvA1GMpN0obegrxwgdj505AZjoVYmPrtsGMR0jF
	 wZaI3uIdFJAqQxkRXrafF+hny07tEZsnjh9o80qjosbWBBObDsHQ29IS7QLboTcX/N8K8
	 PrcpFWSKfIWvjDvrm5ko6XzZmuODWDovrsQ0h8VmIQ3urDAQBBG2/VsDyt/Pa8K8SG37A
	 s72hVbFpLhhewumZK3hSRyH00ut42aRxsD/zLa4FAJGI+qSyg4tjoCktcNhcf3qtWJvhv
	 vNGpxwBUT9fmB8V1FDqa62J18CLk16ozOUier2MubJhr+J7s21P8ynS7teaVMZ4KXLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=09By2wz6zLYnrzIlt/bUpymfBWpwcCKeVN3gywRCQAo=;
	b=wAkkVJF0AoI8/ctHkWOkcjHK5kHLhjYkf3bnaJOnmgQh9kx0z+2qXWa4hXpuWy4mAbu1
	 402kmA0mIFAhDu+5WUwl2QcYWZMswf5DRp+hj9kbRQeuev7kojeaSVlYtEAW162n00BDk
	 kq2aYuePhqw6TDXN78H9mSf0dLxJz5YPTwu7641tPJvg4SF+t5rm5nYChtgPzvWLcJ6NC
	 1KbL5BdpMCHhGK9LxdwBAIbE4PJmI4BJzkaMSo8VmrgWRSZBvGXThzbsVX7bCpS/pt6+r
	 gpfItdA1CqiXjlW1j3VPPdzOuYCzqGni7C+R1rx7LVz4KoXrugsDkIl50gNC4SRovgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=W8D2L6AV;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D1E606A681
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D1E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=W8D2L6AV
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559930c761so565258466b.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864175; x=1798468975; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=09By2wz6zLYnrzIlt/bUpymfBWpwcCKeVN3gywRCQAo=;
        b=W8D2L6AVm2Ivh6yENTEt8YoI+XK9IIGplSr6ResWaweGAe/XDB0+M80Wen90BOoKlO
         qOFhQ1IWrGWejpfVq0zd5ACLN+5zIxVv2zJmkWoPAWBqpeAVr1CURh9nKU7wtzQ9m2Sx
         iD4rzu0H4te2+lc38prqaQZxLA5CoDsi9I7L0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864175; x=1798468975;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=09By2wz6zLYnrzIlt/bUpymfBWpwcCKeVN3gywRCQAo=;
        b=pPLtiqYyXlI0KBHj8LSuJei3a1io+cj+ypcvCh7bkizYaudvCasYZHVlBBu6o3GOdc
         ac1OLjIIWPSjVPaWExv6/vTwZVIGJ9sX+BUz8PC8lPcTCLmyfrM8/1hoB5CLz1Xct28F
         MLs8cmwQ7KBxh20mB7ulCA/eeILalKTJ1RYvJFpOV1NQjv4sE2jadgY9fzwBCNPz94YA
         mdTnfcQnapHY5kRF3y7nlV6LvhoJ6g8iXDRO+xwvbajQVoXzNWW/u4MTSShcp5A9dPIj
         C+gxucBxNwYUFZXhPzM8AK+jA2VsVLzlM5iUW2TS7sSbR3bQ7HzPXeSdPA7uqYjZrN61
         YoMQ==
X-Forwarded-Encrypted: i=1; AL+hErECUiZ0wR+JHra/1EujXu+hxstVULiUJ1pl7W8nEyjx65Ty3hbw/jfcg2MgloEaKMYj2xVJs+lY5Gypxs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPjLF6duRvsxFZq82SPYPD7Hd8LrzVkqBMG2IKMghvuyGWqxn/
	2epMMjG+ubMe5ydO5pS9GEkMl102+xKJfOtJMIRFFoKtnUP9yZhtrMCIfZpKp1ahBjo=
X-Gm-Gg: AZFdTZdXjrIUm3z+Dbk8vIC43bpri5GG+ELyZe4EbWKK4v905ZZODBNA3nIB7e7CBTV
	WLizNjWi0oTdBvI1lvC/LNwSDxQbCwKTX8Ed6xLb0j6PeXRnNGKWgvTlAeI3J0CrfqoCubutNbn
	yqrNNYj6Vy8q5zwMTZ+35vwahMSbaXh0VdCpqkf2P9QITZyYuf8IAZnbJNRpNMmzNRUP0gFNodu
	W3Wy6qlZWHOJ0ximNtJetuW/Ua6ooRoAi6XMQ7F9Ls6tP6OPFOAiylqboF8aJyPJyyT3sYEgswY
	7BE2Qiwi/JOOVvdBmev34DRkSXisSCjMzdaWC7tMnTE/jfCAXITI/cqdHOcdz3w8kHdC03q/7+K
	SkwOdDOT1QIEwSWNPpnd8E0Ud+XYgOMZMwyG7+nyULgjOHGCLykn1LohnAytYbonOUnFTFWrcEb
	OIlS/DUryZWS1MHG46x/5Atheu06cziB4xZ4gLZgkRsjqcpHQiDumns64gswspGUxlLp9Zy50jM
	DAhGKaC+HGc9ncT89iaNGGEnbi6ZB1K4DBJut02LcW4DQV6XCIj4WF79TaYUUWvLk9zdAPPKJms
	/HuoxvlPc9ZcifuovpEmRzc0/tIFGAvW1sAoP/cc9m7vZVLmpPoEC0EsJVOzoYz2ETS+BYlIEOr
	1h6U9qke7n4Uzx/S9Znic0YBkifsPykSAgbsYKwAtEHg+sSR3gjsIg2SsLMNVplQharZZAYhIgY
	rq9whGawDbBuFC28JvJWX2zRKH1ANu5YPb1DhYWU04Yypypbd1aj9v9hJeQs6czeOufX/HZfkDy
	6ILal1FDQ==
X-Received: by 2002:a17:907:3ea3:b0:c59:dcc9:e7f6 with SMTP id a640c23a62f3a-c59dcc9e9fdmr83340166b.41.1797864174610;
        Mon, 21 Dec 2026 06:42:54 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a639a78sm174711366b.65.2026.12.21.06.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:53 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:51 +0000
From: Chris Down <chris@chrisdown.name>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
Message-ID: <ayk66zr5StVrAO0v@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
 <f7a8c3d1-3893-4cf1-aa3c-ce1ddfd02065@linux.dev>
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
In-Reply-To: <f7a8c3d1-3893-4cf1-aa3c-ce1ddfd02065@linux.dev>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Ridong,

Ridong Chen writes:
>What about breaking memory.low in the memcg_full_walk pass already,
>instead of adding shrink_all() in patch 1?

I gave this a go on top of patch 2, with the test from my other reply where
everything large is below low (that is, 8G, 4 CPUs, and four readers in a
cgroup with memory.low=max). With that I still see low breaches, compared
to none with the full series. It does narrow things, but doesn't close the
issue.

>The protected memcgs are not out of reach. They are moved to the young
>generation in the first pass, and once the old generation is empty,
>memcg_lru.seq advances and they are back in the old one. The second
>pass calls shrink_many() at every priority again, so it finds them
>there.

That's true when nothing else is reclaiming at the same time. But other
reclaimers can still be in their first pass and be each memcg below low to
the young generation as they come across it, and the walk only covers the
generation it saw when it started :-)

It also doesn't take memcg_lru.lock, so it can find nothing at all while
the last old memcg is being moved.

It would also override memory.low a pass earlier than the classic LRU
does, so the two would still differ in when protection gives way.

>nothing at any priority, so it seems acceptable to me. It also saves a
>full pass over all priorities when every memcg is protected.

In my testing the behaviour from this patch was actually quicker than the
proposed version in various scenarios, but let me know if you would still
like me to change it.

Thanks,

Chris
