Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956730;
	b=KG2LeutRP6u59dtHwYHePbv2fxcQcwN2i4cFIc+gBPwWBetviMotTHbkHaiUxEfic+U7
	 CHgHmtpP13shkfnN6nNZW5GJYG8Rml+HdKa8vMRia+lrIbIMR7UGNn8beSkVf677zuvth
	 LSYk/0uINPKqX4NMraVjaWJ5iUXB0naxb9eGNcKJRBgXxUkTj9OiUJC6f4Zi0q8q0ywuj
	 uZQmX+zEBopeYSwARnCqN/GG7vihooUdwu34GcbLm3ym3WE7R1noxEwf8nfNrBcy6yVfU
	 PMb6FpjGXgTcAPLpTbFM/FJqTXXxf9kpsjwUoXOoXkBuYZpw7SRWwLVFXom3DMJktIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
	b=Ldp9lHshG7VrSLCGUlyVw7x+VGy7uEULGteVo8GR3r0lZ8NJvS3zHrz0KpeFcupPwyef
	 xqEYQtMsXadEsgJD3sLP7tA0vIcaNRxXcKyC2i2zQ4ZupsfD1P043oPD8M03XMGPJWy9V
	 ssiRVUjRWgGZaWmArslo6KicdZD80cmq9jTBZa8vh+yCjRioP5slKbVvOaDPdaaXq0kx5
	 J+5vX3akyc4w1opizmQBbh1oHHergA2WaEHpv5oK3DU4XLHkeZotYNxLd2c0VQ+PkTxyU
	 QW5h220lGwPTCtJU6SpQ4J3ZoO3logbxwxBtNtvqwVFju5Hln+Hpiu19rDtJNnarWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQEaUu83;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBF0606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQEaUu83
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso95908a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956729; x=1798561529; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
        b=JQEaUu83uFIBaI8w8xfLVAWf/JxmeviGuXsEh5BjyPtRffhvg6xB16trPuY2FUUIHP
         oMfp3k2UWjTNMvzKoX79KX+nywx+bpRA/LM4/R7yfpDff5/4Zc0A6bQh/RFbZEgVJjuK
         88rqLaNQvn0u+2iu/J3Fckzj/dfYJhe6p8wEZn5svdpMer8XbHJJmIEbADdM6U/D7ZFQ
         TwgBpuIJt484HVBdJHfO3McK//M/YTlL6NopToXtd5MYqap5M5zfY8e7YJKg7E+Ef+kT
         tdAOfauR9Y8P8lX56xqPuNgoCuERiXKRKYxwUQZT8yytrIHjI6p0LOxM925wiOrPSYEv
         wY1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956729; x=1798561529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
        b=L6mkp56I2opVmDmTFmVENHnsTtMuncTHt9lXgRSMpWsN4IyynA7LV4s44TUsl9xqs7
         s73wRlBM8PdQU0RqCCiO8dYi97fQXbX/nnT+6B86fMlk+08mIQDrC+NINxREYgGIsQuN
         XSvBtnWINOg/GkS/Zf9wEkzyK/Eq2njltpWrH8GsyaH8r8vCd32bkhan2HxSDMi4uOJX
         gfxMoK70ktRg3JvYxT8V+Q5X1/zRisEFwgALx1YTxPAXm6synmMfQtIEi5DkdWDAT6gJ
         o1TlwCDDGvPal2NzSCrkDFTO3NXzZUdxefEUmcnj0QEQAMCExqj+ygx4Lj+2JtTC0zEL
         qw4Q==
X-Forwarded-Encrypted: i=1; AL+hErHq5kN+wHeYjV1kydiTqrAhkZRTdo3PHtgdTaZyUk5TWglOp+1xjX0kN8D1LwqOxRBlbdjEDsSLpJHrkog=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI6qb6IN6NHnztmF7psApRey1Ov0FNjeJ05kzS1vqsonRKzck1
	ZpfVHEsUrpLD+pl0MbBpGtumbDgpuJI4fRfNwnTuSEEFaX07rDTPd9BM
