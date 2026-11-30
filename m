Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076091;
	b=ejkMQouyVEU+sUvLxwFdAjZdlml+kJVEBs8hd4N9dhIucNPFH4XOg4TXndiQHduuWjDb
	 FIsJDai9aH8qlevJmDmcc/SZ5vX7HUQhpt3Jxbt8XKIjHwiOVa+8Qby9aOgWPe3i+tidg
	 u630fU/18LvLgv6reE+HCXDKg++lG+EQRoWbeiPh87JnDJ0bCkicifKR8nlo3xOHTUszb
	 YkQ9by7+2k6szIkK0/FYGk3+7VGDBsKmYRKAee5gb+Ku0WJoO1y0wm/+Xhh4KttqTJEK3
	 9xUEA+uqbmRNkZc0Omg4aSCxOX5O/HQ0BPMaLaKEtHBI/gDVId418pbF6dpA1CeHCiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
	b=HsFTpUBGMinykjyPzg7TvtWsBJvcrMRR7/PeaMUMF89WarhX0C3cIEklXPI2Lumwc1bZ
	 yBMV/VlYeKgkyBy9l8SQDfXElbsC5rnIu9/Mi/PAE3gfHpfVFO9ouP/OQqkx2CH9hFtom
	 6hkj/5/yoi2u/Yku3wuQwWUew6DojenpcyzKvGpdEEAkaBQGiqtXDgPdh5Rl4VnXQgqV8
	 vA83gD0ogEVou+imnZx8lX7lk+r5vZIPCgZ6J7x49W7PICZE4KrcYuW8lSKyqK/xO60B0
	 ukI7S239qpMq0JJE/r72S8qNyy5pyti4a5weCfESN8huBRNwE51h1vYfco6xfd1ZIeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=FVldugQC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20060606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20060606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=FVldugQC
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ad0102edd4so98871581fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796076089; cv=none;
        d=google.com; s=arc-20260327;
        b=bdyhG3W80FT9yZtgf4twLa06G6iR5nK2VKgSPm6nrUDR3094DTPL5Gn4VINjkPCId8
         SPAEsfikRHa0zunOrujtIu0kF9nGlQEnOoUpVjQKPYSo3Akr51OjjNVF31knwZH6UJhK
         TCSev2BQcZwsbJUhJuOCNIldw33CT3/sE1LbSOMnO227ogKvaVbIHca83UHDhKQvEuE1
         GfVRBc39uMnmb9HpFWZfE0ABy/l8vJJvDfuAlcM2U9nc7AeufcQggrf+1qOAnZYdo96k
         pkDS2zwddJIt8gL8Q0yT4mNnyNSKZQJdHsohO2O1lHN4kZZi/ig09yekHdFLgx6Gu1XY
         kfUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        fh=dSYJ2Zt4wsgDbx2GYYUbZlEPB84Yb9vfus7RXUYajnY=;
        b=FEzJaQ3RzPLLxG/GB1pwbuZgFvyo6BCYRq6Y1dOmZmLz6cLHi1ZzAEcIO0fNS09s8f
         t5uJOL43cNZRDbGcyBfElHZSnt7Tw0AKV2IZhEFLXQbEaDbNsuVY8EWRjtAJMaPa0xKx
         3jQ42EOS441yETdNkHzo/kfmtvDjPq1x2UZKVAsWwXvnmq1hIwWWbDYBx5zH5F2I6qDj
         NLpV9/GY8ge2nbdWjc1HMVKieSLsyLgx7nKQ+TI0nfNFFAupcmEtT+gOO7n1MT+TfIcJ
         szSClT9BHnt0nK5sQCzKGN166OFtpT2RE+FgjfpKjMc4Zo/yuoTjf1sjGrLvx3FM7QcD
         gAWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1796076089; x=1796680889; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        b=FVldugQCvEkT7Cm8bn/N0c4zcqZ8ohT5e28KiMwdCt9zhQXxHohBiHWnCx4hcFUKPU
         ovY+/8ISDC8qaAy/d8xxk0JZ/2ndHPFtrlR4poYg7/rpmSu3lPblfqjja0jkHp05uH7O
         fbIsJ2tIwh5cKnaBKKuHAYqweRV6eAS+TRZ2HTffp/ouwN1zWTcjZ7RczMrGTCZLI8ww
         WavdSbvXXMbvHd6bxSlY93QSkjyqj5X6m/cem+gzX+HZ61DrrLCRu5PlC6N5Ot/o7E0i
         VQN25P45/r2H97LwU1BPR57u3pFNgyCGQILrqvBnJkUT5GO5J5Q02Ozo2adbZmVSYkcu
         e2IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076089; x=1796680889;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PXW32BjBYh29vpoghcMPNRmHTfIsWL5I8l+ToXPP2Mo=;
        b=HeBsFv1ejd9gmPjzcNSuHqTBJVCHvFW4rGdG5u9+27Uy+XxQMriIw4gsL1yyu1uurB
         s6IJP6O6dLuKwhIgjKWoCq1GD9PEfqF+ZRo67o2sC8xFsfLCtv1frD/9/XEDnh0BmV3t
         3Lx/A1G/z8HP5EZ4Nlifiez3q3yuxw0RU5B0YDQVSNdHLSA1fg3DWKDyxZm7kTizSSsA
         JtGF4IZYn36huNhjUKHOLl8X74GeDreRuS0hWek5QQ8n/zdg219Ps0S+r34Umg9Qfqev
         kMJCgy/qeGnF3cHNtqlPedNqiJdAYVKYr3Knnxjzg8rmPsABiM5fNWT5d+emRX3ck0HY
         JcRg==
