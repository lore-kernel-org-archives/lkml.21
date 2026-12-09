Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816251;
	b=W0iSh/ipO5YytTTMMmIf7gcbglBXasI5xGPqbc6Ql7KCVTi1Qth5Pmvur17LRaoGC624
	 KIZDp21me3ZuRo7Oef+CoBETt4ZXaxozZx2bC1KEYUUA5uGI05RFtld9kXosLxmR/bSj5
	 qnnnNYD/WqpcmwqPw0ZNa9LOosr5Ty48T97Y6pCGmXUO24VngbWiPQgQDc6ZC834h2KMR
	 sM3hjGZJFgwDHgwXgHWa5EW7foc7QOzyEHjBiZS29YHwSDhW0q5U3laOK8ImCo6tFAkph
	 yPfUp1YwOl2O/glR8NPKJTzNdyTlDG6U4l/2IIbxmyp0xx8ryInxJGtU3nHiZ15FhYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
	b=Q0ToE6uIyEMLaFtItp34r8FgkdXpPEbtPpBkvsnMMZ55o1BvrIUHC5tZq0USahrzmf83
	 AYtOQA1Ji1PnkxcvmkLTa19OKGITM9Lt5i0LOCOF5ZDc2aD2abKYXz1lKUFHJh7ouZHVg
	 jRfziYOgfwfOwZuI8QAhE+aLb/Wbt4t16obP1pX1rAd8mjiHq+AIAaEMY6MRX6NCjVRDr
	 4Gz+FBExoKio2mWJNUWAnq71sMgMJiY4BnMf5S4n5R95rmboD5XUHi9fKRfjfBziqgJuB
	 kq/Mb7LDmt2T77/F3AJHHfo1CIul5jUQ/0WDQqymhb8dbgZuaB2TJ+dpe/aFPJTnMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC5y3Uar;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CABE606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CABE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC5y3Uar
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so560536b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816251; x=1797421051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
        b=wC5y3Uar8gLq3Yeq/2YtLRMVq8rV2NPwCizjXsWNcgW5BDjUgrdX6Ywjuv+0DHi6/e
         8lrjQbwqfA4kbr0TupRBO3yMz5lU7j67Nz/+/plUzbiSuEmEzWnlb96k/0/eQGcmyoAc
         xjHngXHQae0ZOKozpQCudVIIpXIOv/qabiujd9mqS93YJZKGiRopRfupLQZWseK5Jtuu
         O2vZEPVA8fNc7KMJAzgyKTXh9psl7NM2E7fXSDFer1vdApTGKy0FZg3yXEGdo+irGLwG
         PjQeqTSDokIKy6EP8y167MIWfA/YtAOjayMwB+BSTwQMUEYvdRo4XaExkZjdLGdAH1WY
         qXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816251; x=1797421051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
        b=yN/bsw+tgLJOjy0FR+Xf79E09mawgQ77PPCb2d2xrldDTyaF5a+JANUygDlQ+EhzMu
         ke/tAzcMpQFtHMpcZmA+yV+SlVck6CA3pS2UGoUqfG8ngfp9++bK6pGTc6eWwk29Nord
         WvUEHrDBsvh1n7hNko8mMbLNyggdkv3i61WsEAxz+i14AuDu8oWJ2kIEH5ZBfwYX7i39
         V2ioECCPz3j98I4mXj96VnY1rEGkJTjRVTxYV7gQl8Wmv5WPpEM12OTwykGiwjlKXwm2
         bPWxIrFJY3uKY9Q0CO0CnP/l5eORudyr/8YlusHi6gn2xZWPxB24k3ic0yHZ2/xtoB8M
         y0Hg==
X-Forwarded-Encrypted: i=1; AL+hErFqaxsAPX6oQO4xK4LP+VkFEeRzpjidfUl+/4MqpxnnQi2TbOr4DoLZxgDzYw0feMeqNFDiPhIvr5aty9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnjiTgf8OVl+/ULBm1kp+jvkD8Nr86SvJy1A3futKdXQKL7+Os
	zSw6UrkCeYmpDXB7jaouiG6zPQJz9RYvN/AExuMwXWZ5BKdH82HIufzohDgxb+D+sao=
X-Gm-Gg: AZFdTZfS3kRm9oMHTAX7oz008eF59eLkrSWa6AITqTIhNAK6eJiTH88+Bw6vWpOsyIB
	E+ZSelBQ98l430yw3rE806kzz3ajiAPbOeLUbdMFP6uGtmZyspCVhzntxbLGGVLBwKwByW1GNJF
	iqMzguyj4h679p87JCMY4+9iA2Xppt7cJyTLWAo+3i6v+PS5i7mlU3akxcJPaaaNdOYHUMiKzu8
	LAmTsGSeRwCuXMtNiKJYzAr3+lE3zQZOl57KwMWl1g/o4+nRTFDW73te70h3XAZNiKVGOADjPhq
	P0PYMUFl+9oAeOl4ecPJeyt9rUwo4WkO4iCZJd1p2o7yaCvofE8VqdZBrtXb87hhSeDOeDjYh/6
	2op+UAECAnhD3rXSADYkqe0q9ztnBGYB08UQE7sXO2M6fcLNzBiQMthTSlmtY2q89VMNST2+aWg
	tewTX2RmfDhUapHiVf4gYbLQSFQTvJAuaGQmujzX1fStwkWXfieWBBNRAOVyI4QeVEJWC0bEMO0
	sTmpcArnHwFa9Rjc3sOAiwCQJgBmRIQe4v68KZnFFTs7EmTPxa5e6QTR810oJsNHBLVXvCoNm1Q
	768Faod2uaqZwrIeKdiu+HO3N6nNsQzGCbDtDOIUSr0ANAV5IOfncpnTkp0AAc87JcP5bSeTJxQ
	KTU2EGA==
X-Received: by 2002:a05:6a00:2e23:b0:8e2:80ca:5333 with SMTP id d2e1a72fcca58-8e4fb9a4f62mr3030419b3a.31.1796816250672;
        Wed, 09 Dec 2026 03:37:30 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb9a5391sm1551862b3a.29.2026.12.09.03.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:30 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: daejun7.park@samsung.com,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Zi Yan <ziy@nvidia.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 20:37:16 +0900
Message-ID: <20261209113716.8-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com> <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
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

On Wed, Dec 09, 2026 at 10:29:16AM +0100, David Hildenbrand (Arm) wrote:
> On 12/9/26 03:08, Daejun Park via B4 Relay wrote:
[...]
> > A PageTail() recheck after the load misses a page that becomes a tail
> > and stops being one in between. Instead, decode the loaded value in both
> > readers with memcg_data_lockless_objcg(). It returns NULL for every
> > value _nr_pages can take. On 64-bit big endian it also returns NULL for
> > an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
> > folios charged to that objcg then read as uncharged.
>
> Why not simply trylock the folio and avoid all that?

Thanks. A trylock alone cannot close this race. The race is a free
page being allocated as part of a new large folio, and without a
reference a trylock does not stop that allocation. It would also set
PG_locked on a free page, a flag the allocator expects to be clear.

With a reference taken first, as Lance points out, folio_try_get()
fails on charged large kmalloc pages. They stay frozen at refcount
zero, so /proc/kpagecgroup would report them as uncharged. v3 checks
the loaded value instead, which needs no reference.

Best regards,
Daejun
