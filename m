Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381026;
	b=E3OIZqoyLQKsd0MyYwoJeVjNb2HybKf8RlvEIKat8wcV2SuvecnGgMde3CNhPfhHrRur
	 spbIjRYh0FhIquHyRIS29toyaQhkndXrGGoBHSMcCeDPHkAHsTWNGVwHr3QNRPNPOQaLE
	 +jLX0oKWpKfa8DRPC5NF/ysHThjtRRPSm6OTqJ4bAbHM8l8HQe+cFiJ9BxRyyiInX0HSC
	 OzHQkl8lmX1BEKpN/d7L+35F+YSQ6ObygvORtq1wv3JXF3SeNE5QqW1x4To5kRfeXAJGz
	 SyTM2vy7D2ucD7bhJmV+1yG/27Hd+QVzF9pNVeaA83OfeucR2pHQuFGEr7VLDTDb9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381026;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JimP1GpWIFykNDj/iFOmJpWdEtl/+kbFpAXjAmNnxpU=;
	b=j+AwtNjJM72XM+p0d8Vn+Im+nwJHkD7/p3xXbFjGpyEwH9EBF82F24bgeswOWmCwyX5e
	 kXBx8k14sza81dkLyEjVE8bqWNpumi/dCfhf+sbcm8FkoZq6NmWmAEdAPdor1uyzvcKot
	 /5VCVew8EIIJuCC0mObds6CrbY7D8ch4y8JGBlEMDJ0P+wkDAJvCHaGZgUmxTQMgwpEZ0
	 Od50bhK84uu+6o0fn7KSTocWdCIEGs5GzXZg3pGL/cLAblKGBz0l2b8lRAhxC7VVrPj1C
	 UKJKkxq68HgXQ6vPNgEgB2TcpgdT2EimHTfRAuInAyH22RfyNY+yTPBfqmwE1xDp7cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VdStY/a6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC85606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdStY/a6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87A021F0092C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381026;
	bh=JimP1GpWIFykNDj/iFOmJpWdEtl/+kbFpAXjAmNnxpU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VdStY/a6KQCZJfNZqcuk/A5rDgFINTGb4q8fJfxh68iv+ieFt3lfV0LthJJ2KuUj4
	 2GI/59U8SkZHv7Zac4TUILO94cVFxMN5uLsmyVnLyQlRy9TAAq1uPV7pv3zIU+h6uz
	 vOmiGHNUuYJEoEOP611p6BXT7oiaUvVKVN3JGb4PGpjj624c+YWpslWZEltvDWIC8J
	 hdmAAgiBWcOV7DD4lwicvh6hCvJ/finGZe7hYd2AoTkZ3xd6+tggGWK7lNClYpnuyw
	 sOmGz14bJ+xnXiN1Iwpxo4lS4O0OlJXDx/Bwk5RqWZam6SE44SxPjHeZLX55+MNspo
	 i4rWwingko1gg==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f269e335eso92967085a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:43:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6WxNwVrQBjBCPmzJbWv2OraXNHM53PAadNu2JST4zlYQoovr40B8eBKTMiunGtfckAEsnW3i7miqHWFE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qlq+iXTVrG1P7ltdiXdEf6KxWrMRqS43TddkiweN0Ejg0hv6F
	vb/AkQ8SwUfHX1lmaCS26uxj6OSd+b5IhjlrGe04h+jcxFjydMlouEr5idcdILwikItBTmyo//H
	2htx5G8wTQEgFl212JHDo8WdXRS/NX5s=
X-Received: by 2002:a05:620a:1a18:b0:93e:869c:43e2 with SMTP id
 af79cd13be357-94a82dee1d4mr220552285a.50.1796381025974; Fri, 04 Dec 2026
 02:43:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com> <20261204103856.71027-1-wangzicheng@honor.com>
In-Reply-To: <20261204103856.71027-1-wangzicheng@honor.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 18:43:33 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
X-Gm-Features: Aa3M54rnZWEhDX-5x_s4jVc6RCFsEA4B5roEtOUhP873RJNlSv0g9FtqQG2Z6gI
Message-ID: <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
To: Zicheng Wang <wangzicheng@honor.com>
Cc: Chuanhua Han <hanchuanhua802@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	tao.wangtao@honor.com, zhangji1@honor.com, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, liam@infradead.org, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 6:39=E2=80=AFPM Zicheng Wang <wangzicheng@honor.com>=
 wrote:
>
> Hi Suren, Chuanhua, Lorenzo,
>
> We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
> SurfaceFlinger and Launcher) and have a measurement that may be
> relevant to the try_lock_next_vma() direction.
>
> In 3 dogfood user traces we picked for this problem, each with janky
> frames over 500ms, a direct reclaim task doing the aging walk holds
> mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
> waiting to be scheduled; the aging walk itself runs for less than 1ms.
> Each trace has thousands of direct reclaim events inside the jank window.
>
> A finer lock narrows who waits, but not how long. The walker runs with
> preemption enabled while holding the lock, so a round can be preempted
> mid-way and the lock is then held for the whole scheduling delay.
>
> Since the aging walk itself is already fast (<1ms), could we simply
> disable preemption during the walk's lock-hold window instead of
> changing the lock? We are testing a ~60-line prototype (no new lock or AP=
I)
> and will send the patch and data separately=E2=80=94mainly wondering whet=
her
> you would prefer bounding that non-preemptible window at PUD or PMD
> granularity.

Hi Zicheng,

Disabling preemption for 1 ms is unlikely to fly upstream, as
that's simply too long. Now imagine 200 threads doing direct
reclaim, each in a different memcg. That could result in a
cumulative preemption-disabled time of 200 ms.

Thanks,
Barry