X-Forwarded-Encrypted: i=1; AL+hErEhEUFnd7ZjfzYJxL9b1sPOfztr//UM6ioKJ3QqJxfpJQS1HJdXMmE2Ba3eT37xwNS0rj5jBNalmqWfEM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kKGN7rzkGiHLT7UOcbzYzaj+Dmh2GuO4Yxed1O7csbcSb4oIa
	7npgE/N6A4sHwCuCn4hrtdjCCmLGqPMaL+siQpDppVGvnhZjlGAahws0Jm3eECIS3pd6EWp8d+q
	5Xm6KjruVg031nDSIPTpLaK9OEb1n1nH6cmOihfyJXZ6aMfSdw5VS6y/IBA==
X-Gm-Gg: AZFdTZcM2hqKsAd2GAR6kPrcAe3Er7unnk3gz/dku+9CJvDCv1UnMChEqslnMUXbqSw
	OF18KqwCVOxL1LLezqK9hp8HXJWzxRXqCFvaXJ1brSadSZlNFYrUUxjBQZr+YrIL8ruZhD6n4xb
	BUxcpurLG1lR8Idzo9x64/DEamxQ/OLQauBxhwIQVF7XcSu/OU9BldJDShpu4sivp+3D0LuzlF1
	ma5TE7fi6mXhN+9Co0f6MhRShCGdNzwkwId+wTKZt+og75Yl7QWW0o1PblS3ACA+yS7O3FioQes
	MReRPOuAuCtJUulFPF4Jo9hxmBpI2F0vCtUqfOkGuqGXxV6do6gEP3bby/xk3fYNFQrMFb4r+GF
	EvEY00R2jIcqPERCEPUOLaMxuZ8HAK3TkelNuxyw=
X-Received: by 2002:a05:651c:4186:b0:3ac:efb1:6def with SMTP id
 38308e7fff4ca-3ae7f9f7df0mr94315161fa.12.1796076089295; Mon, 30 Nov 2026
 14:01:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Arijit Desai <arijit.desai@crusoe.ai>
