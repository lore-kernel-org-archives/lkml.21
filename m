Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796572174;
	b=Z7G9W0hHJOFgouLdIuM1VjH6Mr7XhAtoVNc/4Cgx8GbqRYuPCaWbTnispfXeZ0K9intT
	 l5f1zoj0WdfEun663yb2YFa9oWJBRys87uTqYBqoWxoOSyOz4G3gFrNrm4xG4bmGHh9kJ
	 /w08jRM6snbL0GWNF5VH4XBVQnt8Zpd02OWwgdvqjJRvrXPljx3JmHq6kmSEx0JZYlsvV
	 CMCYAFKDdpNYI6lSGSzsH4aKkahsvxa5qBOBfmqClZ8T9hdYGSapmmXmuRcD5cpu0OqwB
	 MG8fLNtnEddCUg/deoHw40u/4sdnn3gZDejqypVbEpqLAdUljCjaVCE2JexnHUrfKPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
	b=oNCcsCqvbmMob1AWNVdwH+xK7Bm/ZVeUyb/n3tUmqJ8qHll9yNuVW6kc8tPW4OVSI4ON
	 b8PKgxY6J6QslfGb8irsr1OVsiuRAUcZ/Dya0blz+lzxCd6eCL9T0sMWQdbHl34UXZDZJ
	 z2Pns+7af6gaqEcWP5KjS71QxMJ4fLcbWzouHXNB/jwQGXOTqW7/VQkGaCAa0fOPgsX5n
	 feo9lL4/vkMtc8HKmHUvyq1Y4afdXJ3iz0rpfegX35DX/qrZiJjwzSZqjXMGYJp/iEPvb
	 eK9m8K1+2kPkxGqcLc/1qeSg/BaP8s7sA5rL7ZMsy5w/+ejGryfC4KklP5jGeK32ZKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhWErz3p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918C1606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918C1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhWErz3p
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso15302985e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:49:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796572173; cv=none;
        d=google.com; s=arc-20260327;
        b=iI03w2ELp3wwYWfPw2wJbDu/tz7Bf5fG+iW7g18MCAG5FjheP/LmZs7IjV1QlshrGI
         jY8R7XppYEYEX6/dxlDyhzGhPHavpQ5CV9v7J0ap0zp1VUZGYNc3+D5EMnIf3nINOY5x
         NvY1QKJn4qg7+N3Tvf7/kVGVFeIqjYhTRt9NiFVjVIBGvczsHc7Cl3A7jBE2mEQ8gnk2
         3nqcosfe84ly8Q40wNH2ip+XksZnsmvPzhNKipegFP4nMS2N73BRRcEi8gQlHkhquc/D
         aDv+1YC9CITKWr4SG6t4qh7j3pXWCUXECjkEkaMEoznJRs+sFzu2OgihoMEA/5M29cQH
         a5xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        fh=iI4rpWVi0gTpXkCH4NyPLik7pagYHMFIenfmOP/gEjg=;
        b=hT6zCFQzVwqemJj9XuubYhrpcoZswxpSiArPuojs0avjclttXbzk9dug+DF08knTq6
         s0xKApZv4p6WFcb9HjlS6NI39eaRQKEn9EZCYe8s115KwsBmgrcEQVfoEjOEa79aoR5e
         enVp3EhhcTtei+k+bUEx1KEc1eWBiujPY/xTTv2EB6ltbRqeWJ7Amunp6BRYMZn7u9bs
         oTPBrjsaZfUX21IR2yC88FdfxdinNfqMcpu5IXTwbzAAlq+y3I7mHIKFrj6ePmISPYub
         fj9XmFfZSc/5DyG8RlvNTjCaM2ARQZ6DNcDEwoSAeUhSlRHx69bfyIdLmUuuH7gpW4sd
         fvVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572173; x=1797176973; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        b=BhWErz3pjwYbMDMH1U19JTBqUYzNyZEdK49R59W8udZ0CX/hFESccS3PTJYhiwC5fl
         N97TEgqm2NOZ649hcgQrd9Ra5+OU47fAu9z3BF2/FHgB2SqKsO21FiBsJrotmn61/lW+
         dh3/aA5RnmnCU/3tKRM792V7mbYvzCBGw60A8VlFS3KLCD4RiksgaQ4wy6D7XqVd5nmV
         /plU3/mYsH/Dl84oVOIzJVKI374MAKIUnhb5cSEK41Nnz/pwu80qAlTSaBO/mK7NZdee
         oQ5sqnqx2CU7SNyyZPIz8UWYBG9TBTvfLDNrK5c5E032E+Qh0DwOWCVq7DIbSdQJsBUQ
         V2yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572173; x=1797176973;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        b=j9ybMR9Drva5T9JerQwPvR8eyX50jCERg4AtAadY3YRc5BQpV1mG7Lzuvuu5HNQWH9
         JFo7WkSGYtpelS7Z0p4NpN+2Z9kdP8ygzVHMVO1ekm8rCNZ4aWYKV2FxYhsYb8aFr/F1
         SFEgKei/4RmnCGIkhlB9Czciu00uQFp7Uqg4w0oo4XgpUGUuEKnACjSgaedWasFfXPhE
         pD+vWnwBs3ghqX7OkmQGv9cWvAMq/6Unm6+W2zLxiDDcQLuyo4iQkdHA1HSHAYXdWlKQ
         PGa1EMZgXzuDv+2XFD6XD/dVBP68nBaDiSZl0VrEOx24GA6pJwJk6fQADksnKXIpZmi3
         wp2w==
