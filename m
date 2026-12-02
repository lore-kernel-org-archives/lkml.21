Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177375;
	b=vfAPo1lrNUELclBn8L2XObw9LCH41OSLWtWV6JbMni9dbPf/mww7z34o6UYB4BhLN1hc
	 CTFnjBtcjlfXTjgzBCNuHw0IQ/xi6I69R4jT7e2xgVKE8LLW8ve6ZuAKf+XRs1+LPWmNo
	 dFBQVATuxomqoSVEK+apo9L1X8euxjsCxZzZYXFO7CSakfj3v9YB30f3RqHPv+r+eCvrx
	 TB+lmoM+h1GkYw/ljKPswXi/tIf8HpfcZMR7ePE9YeJl0W6u5iNbpWzustMa2vsaz5+61
	 xBuon14oNz1ZGPaJ2mIwamGRshXP/5EtXxG1bJhs8TpwOs7uoTGC4+VPs9HFlaQPVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ElEM7chwsEa5q0EC4j3jfejaW7yhBlWpBXfVm5YbK88=;
	b=V6nLUTr/Ix3R3Qap6YHRlm2k0cZIMuEZBpK1W4l/nmPidelgWjBmS/5ZsvNUZeIEqUkG
	 sidp+U3ChP4/kgcYvQlLCPgJcR90BVSEzGf1cG2L0A56yi2Xwxs22yCIvjykFce+s920Z
	 QU157s+rVae9hfIVREAnIug4E94+ICbJLPXXKALa7oK3mEIXTF6i0qMyP23D+vVM1dZ+k
	 ZjQ5oGgO8PGfC3X6+jzDYKT5fVwzXzWEI8srTGH8oabsfXWFhepBVZP+mqAkjWWqoy49s
	 jCFEezfdJsokIFkiruVFjDxtfvIMNta8pMqc7sI/S3he300GFj91v94PZHWvtdDm09g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="U/MnFpYA";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193D7606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 193D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=U/MnFpYA
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a05b210703so5873674b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796177373; x=1796782173; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ElEM7chwsEa5q0EC4j3jfejaW7yhBlWpBXfVm5YbK88=;
        b=U/MnFpYAswWZPHXlOkgXwonHU7AoOj3vnXWp27Hx4kg/vDq7/CUIEWKz6tAtFOEq4m
         OxwCwE3wQM0V0eGraYCKWzi5XkPyNbCdn8yYKg53QPpTDs4kga/aTAal91peZ5MgwVd7
         B/QomQDibzU7YSlCFoP6K5TlIqB7QcL1jF6js=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177373; x=1796782173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ElEM7chwsEa5q0EC4j3jfejaW7yhBlWpBXfVm5YbK88=;
        b=ZSauW9izh0gxXGw5sk/Y6Ci6nc+yfmvvWQuvAfqT5NjNwG8ZHz7VvqSNcWYLL32Cd4
         hGjdux98tuJXv06i2IeLBKfkKXkI4AyMeIgakOO93qAY2WcobH3ZHNLeAAD9ilz3NAZd
         g82cJzhfzeDL6izF/NUpMLVD22L4DdthwEfgbarTeiUpHJpQ3fmtawwG/YJgSXbxx8Xq
         TRwxn6ue1V4f2gycQ/zAZ8b6ud0MTd3moxm3U6S77KG2NDBO1nPtghEs2AkoBHNnkvPq
         kFMCxMdmM7dpC2PZTcZkoatnZMY/9/3qjYqMEey6DY+bpTCCEX+/anlPLixA6aLftgwp
         Tv+g==
X-Forwarded-Encrypted: i=1; AL+hErFw5zgkR4gGcMgj0WZdzY94tNR/kLFWsQA0b08yEddRXP63sLqkdQQ+6Hs6uViYyXBgobxBOEh4wWsi3JI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+37yNLXOJsWTpA5mpdqtJpfdlL7KQt5PDSgxn2mm1VSOlSY3Sb
	Ui6nIw8agLy+wBWyWVMPjADIQ7XgqGGfLyAroXAvPzyIu/AvsuTXE8g8R8FUEmoQCg==
