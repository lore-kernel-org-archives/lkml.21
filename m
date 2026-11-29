Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795970450;
	b=2UMmXilLxx8fPw97+Jw4i9TAgC0p4paY2Mv+Si7PtOWsMOBUpogpBQODxvuKbHZDmN9a
	 MA4E9PDd6jqnRvOTU64X2xQLPsVndnCAwWQ/vBkKztp5ziFz9NIX1jUH3mnbBTt1Rc6ss
	 XxrDnq6mYwee02ynBpWpDBVTz0qF/KQjU8C0NOj7mcUtFG5luqy79zMRcedBCY0VD0mJs
	 +GcaBhVxn/vie4KwWK9/71Ql4a1e1uJvnzgulO2+eEznKQ4rn4UFC0M51kbcI7O0tpg9d
	 FgB5o3RExr0Oi7DJWkimhSJJXlBDZ0yw15O2QPxd0elaD3e8saNZh/Lnn0FjjXBPjEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
	b=VXHVdTVs+I5t0RT0zG4nq6RMkIlPenzumFGEWpyLbuVACxpCosID8rohS1akxfWhgiRF
	 UQuZwNgD2L83elWHEz7ovZob8UPDhk11Iz2aBoNjguyCEsLWc9dPCxdCGF998qlwQ8zFP
	 slF7Hk0NfUVi7A+w2eZNE3PzL2/aXH3P29sJAimw3AVQWop6/s+m62WpXrazjVK6xyY8T
	 jJebsKJRNftw2qJqI9XsdQAoHUexWASqbzIQCi5cB+X4ILBrHcr3jrWlqTRqfutYnKGBo
	 o/IhH7htjHOnkoHsQlNaxcRl24LUTIy+GJnw0bTFpzSJhaYzl6438MItwyZXrxpZmRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9VrV84X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C98606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C98606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9VrV84X
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5118deebcfso1447270766b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:40:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970448; cv=none;
        d=google.com; s=arc-20260327;
        b=jbeIgbN/hvQF8g+D3a96evpcWga18TXFKrao7AffEK50gVGiWnGmtnWvBO5HHI8bsW
         V9Dhkkr+tNYekyKdBbB0BfWC4sHylSe1puCSDZ7Qse3HKmQxxVkU3W62kSqSKvrELaNz
         9PtcHMZbjLzXDkUzHOozOd3TL4GIcKFH+OWt7Ng3o/JOYnNQtgy3oc4lLplnevgJKNVR
         vERnRioSafaGhHc+ZoGXp1gvwZ/ZBZ2DW+4uif7MPzeysMRoFGnc9o7kuewKfnZDOzQD
         4TDYkMUNjYSxn7H7/EYtxmJ4Kxccnp3vLk5qkl95Cwrkb2PhmbykAbcgLSgwsxqnBO33
         qMbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        fh=rjJuzYDjXgTkRXulxsZYyGJAAhfqNDGwKfZJ8svj6jw=;
        b=pRV9ZqzsrXhbTfZIdU7IG2gNi7K17I8tNl1gfiy8YA0KCLnDVV5pHmYw8UvzJbHE2l
         urewbEl5pQ/E1aLMNNdqZcPzzS8CrcxRnEk1vR1VSBYBFIKQzm8GT8vLBZtucmuFf7vU
         thVMPJEpkyQxDID8m/kh13CQsjLIMDItKCO5WgTgScTX+q27kXv82CByIpobVRoVXTHh
         U0h14eQ+vUsOIVor6R7aGImMGqSTJQ0U1Vk388GOR3LZTKK+RLtiLPh80iTZ1bRhHvbI
         nWWiYBqaDPpcPhS9oZKeiGBD1h+Dn9YhzhgIyTiWEmTLu4NcrPV5bv5VGVGaJJP/dCtU
         bG+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970448; x=1796575248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        b=D9VrV84X4EtPxWXuMZSZizwrnBBDUpRxyC9FYefRLTKSlqOzH372VwX5QIyO2oMGwT
         BUyWaveaZc/JSOn+st/7D4oxLKyb/nPpQkrJoO+7ezTkI+Bu3ebRR6sWbEuM6cRB7Dj4
         StpP0F8ezK2+wtUXcSXCqTOKMNCdDbBu7qAYrUo+Nuq6eWIJdaN3CDZ760Xo1+Ujuod+
         aBTVsQlZKReXVh4CbNBz3C4vzzmpQs9zJs55r4aoU2VN4XIgdXDAB5PLLOJ68yxc+0/F
         Jun+GEKdrSbwcHo94heLhM5W2FJ7AtubuERLxrtT0zU5imdJy8ase5sbUtbfzk9SZuxW
         WsqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970448; x=1796575248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        b=zHxEH0i0Y9xPnfvEkjwtNshZZniykRIvI5HURA7VshQg1Kyj+IC/o1/9k6kKlRwurl
         nm0nALrUc5YJjQMMVebD1Q1cqt4OItMXUwYK2FiAEcSANKDdhGwioIuWXQ5kIkBBpr3P
         X6af8xU0YpAqdCbgnKGW4HynGUAtFp9fKeL9+y5c7rhk9uY54ZjSNVz3VEbR+yE45D5s
         1/TdIVwe8M4pRqNYfiGwcJF0nzwF/hsWPoUa2zYL3v4O/S8pruKZXeKBlyuVC9878s6b
         qOst1lpu6vaCdy7HEYp2nOX6p+C65RSoDz217SS+hV42euWxWi7cXcaDraeM8uHgKpkx
         e0/A==
