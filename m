Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816981;
	b=ibxBPlAZRgdWbwNaw2AQx+KNprOe5XjG9FXI0QmOFQvBh/1BOUB/ahwQ4UOedZ7J1H3z
	 rbktedcOXCkRl5LP8xOn7iwQWTQsE4hP1yeVqryOq7eaV/6kR3CcQSO0yzfW8HykwzFDk
	 3YrjyQLxZBTQmw7VFH/QTT7RvQXAZbjnjYAUqYL+KMM0qI8vInJ8tVF2PYFliiKhu5auR
	 +Bs+7fjxR12H3NA5Ma3tS0R/HyRd+9R6+ZvfLTXtAUFyddFg6gFxiPORoilN4b4VZugnY
	 7kMYj21RMox1o1nOzxxG82Eog6nclcYbabrldSFgvF42AAThvefJFKuWnEcM4yfy8jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
	b=eA76EHQafMlHNPE6lZIXxolJ655uA+/0cANwblG/d1slO+Ai8KN9SEt9sr3uBuA6AF2G
	 kOuW1CpQUaEebbQmVcMbDIB2Ze4N5xR743Rf91dUeuDAukSwPxiPAZlKtTeLgrYp0rQ2A
	 fVIFvK4SC6HWwa5U9jxjagTZHT4GAL7EmDk0o6Vlko4ZDXPskWR/bw9gdvdrmB6FL+LGM
	 n+GqNG3Snd9Dfe3ePwcBv2QHdwNB12RglseczTpJlhg0ALLLsPvNrFPHfeEk3X/rBhqfp
	 YGN/+9X6J6Wzq6ADbW8S3fe5/43CJpIxhCVu+rOdo1HPNDAT5/W6mGStp9rOY14xgHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkKX0iYu;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C645D606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C645D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkKX0iYu
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f56504183eso3082895ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816980; x=1798421780; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
        b=bkKX0iYuscc7cU8Rx9cJrDUuWav1K2lkg2+YemHL1QtsiOCECdALD3UXWBCcnp6TcV
         +CDKmWOrWF1JitaC2JrxM3a4O2IkAuY0zLD0tqkSIPa8tFx+JP7EQGoUpDihI6bPBM/6
         47ZbJoRk91XjAzZrkrxHR1S0m85L3l96NSuEKIa5SzBV3e/0zppHG9Jiu9BS2oIOtlOD
         0Krm2PwKgjqqERM43fd/HAqTzgObivO61R45LEJDwTfsTiQBMQlKuMoCKx0XojyV9JqA
         WwZckA9ESd/8F91tVDiNO3V65NIutI8x/k9uonvhU6OZlNAITehdpx+YXR6XOstVX/EZ
         OZQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816980; x=1798421780;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
        b=XOVqXr34cle+6iG3BNdmnDBW4xcMbsqoSAhQk6BHiWVpXa1B5wxxg4mviCBJe3u3Ja
         k4ks9AN3EO4QBaqj/M2mQyNYQOMHhuWHfb8MA/VFPKdkFgkfqAqold3d3XIfyU+vJibP
         CS2YSiMyu2SzsiXWBTZ5AjDSspsmfRDr3WlwgJyvm1TTDQOmIsAWUqYhtZtzeG8JgcnD
         9wZn9WbywDSlGlwFRjOPPimPvwRItsEkWDmCFZWArkzfyziDv1rwB32u7utsBpaSqzvs
         EUn3ITIeYyn774TBg/h+mbXQBAMRQpkZHobtBUM1MgDdUAVtjsLWidSFar9nhWgn5jHn
         p+Tw==
X-Forwarded-Encrypted: i=1; AL+hErEvhw6AW1GiLrcvCjaK+jZs2FBB6AHBn8WuTsauc5BekxJh4wNGeAvQQvufNMYJYHxHmSbqDpA5giDGdQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSpDBkBX5D6MhfaaoeH0KUuJix+Qgr+r7z9nRq3mGgcpbS5AJ4
	WGCb85mfBw84btKpeHv0rFNOyzUeEqGKHbtRI2atZIAD3cPg2631Vh9K
X-Gm-Gg: AZFdTZeviLFZg1YcrLtoP/v+ZnIdni55SQbZOi1Q0BaBSVvOfb9n8pJtBEzHn/Io39H
	QmQe+dWhbaBi3ibhv19+2AKqROdAzHgVWDnRVP04ombLdx/gPCN/K/nk+JrrSYTC9qvlZwIxwkS
	A6A2EJMJg4JTtfl5sgUlorVC5QcIDRgO2me1tSzGZSO4Lc/IgJCP0X+4QQUsAs1P9ipd/s3fIYd
	bWCQddBgpy8FpaLpxpLoo3Ea4gR6uUoi4dW9ZxzPcphq1+YJJTJ83do9i3+x8XynPURFfwwj7Nz
	sr0LfNZPz7nADdy3iv1Hyuadnp/LknD/A9JC68BiaQq4YbSZOFYUqtmoutfaepEnBXTggXgdmjb
	K5EWC8cRpmbb3SfW2YoItBu8KCRqAr4hbGdfb4VQM78BzIJeb7ddMntAfa8iIxqykK6T71OEeb5
	H0ULjqW/EinqIANjJPtlJ0DZBZbSruKnJM99AVX+qGj0ESuF2pcKM0gFolow3PUVzvjxazBLkPs
	ECSFXerzgG9EpbDWEIj1G2h2YhYhh0hVWQ33wV6lVvbJgmLhv22VrFpzyfGqoniB4bCBdDIOsHF
	5GMprBtWaksZT9UA8zmlvuP4TSvPG7VZOP6zsmhUU7zjpctozA==
