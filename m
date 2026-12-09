Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840834;
	b=ZZGUNpkkXIqH8zzdNfytIbJ0WsBp6JZfZkgWydIQDQuCx3UFZEbrkPP9/MPGzN1HWl2a
	 pBTQjyTfnxr1LJUvxjW9qY4Qw8iVX4awU468Uhqao1fcdM2Udg1Y7YApuuQxF+E4h7eE+
	 DvJy8pMtyJOQ3wBvujd/6+2E4921GBuXfvM/3C6M8WCP6gvWboCj/aBLtDIbWKIAzcDiP
	 3KLBmbco0MnylYXd005vVVOTWYORWiwffN6WLpFLWFTzDLKMFv68j+6z1PgfmtOUmSzGa
	 MKvJBYfKTmRyppJRb/9PPpTZH3cF4kraSKoBQZo1flPHe5M/GJGif860iMfiRwEw0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=;
	b=LwHnoPFauQdM6ct/YjYtnS/4eGKatY/J8fbICD3jekFWDrb9yos8CKtMAlZf9O4oXPgs
	 eSjAoVrXwYUi7RdzuZGXnXKJ8ja+FXldDTDEeGSyIt9tErAFElTvjdtT2J3lVr76UBgUu
	 VPI5Dj/NA98NlZ5ZM7fW01zaorbW+Vv5wgwRO00LVj40cHN1gDfqJmoiVLbrIDjrCnqLN
	 3zvgxutZGpyj1AG+bfgzDNvxiWTqjGzgW28zYEaHJdmm7DyaoGm+aB+/ucGd9jT2llQtx
	 OZgBC6NUyhHfvyTOE3jv+wJexevj5kK/H/pw7eWhxJPAIgmxxUKBiAQgCa7R9HbpxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eFwrV15t;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB3C606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eFwrV15t
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67bee1f693bso1098982d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840833; x=1797445633; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=;
        b=eFwrV15tOQ9NZ8PwN0bVNgy/JTnSROcTViKEjAsAzRZ04N56kg81tRtcJ/f/zXrded
         9flkfYAxNjuGvZv7u4+Nrzp2W3mQ5pVxzzrHKifzanoe7SJEwRkXG8yG6+4Tm067qn6b
         n6DbdxaqCOxQTIVGGF3K1PzFvuxGqYSG2vQXQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840833; x=1797445633;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/9nWHryYK2eO5qLfZgWmPPn6ocphZDnNR5jzzQ+2sc=;
        b=bGIl5C9HgBLn4Eo+6RViiA24X3lrnKqpL6m3Dj2XEwtZ07+BGvRFLrEWAODaz4P694
         /9HmAh2MNhPQgbIOJPaXcSdu+EgXbB/C+f6k5F7sZt1ryaetggXZRoWoWgRhqKkHlONp
         3j8rz2LAV2vE0tGtV+2bOmxR8BKw1rzoRTbb1sJ8X/ZvoZni3XpvdlDsEOq3kGI3zGvq
         ACD5ceeGBp7Xf35KWRtzNo3BzO8hiOnWWboMYvxR9pjBNV5xu7q43PwkFlIdK8TDmWcX
         SlBNU40Bu8nL7CTlH4Pmn1xxY3LoASXLhi8ZfY/Be2HKbHvMRsW53YsqWYSlnMPjLCxu
         mZGA==
X-Forwarded-Encrypted: i=1; AL+hErEySy665n2aA7ZyxZ7NAISxj9BboloPdtP+jjBNvpQ29IgAoqGHw6WzOGKz1p/Lvg7HeiORRTvUelByUAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/06x7YCSgN+8BJaKE8dlj59AY+QaIO8XSYuzv9RtZy+/cnNeia
	BjMgURoRpzmFSMYY5+MLzfYJozAHrYU8AR23Za6fEwT3W69F8e1W9zZsfikmqEdkrKk=
