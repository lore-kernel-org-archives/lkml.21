Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560024;
	b=sy7D7Nz6fttkkemyda3zUFVYmidUNGBVZcarH6gwbLcXT23czaRwOFKQwjG/AhC9aQUt
	 kpJazPZyHvx5oNXrR/1HqQ+omj0UjqhXgtN83Xng1kDGomq/GzLBPcPxXpqmuoTYFQdLM
	 BXHSnhAFgrgDFmTgyVVj3iST4Ki7LxHdr4mjb8L5gBkSHNbvP/orQklfL9cAgOOSFsFu0
	 hV7wnDgx9wskhdNML+mpkp/RIPB4dnJzjFBkTxbWvHyFBvTl6YaJLLIyzSbxXVwifO3kC
	 xTUZjgpjTWpL/IjaT647uHvpeFE9n64dIRGVjWZg2cVaMQ4E7zc1GnfWX325itPZY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
	b=UORVsQVCGK6wYn9W71HUYWY8hRVcwbaivLyhuiUW3L6qp8amxOun5QrJlkku1KqYkIcb
	 CetmqKFCfJSuhlbUGNi8eDJDhu6oLTSq9yBB+LH2KuzPj/5StAWRPpiWNYrMD8oc+ChjM
	 UWu3GybDlflaADOqVo1T1Prw+JQz5cRQs9TB6jbpbYzplcYVWq4S1sFTUJwaZzAgmNFYj
	 KfixgQ6SXsY9iA3BvLvpvCIWOxPpXaHWsP8+6SzVrbQAMGQ0D4O0S1mBybd7MW1UIsPrD
	 cOA+5NIFtvdB9XvVcBIddcdN9RgAjW6Ep00cMlxDSoykfMBQkBgv5lymocR/Br82qmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGCMTuH1;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4E8606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4E8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGCMTuH1
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so246559a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560024; x=1798164824; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
        b=YGCMTuH1zLfxYpI6DFG7c09kslaQhlfqKXleTwBAc3Ku7c4+LYsvQOehtAk9pjVp7Q
         twdS/BxHPud6oXzeBUAz2OrFeBznQCi3C+nx6Eyd6oXje2gMHlYUx42s8ZCXnNg3HJug
         AvYe3N062+KsXAqzKe6DT4PIzS3qcHryjXIbriAXn2ziALid6BzU47w6N0cJU1yxTbvk
         1H0REvMJhDhBJ7QuTpu4xINf6eGeGzQSevvlPv3EAFaOeEB3q4KS9S+uVjJtxoW+ffQk
         zcM4qfytX9adHx6NCHZxAuL8IzYqjrefrStvSqUKzMvTIHNm70WmmtbMKkGAAQN50XRP
         ybow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560024; x=1798164824;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
        b=jKW0con9WWZ72STf81JMnOOdRWZD6pKqobzdVuNWOFWUVSMPo9ys3GFp3kkuvKx+wr
         3rIZLWbWdy7VsiaP4Q51Bn40JxIGxx6KtPU0LobrmnbSwSftX1u5xt6+qW1Vu8Vx44lf
         Lpf2RbXLBGFa+3rR2eem6fj4ktz/tkLTTD3RvbvL/6SW78nVXvorAWxAfgkzgemr4CFg
         PezsoHcNsdWXlhyY7HTqT1n2TOLitxaDv+v2qyce+cyQWzBUvWvJ8K1xcrBt4pvjF8XA
         z0T0dJ9gsR2Z8311cZO13JtSs8rjkbAFS4g8KBrUxu3B32s9zm1FtrDQoLvYASNxNN8Y
         G5gw==
X-Forwarded-Encrypted: i=1; AL+hErHJF1tFvni7b/m8uwgUCzD3/rs/hAhc1UbOibD5F2YbYpVnQQdMOb2e3wPt3nmiNZ7ZYcd6xPsq9oseh3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzUNYDYdhhowio5Zz71qxYESZtMAhNJGbFnYkJ2npbZ7XIw7wv
	pwu4Fn3CIux22XHsXymdiBGD0ATx/ftDl3MHgHJ95Zn7103/4SjuXxTG
