Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710752;
	b=pjC4nJ/yG0rZSixTvfiud1ui+r5wgmXVysFv7i2Dlus4jsQh20Sat8ZxrB7alXKG8HqL
	 +XbmnvpBmMcFjw8Ef1FowDXrlhFsWG/075wFUiHa/sswMkZGCeoE6xad9KD6hOmtqJIkN
	 pG9Om63UiZLMsjsyxv3zpJH1wTKIXBwWZ8UXkkIyP3Y3jFEdWIN30J3Zo5xHHBByWrCAB
	 0j11U5CqwDqiJd+9/BS4/YQcLEF8xMgi71q3OdLAkituQHDw5xq6qJdobu81DY73xqq/t
	 3c6tnlTTS4MGoWUuxUVBIEZzoc83eQCBdCfGk+y3koTvegcMc/wxN7HIFJVfdEEp+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=;
	b=jrRzfqHOaD/ELRD6O4+2frCwwCGSYy9WEJs9z7Y8LlxyJ450ysGyL43TdUUcvCwX0JTH
	 gL4FMoro6miPn0sWmxhDWnBn2kNfV3iTdm0WQpiKS+FERkS0yYQclYFPDWNMxNudyo7Dw
	 OghQ0Pqd1/uXHivEz/Gks1C+Qni3Ye56yf4AJXMxa8iaJocug4ZoN+iBtXbGnsu6A3Q34
	 e1W6r5h713MhFClbmhvFwPilK2aqujbTJiTBYpV2XrK1gFOMaCJ0al5flM0Vo4Lzj7iMx
	 3IHLhghxK0oS4QdnIptSjZ9AOXvVEHESI6Kv9JxjP7/QjnjBb7Re9PtwKLKTcOYfZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xgSreRA+;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902B3606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xgSreRA+
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b51389f58cso44135167b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796710751; x=1797315551; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=;
        b=xgSreRA+EA9e7CoU1ceBZEQaTI2cHLlZbBZXRdTAXRIi7xkZoYuesG/fUjnIzR0OH2
         mfOLzszWimsg3jI+Oy1MMpZVZT9mb2Cz8k7K6boSDnRy80Qay+QZC8TTLS5P9eH9XiFU
         gvroDoEAPEx1fHmg8W8FnVJQi7p55dW01cGRQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710751; x=1797315551;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4Wsx0zjlkyGeVV36IKqEmJtkj2N7J0v+xv/kfq6WLM=;
        b=IFkNuO4iecF33P1ApexzjeiaiWFy+C9gyoJCQS1Rl1GrrqeqvXgiCPkH8qijOmNJF3
         Dz54jPx9ZvJZwnRVSqqaDJyrSVklsnbUPt0QZ7psZjZ63Rz311sVMXg14C+Jy8SwD8xG
         7HZYUgUc5RtOxGoAxqJLc/IJZTrOcyy5sQFyQZtW1WOrZNTwDTd3GRTruEFUOET77L7j
         tEvTpHEj56oElun7HydsSBq7G1TQrg7Gim92BOaVaDKPnGEb5rbJcbNPmPIIZ78vorQm
         SyjeLV3ei46voYGLc4pM/G/AJZK6OJZnmiUvlB+bL2jd/mam+3MCj6pkhaxOFNJUkQGA
         dmzw==
X-Forwarded-Encrypted: i=1; AL+hErF50ZqUXhfIywt+IzFXujb8Y9+p0sinWvdZThKv8wTTeN/9+CkjcmxPz2SeqSAecgnznOnOv1hTVXS2qJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRLmQzsx8NbBfKNh/an2vlK3wd1B6EyURkjdrCsnxo7+PLcUpv
	1IZ9475NFVH34F+fm62PYxEvVs4Cx0LbdLlAWAcsSJWo1XHjF4cDT/fZhtoMpzFY6js=