X-Gm-Gg: AZFdTZca8uzlsRwEP1QyXgMkA1ZxJkVM5nIGMFheiWS+vC3A372nPYkuY2LFTYqyP3P
	cz0dF3qjVoyxX9Hj4bo0mjfO915h6T7ggLX9wqeK51vEQJLA9BQ2VaXksdwExWAQDd7Pg0nOHRp
	Ti7kdhv6l+3qBuWdU2IdmuT6CGFa/gb5HZF9cy8aITOB3t9AkrkfZ6BOUh2dkxmRhv+p8GWFlwl
	zSE55inKdRvGzIXloJ/amtHwukJNhNeEcOUenymIgLlAO/+3GCc2ab0+fgUl/pvkdDdteRBWQw/
	eHKwrHaI5bf2QbRiE7EqYCrA71vGskDDpF42aQNae4bqDZs37XkO6TSEkOiIOcIqG25UvnnrjWC
	qhgCLdKYChCX8AF3xoKl7UzNbAo0XCG14rThATrf9R52PS1YmRzhHkVih3LejzxdZzfylqrkd1W
	bFM8shxUNjK9ggJyUn7HnK3gxKqSfinQVAAB7Jcm0OykshmLlnNgrgqwbGtxUqDMoSVVlmsvKhP
	RZrf4s1R5cToblONMvQ7IAXnezoE7taOZJl/YyCy0zkY9/6vdHQj9eu5zC9O5Bf7iSjDCek0e4Y
	8/TbReVv32Rf7yLQ0GGbe55sRpKCtvb03fdaD9jguvoZhF4sBKeC9B5OBgpFtPS26zfbq28+E2l
	+G6S6KyAAHS6G2Y3OTcgtUZpc0l3DQECz3bFgQn3ic/fYFcFhmGRCtmW0UkzQjkj+gwcrKqLSIn
	pMZ/x3htyCoCfHevqpomNLnwbU+5spODbT3FOv09goUgNTDmumdkPwx8Lp9FFJLczQpGtWYgXc2
	i94/6jO8eAHgr7VQSQ=
X-Received: by 2002:a05:690e:1408:b0:67d:a7fe:a90a with SMTP id 956f58d0204a3-6802db505d6mr2340977d50.79.1796840832915;
        Wed, 09 Dec 2026 10:27:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b06sm1698136d50.15.2026.12.09.10.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:27:11 -0800 (PST)
Date: Wed, 09 Dec 2026 13:27:10 -0500
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>,
 Tarun Sahu <tarunsahu@google.com>, Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com,
 sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
In-Reply-To: <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
References: <cover.1796764025.git.chris@chrisdown.name>
 <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
 <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
Message-ID: <axmdfizO_6qL_Hgy@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi David,

David Hildenbrand (Arm) writes:
>It's absolutely disgusting to leak these KHO details all over the place.

I think that's fair enough. I have also been having similar thoughts when
working on the other issue with memtest= [0].

As an experiment I made for_each_free_mem_range() have the same logic as
memblock wrt what it will and won't allocate. I think that would fix both
this and the issue in the other patch I posted (although
calc_nr_kernel_pages() still wants to count everything, so it would need a
way to ask for that).

Mike, would you be open to something like that?

For 2/3 and 3/3 I'd like to keep cma.c out of it too. hugetlb_cma could
allocate its area with the HugeTLB memblock allocator and hand it to CMA as
an already reserved area, which I think is what Mike had in mind in [1].
Does that sound reasonable?

However more generally, that only stops the NOPRSRV-only mode in memblock
from spreading, though. From reading some archaeology, reserving aound the
preserved memory early (so that memblock needs no mode by the time hugetlb
allocates) was one of the options when discovery was added [2], and in the
end flagging the free blocks was considered the lesser headache.

In general I'd love to hear more of your thoughts. I have a lot of interest
in improving code and semantics interaction between KHO and mm in general
:-)

Thanks!

Chris

[0]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/ahyAhyVGzXdrigIw@kernel.org
[2]: https://lore.kernel.org/r/agmS5yZRflzN1M8U@kernel.org
