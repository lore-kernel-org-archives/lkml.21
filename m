Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033768;
	b=jbNPDtoTAUZTci1aCYAi1Jbkd/BUNtU7XlqVHaa8ygiZVrOYZTM7y1iSn+QKJSRU6kWP
	 hWtJbTGEVKrLSEbCAAmgSihq03FcZfOrne7oF3VNyYu0iowZX09HrxpXnPcxrCdnENSyg
	 zghFy2mwhN/3dk3KVpCKg+wjEnbY3tNyaPn9U8m9LazVAEUwImans+LKuZiPZiie1xuaa
	 o/+1WaTkplZU5h8/MS1UTv/M7IHm+2smZkqg+W++3WiFB7ZRj5s7fgHpR71xBtDP/HqP9
	 5IHoXWqcisuUmQs08IBLST86psMtxOPUHF0Vt8JTcuIDpFgzrNsG9PGNQjxcnr+SnqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=HEy+bw8uXGO1nY0aDiLnvaYuVsFDxZfdZRHGyVuyvYQ=;
	b=bAonI7MN8xnGSySlefaHOEC+Qr3Y3kfruZBkMgaVS/+jZdGtDgdkQD60giuDTTBL+CdQ
	 lzplETs4mv7WeZg1bSbgyE0CRGu925LTCU0s1UVHUxZ6rU1jpO/11TRKWhuLmFAP6jhXC
	 UrDkt/lbaSjOzQ2CuFiU/agIDbY1wRMqi3GebZ3ylEfkY8JFAxajCKoLAAg+o4sRuoF9M
	 9EDvqbdLCHXmzdyO/2ZP7v+v9N8pW/s5CFExSv/JUqLoxaVuKq2vzRbTXO47+BuPpcWGt
	 /wRT5xj4YB7fNcGnqrkJ9N4XrIybohwyb9guKwu1h1cjCDTerYYeojiKirNghhxBXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vrQ+24II;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79E5606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vrQ+24II
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so15081705e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798033766; x=1798638566; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HEy+bw8uXGO1nY0aDiLnvaYuVsFDxZfdZRHGyVuyvYQ=;
        b=vrQ+24IIm4LnOtORL66jNds+TYlhnoFpu+bf52lAiK7+kzvvBBlQDsgYMY34KWheDI
         2RQTUTIwIgUMn5K3HK3yj7Q/ALCB2dTIrqIeKmIFfhmGZ4yGxK+qpojfamd+KtfB7nuA
         vXEhk6HqF0S4JIVjMerXYjVvLEn76+Orw2ci8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033766; x=1798638566;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HEy+bw8uXGO1nY0aDiLnvaYuVsFDxZfdZRHGyVuyvYQ=;
        b=GqLqsFYcWV2Wf1ra21dZncoWdDVOopdbRrgYqZG0j5BuTkNg1gX1imghPVllckezxl
         uBEt/+xlthgwdXlG36kSAM+Alb0JLo1DLAfMj72Mv91AKAwwao7p0gP9h62FywWaaaRU
         lwNqAOsRXUrYoplbL2PP79+L6t4jS7I68tIhcTzzAbPmEXSeK0hfCsniUN5/NcImQo82
         U4A8pT9vlKasr+Kk3VSKeUzWONPwsV6Miq4sN10mnaClJSD8yhqAu053npYkqYAFJaeO
         wFmsciaG8EHPjR+v2kIl7JSkpGEV1C+BoQT/4pikmUBj0AwFMU82AcECeBrcQSquC9Ts
         XJTQ==
X-Forwarded-Encrypted: i=1; AL+hErG5MM/mpD4ERnYb6o/i8R9FrQksmIsA7AJ3Y8KWp1/51Hp3MTeBl9aAY7edQSWsHRZDXiLHjIfgG4MTe9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkf023r2sE+byBZOVnlWENOdmzbGOfr+r7Jycwb4i/sXAwSkOC
	0q0XEWt9AxjtLx/zDmx4/1bTaRdhymGvHzu3UrkvE9yI0qWWMWRGQyJIL28UJ0TV5to=
X-Gm-Gg: AZFdTZeMcwFhdwomKpVjIpmK6UTKHP2lupy2qTAKiNSyh0yz/iN9U9AS5B4uhQmkVfm
	KPMchOMSy46a1bpNer5fSIwcLRtWURF3Gg42OHq1JvMl0AWtQNI82b3GDurteJK3Mt/iM9z++RF
	WNmnQLs+Bc9pqvK2VKkR6RWTc9vOAteTuVswXuZShmI9a5pG38Bi+KG6uTA0g5THO4eTixKYwDd
	mPMMr1xsW4guh9FboVt5sdVEhYlCgdjULhk3oTSA3NBp/K+FWplzLU8k6Athlq1D5cGCCuYm6+P
	t0xfGIywUc4nD0i/kvNQ7gYOrA7sXnVtgPMMVpBIJrpNI7LZyNQbtJxrLY5JP+EHijKMhU3Td1C
	twj/nmxw3AJVGjzHf9Luo8+NvXqkdlNLThd99zeAkblkNlrnVBo+TDY/YzTRctjJRWyHK+fH4Ka
	ctQRlz5q0nLwSUBfRtxXIT8rjkmUkA+vZpKtStbtCbQQiAURH10aMS2P2nGuO5ePKC4CXNP5kqA
	In2tUEBLhzWPvDPDmDfJkH4KcLmMk8fDAK4y5dqeTRsjFIN1MvG0/pdOSVAP/8oeiDiXTNLrJhS
	s6b0Lox2JS6JpsaY9X5kCExspaUtLGLbZ/idjy2F4TJR2q7ixnO1W1ldayM6IEJS8tXpKIZqf75
	/1phkLmRauProGmNEUFtmYn5pGgPPWUcF0RAX8KAnC4AKxHKguOJqZcGWFKVJF6XuF7NNRaIUZY
	/bUsGc+TsRJlBqMJAeemWM8CJHJ+IMIMQG/0VbKPq+WHcyP4WtESS72CVxKxJ3K1kkkyEuGyfxh
	90Jo3npCwEV
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bdcf8dc7f9mr76899475e9.25.1798033765824;
        Wed, 23 Dec 2026 05:49:25 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm27129674f8f.19.2026.12.23.05.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:49:25 -0800 (PST)
Date: Wed, 23 Dec 2026 13:49:22 +0000
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayvRYVJHs9wsRoNs@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <ayk65K650irphmo8@chrisdown.name>
 <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Barry,

I've answered the latency part in reply to your later mail, so just putting
the rest here :-)

Barry Song writes:
>It seems to me that the two approaches address closely related
>problems. I wonder if we should consolidate them?

I'd keep them separate. With David's patch shrink_one() rotates a protected
memcg sooner once it has tried it, but it still only skips a memcg below
low once before trying it, so memory.low can still be breached while there
is unprotected memory left.

>Was the OOM test with only patch 2 applied based on the latest
>MM tree or mainline?

It was on mm-new from 16 December, which already containes the change to
reclaim from the youngest generation.

>I'm also wondering whether we could do something similar for the
>memcg LRU, allowing reclaim to reach the young memcg generation
>when scanning the old generation makes no progress.

With that method I still see a number of direct reclaims returning 0. It
looks like that's because the walk doesn't take memcg_lru.lock, so a memcg
can still move while we're looking for it. So this doesn't quite fix the
problem at hand.

>Or is the problem that we've already attempted reclaim in
>try_to_shrink_lruvec() before calling lruvec_is_sizable()?

Yes, that's it.

Thanks, and happy holidays!

Chris