X-Forwarded-Encrypted: i=1; AL+hErHV3mLGenndReS5JQbysCzd12FbI1G9EU/EkEe5dhXkLC70nFtEBM2XGuQ8BTk9uU6KqFOoVbWvwjC93UA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sWOk6es48inr+tVHMcpL6GSrrtrulS62TtkItK0DJtElu/A94
	hPB1xl0vEc3G4sABOtrLnzIvsogII7HD69vN6Ay2Nn7x3/3pqCY5xMNidTXSZ7leVXOJAUGibPy
	hKVIRAlYBxnFI+HyZJFRm/X3KaLkn1E0=
X-Gm-Gg: AZFdTZfhXkw6/GapWYybXrC3iZUM9Yg0NxX09aj2XIaiIhI/SeT5JSkTVhXBDlh4U1a
	raP0ZF2VEt9mNrJFlowvacG0YbnpStvaz8Vl1CoTPS7RSaOorhQYOkI57ikf7tO1a2AHkZJui89
	A62NAHXaRVLYwIbskJUWqWOKSQehcgl8KwSAYLjseUwKJGSBCDLhVSEqCb41GhqbDtyjwlh5kIH
	vZu6h0MkKUpQls7b0osRbAoi0b8UfFVtqW/i/wYybNDhzuhgQkppBXBDtM/jMKocuMaQkrVwXcg
	BlAclqNGDPENXKFomiPYU4l82YFPPFGEUIJmu4O508s7kb9ppkYQKH3kWcTVZfvoFH9Es1x9nRr
	cif52diga3Efem9dKpESW9h/lqPWko3NatakaRH9v9yTG1kmwwP0iwNMI+Uzl4HXZwQO3NMY=
X-Received: by 2002:a17:906:f5a5:b0:c36:7579:fe6d with SMTP id
 a640c23a62f3a-c513a88a87cmr2683371766b.11.1795970447824; Sun, 29 Nov 2026
 08:40:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
In-Reply-To: <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 00:40:11 +0800
X-Gm-Features: Aa3M54qCaoEclHakOqlR-gWaTMJU0QgUzq6reSaqrVkHTwvXnkwH3bkytOH5c6w
Message-ID: <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 22, 2026 at 11:32=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
>
> On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Hi folks,
> >
>
> Hi folks - thanks everyone for attending. :)
>
> I summarized the points we discussed below - please let me know if I
> missed anything or misunderstood a point.
>
> * Control interface: Google is interested in a knob to cease zswapping
> (which already exists and will still work in vswap world). Kairui has
> a use case for remapping all swapped-out pages.
>
> Vswap currently bypassed when zswap is off; per-cgroup selection could
> be added as concrete use case arises (for e.g migration/compaction).
>
> David objected that a virtual swap abstraction should not carry a
> swapoff interface per se. Folks also asked whether making vswap a
> mandatory layer would make the implementation cleaner (Nhat will
> explore this direction and follow up on this).
>
> * Virtual space sizing: We discussed using vm.overcommit_ratio and
> vm.overcommit_memory to limit the host's logical memory footprint. The
> exact sizing formula is still unclear - Nhat will follow up with
> Kairui on whether it is acceptable.
>
> (Kairui, if possible, can you respond here for your exact use case? Do
> you want to limit physical memory usage, or virtual? My understanding
> is you want to gate physical + swap, which would be closer to the
> latter).

Hi, Sorry for the a bit late response, got too busy with many other
things recently...

For this part, it's a bit tricky, it's the logical / virtual part,
basically like memsw but without cgroups. We need one host-global size
for the logical footprint, enforced by the OOM killer, I think it will
be easier to understand with the usage described below:

Lightweight VMs are very common and we have a similar situation, and
nowadays they are increasingly even more popular for AI agent
sandboxes. Basically, these VMs run without components like user
space oom killer or cgroup layouts inside.

In one of our use cases, we give the workload a fixed logical
footprint, e.g. on a 2G VM with 2G zram, so memset(region, 0xff, 4G)
will work, memset(region, 0xff, 4G + 2M) will OOM (NOTE, it's not
about same filled pages, just to demonstrate the usage, non same
filled pages with high compression rate are also very common. And yeah
it can't actually hold 4G that way but you know what I mean ;-) ).

The underlying memory can be compressed or swapped. That's fine.
However, letting the app use a much larger logical memory size would
cause unexpected CPU time overcommitment or hangs. And leaking apps
(especially nowadays with AI agents :P) are very common too. We do
want to kill them.

With cgroup v1 we have memsw. With lightweight VMs + zram, we set the
zram size + RAM size to a reasonable size to limit logical usage.
memory.swap.max stops being a logical limit anyway since vswap entries
aren't counted there. Alternative solutions like, reclaiming memory on
the host side, is not always doable, e.g., some hypervisors force
hugetlb, or we simply have no control on that side for some platform.

Problem with overcommit_ratio is that it is limiting the mmap size,
not memset size. xswap provided a size option here.

I really want to know more about the Android case here too, does
Android set a limited zram size for a similar reason?
