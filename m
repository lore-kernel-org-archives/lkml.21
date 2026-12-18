Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609410;
	b=0JUHtJyTsdmAXNNJ4y0P6c2DzRrpmpujb/e/x7odElil8WDiMPEVKo/qMqmOSCpLjaOq
	 PvFXmHAsZNgL3gFWXHczmtRqleIBu66j5qSZsr4vJb1COrTqdX6thmK+GgfvV0erzWD45
	 x2cNXJ3StL5xi4/bEnX6Czse5V+AgtET3Lu7ME55MMZ/Mk65NatwKvHFWEH/zE7pXTEG8
	 dzkZt42cPLN+7skfmzs+vNeqssxWDsLrKQNQ/JFPteEOeGFJDOCvOMtghq0Kp5+yshvUC
	 iuAVIcMjlLYKwledxAHJWVzddDLQOU4o4JA0TfFPGOLefXegeru81DDbWV8TSL6Zm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609410;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TVKNwvLLCnHCDuYYMps88oIAMKLoTQWv9w4i/pKUUwo=;
	b=RCauypHjW8ioLjJlCKdpMEH7SjO3AAcFdd+WTvAPRg5XonkrFAodGhsa0Ba7tW57WYOx
	 i1WSADd2cQD3mJQXMCM5P+0ypPd/tPjXJu0kYZxqqxxMS7q1WGTQ2EsH1lkdYwfBF/z/Z
	 LeeT3ExnqwjdskfMZooNtY8MJXNdyA9wYsay9X8fvYr+RX9fN73QTi1WjWIi+Xog1Ytul
	 QqxMs7UUh2WDag/DFqSOsfReVuX20DAYVGuXE7T+bdP7BHtkUB4MQlYGh/jZIE17SnK3V
	 gxNF9Y9jqGCGJ5d+WYE6KH48wPYNH8zWjDWzKCAb+lJv2i8NsGucn6ewFwOXW3vILIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUbEn6y+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA79606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUbEn6y+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227F91F00AEA
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609410;
	bh=TVKNwvLLCnHCDuYYMps88oIAMKLoTQWv9w4i/pKUUwo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cUbEn6y+nu8fb3aY7ThTy0UW+nHHhd+OsebcNXxKMinNMgcnFl48J5pFfJ/QsPJA5
	 byjfyIrxRBrGeQscLKTQ6+nGemC57g5XuSI+T2ZhN0Fssm74dr85uK2faLqedKe6g9
	 f4PwmxxaknnFyRG3eYFsY8tKbcp+o2o1lqSKUT3xkNReyYg3Zc1VxHcGJJG1UQgAWj
	 CvJZXWKFirv0J9zKeoJz8FFj+HhuXXUZgdj8OFb/ebhdSWHuaXXk584CHI5i2lxp9K
	 cQ5f6VF700pD/c89izMr/3Sgr9URECJX6isxWgUdaK50TCYvtPafo3XMugPExS2OdT
	 EXhPCiHb/mRjw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598d65ffddso49093166b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:56:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEmwUUq8gHJhdEg/ucCa3vZ1n8EVS3fPbVacjTPfrLSPw25WD64zn+8689PgPYngdLHPf74fh3S30BdrWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd6mMBdY5O8TmziRMzZ96XmnvWNjNIE2KdKf3kM0wMeI/I1XRM
	g+msQu7FZqP7m82Khrb4NS+uVjbSTDrRPW+6xpnA9bW18s6upT46a8PBy86/ns7Cip/6LCX/Ier
	U1mzz4Lx/YRq1WJcwNxgjRhF9cabbXWQ=
X-Received: by 2002:a17:906:9f87:b0:c55:8b99:e616 with SMTP id
 a640c23a62f3a-c56bfc849fbmr208011066b.37.1797609409001; Fri, 18 Dec 2026
 07:56:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
In-Reply-To: <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 18 Dec 2026 07:56:36 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
X-Gm-Features: Aa3M54r-jK-FlOUNp6MpMmBLbLgA-tFE7j6UCpef_FvUjqeOxMpxgVqNAx9b_Rk
Message-ID: <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> >>> zswap_pool_reached_full is transient, unlike the rest of the items we
> >>> check here. It could be a sign that zswap is heavily used, and even if
> >>> it goes below the limit it may hit it again soon, but it's all very
> >>> hand wavy tbh.
> >>>
> >>
> >> It's transient, but while it's set zswap_store() rejects every folio
> >> until usage drops to the accept threshold, so those folios go to the
> >> device at swapout, and shrink_worker writes back stored entries at the
> >> same time. The flag can stay set after usage drops, but only until the
> >> next store rechecks it. In a VM with the pool always full, a cgroup
> >> writing 192M to swap needed 244 write requests with free-first and
> >> 19,623 without this check. With a small pool that fills and drains,
> >> the check removed a third to a half of the extra requests.
> >
> > But do we often hit the pool limit in practice? I wonder if we should
> > just only check the shrinker.
> >
>
> Not often: on a given day about 0.4% of our zswap hosts hit it. But
> the ones that do usually hit it thousands of times a day, across a mix
> of workloads, and about half of their device swap writes happen while
> the pool is full. They run with the shrinker off, so a shrinker-only
> check would put those writes in nonfull clusters, which is what
> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
> my last mail, so I'd rather keep it, but I can drop it if you feel
> strongly.

Yeah let's keep it if we have data to back it up. I thought you just
included that check for completeness.

> >>> I am generally not a big fan of this heuristic, but IIUC this is just
> >>> temporary until vswap lands, so it's probably fine, as long as we come
> >>> up with something reasonable and not too tailed for a specific
> >>> situation.
> >>
> >> Yes, it's meant to hold until vswap. Once that lands, we won't need
> >> this.
> >>
> >> Until then, hosts that only use zswap regress memory usage as soon as
> >> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
> >> increased memory usage of ~180M without this patch within 2 hours
> >> of running one of Meta's big workloads.
> >
> > I was gonna say let's revert 2ec6ad932675 instead, but apparently that
> > fixes a regression from 9a42aed48421, so we'd need to revert both. Not
> > sure how people would feel about that.
>
> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
> every device was free-first, which is what 2ec6ad932675 gives non-synchronous
> devices now, and it would bring back the zram mTHP swapout fallbacks
> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
> Alexandre's regression for disk swap. zswap needs nonfull-first for
> the folios it keeps, on a device that stays free-first for the ones it
> writes.

Yeah, it seems like we are stuck between a rock and a hard place, and
the heuristic is probably the easiest way out of it. So I am not
objecting to that.

I am curious though, when did all of this start? The swap table
rework? Or were we always doing something similar and it's just that
new workloads started hitting that problem?
