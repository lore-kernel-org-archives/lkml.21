Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895053;
	b=Hvis0MBdObj6s94+gjEL+LveLFDPQIfuNHvVbvClaB4MUpQZBrv5r0FxAsGJFP6o32n6
	 oM+XnFDDl3bLtoeOy0nAPNdVq0Pz2Ds87bhT2QzopbZ6a5FQxOXCqljgk0Iyl4kwLKfmQ
	 WmX3rfpTMnSduM2C40YtwhlY75ZgU9PnwC/xLHNF/HdyfLvJmmEixlz7ar6icJIoI0Ns5
	 iGDqGcLF3SPvGn2WijMszTLKp3JHGEhwS+7zcpKDOXrFFUvFRR8JZzoDMWmb8d8vqDbXc
	 MFQr+UP2FPva6IfV5S01/mj9FaaupPhP56L5YeGvUJV2OnooT4PC8T7RWJnOvLoTFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=uWsxje2ZQ8ul0IrCDSjarbPKorLirMf/V1/dCGa2tw8=;
	b=dhSBec9Wdz0E/fhbGStB95jCcdJ/j5N27s8LrQbDOsGmbKQMiWv/x8IpfmE4gllc5ybr
	 qNISZj6+xZs+hvthf7kw6bGnapFSHH2ABGv4qIFkfN/6hN40DIaEjZq8TDZCFQ868aUuV
	 Uugz23OeiR01yC408WNMMBAXr4WVE/mCDMJhGW2ngmI9A05mn3O32AR91UHaDc0lclgA9
	 vjJyK6fWFYXXfY9494Wek9kP4KhtQ+shrQstGvePigYH8jPKuBZzCv1rUhaTNNMuxioQx
	 +58OVCrnQV8cbkVXZvY/x9vJC9F75J47AGMDHFAOvDSKbjGTUwom/Wlrnc4rvDoPTWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="nWXqngm/";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00511606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00511606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=nWXqngm/
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94962d80d34so30776285a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796895052; x=1797499852; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uWsxje2ZQ8ul0IrCDSjarbPKorLirMf/V1/dCGa2tw8=;
        b=nWXqngm/hOAvUWAijhZl6gvnWcWUq/p4Ax5PbMSbA6JPqBYQxazoLYlXPcuuIekhHP
         TevcNHO/4gpmrSaFivvYhxJlhIPntxqXO+V3IWmDc2o4RlKmMA7EAdruXuO4D8nfqCX1
         3eqbw78YGd1jbG4IPPMV/5cE1CRsrQP5QQvgxd9sCziRmVuDIgDDUp1EudlUGT8vOe8h
         wJRkJNjvfGKJbDfU4dvpwAJgH05M75YOpY0oN7nB4GVkcu8sCUf7cMxl9TQ4jwURzUT+
         uRHHKpcPz5zp5+4VfYKTXdlMGpd4ROFTPg121S10r0YoXmTAeozexYsKprszJ8fX4f5i
         Nvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895052; x=1797499852;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uWsxje2ZQ8ul0IrCDSjarbPKorLirMf/V1/dCGa2tw8=;
        b=Qf9VNMr3XjeXzkJjSzoe1xNu7G2sV4VJHg+Fc3b+CBtS1sDJEU19s/Q2bu9dDyOcVz
         N1rihdCspK01T1nF9laYQRvMa+YpZGgnWCl2mHz3S24WuQLGmsRnL/2J+7gMhrmR9KAc
         EM/Ie/2sxw2tfvRkGuZiLHbB1rI8UftpSsx8jbiolMce9z+DiA9BlFlG683S739fwMw0
         bXpRpsSqxkR18Fk+l8K7mWBQyW9JXUCLHIs63CS5b9JJW5rtx9O9iu2qEoQQhdNY56kh
         IVLSUPvxtYB1bQj/87+obFPFtWZmVmy15XqSSLk1lJavYPwvVe1PgAkMO48PkAOWrJ3Q
         JwCA==
X-Forwarded-Encrypted: i=1; AL+hErH0DmYyLrO/t6sSqOQBQJD9eze1jeI/gpKkO+uxmlro3BLW5PMwoNzZIpcQKyNAek5UtJubCz+vbCF+CSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qw8cOY76HEaIOgssyKb4K0+yeX1GmzjW6M+ROhPkxtJXPQ5hb
	UjPSfWxKwJo91swNOJ2fx4sQclTu48+UpycP19sxfcLXVmafzTGt3m4AZ0KfM2pKmOA=
