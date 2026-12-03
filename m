Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325114;
	b=PRs0NfdH5jwvGgA4Qf2V5j2Tnw3+4tWjtAG1+ExeSm0/4o5ETcxBlC71Yp4f2vrIzClP
	 NCaEmk2kg5lJyDJgY6W+HHnM0LXLZ1d9QhFrMR+3SZB5L08OljuHIkh8YIVta01HYLSmc
	 GPZ5bTdhry+94amcPNHKkdBzg99QYhzjyie3kwYpYxk8IIspkoB4vk2WPCxUx2L2j3M7Q
	 GgXkTMXc2iR2C5MutJ1r6uvURKih6ajqb1JdFjO84tC79ZrTf6GXbY/bVl0JmDUCPh8Ei
	 3A6GsN+EAUVpC/ZG31oteuCHu1ZPwjhGdSxdvFj8f6qXB+9URmt7Asljnq2qmT4leYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
	b=KZJqgwxFsubQ9WGPIILAY8TdFlrwDKZJBsIVXi2UApmWVRRtQQzLDl1R4+RG6oqK+96N
	 ESII0DPszJthBf3B0E/ciMGNqe0/+KXu4cK+632ApiZxc148ilye2osP1fGBsCSxoJSBS
	 CX68c3w92ic657xLl9bv/vh4xfCUragwoLhkVuf3w7sXW/tiRS70RjkLnZzw+UV5Ezpy3
	 HT8y+A7/B61uvmz7B1hKgIZNGeHoVB5C6wA+UPtB+wBELTDavGI9Htx+M+KGphdha4Tci
	 iFbnwZ4uGssjDquM2gjZoImRCzUbB6dm/SKnUA+/IQqh/JQjNFz20WLB9sNlbXCq95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OJHQi1v9;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A8260A2604
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A8260A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=OJHQi1v9
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so19567a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325113; x=1796929913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=OJHQi1v97yujZTcwcQ/6C7KQWQJFyb616QGWH9S8KlTseqv3h/2WM8VkiluXszzrWY
         g83w2uPfCouuiqEY7TDo22ER/z/RxpHg7SZhu2teQcGt288dO0Ar8fvs+iutYz0HYFu6
         V0QNvOdeZ7VrNLlpMtu1LeaimQONuzyMoisyo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325113; x=1796929913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=D8x9Aw/7bVnOglO/snnoMzX8YLlLxBHvOPCq/V4pdGR4uow5R9KhpgO8YikiSt5nvT
         6xh/6ja9FiZf4TlVcb//c6A3sHoFu+R3KatxV+UtNzLuW7YSi4xHMYEo2lxkEbEjpXwa
         +QJD3Q0QDA0eAMucd6uLwBM8oCcbT+v19EqvBFgZj8U6Ee7AQl5tFQu5c8tKWoN+gWdc
         UJwFpGZ2ROPTZ/CMsosSRXLroqUVQgLnMhCJgVZllPUWJheSf02kvNH3d4SxRi+WEhFT
         ABw9NPt1gpF+rCcBcvM1RZD61m9ba7bYEqG+8lIvENTSBM3FueJN957H3iJXJqZNWt1v
         Emqg==
X-Forwarded-Encrypted: i=1; AL+hErHp01uMsR3R9kezEFeTCVgMRGYZURuvny+3JjfdGjFY9gTk9IoP5ClqRTCOVQe5OaAHYt94gfMrwMhdw3s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SI8qW1SDwgIj0qQXyDRqXiBTiKz+5RwQtMiLYYBEW2JY9hZKS
	LPswP1yJXSW7Gvb6X/PB9/OLELs90cfVW7g3BJTHjZrGpHo1XTvHs/7J5219Kkfqpw==
X-Gm-Gg: AZFdTZcoT2z9NT74jwrB2qq/PTtZRIfYfOTMr+zXLMzs+UGUrBhmwFQrwNa6fwDtQKN
	c2bwZ6f1zey6eMpbCVHBQJbPbyhEGY6s+dWPjGzuo9pf+hzOfj6LV/XvqegwGY72t68p+kz1mxx
	C6FUnFVsENjzWm8dYemwM8SrzeVaVNG5PdXDpkP7nXyvFLbwE6J9ryQJQfXZKyzewo5yfocIzT2
	sYe9no6NYlb+Qrh78bIoUrZZnl7+DrWUxFKtGjxVunlu/i21Voswx7BHG1VJtMykovma43IETjx
	5qlvMeb0KJ2vSq2ogt56UgiSDdRJoR9xPu3N/5nLPFmv/nzCJbotCX/6hGDArXu8v0u/7L7Gefs
	BSyChFpTJZ9o1h3wVpNMXVZ8aN3SREzdFNcZ3WbVTsNwS5m3Fiyj+5oBa8DzqbipG2WHmQJHqAs
	aRnSQ9IVlMKD3d4buXcgbTtNWslNKHKTmy3TLekVRcWw287Lee59PExgxUlr5sDYXG2BRC5hhNq
	muTeX+PVDw/gWYRoogbtKS9/fPntV+DiF+BDx6+iWWOPwAEJCp4N0CC2ABNWR14IBR0Xv6D2XIm
	Z0QENdBvlzn1pWfCQe/0ho5L4aoek4a3vT66+6xJ3MhlOuXTsJelZCi5ew2xnQyA+Ia5nA==
X-Received: by 2002:a17:90b:1b02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b5ce2acb97mr3990474a91.5.1796325112897;
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5ddc732b1sm92256a91.16.2026.12.03.11.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:48 -0800
Message-ID: <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org> <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > /*
> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
> >  * free. These pages are meant for userspace data (e.g. anonymous and page
> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
> >  * and tagging every granule on allocation and free is expensive.
>
> I think the comment should say that pages which user space
> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
> is what guarantees it for these allocations.

Makes sense. How does this updated comment look for v3?

/*
 * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
 * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
 * free. Pages that userspace can map with PROT_MTE (such as anonymous,
 * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
 * otherwise userspace tags will mismatch page->flags and cause KASAN false
 * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
 * allocations. Skipping tagging also avoids expensive per-granule MTE
 * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).
 *
 * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
 * pages via page_address() or kmap_local_page() use the match-all tag
 * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
 * Callers that store kernel data structures in these pages should not use
 * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
 */

Thanks,
Jeff
