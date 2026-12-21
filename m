Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864174;
	b=buBLi4Dy8BzP1B+HS//c3aP/R+MWcvFwmuobjM3xKZQnDkbaAsiHuracb8Oh+ESs9HtO
	 uy+2n3Qseyo66Nquvfwb3WnbZLG9nuxxZvGk9YoJheMchEffxbVCk97dOp9jdbbpl9ZZA
	 PmkoiRfmhSOk9jgRPyrMQAxFYj3sP3qphW9yA45f4Gb0RamAi9DMI3cMTFbbwXd5Ire1K
	 SRKzM0cok+Jg4siMNi0YeU6YKCqmtki4RevDUFKw6Df3P51YHFRYmRvEIBdTw94shlfnn
	 mTGdam4UO5pcn3JRPeY93XkhljJBBDh4pvEfjEhMiKxQ6nVaV2LOf11wTgEPQXiBxlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=w1ubmYM3jSm1b4ASFxH2lpVPQqscivkjupdYZULuTiY=;
	b=UnV503qNmqULr1VHc2a23BitdkIuluc0uARdopG3sLlDojXvyuA8NofhTzvsIXpTnypN
	 EzwavwOB9tWzdVvzOphiqskEGSCQh7m9iIZjKyeKS3lCmblmphdZpSHUz4fAre6DcwRAo
	 JB2kW11QQ8Y9MJP34MP+FO8e9GGOIaD0bVvfvVP1pe5SHWrVM/NBHRYgGOQmoZWzpHvIo
	 Pf8h0o5umRanviznywwJVH7XTR6L3LDq3nyCGE6SfP2S17zaPeWBphsv6OkhtMpACXzVi
	 +DF2jTVhPUzmXWTPpiTp0Nge9Sb1bx1exLdjXDPPJeMwlsQGiCsPCsV/g+N0HdjIVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VBsHDk7D;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FC5606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VBsHDk7D
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so6440382a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864172; x=1798468972; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=w1ubmYM3jSm1b4ASFxH2lpVPQqscivkjupdYZULuTiY=;
        b=VBsHDk7DzaqJJxB6TiW111th0GlUVkd67xw3xgPscOVb7Dd1PNsbfRDlR7DIegIIyO
         2wXtnZCr1t1w0s3iw6kvEczlNkhjMY2cpC0d+66giSEzgc8NHl2+t4+7Igmex8AQ8Yvs
         UCZtL0r4XnpIG2rKGWCu90RKEgl+oDTBIT7cY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864172; x=1798468972;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1ubmYM3jSm1b4ASFxH2lpVPQqscivkjupdYZULuTiY=;
        b=XF/kZVxY3UqgRO9AIBNoFyXSkCAPFiUltoJAFrZgVyyQb/dSWYR8xtpBMjIGFB1ytE
         bNZwKMuNgMGd1Qwhne3Mo+SFnNrND2NUxbUPJW0uc61mBXUrRxFcb/Ek4QOb8aR03Tbz
         K+lXm6FUI0JyhJwmL+aNIOdof8GdpmrjsAKrCQsw8RI3bAld+9nlUG18YsMt7d+ZsO8b
         WRreiIJld33Em+l6v13CNVVosvgLns6xmaljLLYz83a56TGJQHzT0vCqzXPouTbMZK4P
         ZLy3So9o+zACPo162P+QZN1DKMXGOg7zXDCwEtw5XMOuDzSPW+DcyESlYQNk/qrylsLB
         Zw0A==
X-Forwarded-Encrypted: i=1; AL+hErHCcAfHGfHLbADxCw3gSOnlSVP3ql/GIyIuz4dqiqcKiG6aCeMo89AWnV+8872L+rvcFgLjYVHEk6xEVxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnHzkaUYXb3xVM+jwlNjW/mq3TkBbekeaGJuZVj7Ec+UEecktj
	R7FwXY3nFNdUePS7et0bCCODgbN0dCbSgvkzVAIQX9CIQxOLA/mArWWFicc0dGjQj0c=