X-Gm-Gg: AZFdTZfy/LnvGHxjQqqHvNho1Jk82z20APW5K39PraFrp4S/uRxYpEmdmcKa5+9mrWe
	SU2eZp5hL2tVac7mVKQTYpvFTw280qkL4VcHGt+Git5Zvu9KW4ca3k6o3uH5SkVgAemAfSvOUdl
	ZNvA8+ZpUw8Y9cAnxv0TkD+kVte6pX7qPqYfvIbz2FAwVZaUA+pc6lgKOl9P6F0yQc42o4rxvPT
	HCdFiXt3yf7exeZbk0mkuSPrtWO/q7DCTO6rLJ0B+i2hgOn4wsHd/YQCxxbp01yBZujh908nNJd
	QiherBvWXe7CqR07RFTmgDCTgQomIEhGV84uGlH7KYAk4CFe7t79yJi/DUmMqJ4Hn8rIyrldYz+
	EHmhSq+33f2EzUaE7g+XUbbr4mliQ5pnsWlCprp2EhcN6KOK66zKiiSELGu4FeiaimpYFte8I6h
	iwQS7kW2zZ0QAdhUU2ORZbVKKDjy0KtCYzWaLtxXygLaEYp86KIBasOSerXYTHF+o37OeNXYU7C
	NHb0txRu07T8ZJp949rqztlhDuJUAWt/nm2aav3fDwfJhLtaQU3MaHB4+2vn5yZ7dhiVwPJgEEJ
	Tyi20ZjiskC4zM+aQMKQ6NUksEcT4Ggdton1qFVB1gtU7gXTa3k=
X-Received: by 2002:a17:90b:4d08:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b970257538mr2933352a91.42.1797560023580;
        Thu, 17 Dec 2026 18:13:43 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm18392871a91.17.2026.12.17.18.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:13:41 -0800 (PST)
Date: Fri, 18 Dec 2026 10:13:25 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org, 
	akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, 
	mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <aySOW6bAP9rbm1X_@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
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
In-Reply-To: <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>

On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 05:17, Wandun Chen wrote:
> > From: Wandun Chen <chenwandun@lixiang.com>
> > 
> > Real-time applications mlock memory to avoid page faults. If compaction
> > installs a migration entry in a locked VMA, a task accessing the page
> > can still fault and wait for migration without priority inheritance.
> > Alexander Krabler reported stalls of up to 1.1 ms during compaction on
> > PREEMPT_RT [1].
> > 
> > Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
> > compaction can still install migration entries in locked VMAs and
> > cause latency spikes on RT kernels. This can happen in the following
> > cases.
> > 
> > 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
> >    which checks only PG_unevictable, can select a folio in that window. 
> > 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
> >    still set it after the folio has been isolated.
> > 3. A partial munlock() can clear PG_mlocked on a large folio while some
> >    pages remain mapped in a locked VMA.
> > 
> > The series is organized as follows:
> > Patch 1: adds a per-task context so the migration code can detect
> >          when the current task is running compaction.
> > 
> > Patch 2: makes compaction skip mlocked folios and check for locked
> >          VMAs under the page table lock before installing migration
> > 	 entries.
> > 
> > Patch 3: makes the mlock walk wait for migration entries it encounters
> >          when compact_unevictable_allowed is 0.
> 
> Why is this so complicated? For try_to_unmap() we already have we already have
> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> restore a missed mlock while at it).

Thanks for the review, and happy holidays, David :)

If I understand you correctly, this is basically what I did in v2 [1].

I passed the migration reason to migrate_folio_unmap() to check
whether the migration was initiated by compaction. If so, and
compact_unevictable_allowed was set to 0, I passed TTU_RESPECT_MLOCK
to try_to_migrate() to prevent installing migration entries in
mlocked VMAs.

However, after some further analysis, I realized that this approach
didn't cover the split path in migrate_pages_batch().

migrate_pages_batch() may call try_split_folio() to split a large
folio. For a mapped anonymous folio, the split path also calls
try_to_migrate() via unmap_folio(). At this point, we can still
check whether the VMA is mlocked in try_to_migrate_one(), but we
have no way to tell whether the split was initiated by compaction
based on the existing arguments.

I was reluctant to pass the migration reason all the way down
through the generic folio splitting APIs, as this would couple
them to migration-specific details. That's why I introduced a
per-task compaction context in patch 1 of this series (the
approach I took in v3 may not be ideal either).

[1] https://lore.kernel.org/lkml/20260707125925.3725177-2-chenwandun1@gmail.com/

Thanks,
Wandun

> 
> Can't we just mirror that for try_to_migrate(), and fail to unmap / install
> migration entry when walking the VMAs+page tables?
> 
> -- 
> Cheers,
> 
> David
