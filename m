Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778607;
	b=n8q05Obtz2KSv1a46lpjknbxGYKo03ghLeEsz03A1YwQhn/a4lLRtv/VJnHGxCLypXh6
	 nLYbsvp1NHSs0uiflXgP8JX7h3/a0rb575i26/f2fXM4ywKKkCl1/AX9HRkUgPgy5Lmek
	 EnDDLHZRb3WNnsKTk6GONnWemS3sdSAmzfhxfpoRtN+HL5WgVkBY3oP8FLDBBImcP+uBG
	 hivEM6aXQdP+vVfGrqtFuAYXOUdS+eShp8dMsVIY4RkIM0VEoBAXXE+QjNWpZ1NZ0gXy7
	 GN4TuxKY3ahokO8UpnrG6Y1ygMQ6j5wdxHsRNoXPJdVhoCM1iQY6xhvgSemlWwkY4hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
	b=4AEuAnJwfD8eOtovQ5j6hDsRd1L2S3kvfqN9XPMuQw0QDUjwHUgsQubNwYFrqlQq68YQ
	 9trA47qnytRnoqEV99+vCULisMJU2sFjh365uK1YcaUudqTj3kBajg6XJVTXgZW2knQkW
	 xCvaXhiurlCpGC7zJ5SGsNkTIkW0IZ9m1nEOueTMVhjxc4bmDnArGSp33tmtFUKL0543A
	 bnbXHPNrdriGZIhXSgVhioEk41GuxANI29dxy0yppT1Po8tRsQwbCK2sRMPE0moH0cFE+
	 IINzNV6Q0sl6rneoRBxwTm1F4PXYlSWm9op3b9VrmEfh1UUar4juuFHx2ee3gRMAyQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hj2iijDd;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC4F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hj2iijDd
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4cd576f2aso1793387b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778605; x=1797383405; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
        b=Hj2iijDdJBHtkTnEhds86i+4w5imJAXpczwWEwGOi6UuE3mONLhPYFxnEFyaZhGspq
         YbDbHwwKKli45mVZJIa8+HV3f3pYq3A2kWoZAwBkxk2gWWmZwCgcJwA+S903ohtMuJEC
         XYW4/m5v3AvwT1OupKM02BrGmMEIJxXllklHc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778605; x=1797383405;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
        b=yUFAM5tYgjQQrJG0jDaGMzHAJpbxQBdOsqGlyiHdHeJGq3EEFgqiruVlK8Hp1j81+d
         hXwlYk118SjY/Rsjuf7EaKs7F8DnZ4VeH+ClWBzu7KX9RoHQyrB6DQ/uv/BwUBEycm/B
         N00CVqrgnu8h4dF6Gi0tSBpDAE1fEGaEbBujGshI88epiP5LYRsCh6MnVdcg0oH7WJKS
         p7nTiPputh70WKpLzDZOJWKbwfouUOxfAnlv8yUDGfZNWh5DgCGSRCx64nvKA+kvwTyL
         HMyPPwKT6nySnimvVW3VCUvS7SeIbdfFxfhO5Cer4/5qyj7fNJZO93KSJZHEHOUah2OH
         ePfQ==
X-Forwarded-Encrypted: i=1; AL+hErHRlHYhKYlG8xJfvy+z8PCZYjO4Je/MZYWPyuXeZH1Rh/szpXQHL/tDqwBRqx/KyZpbTb+qIAaL0k2q+wQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9epm0O1KEh4f4aR4iI0Dfx22knd1Ntnxspp5S/MiRi/ywXDCK
	YY4pta/nKJGl5auyPg6x5mvUwFtXqvVHuMYQCxEiwEZlpy78bMEzzDOjRZlEtXTZ2DU=
X-Gm-Gg: AZFdTZehSIQJT+CrbPFJjgJOo2y/4vWCpWrjv+Ur9sMEaMjSfpFr00iImr3kpaV/PcI
	77ruHdSq9h4RszS2L4qByHAiwvG11DhfvYcAwkEhOKp7pkWeCnaF0bIjEKXN5r2I0KRMuLzLnuf
	AsBcyVQxIb/NlWj9fkoJM7d8B5avt5epMHCUKsUugX0fcLh8G6EXuY7NlsXQHL1TO1CXgKqtyGX
	fYF4EKgVdjHsS+kSZgTDLJKfyO9JY3ucRlbXG+oRAbYpDkng95fy0nis0/QQkYl9Ct0Pd7FDwzX
	4u/sD0qAzWcfix7ymy3QClOk/yE7MnPznBLLlwokH0rXEAa8SDImlq2ZIXK/aB4dE6+o91hPTMz
	zro09coWACeH/Kdoye3fB672CCfY6X6tgn4e9ho6uKp09KsaXMxcHm3nRW/fBJfX9eWciDo8b7T
	7AsstZG2mMUo0qOLXPHfDaBQXEjmpJxOxvwsCM/M4/s+F+UQu0p5AB7WQUMx1HZYPBD2r5NU2/+
	DIs1E55pILo2qynZLXKApr/tl+1NhxHmCWN4n2JU7sfa9XEK1q46kEOuTdOgTXtW3MWnwKDbPeQ
	aauafVhx/d7DeYWngxOfyLnbw6wTG7H7cQXXzxciuP0VyVSISuYz2CsiwSmaZUhtjJNG1Rtlq2W
	iT9aebriPi1jxJdFOT4ipjERtiFtqc2mGW5AAN3ZE1UZyIg6W9H1+wtC9ScZK/bUAEwNNmqEovm
	ewKaTxZXz4LxlLs5ywIn9aR9srNoJOEE6gjoEAf0vwNjpfSFeYqlUZrGG2MKkMrXX+0qrYbGW+Q
	zX4vZXAx0CiXTF/1CE=