X-Gm-Gg: AZFdTZfgGZ5Bpj/0XcEbMeV7LluMIKxXobi8c82nRI8eGsBXtnF7MXFe1kj6fCIaBW1
	0/9fsTEyxt6/9lvIsxNafzlI7nn6wEzfHiB866Haqc9JezmdzIW1D30xO0D9ZuoRTVSDw9PWJg0
	52XrLoHY7B3+A/Dix4tm4Guqb9yGKeSQo1Dgo6oi1YgE7rN50+juVRwZthljkS1hvak+01lqrOt
	7qm8EySoZHyQy8diGwn8fSs5tjN0MCIu7XRWvRdMAcXAsVNB9RoNLoaXzL7R3TsY/ydBPABAhs7
	EuVQfsUiRNQz+GQMc3Nckq9W58HuZHEUlmO4yurPVV2MhCr9ALPAQo9QpoBwvU+b8PwbD5RACMf
	Bb4b2K4DgcPxku1S8vhIWXQQH/egiIzoqHRyi9paMewlc3ZrAXk4/+ECWWpuSCgNraN8bKa0Sz5
	DrCT5VGxzz56TApMeNVNR88vYgFprEAi5oHt2Q8qeSR3AZPZlQJmgWgoUxOqlzuOXQ7VDKki/CU
	cWjW02R9/hDAJtvtNVqQEnRaNiQ60xw/ypHIa9bQhPFoWVVWy7ssdfGfI9aPClavG86gSnmLbW5
	bCBhe8zbFx2tJCnxHsivJype6kttJ+UfqzB3SJVL/yJf1i7eamF00VoOSWINzmWY6wRaFoe4OoT
	wMQ9Hl6p8DTDqkKGcwjScJ/pTSOZ2bzSIdT8enu1LOGby+ZdWxjc8P3LUSW+P55R9kLjoUJ9F7z
	r1yPoS1DGmW7rw6khCVLJlDnhuMUIE6JaeLqEzn3KBAfjW7b/1eB0PZVuEkW5nzwZXFlTi7ToK3
	dwV2AA1Ng==
X-Received: by 2002:a05:6402:2353:b0:6d2:48df:b916 with SMTP id 4fb4d7f45d1cf-6d248dfba98mr260728a12.9.1797864172001;
        Mon, 21 Dec 2026 06:42:52 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm1284935a12.30.2026.12.21.06.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:50 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:48 +0000
From: Chris Down <chris@chrisdown.name>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Barry Song <baohua@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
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
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayk66Bo09lQyS-Qn@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <1fcab34b-589f-4ad3-97b0-d2f71c1a24e9@linux.dev>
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
In-Reply-To: <1fcab34b-589f-4ad3-97b0-d2f71c1a24e9@linux.dev>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Ridong,

Thanks for the review!

Ridong Chen writes:
>reclaimed first. So I wonder whether patch 2 alone is enough to fix the
>issue.

For the cover letter's test it is, but not once everything large is below
low (see my reply to Barry for why).

>Chris, could you share your test case? It would help to see whether the
>problem still shows up with only patch 2 applied, and if it does, which
>memcg keeps the old generation from emptying.


Sure, something like this:

    mount -o remount,memory_recursiveprot /sys/fs/cgroup
    echo +memory > /sys/fs/cgroup/cgroup.subtree_control
    mkdir /sys/fs/cgroup/prot /sys/fs/cgroup/reader
    echo 300M > /sys/fs/cgroup/prot/memory.low
    truncate -s 200M small
    truncate -s 6G big
    sh -c 'echo $$ > /sys/fs/cgroup/prot/cgroup.procs; cat small > /dev/null'
    sh -c 'echo $$ > /sys/fs/cgroup/reader/cgroup.procs; cat big big > /dev/null'
    grep '^file ' /sys/fs/cgroup/prot/memory.stat
    grep '^low ' /sys/fs/cgroup/prot/memory.events

With 4G and 2 CPUs, current mm-new ends up with "file 0" and 508 low
events, which is not right. By comparison the classic LRU and this series
still have 200M, and no low events.

>If a full walk turns out to be needed, could we fall back to
>shrink_node_memcgs() instead of adding shrink_all()? MGLRU already uses
>it for memcg reclaim, and it computes the protection top-down and
>handles memory.low and memcg_full_walk the same way as the classic
>LRU, so we would not need a separate walk to maintain.

shrink_node_memcgs() calls shrink_lruvec(), which only goes to MGLRU for
memcg reclaim, and lru_gen_shrink_lruvec() warns on root reclaim.
shrink_all() is just that loop calling shrink_one(), so it seems a smaller
change, unless you object?

Thanks,

Chris