X-Gm-Gg: AZFdTZcSG7XG+0GlpGs1VAU6veuqLfShvztbjVCNRbB9OxE4LCzfhbHECy9LyRxJJxK
	/sOdHwXebKnJKj8RWT9MM3PLohK9mXh7ZhNvSXt614GVzgwwccyQQBhA0mrvpm4CT7NjOX8WhiI
	3Bfu22oo85aCCCVZfY17EmME9J3lNElxlj7z9p7aMgUUfV2FxPV8LlKsuqMAmJjgi7sDAGHm6wc
	x4uGIKYVoCUJZi2yO5FKn0a1IdsDOftkZJYHVKCU1zx4n1LkA2eDqjLMPECoT7q+G5GxARw0W+e
	2j9gdYokDVddtj12tW1mGV5CfUkyMRcVnH7N5jIolMjOJg2fEt23XAdo69BK+jpNlgsqsU695z1
	SgkiKeOaMz33umdLVL748ESmL3XY0tEtRu501owWR0MhRsJCgx0woWJzpW1IvYb2xxYRuEVFUEm
	pock2KpVmh09adVEpIWfjzzntWnYfS0RXK3c6Y7/VcmyrsdYkpdKtSwrAP2K0LmLeKUSW17JaDz
	ybpW6IslJqinjPpCiAC9Syae8UC5JFKBIVp01xYls9R9WjytkAmMofKuPbU348C6R+dva6kW3Ij
	lmGvYISgTJ8Id2iIsBSwHNwlgQw3smCh7AP1fSlTfDZ/dlESiAFSx4HxPoR/8p97Yi3gi/tgn8w
	+WQtmpw8NnqYw7C6nWioM5AfxiMVpfeObECqAOSnMRKeHVmo6D7SzrsxEvLe+lAXQ2ZvF8If6Az
	qHFa2xcznINVGrigjS3cI47KlZ6o0FyYZF93tG3Qbb3AhTZvwTtAmvmZ61jGxyr0zp+ol4nwM0H
	92uSjQHpMq1LUgHratEckw=
X-Received: by 2002:a05:690c:6f82:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b660d4f4eamr48607287b3.48.1796710751377;
        Mon, 07 Dec 2026 22:19:11 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608676d6sm56401167b3.12.2026.12.07.22.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:19:10 -0800 (PST)
Date: Mon, 07 Dec 2026 22:19:06 -0800
From: Chris Down <chris@chrisdown.name>
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org,
	Frank van der Linden <fvdl@google.com>, Rik van Riel <riel@surriel.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
	non-CMA -> CMA migration)
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
Message-ID: <axehWlyhEJx5Qd2s@chrisdown.name>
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

Hi Tarun,

(Tarun and I discussed this a little elsewhere, but also leaving some
breadcrumbs here to help future readers.)

tarunsahu@google.com writes:
>1. Are others seeing this in production or testing (either with small/
>   moderate CMA like 10% / 64 GiB or large CMA like 90% of RAM)?

We saw this in production at Meta in July [0], and in our case most of the
CMA in question belongs to KHO.

That was a 7.1-based kernel with KHO on by default booted with
hugetlb_cma=6G (these are relatively boring and have one NUMA node).

From what I saw it goes something like this:

KHO's scratch areas are MIGRATE_CMA and 2x the size of what the kernel has
allocated from memblock, which includes CMA areas (and before Mike's
3ac98437016c ("kho: fix bootmem sizing") anything allocated on a node was
counted twice, too). So on 64GiB hosts, which otherwise reserve about
1.4GiB at boot, I'd expect 4 x (1.4 + 6) = 29.6GiB of scratch. Tellingly
the reserved count in their boot Memory: line went from about 1.4GiB to
about 30.7GiB, which with the area itself is over half of the host.

Allocation failure warnings then went up several times over, and as you can
imagine we then turned KHO off. Most of the reports I've read are plain
exhaustion with CMA full as well, but at least one looks like your case in
GFP_ATOMIC:

    Node 0 Normal free:7306324kB ... inactive_file:38532644kB ... free_cma:7216116kB

Going by the code, with Mike's fix the 6GiB area would still add 12GiB of
bootmem, so I've posted an RFC which leaves hugetlb_cma out of the sizing
[1], though that only shrinks the problem.

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name
