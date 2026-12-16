Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389560;
	b=M2YB4QlsvbtGSZ+7diVO8njzH+fZZ51zN/nKEJ0U0QxRi3+LOMfunDQ+Okb2Bi6kXBvu
	 RPi6MBCWj5flG5HCRzEPd5B965DU4wCSozk0K81KNipNNksc4FieVM2j1CbakvvLWIyuN
	 Bv//cfb5EM5UE/A+/qEZ+FT7dAur0m64YpvBvJd1cLdkM5z70A8Q5MlX1IIMD2fpO0un7
	 vuYCmRietTiN7v75MGhgwrSWTQ4jP8hfzEidfGbzNfNAlsRrlITvhmwQ97yIHlmThf50h
	 bq9c2wvP/lyK+wIOBVrZd6UnQdPUiOlrk4GMgji1cWcVFgBx1K5XmigaidzKDnDMiSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
	b=bGBHc7WAOtBb65mbxDqceOlDy2ZUm+mA4t4n5zjVsspFJWiY+1Ymk59ZhKzEi9colDZi
	 rv7su7GYUeZ6AAiftTtIhREUC8hyPOJqgUIG4PMxJqdWKBRLgnGPlJV9QZqEch3+O0MbT
	 hWvr8SaAmAA/dJH3/Zxc/ug4ysF06ILzbCBQ7IwJiv1YrcugjGhlmixnAFj7W1gyB3Q/r
	 r8BldHNtjfckwPHh1dw3h0xGgrfZWV5E/3x0fXo1d6df/kRxdjlwAynlQISfe26sM0yG/
	 ahGTDVjGopxalijE1Vn3SclfBmn/ibnTmpXGZehuBsjSuyMhIuXfkyy9qs8AkzC/cKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQFPiq9U;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEA7606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQFPiq9U
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f52b18e6d0so143505ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797389559; x=1797994359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
        b=dQFPiq9UINGsMyiYWOPuKb6O+f8w2gmMU3yCTGvaoyqtTo6MF0yDDMp/mByChvLtvP
         YDDtbacGuEE1e3o4xb4s5MrVfhpljzgSzlUetifAF9Wkllq33rl5C62PFglX/uCoHG8z
         8f2ty+kM1HiGy2vP6cTHNatR/emSqA/+wta6080iQEqMjeU2/dBcZHrpgcT3T5qB7BzM
         ZtMnuocaPR8w/WNIffTQ96FNhQKeO14v1KD0iGxMDecS7z97RylH/ugAqOuxjVi+PTTN
         BdsrIFfLu2YQziAUrlLip5pLiUCzs/z1DxkzN2i4m5b4w1XQYXuAr8XfO9mrEsGaFSGo
         aW4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797389559; x=1797994359;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbXLRl54FGT2KDcsggAUXGpW0dJw8Y5/JwYtBdGZK5Y=;
        b=pAwKpXZQKLhHmXMhUiYgHHqTniz24nKyw3Y09B8QYSZTfK/YD2aeG/kPHYmbhibLrW
         +ORgmqT6WcHRGSe/T+F6zAi8YwcZXFXqASDNhyftr4VGjwdav1ZTrJOQ18s6wr5VHu+N
         UYPgQU8vbWuCRwPLA5q4BzAPuHpbbRy4j4oz8uNnKXoPIgdp3qRtNfOZd8lGbSTJNBZP
         57zpdG0xqkjEW6mBUM1bfK2uWO50tVSy6xKHzxVR8CJ2XKNZyoKQdMNSWs8SDeCtUHJj
         OadUNU3s74d/Pqe9YmWqmoi529SEGJROx/FxpXeB+kTdVX6pI39UFmdRau39TSNtT7YC
         oyxA==
X-Forwarded-Encrypted: i=1; AL+hErFKUokbzM52TarxS4N9FNdCYUD4QtJsKCOHVK2eF4MyiX1VxAMV7DKRJb9QdBLj9UN6h4vUbg89YhCUr2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqh2qamqas1RM989kCaEu14VMKLQHFQzJ6lIIwJpJQT5HjqpC8
	aeSOT7eNREu5yrwRHPYved8muJnSfv8Z8NxjsRA5iFRxsNEGDxhq6Zap
