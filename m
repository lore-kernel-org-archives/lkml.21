Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133615;
	b=pSiOrWA+V15CVgd2D88VxdKmO6PgfZdebOkKrtaQDkTMiEa0fA7jjrvcXqMgx/PB3Cz0
	 SpAVBBDc7f1kxs8VCyRPp7zDrIXuO4aDfQrCyh/yXauqxinDKb3aVn2vBkofCOOJK+6Uw
	 Bz/yImcs1j7l8Atd99aMLZlFmbtyhae5KjZ5snuZVhcXSUuRRiy1sweLnjsGW6zxoIPOT
	 2nC4h8wDnsSRuHo06gu7JOniNvjFJpAeN9V0Yycspe6EKMGLTuuPgTHdcnstEQn2xhmtQ
	 amD1ez/gazUhRG83TVaPAa4DuNb0qcdLh7/WlZ/RM9l7Aa1iIiGjGYWeIFmhLcVEabA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
	b=uDIQioykSefiESJkxGctHC4x7BDVOU3dHuhF6umoE4BblReS2Z4CCjmid9XI6YFrLG+h
	 FIjbe5SQ0ilDKj7s1Bf839eGFWHPqhMeVV9VZMZqE/eWd2gPdqzvB4N54Hi72gjQBxtw+
	 XVtXu84dA43LNEzherp2A4H9iASfj244+oyJ6HhNV0OD0QA1Kc6dYqc/u/452RPI7WL78
	 PX7lret8wSjAVmp2VACT1Z9EWVIoapbVfruLcKqVjdj9HjNCvXdG7sFDAxg9d+NP6CkGa
	 9A9CGy16TlbcGnaU7cACiRMG3fCwFf7j5E+m+72+okxUfg3eilURRv7kqkIfScLLyOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HOYu06gT;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90543606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90543606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HOYu06gT
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9496317b730so1330862985a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133614; x=1796738414; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=HOYu06gTwDq+Q6SRACqbyqnHBt7345+A7iHcfx+b078mTVIAun/2Qk4d3/VPstyyi3
         kiyW2OXt+/S6BQd20npmd9a4/Oh8bzFQ9uD8jv1dzvtKZx66OWsRHMGh410iLKlgUoON
         S2YhKFcVABGJYtM+enhLrRDJEWDlGmhGm1jCooTx3Q+7dEUULQxWj1semgd1Xp5OL1XO
         wFI1fDCYgFD/GqL2mjvGTcZWkQFc653M+ah26vqVEEdvrS4tucXqmo6UWciyMWYsdLj0
         eysHnNFHWgEOKW586aqxajZ3gUyu0ZOsqUlFaLEMUm48EMLN618sz1fvnsXsQBsKfsNy
         bdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133614; x=1796738414;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGRS+4r7C3Hrw61zIFjNq2OhNW/g7Qgcqb4g01Mvvww=;
        b=cxgFqa3SdE6W3mky9/+4dD0C4g5YN1FxTW57/nqsZBVzcLBVUygsFHWxxnBqKbrrdZ
         Imq5vh5b4jv60ssiXBn2jBB/UFqX6KTVd7WHHK+9nZfAKvGLB+CVp4PW9gHXRu/6pxuu
         a8ug1UfyLSCBqRSkR7OMPvkRM/iAyVOj0KJ8v2e3uT8zf8URzRIu+Q4Yq1H65tmsPI/M
         9CivixQN5J/bpjUR2jsIVTGDDfsripezASg8XApE5HtT6xeG+YRjMtsyrkJX1oTLI4FS
         +a7rnGM5El7zs9vptAqx0x/lnuW/3r/j+ptJD1OZQMjq3FGDT+LwX/bQr/DZoBxwk9Yh
         DtrA==
X-Forwarded-Encrypted: i=1; AL+hErGdP0ezO3tvFIo1ji43OEN81nHBykmlWfw04IVba79TZQI02kYUJvfoQUV/Qv4BMk2pcRD/7ymVn7qJPE8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aZqhVC9Bv4uoTmNIesZg8BxnhWohCSAJ2pTJV1lepr4atFG0l
	+WZKouyEFr09QC/T6Cacvg1cui+1dbkXoa1DnSMz9jwnChAkIfqNiBvN0o1Ndy/VP7U=
X-Gm-Gg: AZFdTZcVRyVo0h7FzTaHMZFbwWL7i+tNCujyw6RnV1FElsuXexj0+OXok/Tfco+5Mnp
	UTncuESHYh38UgcJOHB6rEh1/7/pSiqD689+9tEnIYqde+6nEwXJ2YXnYVOzCUmJgx/132MqDlE
	tWyaprbk3JssZ6JmUOeiR4295YXLWeAvOOmK6MgysvcC/fp8QG3vAkZi1pvL7R9xeYJpZVbzcGp
	5/itDqkAhtAZ9VSwbZsgi1PrQQ82CRCiU9BEhAxbOvn48RukOclKVCjBgT83XHtPD5bZkQ17uq+
	A6mZJbu886Tnsvq2KGujHF2gidsglgVAHiId4voA+F4D1T+W+mTg3Hs4Hm4WgRWWhaw3INrUNNN
	AcDQXI3lWkH8iBqRdLof+XwLxSRDW6+Zu/K6lYV7wHZpJmn8y1K2fE6fBx3kUB6GIqF2za/6Rup
	OOFmrJCW0IvhvoDCs2C7hmmlNdviLO2e8SOX2ZvcoXzaAFWOuZfeLRmf3H4IpknE0caIHnZsPYe
	8TiBt+qt0+vCw4JO7otL24074m96jPg8ZsbM/hVnVWQH8GxGgDzouArSXIl3EwwhclpmdD7A52z
	v3LaEaDB60KsK/S8vCt5NHpB2RMaJxDQ8AMOB9ii8Q3SPMt7WGNclaIi3NDlrpL5Gy+8oDnt0P8
	EDLNmG+M=
X-Received: by 2002:a05:620a:4492:b0:944:14f9:8ef5 with SMTP id af79cd13be357-949bab1290fmr6686616985a.59.1796133611048;
        Tue, 01 Dec 2026 06:00:11 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a536b891asm231625485a.9.2026.12.01.06.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:00:10 -0800 (PST)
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, 
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <5f6a8c3c-1bd3-48ff-bfd2-acaff2ed477c@kernel.org>
Date: Tue, 01 Dec 2026 09:00:08 -0500
Message-Id: <179613360848.412063.4518613320510841501.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 12:58 +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 12:44, Vlastimil Babka (SUSE) wrote:
> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> > Gregory Price (Meta) wrote:
> >>>
> >>> Should we just blanket ignore mempolicy when spinning is not allowed?
> >>> If another mempolicy gets added later we have moles to whack.
> >>
> >> Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> >>>
> >>> I think then this just becomes a slub.c-only change where we ignore
> >>> mempolicy is spinning isn't allowed and always prefer local.
> >>>
> >>> That also makes the behavior consistent - no-spin = no policy.
> >>
> >> I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> >> this?
> > 
> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
> > tracepoints/probes that do their own thing not related to the main code
> > and its policies. Preferring local makes more sense for them anyway? And
> > if they get remote allocations, the bpf programs will just be a bit slower?
> 
> Cool, could one of you take care of handling this in slab code then? Would be
> appreciated :)
> 

still recombobulating from the holiday, but yeah I can.  Vlastimil let
me know if you've already poked at it.

-- 
~Gregory

