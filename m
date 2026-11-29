Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980340;
	b=YAKOdMgSTkRnX5LaChEgfvqiD3HuDFqJ+93HVqDe1MUkZp4C741ZXwlsSRCEhahIL/QS
	 tYpHQ0ZSHFALS2pk0/j9RmRxoFIuenA2Wg2+7BrhPLwgy0t/opE4AAhzc8Kr+8gV2CPOD
	 cRpbc03Oea6KJ2xMIBTLP7YsPBcVvx7kMNbDzWIZECz9htj4b9E6AbMCeth52uip++1eN
	 FxhSDm1vy34M5RFYq1tW9PvkTMuGCFkQlxp/sB/WiGKKFrUUJV9CQop46S5dm8bzZZ1OR
	 PM72wJBm/9kei0mzwn+fQhi5oIyFv+rl6Hq44zQ7544z+FpS1B2gUcrVz91p2Gpsv7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=weQ1MP23WLGxJ8R1KxsYs9AL1X14UDP6yGvqqKzZ7hc=;
	b=lYvb1r+WrbabDVgQUEkunfDs/ail3YP6YtbhOt/Dw5agUpf/9ALJT+sJL+hj/AuoDwM+
	 ITRhWFlSJ/2yBb0hr48Vi59iOKWrcCbxLAGk3eGH2IhkPgzSsncGbRL1BNLtDT+b/fKZb
	 8Q5itCATh/c8p7mvOjNEPrja0w6bM140WeCB3kUXi6BuIV9rktJmUr+SMeAtdxEVbjMnz
	 yIxVp2kqMdvCHhF/m99RlYyc7e86Hoevhs7tADwrWE+VN6GZjz+tL/588KOoOkF+BGBzY
	 tZ5gYnQXOVe3VTXsxQ/x+0s9JaAi7wybvQFMVTBgkqc1J3YUA39j5JbGKh5BumUMIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="sSz/NlxA";
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67ACD606A695
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67ACD606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sSz/NlxA
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da564d9f2so12400397d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980339; x=1796585139; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=weQ1MP23WLGxJ8R1KxsYs9AL1X14UDP6yGvqqKzZ7hc=;
        b=sSz/NlxABC1mTGYGypHh+2xq/yypXwwO7P0iKICQt/eoVfb8+LO2Yc+JJVsWUeZxx4
         e4VP0s5ydzsbhJ8al5MzWW5mv4ms3O+pus+/vVHS7hQ9EIw2LrrzlbSc2vvdfvn499Wo
         B3pcUCZjVb2cBm+ShJjUDkh5lcadyAZjNKUjM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980339; x=1796585139;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=weQ1MP23WLGxJ8R1KxsYs9AL1X14UDP6yGvqqKzZ7hc=;
        b=VobH9FIAzF6jjYtK2NwRthi0YhY5OyJrZIX6iXLadFQL9dYRkEU1N0WjjgxdFB4UJc
         M80u8054R06/6nZ2eszS4ja24NL2IGx/gR2Kx9ca5MuzWJKxDTLqZk87l8KzqDe83Rvq
         GWQr3AwSomCxGKgcW9PCQPG7VQcQoi198XJGST0Z/XGrbdpPjPoTEtzJFNtTgUWRmSwn
         k3VUHtyv/Igyfsx3VteudRD01c0bzTva9riHFGTajQmPibiPAFPgUS4h/dZX+hXDXevq
         zjh4UPRf5ydtmh/Okc4pkyk5L7Z94/6fYbQ/K0YJQ1ZjSZbUcanHSEK41I5cUb23K8J5
         pWaQ==
X-Forwarded-Encrypted: i=1; AL+hErG2PrmbXJylalsWrSzU7AEk7F4Nmgq03u3HOMjz64WfRD3oQyvYFwXbGivhZNiCsyRZaVzcUvu2JjXhd8A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BZwfNV1y0sjINzvBzaFtlHchwXgn/VHgsa45ajuAUyNNRnpvr
	MxaTgnyfNtcD3PASVRHcTZBmxap1eXG1l0Q5FmAhaHmwCyLisjgLFh2vIhP9MJa42Kw=