X-Gm-Gg: AZFdTZcxDNV5Jq0q6eWBDZW10DQZeQtWPGZPGsZNHFRYF9KvQbWPUqWM8Z6vi8Gk038
	aa3pKibRuv0kdMu8+fPA6Cjs/mLFotzkejo9SdxoyglQagMrFBZ3JMlKHbTHBpa3WNm0IITTfx0
	JYIvXAPjzD/AHGshlWlSmQPrfIa1Ao7zeqsK0d5oHUXlc+7PB4XMogszRJRsz8ntwf+iegSonTe
	ea+RRU0l2zpFd7kUGhEmZkn76yC28RLGj8ULiGzFTVu2F75vZyHC37BiDRv+niRsKfeYWTKzi69
	YwAOV1CsWfi0x7jAUIkWfKcs3rqtbDr38vj9j1ZhdsTX4ItRmQqIGsnwIG96cyK2i0U64YGiY/m
	9L6iXs4WwG2lo4BA2SMD6XSO+o8tbx/CRfWKDMNemShWWniHIQ56eP2i0CtYTALXKRTsxqUgV6g
	fpUaCN7BPd/LyVHHm5A6cV5JXvsvDy7vqn0MHiBO2/bvbwROPPs6d5f2Af53U3GxSSoVCs/9dSh
	IChC/Pt7TlpG7hx/7fPpvKKhNUCg5Hxw/fbHeN91LiH3YFGlc8P5pF7vrQ0GHFJMV0vZAtFpDqW
	XT+9eTcsf3JEVTu5FMJTdipQgxqdWBShn2O4XrS+6bZGE/WYf18/4Qws5y4yD1IkrVc=
X-Received: by 2002:a05:6a00:4405:b0:880:e4a7:b1aa with SMTP id d2e1a72fcca58-8c87daf2130mr38743970b3a.55.1796177373501;
        Tue, 01 Dec 2026 18:09:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:8ebb:4c5:27ad:b8d0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm21603764b3a.36.2026.12.01.18.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:09:33 -0800 (PST)
Date: Wed, 2 Dec 2026 11:09:24 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <aw99Yd_HQpv42lbT@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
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
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>

On (26/12/01 15:02), Chris Wiseman wrote:
> zsmalloc registers a shrinker to run automatic pool compaction under
> memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> ignores sc->nr_to_scan and compacts every size class, taking
> write_lock(&pool->lock) and per-class locks (dropping them only when a
> destination zspage fills or pool->lock is contended).  During active
> memory pressure, swap-out allocates concurrently from the same size
> classes, so physical pages freed by mid-swap compaction are immediately
> reallocated.  Incoming swap-out refills free slots on its own, while
> shrinker compaction contends with page faults and swap-out.
> 
> In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> QEMU shows that removing the shrinker eliminates mid-swap compaction
> churn without increasing active pool memory usage for either zram or
> zswap, and cuts zswap page-fault latency under active swap-out:
> 
> ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):
> 
>                                        Before      After
>   Pages compacted mid-swap              2,218          0
>   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
>   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
> 
> ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
> 
>                                        Before      After
>   Active swap-out pool size           95.9 MB    95.1 MB
>   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
>   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
> 
> For zram, userspace can still trigger compaction explicitly via
> /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> pages_compacted now reflects manual compaction only.  For zswap, the
> shrinker only reduced pool size after new swap-outs stopped; as
> discussed on the RFC thread, reclaim-time compaction hurts active fault
> latency without reducing active pool size, and any proactive compaction
> interface for zswap can be evaluated separately.
> 
> Remove the zsmalloc shrinker callbacks, registration, and header
> include.  Because zs_register_shrinker() was the only remaining reader
> of pool->name (zs_pool_stat_create() passes the name parameter directly
> to debugfs), also remove pool->name and its kstrdup()/kfree()
> allocation.
> 
> On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
> 2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
> reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):
> 
>   arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
>   x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)
> 
> Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
> Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Chris Wiseman <chriswiseman@google.com>

Acked-by: Sergey Senozhatsky <senozhatsky@chromium.org>
