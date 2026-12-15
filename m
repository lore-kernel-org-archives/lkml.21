Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326897;
	b=awvL5ur0Y/4wIvTveIEZjwRFGED/4StdxsMFTA2frqt49xPTtNMeX9cmSrXWGbrZVIS0
	 65v3LoRmTMZmGCFq6dOd7xpuGaRtFhKKkhGLNZBFAFoVJXs8viQjx7RzQ70LdkiHnj0up
	 Wt8st0QPS44Zvj1IWx0ZQmTm8yak61FwzHUXqpUaeTv8faOhU7v1XBr8FBrBkL91U6rSi
	 t6fg7n2iN57EvU4nisVF1PZnqVkmU2tVz4y3nZ5JSea+ikKMc4jXOWWTZHSBHcULdnEuf
	 eX3b2xfxo4516E//Ce8hsgf203EgElxssUMoztQh4+H5k+hDyrVL5by6YaIEYQqaHag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
	b=yiC99krdVCypXEettuz9lMQvwRpjitPvLOnJ66Ja2tzM9tUi1bcIYd5ujJcKbWa/6KJE
	 yww1dtBzeBXb1vSzVk4cl4ogxCfrG1uIhtEX2YiW47c8CzM9S+xqYWHlkEm8tFOPwoAx0
	 VzOfY1eezWkJsflYD87wJF3/0RIddcDtTngwMUu4iA1FF0TgC/Djr5tLQhNPoetOmfhx0
	 b/3kiOpyXqlW/ppX/sWs76gN732nM85hDqEcRtdtXTKzI3X0WNWNBEe3YRJPx+GhT6iZK
	 sWiIAKwLPnKv8vREs8yqrhJUuujKvznNx7rmvOj7/92aD6TnHG6xPI6zmZJN5nVmFoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eox9o0b2;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24863606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24863606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eox9o0b2
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1525052a1so189651a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326896; x=1797931696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
        b=Eox9o0b2nUi5ZIumaB/d+iO77z66OxTATAxzrQvFYXCZgzA3Ks9xngSsCrchyBeSoD
         G8ds0N9c3yauLxr526qBeiq7fLCF4cHyNsxgzwkPiMfnX8tc5JHiA+dMAvQMJp6JGauK
         Q4SlyIMMfSb3rrJ6chgfa1e4bFqPoCW8UqrOTWhhgqJotfBnGxjVeKsw5tU4/DrYCfIA
         e7letss0oiZoz5AkIJycyrWfnNPRY8uBF1jTHzLUM2MZZfa29U6AF6T3uqR/cdCpu/9K
         PhcWsBO+byZ8U8x8THmA/tbx9zWZJ5Oj8Wat3pD9bOKas0jL2ut8xiJYDiOwSV+yfXXS
         F3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326896; x=1797931696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyLS6BFArZJ/w4DGlekBM12QBEx/3jn3O7rRVToDJuw=;
        b=BBR7xo6vUKjJMjAbXoRy1Y5pmtbdWtTTt6SsdPSAD8MJK9bzUzeJE7Ysl4qtRRonjx
         /jDbpm1RVlJ+GBrOssqCJ0lxgDUFKMQb8w9yF7dLC5jKUIyB+fj2WLHVagXF3fcOxjVO
         DGM1rW/DmnRRGILK7gVoU0l16LfWz9rExNKtVyoPfZotd9fqcfog1lzxZZBJfFbohWYj
         AiUmUxH2egCwmcTarKKqCZosTbvbHW+r6lHXc//MCgvCzx3mq7peuDteT/eR2sLUnaI6
         EC7p0nBMEZW7f+JDSXpbWKBUKJPbjQ7Lo/Kno+f/qsKzNgerzqMV/EFxaZBM2Aio1ZnB
         NoAw==