X-Gm-Gg: AZFdTZcvf3vADD5B+/nwY2WLIZqesVxxH3EElrjA97jvZ+/GTl7FaqBf1jyZYFYrT1j
	ejHUXmOj3IdUt/lJubj42R+TN0eCaqStyfUdcXSSP3nazPbE1QTKqsRrPhPweCSX7488R3MvWq5
	kSc2Db15d8w2ky2VuDVyMbnRW9DkDM/bc+9QIuRp1MtK01ggvhyBee5cGegfERUHDXzl9S/3nOl
	w7TUtCkm7/FbZWH4rZvRPDT/r/mVQ2b1QSUqDGbwWlOIkUH8gWPe9O5oXmGv19ya7VNHg66KhFF
	nLX7B1p7fafpGk9aGZjI1eFcFqRRTRM/R2enBQMPPmz0cUSSRNskrVSMzkY9ApJmWudF1qg4Bbh
	svAEOlqtXuEbuMOmJJnXFXpJzAw4awvG7OlxW07K/n7+mD19Paq3WBx22WOmwfYQ6JweNHJ2eo3
	ta/TVKfjTVzLbrH0q8y0HjEq4bwBrVzG3HYpAk1WhIsvqUB1CjbxtyEXgG+J36hVGLv9Mibwgg6
	2kknSFwg9YoJ+x9jyIcK1ErWqiSsU2KGVH5+4jOJXvUqs0CEjtmAkqXwyQExYf7awQwHuGl0cNe
	c0RcMyZLZO+ohqN3uGN2bJS7ruy3ElSdSOX6D+14JoUGH79gTCb+95SloROMC9XrH22MassoOlC
	FcVMQZ4hFMBQ3qBJvVoMRB9cASrg=
X-Received: by 2002:a17:903:2ce:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f5212cc52dmr8911285ad.39.1797389558700;
        Tue, 15 Dec 2026 18:52:38 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm31357045ad.32.2026.12.15.18.52.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:52:38 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>,
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
	hannes@cmpxchg.org,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: Re: [PATCH v4 0/8] Batched zswap_store() framework with compression batching
Date: Wed, 16 Dec 2026 10:51:33 +0800
Message-ID: <20261216025221.14837-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com> <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com> <awXr6iHBR54wBB05@google.com> <179732683649.64448.17440753114125554794@gmail.com> <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Yosry,

On Tue, Dec 15, 2026 at 11:24:29AM -0800, Yosry Ahmed wrote:
> It would be interesting to see how real data from production workloads
> is disturbed across classes.

I suspect sandboxes running similar workloads often have anonymous
pages with similar data layouts. With zstd, those pages can compress
to similar sizes and put a lot of pressure on one class->lock.

I'll work with our sandbox teams to test this on production workloads
and compare the distribution of objects with contention per class.

> Do you mean collect the data statically, or dynamically shard classes
> at runtime?

I initially thought picking one class to shard at pool creation would
be enough. That's what my prototype does today.

What changed my mind was a test where four classes each held about a
quarter of the objects. The 1568-byte class accounted for 42% of the
sampled lock acquisition time during reclaim. During refaults, the
816-byte class took the largest share at 50%.

So yes, I'd like to explore adjusting the number of shards at runtime
based on sustained contention on each class.

> [...] However, sharding classes like that will often come
> with fragmentation so we need to take that into consideration.

I did see extra fragmentation. For the 288-byte class I mentioned
earlier, four shards used 40 KiB more than the minimum needed to pack
the same objects into one unsharded class. That's just after the
initial fill.

In a separate test with the 32-byte class, I started with 131,072
objects and repeatedly faulted half of them back in and swapped them
out again. On the 12th pass, with 65,536 objects still in zram, I got
these counts of 4 KiB pages (median of three runs).

                             1 shard   4 shards   Difference
Before compaction                822        953     +524 KiB
After explicit compaction        512        514       +8 KiB

The gap varied with the access pattern. Across all 12 passes, the
median at half occupancy was 1,024 pages in both cases. I haven't
measured the latency cost of compaction yet.

> [...] I would honestly
> start by looking into the current locking schemes and if they can be
> changed or optimized to get similar results without sharding.

That makes sense. I'll look at the critical sections in zs_store()
and zs_free() first and see how much we can gain without sharding.

I'll share what I find as I go, including any early results from the
sandbox tests. I'd be happy to compare notes with you and Sergey
anytime.

Thanks,
Lian
