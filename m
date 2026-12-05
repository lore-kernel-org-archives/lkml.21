Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796450342;
	b=zyCSA/xTsoryAdSbsV/laNlrcHtzoD/q3O473GVaXAYAQI2Ar4eIOoUgGcfJtq41aTTT
	 10yE7pu6yVyvSd2IhmnVrdwvCof7e2ulgu/3exyedgfXBDRfBWKlSLNry2lcWKfsdGG8u
	 qsyDNW5rePRWbtC9bF6v4ZdGclGJVWKBbfnwNoYfwdB37AnLObMtqcmbog9+eefWKdBrc
	 1FGx5T+SkdWqJ04MrhlMljhc50+Q82diUsIWllYviohTxDKldQcI3D3oPxXE4GOI+b0N/
	 4J0T5aNq71yMpkG/Lasi+c60LnvB92iWn3Nojirca6OeWdjxfWN4ejSrsqV6wOubuug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796450342;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=7OHn8qwOHNUflRsSyDmZGbsRuaRUoWHimURAtAmlQWg=;
	b=cZCP+wfunyfrkXZz2SjziJhKo57vB4T26uXnKTSzavixonw2nMgHGMlzJUocy/NBDQtq
	 lX07vbiOmZDnueiuRUtfQ5rvbAS7Le4aZO9FXUd/7ZalqZb9HF3fWImn/H29/2yOvKh1x
	 RlsrPIo6biFDkOj4De80rx+4izA4Jwihb4nVyiBWAU5kVYBEJ4a4dDqH1dpx0f1dBrmBD
	 swyzRGblKpBEBy6Y8PKTEJh4x9qG8fQcd8QEZrCWgtXzmB/KeapjWHU6bycqY95cLI6IF
	 1fptzz3rzbIycNKcY/N81md9PQNDJAiYVKsdnVOVZQpGPBmHj4i5RM/1dTEsuSgN/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nh6G8Vl0;
	arc=none smtp.remote-ip=91.218.175.238
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E438606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E438606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nh6G8Vl0
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7OHn8qwOHNUflRsSyDmZGbsRuaRUoWHimURAtAmlQWg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796450338; v=1; x=1797055138;
 b=Nh6G8Vl0RaRbf6vSNZbcVGJT2KF3zrTWT5vQDQD9JaRokeUhAHpWDInyZLLPp4ectre4m1NV
 9AEWw1teuWBjX3ZG3mDI2o3q4ggZRtAjrJQ+gDVjBQL4sDPtqxkKR/GFhD24y//oEFF9skTIUz9
 76rKefkMKuzlRLhcE6x9xQi4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6d6b5e78e569859f;
	Sat, 05 Dec 2026 05:58:58 +0000
X-Mizu-Trace-ID: 6d6b5e78e569859f
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 2/2] mm: memcg: fix memory.high throttle lost to u64
 overflow
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
Date: Sat, 5 Dec 2026 13:58:43 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Chris Down <chris@chrisdown.name>,
 zhangjiao2@cmss.chinamobile.com,
 Alireza Asgari <alireza@asgari.net>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Hui Zhu <zhuhui@kylinos.cn>,
 stable@vger.kernel.org,
 Song Hu <husong@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <631E9F89-3A1A-4DFD-9940-80AD198DB2E8@linux.dev>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
To: Hui Zhu <hui.zhu@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 4, 2026, at 15:18, Hui Zhu <hui.zhu@linux.dev> wrote:
>=20
> From: Hui Zhu <zhuhui@kylinos.cn>
>=20
> calculate_high_delay() squares max_overage and scales it by HZ in u64.
> max_overage is the ratio ((usage - high) << 20) / high, and =
memory.high has
> no lower bound, so the product wraps once a cgroup is about 130x over =
its
> limit (at HZ=3D1000). The wrapped value is arbitrary and can be =
exactly zero:
> with memory.high set to one page and usage at 2049 pages, max_overage =
is
> 2^31, the product wraps to zero and the penalty comes out 0 jiffies =
instead
> of the 2 seconds the formula calls for. The caller then takes its
> "penalty_jiffies <=3D HZ / 100" exit, skipping both the throttle and =
the
> reclaim retry loop.
>=20
> Use check_mul_overflow() for the two multiplications and return
> MEMCG_MAX_HIGH_DELAY_JIFFIES when either of them wraps. An overflow =
means
> the exact product is at least 2^64, so the delay is past its cap even =
when
> nr_pages is a single page, and the caller clamps to the same value =
anyway.
>=20
> Song Hu reported this and proposed check_mul_overflow(). Zhang Jiao =
posted
> an earlier fix using an overage cap; per Johannes Weiner's review this
> version uses check_mul_overflow() instead.
>=20
> Fixes: 0e4b01df8659 ("mm, memcg: throttle allocators when failing =
reclaim over memory.high")
> Link: =
https://lore.kernel.org/all/20260818012115.65838-1-husong@kylinos.cn/
> Link: =
https://lore.kernel.org/all/20261029073857.974-1-zhangjiao2@cmss.chinamobi=
le.com/
> Cc: stable@vger.kernel.org
> Co-developed-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