X-Forwarded-Encrypted: i=1; AL+hErFp3gesTBDgZJslPufa6DWFGhMyQgMOqGhoTEU2CF959ZwnBHvJwVetthErhb1vzzLcElnqJvws5tcsIYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWhnE3v35W2id0hzPZAqCv1qtYuCcobXnAuj/NQtOmN5TvIkto
	uvx/DuGer8dmhNN176e2wcZeBiKlAYZ0dvMn3MsbSW5LLf2GVeEq4DI/
X-Gm-Gg: AZFdTZdpSnMVmPG6F3d1FE8Ubdd2w6xsj+K0Xp7eRIkEaY+QDF4oR238KPBI27syHj3
	mOiT/CTEXcXg0fCiPgZdbvGvOquMnbk1F5o22+6dUlvNUsP/JI73olVUpV6ti1fyszxeZ4ZByYh
	aWxgmeHARanfASPEYRsrIKDYSuElf0CHNGYBST7f3Ys4WohYK9R8jbqcZsr8Hu34N2uvlEI9MD0
	t6UP/a30xbj9VE/u1DQWjzZ2LFJQVZqHTEeDNRiDcJoTFrgYM3TvsyBh8/3+CGwFDpp/+Dw2CCN
	WYa3wYpUeaDVJUoWxeyKCzdjFRzZj/fKuDJa2NTYOkZN09uShneSfcvUSqMp2p7Ph9L1wKtDAln
	nzy2SVSkLN0Tk0fg8iojlGLK9ccLwwMmPxgSWhe9WjFTRWCD4C0PDBI4JI3ko/OtT9uH64ZKGa3
	BQ6KtpRw2/lHwiSpOSa7a6jLdl5ib6EPIVdukghv2hamM+GvF3lGu9wZ3U/qAYTcyJheLX3EfHk
	6/fMA1y+5Jiho8iVVlcQfvnIr14LRlXFWccSJXGL5TZVU/TqXu1Fu5YRYaVvWHqQAQruNdg/kP0
	wWTmfKjqRecThjP2woA76fOa73mpkxaKjK2txMxNJNDBJEAF7bIZzxT22Vh56qswN6esklg6pOH
	0gA==
X-Received: by 2002:a05:6a21:3282:b0:3de:7add:653f with SMTP id adf61e73a8af0-427064003b4mr1350192637.44.1797326896067;
        Tue, 15 Dec 2026 01:28:16 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.10])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8485ba2sm1042604a12.28.2026.12.15.01.28.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 01:28:15 -0800 (PST)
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
Date: Tue, 15 Dec 2026 17:27:41 +0800
Message-ID: <179732683649.64448.17440753114125554794@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <awXr6iHBR54wBB05@google.com>
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com> <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com> <awXr6iHBR54wBB05@google.com>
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

On Tue, Nov 24, 2026 at 08:29:33PM +0000, Yosry Ahmed wrote:
> [...] I confirmed this by a hacky patch to shard the class lock
> into 32 locks, which caused the same usemem improvements [...]

I saw a similar bottleneck in zsmalloc with a single zram device.
What stood out was how much the page contents mattered. Depending on
the workload, many workers could end up contending for the same
class->lock during reclaim or when faulting pages back in.

In one controlled test with zstd and 32 memcgs, most objects landed
in the 288-byte class. Splitting that class four ways roughly doubled
refault throughput. Splitting the 32-byte class instead had little
effect. With a mix of object sizes, the gains were much less
consistent.

Sandboxes running similar workloads on a shared zram device might
also put most of the pressure on one class lock. I haven't verified
that in production yet.

I've also been working on the swap queue series with guidance from
Kairui Song and Chris Li. In my tests with the series, spreading
swap writes across four zram devices reduced lock contention and
improved reclaim throughput. Within each pool, though, a single hot
class can still become a bottleneck.

For the single-device case, I'm exploring selective sharding. The
idea is to measure contention per size class, leave lightly contended
classes alone, and choose the number of shards for each hot class
based on how much contention we see. That could improve throughput
while keeping metadata overhead down and limiting the number of
partially filled zspages.

I'm still working on an RFC and would appreciate feedback on whether
this seems like a reasonable trade-off.

Thanks,
Lian