X-Received: by 2002:a17:902:f548:b0:2f7:41c2:9dd9 with SMTP id d9443c01a7336-2f741c2a08cmr4760375ad.6.1797816979943;
        Sun, 20 Dec 2026 17:36:19 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dc6bsm32702055ad.10.2026.12.20.17.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:36:18 -0800 (PST)
Date: Mon, 21 Dec 2026 09:36:01 +0800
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
Message-ID: <ayh_-CoSEzNRYvkN@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <aySOW6bAP9rbm1X_@PC-Lenovo>
 <11e83692-3742-4285-92a9-9d53238a5ce8@kernel.org>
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
In-Reply-To: <11e83692-3742-4285-92a9-9d53238a5ce8@kernel.org>

On Fri, Dec 18, 2026 at 09:57:07AM +0100, David Hildenbrand (Arm) wrote:
> On 12/18/26 03:13, Wandun Chen wrote:
> > On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/16/26 05:17, Wandun Chen wrote:
> >>> From: Wandun Chen <chenwandun@lixiang.com>
> >>>
> >>> Real-time applications mlock memory to avoid page faults. If compaction
> >>> installs a migration entry in a locked VMA, a task accessing the page
> >>> can still fault and wait for migration without priority inheritance.
> >>> Alexander Krabler reported stalls of up to 1.1 ms during compaction on
> >>> PREEMPT_RT [1].
> >>>
> >>> Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
> >>> compaction can still install migration entries in locked VMAs and
> >>> cause latency spikes on RT kernels. This can happen in the following
> >>> cases.
> >>>
> >>> 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
> >>>    which checks only PG_unevictable, can select a folio in that window. 
> >>> 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
> >>>    still set it after the folio has been isolated.
> >>> 3. A partial munlock() can clear PG_mlocked on a large folio while some
> >>>    pages remain mapped in a locked VMA.
> >>>
> >>> The series is organized as follows:
> >>> Patch 1: adds a per-task context so the migration code can detect
> >>>          when the current task is running compaction.
> >>>
> >>> Patch 2: makes compaction skip mlocked folios and check for locked
> >>>          VMAs under the page table lock before installing migration
> >>> 	 entries.
> >>>
> >>> Patch 3: makes the mlock walk wait for migration entries it encounters
> >>>          when compact_unevictable_allowed is 0.
> >>
> >> Why is this so complicated? For try_to_unmap() we already have we already have
> >> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> >> restore a missed mlock while at it).
> > 
> > Thanks for the review, and happy holidays, David :)
> > 
> > If I understand you correctly, this is basically what I did in v2 [1].
> > 
> > I passed the migration reason to migrate_folio_unmap() to check
> > whether the migration was initiated by compaction. If so, and
> > compact_unevictable_allowed was set to 0, I passed TTU_RESPECT_MLOCK
> > to try_to_migrate() to prevent installing migration entries in
> > mlocked VMAs.
> > 
> > However, after some further analysis, I realized that this approach
> > didn't cover the split path in migrate_pages_batch().
> > 
> > migrate_pages_batch() may call try_split_folio() to split a large
> > folio. For a mapped anonymous folio, the split path also calls
> > try_to_migrate() via unmap_folio(). At this point, we can still
> > check whether the VMA is mlocked in try_to_migrate_one(), but we
> > have no way to tell whether the split was initiated by compaction
> > based on the existing arguments.
> > 
> > I was reluctant to pass the migration reason all the way down
> > through the generic folio splitting APIs, as this would couple
> > them to migration-specific details. That's why I introduced a
> > per-task compaction context in patch 1 of this series (the
> > approach I took in v3 may not be ideal either).
> 
> Then we should look into a way on how to do this cleanly I think. It should be a
> migrate reason.
> 
> Maybe we can derive that from the context somehow, or forward it in a different way.
> 
> But IMHO handling it like try_to_unmap() is the clean approach.

I agree. It would be cleaner if try_to_unmap() and try_to_migrate() could
share some of the mlock handling logic. Thanks for pointing it out.

As for the implementation, I don't have a concrete proposal yet for how
to make the migration reason available in the split path. I'll look into
it further and follow up here to discuss the details.

Sorry to bother you again just before the holidays, David.
Merry Christmas and enjoy your break!

Best regards,
Wandun
> 
> -- 
> Cheers,
> 
> David
