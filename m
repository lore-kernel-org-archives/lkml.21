Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860659;
	b=4QA5D84DgCrycZ14QtD+jV7VeSCFbz6zN5INlnMBtYZCcvg2y/IqYLDnzGihZxnYEUCR
	 PymmMP5STb4j6VnrIHNaBAS2pEEw77OzXAbFM+iFEjmdRZab6znR+/wITN444Y3kpczQN
	 1K+yQ4k+mXAoY2vQUA4jqONXj0K6XkBXCTK1lrPXRPU5Mb1qVQMtzavzFuk7WyAWp2AG3
	 //xYG4FhOdfKEhODZFwIjF8vhZznmkCh2df2SQvGYD6nM8sdD82G+LVwzdJfLDBPUPgDB
	 OsA9HIgeC6cANSG16XeRe9J8jRGXg4skBEofQaSQkGk2McCWmSUT27tRBRDqRABDu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6lMV6sut+FYxG1KpczVKkTLqqdkSjHmE+w6SjI0A20U=;
	b=GKOQ8CeaszpanwcCmoV6CW+nihdxItClLyEzCgrQVAU6zj5Pr/w8smwK4TPtbMNvNxYb
	 I1FecpSIF3JHBMVs6x5Wa6373uTPda+G9q3O140GFkDUt0bb8h0GYxAuo7JQhruAWd9Ny
	 bJLZCqTANopOiQe3i/oMicwrgDhdI3Wnp7E5EE3JLoQliJJWAHHwiu9Yr2iaQzHkb2MwD
	 l15Zy0fi2wzH5CKrxvXq1b+xwprsTN88zOyTx8b1yqTDEZ1Jv4Se/I1gVZfnYi9zZ9hYZ
	 mlIMswpcUEaHGVNYfmrJMlJ+guLkSMQRDviltkXqla7dEyWv/GH2hy+6SxMig9mZLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uOZ51cWC;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CF4606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uOZ51cWC
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-945e6d9ceeaso153344985a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796860658; x=1797465458; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6lMV6sut+FYxG1KpczVKkTLqqdkSjHmE+w6SjI0A20U=;
        b=uOZ51cWC4O1wXvNTqzuuoyB6/VR75FjWx7VrrWWdmdTgJlgEadZrFbTbAZirOrsfVO
         AwQF1IvhoMzHmK3Y4wBPSUO1uGofEMJOWbEmMJGOl8SxRUad4QB5vjVCyCPZ4rjoAlFG
         3t9LzvshfV4rqAusUn8Kkz/C9iLh2v4qkIbouEs6efEmkvcv6Ew2qtjUbTo6SNqt65C3
         5LQYqnU43tnSbCO4mfBBNgBb8PTmTyc3T0Z+SRVHjm+NhTV6vvpxtJ5qnres5EqFfRPZ
         925oHe00pKJMICwVcZWGLxHDsNaG1lsFfCPGp2o9fN/aexRqz2n0mLVDthNcPI9/y858
         sZSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860658; x=1797465458;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lMV6sut+FYxG1KpczVKkTLqqdkSjHmE+w6SjI0A20U=;
        b=GmRwZGX3ThYZgATfFslu8bCHcYpBXlItSeHYJaKFFi2zjzWUinN8YYZDc+tzLNDBBT
         dfEn5EnMO9QSks0EcKcO+2I9X0EKCLEGzUqX/23D/fgsj0xfsNtEUKV8AbVQ1XXCeF98
         lCq0/04P6gufXd+1ma2r4YvgUZ2nh+Vwd19KIn+i8zkQb3oCwRRE8KaStwsI2ugaepYM
         2lmhj+R5e96waSmXXhQeMwZuTw9aSDMahKceSQWf7y+XoCm7K5Lq9bJ441lfjO9yV8R3
         M3dCwNoahQ+Nwuxzt78eYJHG1nh2A5gxhfUqMYTsuOQZiF7YSPqi7zKzfe+v04da/nyb
         Is6A==