X-Gm-Gg: AZFdTZdYqpc5izWxjx5nHtb6901uVcoxe7U+obBezB7ZAza56lc4Ua9DF3V0qu27IJH
	No9QOFAvCvwVBKZrZy0J2HWd3ZbmDsenJjVPPibyZh3DxREZIr1nPCnIaLmBpyHfbHrH4zU2fpq
	+Ku3xMKBh2Q4zRDfvt86qWhc/OpdFKZmMwaRsAiIQ9aPiNUa3kQm9ea5enV/VA0nN3QLfuDDWKW
	BpakaUyoOzg+I6uS60nzglxCZffZfvaaxF9whHtYMpBmamGveIs36iYpOF+BniT10hgi1vwZua6
	vytP8EmvvUEbDk1Tq+2oxSxoF9ZMRuMlEeYwRSxjbpOXZG4ukbwOTa2nqOHDiAuy+EZgxhpbQNh
	cYFcrTOQi3J3TOt3dvG6UYt/ikkLs/K7RFhwzD+vQQMFPo7MOgPHKbZHf/Nkdh51JrfaNATbFhU
	LHwOuSQDtmycROBRoZzvgv+FOSvyq1J4m4JBROmSatA8wQgkyZz4mJIomppP28oW+cIYlf/0m9N
	MxNJyaX8OEFRKirmxLDsdcdYNP3wIe6+e550yxRdCNHeXZAUQYjryRncWwOCgqQuE/MHfjnIsci
	eorg4u+eCk+yc14DG1SrSJZXgWge9POLMlPiuLaIuKVfvwr4NTMIT0sRQTSPLR+C6BJvQ1kzs8F
	dFgUKQK1bcQHRVtvBvtDjsanhUyt+v9Bm4iKoOntR5MNiMy2P3u/sXYD9YYomHB5CCVDzrGHa7/
	+wYWyxXi0zsq8kzsG42DthhdIn7ci+EeC/InJZQzM+xpj1bHHgUh9oHeD/on3mj1IPAstKxuGvX
	FOLxi8IoeBLVolCinseRk8=
X-Received: by 2002:a05:690e:1381:b0:67c:ace:30ec with SMTP id 956f58d0204a3-67df43d0726mr12171674d50.29.1795980339573;
        Sun, 29 Nov 2026 11:25:39 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33d64a0sm14723789d50.22.2026.11.29.11.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:38 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:37 -0800
From: Chris Down <chris@chrisdown.name>
To: Bart Van Assche <bvanassche@acm.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Christoph Hellwig <hch@lst.de>, linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 5/5] scsi: sd: Fix unsplit discards when the
	granularity exceeds the limit
In-Reply-To: <73aefcc3-319d-42a0-afae-7b88ac6594dc@acm.org>
References: <cover.1795842371.git.chris@chrisdown.name>
	<6e833f169d0c31a3a7da7581c68d4aee5d348ca1.1795842371.git.chris@chrisdown.name>
	<73aefcc3-319d-42a0-afae-7b88ac6594dc@acm.org>
Message-ID: <awx8MRiwQ_qh8ANm@chrisdown.name>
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

Hi Bart,

Bart Van Assche writes:
>    Since this is a block-layer invariant (already worked around in mmc
>    and drbd as well), shouldn't blk_validate_limits() and/or
>    __bio_split_discard() handle it centrally?

Yeah, I think that's the right place for it. sd isn't told when the
user limit changes, so it can only ever cover the case where the
device's own granularity is above its limit. I'll drop this patch from
v3 and look at fixing it in the block layer separately. With the check
in sd_setup_write_same10_cmnd() from your review of patch 4, a discard
that reaches sd unsplit in the meantime is failed instead of being sent
with a truncated count.

>2. In provisioning_mode_store(), if the user explicitly writes
>    "writesame_10" or "writesame_zero" and this check overrides
>    sdkp->provisioning_mode to SD_LBP_DISABLE, the sysfs store still
>    returns success (`count`) instead of -EINVAL (inconsistent with
>    patch 3).

That goes away with the patch.

>3. Pre-existing, but right above this hunk,
>    `sdkp->unmap_granularity * logical_block_size` is computed in 32-bit
>    unsigned int from a raw u32 VPD field. A large unmap_granularity
>    (e.g. >= 0x800000 for 512-byte blocks) overflows and wraps
>    lim->discard_granularity to a small value, defeating this check.

Good catch. That one isn't specific to WRITE SAME(10), so I'll look at
it separately as well.

Thanks!

Chris