X-Gm-Gg: AZFdTZfssigjGYFnjOKeIiGgu1ujFEoBu9nHm8NqY4wSPYxkxq+xLqazwwhlkw+l4tE
	qZ/AkyPSIgoOT+mVmT9zv34o+T1BmGtM3CzM63MmA25l6N1LN8G2oOlXWkTXjGFJksMyPIEP+Xx
	toRA6ahrmF4Zw4kMT1F+H3cMIWHLNPhFKoFCXPUtSiUPEWx+QwUX8DnzKeIIMSSPB80Z7rB0yMC
	8rDjOIuSFLl/zTlCAX82ndz1SdagpGVI2MquN/+7ivS/1i2HAN4AcoDwfnBbuaXYua6wTWKEgyW
	SE5WURbVUyhxOJkzraIQ1WROIIiKNbduRweh/iwaYP73WEGu36rsrMZMh1pBbSdnRTcBmS+4L8x
	r2wAhug0dzS9c3BPJiIlLz270RaDybYwSMRVvakEuOjoKsY1wAgXgeNMV9B+obIY0Pc5e9Vh6wn
	BsvcFgMG28zE1aQUPdFZBQGyVlN4OqtmlvGayiui6WuHvA0LWh5vzvJ7TkwnEQKmKJ+t7Flcsgv
	nzTz3uGAMumBJHPSzeY+xnJnNKIe3u090EVfSzjQ2cBHr9y+w1toSPtEvuu0mqtvAMn1ypkxnFh
	yBwAxxlMo9p1vb0DU+BS3xcAI2x/yl5CjSIcPIlUyvKAzwGOYHkedENazZLi8OC9BH1cIm7+M7t
	CqPhmY6w4l4lafPw=
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr2513493a91.61.1797956729147;
        Tue, 22 Dec 2026 08:25:29 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm14141460a91.1.2026.12.22.08.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:28 -0800 (PST)
Date: Wed, 23 Dec 2026 00:25:16 +0800
From: Kairui Song <ryncsn@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Chuanhua Han <hanchuanhua802@gmail.com>, Barry Song <baohua@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Suren Baghdasaryan <surenb@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, 
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Zicheng Wang <wangzicheng@honor.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
Message-ID: <ayPzHjoPXMe8kEgT@KASONG-MC4>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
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
In-Reply-To: <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>

On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > Series layout> =============
> > 
> >  1.   Preparation, no functional change: should_skip_vma() takes the
> >       VMA and the walk, so that the new walk can call it directly.
> > 
> >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > 
> >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> >       dropping and retaking it for each VMA in the table.
> > 
> 
> There is a lot of hand-crafted VMA lookup+walking code in there that makes me a
> bit uneasy.
> 
> Does it really make sense that vmscan.c implements all that itself?
> 
> I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> 
> From a quick glimpse this is open-coding too much in vmscan.c
> 
> VMA (lock) maintainers, please have a look if/how it should be done cleanly.
> 
> 
> Last but not least, it was raised in the past that we don't want to make MGLRU
> ever more special. What's the plan here?

What I have in mind is, for the page table walking part, it can be
merged into the generic walker, and optimize the generic walker instead,
so others can benefit too, while de-bloating the code. I had a try locally
and it worked fine, with even better performance for some cases, while
removing the burden of re-implementing page table walking in vmscan.c
competely.

Once mentioned this somewhere but not every one reads every lore
discussion...

https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52ZbfZ-ffEQ@mail.gmail.com/

But I think it better be done after the recent cross memcg promotion
from Barry and PUD filter from Baoquan, there will be a lot of conflicts
with them, and the implementation may have to change a bit after that
two series.

Also add Barry, Baoquan here, how do you think?