X-Forwarded-Encrypted: i=1; AL+hErHQi2N6gsSSXMXGv2u7Znn/lYczyqi1UKEvLZ9LrthJIo7jciZ7tJ1B4ZJ8WxcOfF4AS2j22npwv8eeMHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nD3t7/U+H02KgL4awRC87kcr3EttmfQB5wD1lBMrsxmuqNR6W
	PS9l7oqLGAVuT4qnTYFxxSEawkbTmGyItW4kYO2Ny4d6d6YtLNN/gVQBNpbaa9hokGjIFN7aK3h
	0lCPr
X-Gm-Gg: AZFdTZcxABj4YDZgxIPAY3c/f76Y/B4iX/2Dq6408CZLJvFsMfJQw8+Eqc5ITT10H9N
	43sDJsf76RkgoN95Tc89qp1TYBgTSi/BhEh7ncsKDtzD7dF1eUYnsL7oLz5kHFJ5C4z6uZ0qFK6
	SCIGWgw0MGG8zjcyVuf2ZBE2xWLBHxycpdgJ8WphFLR3D1mHQ+BkHOZoimtHn/gpPnN6bXSdB1x
	L78rUpkINfOnVY5b14SGhx8oYr41MV8tiGXyNqmg5IBlYQEP8PQQv6aYfCWUoSwGDupn/X2SzSx
	eIYPB9MZAcjm1W6Bog9eysgSkBCC59dwp4otNHtdw2ZmfdTtYKY4wUD6cZ78qfQdKQ5j62PgizB
	0d0XDOaP11+wGbs6Es3V4MHfA7PZEJLalsq7/9AnQJh2BejTfy0ct1Y4a4mUFsxNA1SNLrY34nB
	4HhqPv4EHiRZ8GzPfZ6a/g47kpo8xAAeMxQ0fTFif39NcYhTo0/Ge0Un6Ie5OVYf+WLJcALxbup
	IcE1hBfiQhgJEFtn7thlyx41jWJPjvLlmHq5BYWI43oY9JYDwg3R+1R2RfWTHzAhjPYPyVsytIa
	zmNttzw1zqJdzkuIDUbiSWX2Z6hd/heKCU9F9/4IDmdC1i/A4UAIAg0HjTKp+PjgOtAS+Eibc7C
	fQoIR62I7d3oyiMWxwbrRoNsJ9HVm
X-Received: by 2002:a05:620a:4145:b0:94a:8bf:19af with SMTP id af79cd13be357-94ac2f68b8dmr732465885a.30.1796860658227;
        Wed, 09 Dec 2026 15:57:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm299538585a.40.2026.12.09.15.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:57:37 -0800 (PST)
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
To: Harry Yoo <harry@kernel.org>
Cc: Andrea Righi <arighi@nvidia.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Jan Kara <jack@suse.cz>, Quan Liu <qualiu@nvidia.com>, 
 Lee Trager <ltrager@nvidia.com>, Seth Forshee <sforshee@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <awbyHcZjHYvOizeI@thinkstation>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <awbyHcZjHYvOizeI@thinkstation>
Date: Wed, 09 Dec 2026 18:57:36 -0500
Message-Id: <179686065695.3270528.1574394278178072385.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-25 15:08 +0000, Harry Yoo wrote:
> On Thu, Nov 19, 2026 at 05:04:30PM +0100, Andrea Righi wrote:
> > When the local node has no partial slabs, get_from_any_partial() and
> > __refill_objects_any() take partial slabs from other nodes.
> 
> There's a tradeoff between memory usage and NUMA locality and the
> kernel by default favours reducing memory usage.
> 
> This could be tuned by /sys/kernel/slab/<name>/remote_node_defrag_ratio.
> 
> > The scan
> > only checks cpuset_zone_allowed(), not the task's mempolicy, so a task
> > bound to a node with MPOL_BIND can get objects from nodes outside its
> > policy, even though new slabs for it are allocated on the allowed nodes.
> >
> > slab_strict_numa doesn't help here: when the local node is in the bind
> > mask, apply_strict_numa_policy() leaves the node as NUMA_NO_NODE and the
> > allocation takes the same path.
> 
> This sounds like an issue to be fixed in slab_strict_numa?
> NUMA_NO_NODE allocations should still honour the mempolicy, no?
> 

had a similar thought, also curious why userland should control slab
placement with task_mempolicy() this way.

wondering whether it just makes sense for this to always be local?

-- 
~Gregory