Date: Mon, 30 Nov 2026 14:01:17 -0800
X-Gm-Features: Aa3M54p_32gKQhjoOHHIt48eCTYUJpvSWkFtVehQg6RBwijSzK6giQ5-TjU1AT0
Message-ID: <CAFb32_CXuUi=ntyNqKCS7ZPmqQbayLdHQuFNGgZs=VLxqSHskg@mail.gmail.com>
Subject: Re: Wrong example command for auto-tuned DAMON-based proactive
 reclamation, and solution/workarounds
To: sj@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi SJ,

(Replying to https://lore.kernel.org/damon/20261122202258.161562-1-sj@kernel.org/
,
as the original mail did not reach my inbox.)

On Sun, 22 Nov 2026 12:22:57 -0800 SJ Park <sj@kernel.org> wrote:

> A right approach to utilize DAMON for auto-tuned proactive reclamation
> would be using 'age_ms' DAMOS fitler [6] instead of the age threshold
> (--damos_age).

[...]

> Workaround 2: Small coldness threshold

I tested both the age_ms filter and a small coldness threshold on a
vLLM CPU inference workload.  Both work as expected.  Sharing the
results below.

Setup
=====

- VMs: 16 vCPU, 62 GiB, mm-new 7d1a16abe4cc, 16 GiB swap file, zswap
  off.
- Workload: vLLM v0.34.0 CPU, a 3B model in BF16, 8 GiB KV cache.  32
  concurrent users, 96 requests, about 1,700 prompt and 256 output
  tokens each.
- DAMON (damo 3.4.6): DAMOS pageout on the vLLM worker process, access
  rate 0%, intervals auto-tuning, 256 MiB/s space quota, and a
  some_mem_psi_us quota goal.
- Setups:
  - as-is: --damos_age 2m (converted to 1,200 aggregation intervals),
    PSI goal 1 ms/s.
  - small threshold: min age of 2 aggregation intervals (set via
    sysfs), PSI goal 0.5 ms/s.
  - age_ms: min age 0, plus a reject age_ms filter for 0-119,999 ms,
    PSI goal 1 ms/s.
- 4 runs per setup.  Each change is against no DAMON on the same VM.

Results with MGLRU
==================

                     as-is    small threshold   age_ms
  output tokens/s    +0.2%    -0.7%             -0.2%
  inter-token lat.   -0.2%    +0.9%             +0.3%
  worker RSS         -0.06G   -2.54G            -1.80G
  swapped out        0.20G    3.13G             1.93G
  swapped in         0        0.028G            0.003G
  some memory PSI    0        0                 0

No DAMON: 26.5 output tokens/s, 18.4 GiB worker RSS.

The small threshold pages out more, but also pages out some memory
that is still used now and then, so ~10x more comes back from swap.
The age_ms filter gets about 70% of the savings at under a third of
the cost.

Memory PSI stayed 0 in every run, even with swap-ins, so the PSI goal
never throttled DAMOS.  As far as I can tell, that's because
MADV_PAGEOUT-ed folios under MGLRU don't keep PG_workingset, so their
refaults aren't counted as memory stalls.

Results with the classic LRU
============================

                     small threshold   age_ms
  output tokens/s    -0.3%             -0.1%
  inter-token lat.   +0.4%             +0.1%
  worker RSS         -1.70G            -1.55G
  swapped out        1.76G             1.65G
  swapped in         0.003G            0.002G
  some memory PSI    10-30 ms/run      ~20 ms/run
  quota at max       24% of time       51% of time

Here the PSI goal works and throttles DAMOS, so the small threshold's
cost drops to about the age_ms filter's level.  The age_ms filter does
well with both LRUs, since it doesn't rely on the PSI goal to avoid
hot memory.

Note that "worker RSS" is memory unmapped from the process.  Much of it
stays in the swap cache for a while before it is actually freed.

I'm also sending a patch that makes DAMON_RECLAIM apply its min_age
via an age_ms filter, as you suggested.

Thanks,
Arijit