X-Forwarded-Encrypted: i=1; AL+hErE2N77j8cENns6qzJLSDgPWesJl2TisuxoG0pZeKygXcm1BTcQZ/TNTfIxS4rW8zb9ab7neT5joXOzRLzI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SbZjE3WMUPQh4hkzUOrn/9FM/d7Vwuo9u8TW11/99krlClzjl
	FnwmTP69eSAAjRiJNzi1yAep41BjaAqZ1Q5IXDRU5frd6wI772FmHCxcmV9JqbJP0++wDAN7w0c
	Jx5sPsmqMQEBrR0hKZAsTgMPcntZn8NA=
X-Gm-Gg: AZFdTZcKIoH8abHouqDWTTdxpUIPpB0Ba2JsWvaiMmap5VuKBWhIjKJG4M0iPTHUTdm
	B+JgMb+HJ9Obv+gKrn03nLlwJ0wx9T9fg6iUjmJ4f0bzD/UNk8hepIQaI4uTKMGfusXLUheczp3
	loz5tx6xoINx5tlBFD5j2LlQEzpkijOl2DZiGpip4prFEnOHgs/Kw7sJYMvSrG05VT06xYECls+
	BLxZfc5B8PXM7+6t2bSO/s5E4a+urodraHYUBdw7psAiNTy6cRYULjHGQLCa2ZrzwLM4KvL6iA9
	rpjD5IGJ9bJSsOy1socG+F1tDvAU4J7sQT+DmYczmw2n71eBzqeBJEgAtlRffUajTyp9kp1VHzP
	r74HTeAITJ+vDa5itGYbt8xzyC7ScUMmUl54Dpo7FHXX9DQVitDrzUZ2GTtaMbxmhZdGXR2mYIa
	BQaOE1qI6R6oHBf/WipvKhdtgP6vibFHusighhNbjgiiXtEwA7ruUw+OQ7DnEXhz//W4HveCP+5
	Jnsgi5ZNBP0K4mVP1YnNgwpgRivYgXtWlS/mQ5LPTvWwg65DZSpvMEHZ/a1dPwL9rRhM8cLX8ht
	8nXoM0EzDoNmc27O9nGZeCjz6orRJ9w0OCzTR34Jx0Y6TgbTEJX6aA==
X-Received: by 2002:a05:600c:4692:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bbeb8f783dmr155126495e9.32.1796572172651; Sun, 06 Dec 2026
 07:49:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Thomas Andersson <thomas.andersson@gmail.com>
Date: Sun, 6 Dec 2026 16:49:16 +0100
X-Gm-Features: Aa3M54qX4-fZAcZR3mf5aov2YnNHFX6Oeroj5xkKJwYjErFyuUmsYN1jqq-O0z0
Message-ID: <CAD56fSakQSULFfrKpq6Cqor=AO3fMzVS99vKOVoKam0ORccY3Q@mail.gmail.com>
Subject: Re: WARN_ON_ONCE: (PF_MEMALLOC && nofail) in __alloc_pages_slowpath
 via ext4, iput, kswapd
To: barrdetwix@gmail.com
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

In reply to the thread at
https://lore.kernel.org/all/820e29bb-38ee-447e-b77b-9ca2bf46b2f6@gmail.com/

Another data point on 7.3.6 (distribution build of 7.3.y). It is hit
once per boot, from kswapd0, on an ext4 file system mounted
noatime,lazytime,commit=60 (a Docker data disk). Inode reclaim from the
dcache shrinker writes back a lazytime timestamp, which starts a journal
handle and allocates the inode table buffer with __GFP_NOFAIL:

  WARNING: mm/page_alloc.c:4857 at __alloc_pages_slowpath.constprop.1,
  CPU#19: kswapd0/243
  __alloc_frozen_pages_noprof
  folio_alloc_noprof
  __filemap_get_folio_mpol
  bdev_getblk
  __ext4_get_inode_loc
  ext4_reserve_inode_write
  __ext4_mark_inode_dirty
  ext4_dirty_inode
  __mark_inode_dirty
  sync_lazytime
  iput.part.0
  dentry_kill
  shrink_dentry_list
  prune_dcache_sb
  super_cache_scan
  do_shrink_slab
  shrink_slab
  shrink_node
  balance_pgdat
  kswapd

It appeared both times this machine ran with the classic LRU (MGLRU off)
and kswapd was actively shrinking slab: 2026-12-06 10:30:18 and 13:04:58
UTC on two boots. We measured no stall around it: compositor round trips
stayed under 2 ms, and kswapd kept running. So for us it is noise rather
than harm. But it is the same path as in this thread, and it is reached
through sync_lazytime, as in the XFS syzbot report
(https://lkml.iu.edu/2603.1/05955.html). Is there a merged fix or a
preferred workaround (for example, skipping the lazytime write-back from
reclaim context and leaving it to the flusher)? We can test patches on
7.3.y.

Thanks.
