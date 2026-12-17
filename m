Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507619;
	b=OSPuDLU/+MT9fPXbzkcl28CI5GUf5JGIIiiou7trDzGyiT8a9e4DFwBgbmO09Onor306
	 1//Uhi/Y+TVHohOgPG7qMh2Uy9ohUWGH2cBM1pEXc+BnT7N8GAMKaEFQcZ9Eoohu/Lv8z
	 vCObyEjCjMYp4iAQOuLbvJgzs+tAtivSXvp8ZwzkCTZHssvkvW6aonc2QzeWhbOWZHk4n
	 cHiesaeY7h0V6NdRkNta/u3dZxvLHQw5YIeojwLJr0u4e+TR6Q8pVeD3yHC64FHdVCktj
	 mHJRIHJmFit51AqlT6Go8rAEg38QKkXcyhUmGliDDsn/77F8T22DrFyeJEZXjRlKWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eRbK4DBFkTc0QkKEJt34I5aZgTGimsiEpv4IaTpMcNo=;
	b=Ds2zQlfc1V2dibWc1I3Y3aBrgDB/EPdMn+yk4iu6EIFpUTzoZZsq25N9oV3XxQik40Oh
	 xHITKXogzGC6iJElERtygvYWmg6ZBcT1ir64Rx4Qmuts82gBCS6i/SLgniQaiMYsXihtL
	 Xm/XPsTsagNLVjwHftCvkqoBO1MClXk7H87m+om/DZkiRcqqJTnbs3SLK4Jj07qhGxbIh
	 z3Agcdhf/fEDyxw1vyGNUzalWhqATNieCPbNvT3dJ+9HGLYowK+1wD/3uoYlVl0mD1NeL
	 4tQxZep9Twju6qQ/oeO7c/JnVStHf1uhQPgm3Ig6eiPfLkPS0N4Bd/MYemr6NWE1SuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ws8hJi8U;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F94606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F94606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ws8hJi8U
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1634127eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507619; x=1798112419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eRbK4DBFkTc0QkKEJt34I5aZgTGimsiEpv4IaTpMcNo=;
        b=ws8hJi8UTfFohmRoUTPWhVtR8YOaRvhNT5jsXvKDpZUGmb5Qc3vKcC2L+XzblHgBe9
         t5d45/uEDGErjoo5L3tsfenbKw2t8s5E6x6o98FQvGpcqOaUjwKJ1YWkqkBYbVPUtRLm
         5rgQJt3TpMgLKwj8sMi/QqeCkPoEI7tlaEvVA2RBe/+cybCvYOy014lLICIgETkzZL5k
         ta/VoCih49n08pjHvqo2uHn/9v7+SXYZ4XknTmsOmH3MVPO5wNWGAnArWmVeeSVXfW1h
         xOxS5/8wbJN4e+T11Z4q50Yhi6n9F69V0SecP0VVsRDJXarH8alIwKT9zcaJ2t4XE69z
         CBxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507619; x=1798112419;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eRbK4DBFkTc0QkKEJt34I5aZgTGimsiEpv4IaTpMcNo=;
        b=AOjhIPI2V9Ky2uRqB5CASOQPv2fpyHAWTOMpO3A+5TLNbLTADhoaxMqD9UUr5grrEm
         wVadO/OOf4Ai6ihRN2KaMl/ReFuq8FXeXaWb7zPJBwhI4S1GCZzPkcXhAZx2Ri7tsCUr
         Ud31+m2xnxfKGmlrjHdthB5FbWRzIYA3ZJkLxdMPor7l6o/WXkmrDwg6Ws9vQl16/PJ0
         XKPzHcg9PstEDGRqPKFeNN3qs9K13nH/OlvMRVWcLHjWWJ5HRxX4xRYNgkpF9/BqfbQv
         o5t+qURtu6ZFCdRteVXl/U0TvTrqDW09RRv3FzjaorhRL616m3zisLamCq3kaAvGYKGg
         pXqg==
X-Forwarded-Encrypted: i=1; AL+hErHUW2kpE8XW7ghaOZ9KBYyJm/Z7Ih9HmUIWW5pctGV88z0VfS9lfON2DKcp/+ofHda04bFeqU0QxKm98zI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAFhIZ3Eq/8Wkk/mAoL08Kounp6k5s5oSlBd9ODKKwRzcvgOnA
	aKD5iJM2WkXxILwrxXZR+6XlNvNPuzdS44JBLCht4N5SEVdLcqNyCKPLrD1sGRQc
X-Gm-Gg: AZFdTZegQrAApjeMb6JTBzf81SUIEvsxVkyir5GDNPzvb56+ZeMvUasq1lu43nwydwX
	H+4Rn0LT3pOSmXTzNjyxoznWIzCbNF1C6WL9luEZkmeHQWl7bXTSrY3fSjznb1Eyeor+B9lF4ro
	Mpq/IltywVwU6PE7+NoGyRfIk9Um9DtGgQmSjuclh56CASFlXfJwK32vfD2uJFdGtykuzLDtRq+
	AmBaPPXAgRhC3ncgpvUIegwtR1rRhmY3evBFfZ45fTkMpkQ6xt2fMYv78HFQxCMS9h0PESVgWVt
	BeH3OT339gKCOJqzBLWMaVV4hvKHsHtwvmtrQxmpseMFAB4nb9Wu/5wrol7x3jgS2HIdfW0zVVe
	n2DHSBmsudQx/h9eSl1cy1GfxT5A9iEvTwvBpYNDQpxdXX5/xuPjXb+FkS+ZRXS9RR3SQLzxXg5
	y+uBiF4eVSmFzPTxBYdNL3C7wRulQBvZ5iwKXA9DL39TPNSOA55paxVhto/RxQEPluQE30vovJI
	b2ohD+C8MxDMDBaixKFjrm7ajPK54LX3tueUcu7LFc1NAFvVnMhJvoHCE5w0krzN+sM9UyrfwXz
	pobvhxF8N+Wr/rbon4AsALXI13DoSkS7ugBul86wFDIxudBWVHFeQOO3WUjkx/JKpGKx4uYydHW
	+a4D7emM=
X-Received: by 2002:a05:7300:a2c5:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a72603a77mr2048219eec.20.1797507618655;
        Thu, 17 Dec 2026 03:40:18 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm21379677eec.22.2026.12.17.03.40.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 03:40:18 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Thu, 17 Dec 2026 19:39:44 +0800
Message-ID: <20261217114002.82045-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayIjmOQFqxfKdU8x@google.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com>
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

Hi Sergey and Yosry,

On Wed, Dec 16, 2026 at 02:40:51PM +0900, Sergey Senozhatsky wrote:
> > On an uncontended single process with 16 interleaved size classes,
> > sorting adds +8.5% overhead, [...]
>
> That's painful :)

I can help with the data Barry asked for. I'll work with our sandbox
team to collect it from production zram workloads.

For each range of slots being freed, I'll look at batches of up to
32 objects and count both the distinct size classes and the runs of
consecutive objects in the same class. The difference tells us how
many more lock acquisitions we could avoid by sorting.

I've tried both batching and sharding in a few synthetic zram tests.
With a local change to pass ranges of slots to zram, batching helped
during munmap(). On refaults we still freed one object at a time.

Our sandbox team is keen to move quickly, so I expect to have some
initial numbers to share here soon. I'm also looking at ways to
shorten the class->lock critical sections and hope to have an RFC
of my own to share with you both.

If there are other cases you'd like me to cover, I'd be happy to
include them in the tests.

Thanks,
Lian