X-Received: by 2002:a05:690c:c511:b0:8ac:cbaa:1704 with SMTP id 00721157ae682-8b735a75044mr5938267b3.25.1796778605574;
        Tue, 08 Dec 2026 17:10:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73681ae13sm3572947b3.43.2026.12.08.17.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:04 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:02 -0500
Message-ID: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/4] memcg: speed up memcg_kmem_charge_page() and friends
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

I have been thinking about adding charging to copy_splice_read() path and
found it's quite expensive, perhaps prohibitively so right now. For
example, in a cgroup four levels deep, allocating a page with
GFP_KERNEL_ACCOUNT and freeing it again takes around 112 ns, but one
without accounting takes 60 ns. Tasks that share a cgroup also contend on
its page counters whenever they free pipe buffers or other kmem pages with
put_page().

One issue is that a kmem folio that is freed with put_page() is uncharged
straight from the page counters, without going through either per-CPU
stock. The other kmem page charges and uncharges go to the memcg for every
page, because the objcg stock can't hold a whole page. And the objcg stock
hands back anything over a page, so a kmalloc() and kfree() pair that
straddles a page boundary charges and uncharges a page every time.

Patch 2 uncharges kmem folios with __memcg_kmem_uncharge_page() like any
other kmem page. Patch 3 lets each slot of the objcg stock hold up to 32
whole pages. Patch 4 then charges and uncharges kmem pages through the
objcg stock, so that a page that is freed leaves its charge there for
the next one that is allocated. Patch 1 is for test_kmem, which looks at
memory.current before the cgroups it removed have gone offline. It
already fails now and then because of that, and would fail more often
with the other patches.

So what's the catch? There is a small one, in that up to 32 pages in each
of a CPU's 5 slots stay charged and counted as kernel memory after they are
freed, the slot is reused, or the stocks are drained. Patch 2 also changes
what cgroup v1 sees when these pages are uncharged in a minor way.

With gcc 16.2.1 on an i9-14900HX with 4 levels of cgroups I measured the
following pipe throughput in MiB/s for each task:

                                        before   after  not charged
    alloc_pages() and __free_pages()    112 ns   78 ns        60 ns
    64K pipe, 1 task                      8800   10583        11011
    64K pipe, 4 tasks                     5999   10381
    1M pipe, 1 task                       7052    7832         8527
    1M pipe, 4 tasks                      4822    7511

With a test patch on top that makes copy_splice_read() allocate its pages
with __GFP_ACCOUNT, splicing /dev/zero through a 64K pipe goes from 15018
to 23086 MiB/s (for comparison, the root cgroup does 25268 MiB/s), and from
7198 to 22261 MiB/s for each of 4 simultaneous tasks.

Joshua's page_counter stock series [0] changes
obj_cgroup_uncharge_pages() and drain_all_stock() as well. Patch 6 there
has a comment as context that patch 3 here rewords, which is the only
conflict between the two. They build together, but I haven't measured
them together.

v2:

- Charge and uncharge pages above order 4 directly, as before (Sashiko)
- Drop the noinline from obj_cgroup_uncharge_pages() now we have more
  callers so GCC leaves it alone (sigh...)

v1: https://lore.kernel.org/r/cover.1796670031.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261207141943.3506310-1-joshua.hahnjy@gmail.com

Chris Down (4):
  selftests/cgroup: wait for removed cgroups in test_kmem_memcg_deletion
  memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
  memcg: cache whole pages in the per-CPU objcg stock
  memcg: charge kmem pages through the objcg stock

 mm/memcontrol.c                            | 139 ++++++++++++---------
 tools/testing/selftests/cgroup/test_kmem.c |  44 ++++---
 2 files changed, 108 insertions(+), 75 deletions(-)


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1