X-Gm-Gg: AZFdTZcCsCjZ+ZZQIKGVkG3s/wZ7YFOPfLJk3x0Qk7RVm8Ju/FvHgnVBCTddxEaQmqM
	parQy+/b2hvpFkZQICmm8TBgBXxPalItRqFNDOuD9fIMh9fydN2RZJ9j5aHM3SxxPyhKM0RzD9t
	0Mof6yeFA6Zm0R1yZ5YfOSe5zYuzJzETBev9TfhAsBe9CMukeh3bi9ByTGS3TKoo/kqWVmeNVVK
	TwzuYQJW3Bh0Iq3HElJ5/BKqLpSHeHGRppLFGCf5MPWLcQZpk0QkHrfJJbnG5RE5ORCf2fCuHFi
	bt2jVrzI6iOXvAPQpc04y8Sprl+vdmdYZIje2q8sJoSvuA7xKdWcZGjXtMD0nIYoh8FSiNFHYAR
	nYSGPAsfg+3h7970Ss0/vqbEJiEZJVLwCW6MfVeFeUZLBHWn7elBj96L8rdwMxuXOg1q0jQSDtY
	YB/qhUKnuG8Lo7jeUe+dfXiMy9T5w3cgvKYfTpKQEQ+/GgjOGOy0EAT6Lk4X76FGl2weDgsWaGQ
	3aoTBaHBr1K69qGwWnzvolSjZH1MbfW2hrHKYCYwHVUcl19e4L/INdN3kBl9osfpTiIGZ/gj/2w
	aPog5/4n8A0M6FsMzsYHg7YeR/l2Anf7SifTQAlPW6w/x4rgtaXGAeve3csi7kU5YAVU5P+hJXK
	w6E/PtSOFsjHHzNJZZ+BAdHU1E0s7
X-Received: by 2002:a05:620a:4409:b0:93f:34c9:9252 with SMTP id af79cd13be357-94ac2f2dc2emr950494385a.55.1796895051784;
        Thu, 10 Dec 2026 01:30:51 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac444d7besm399561585a.33.2026.12.10.01.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:30:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/slub: Respect MPOL_BIND when taking remote
 partial slabs
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrea Righi <arighi@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Vlastimil Babka <vbabka@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Quan Liu <qualiu@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
 Seth Forshee <sforshee@nvidia.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <axpWoaMu4f2TbPHV@gpd4>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <179519202192.412063.10960263756664574511.b4-reply@b4>
 <axpWoaMu4f2TbPHV@gpd4>
Date: Thu, 10 Dec 2026 04:30:47 -0500
Message-Id: <179689504791.3270528.16745644462893659237.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-10 08:37 +0100, Andrea Righi wrote:
> Hi Gregory,
> 
> On Fri, Nov 20, 2026 at 11:27:01AM -0500, Gregory Price (Meta) wrote:
> > On 2026-11-19 17:04 +0100, Andrea Righi wrote:
> > > +		nodemask = mempolicy_slab_nodemask(gfp | s->allocflags);
> > > +		/* new slabs for the refill are allocated on the local node */
> > 
> > hm, is this true?  I think it prefers the local node, but with a null
> > nodemask it would still fallback if memory is short.
> > 
> > Is that ok?
> 
> You're right, the comment is wrong. refill_objects() calls
> new_slab(..., numa_mem_id()), which ends up in __alloc_frozen_pages()
> with the local node as preferred and a NULL nodemask, so it falls back
> to any node when the local one is short on memory.
> 
> And it's not just the comment, with the patch as is, a bound task can
> skip usable remote partials and then get a fresh slab from that same
> remote node anyway.
> 
> Would it make sense to change the order for MPOL_BIND tasks (with the
> local node in the mask) instead of filtering the remote scan, i.e.:
> 
>  1) partial slabs from the local node
>  2) a new slab on the local node (__GFP_THISNODE, no direct reclaim,
>     allowed to fail, like alloc_pages_preferred_many() does)
>  3) partial slabs from remote nodes
>  4) a new slab with the normal fallback
> 
> This keeps objects local as long as the local node has free memory, and
> never skips usable partials only to get a fresh remote slab or fail a
> GFP_NOWAIT allocation. Everything else would keep the current behavior.
> 
> Whether this should be default for MPOL_BIND in general or only with
> slab_strict_numa is the open question from Harry's reply, I'll follow
> up there.
> 

this all seems reasonable to me, but i sort of hate the interaction
set_mempolicy() creates here.  At the very least we're externalizing
fallback logic from the page allocator to now slub.

it's making me question whether the mempolicy is the right tool here
or if it should be done through cpuset (or maybe home_node if local !=
preferred).

-- 
~Gregory

