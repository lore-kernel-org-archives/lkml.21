Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195075;
	b=Ivt/bMwUDpZ/41x02109s8EGyJdPHHSJovfOjP2d9k11+8pMa0W4Pkl2L00F6aQWfN6l
	 k46lxNeDwvCVp/IvXBpMtCmnaVW/6zMWDsyuAMbG3lIEBT0ViRpe+IkAs9tLKMLXaIa41
	 /pFHSLOhuRbZmwZctp6wMjfgnEnpsuCDOcXOGBsvSbvzhQO+OTKj4pflqduU++s9T1cbO
	 N34jom/oteJbM0uvcpsab+jg4hUFRBQmbHT6qVEUtCDB+Cc3saRxnJgvPub4NeQwvbJjH
	 s9PLLqYhfF0pkBjTekbA+Vpxu1EZZDRqPmVX82zONUp9X03FmPCVpvIVpubgLRMN/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195075;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VSnXITdPTkvmj7buH97EuC/MsE+awykvk5MtceXpjhI=;
	b=S5HPpWlJhXgrwiDpCukvO2Q2GuZqkY1Q/BGcLVNZmcLKUQdEXE0/2yKCvSN1l5r1Qc18
	 E/abiXfWj05iCZ6idotG4dCrjcdIHjowWRdgtX3KXt5KM2X7lkVA0gYqKjSGyj/wAhEQQ
	 W4H+l/+XfE2Mopwke1kl12ZjaUePFETuQq3UE94cridnR8DYeQDed8q9o9E94UT+wddCz
	 ctF1GE3B8v+QkWuGX8CGgEaRuqHA3J66fqk/OS/gaVyJy3IiK/242qKOdfyeQnRqqr7E6
	 IGu2Bj1Xe41dL13XvCCZ6oGUI38KilBqjnbc4d/0Y10vE9D2/msWnysoHiZbKbrnyiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7KiH5FT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E68F606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7KiH5FT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9951F0089B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796195075;
	bh=VSnXITdPTkvmj7buH97EuC/MsE+awykvk5MtceXpjhI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g7KiH5FTG5B1bYQW/OV/aHGwOpeizpUyi5XJV4j6BCszec0SoreMNyhhxESSAY5+n
	 nGtP+QQ56bhlqnoBw0c4nzgY+VAdOoYUsDh63so91U6JrAcjuMALTFIeStluthGKkP
	 jmLUO1B/9Edkdoxy9QLeN0sg//EQnIMIBJjeBv2QNfeKRH7V++dYevNP1aaLjWt9nI
	 8aZScomqWX45/DqoSKCnDvtoyCJaJFPu7eZXyN1ClfidD9AOrCwkQWDKsc6VHA8Qk2
	 5l0RUITCv7CoPkgqNWc4CGpk7oFKWLbaiBgvrCGMVvwK/lNiq3zQTEnTmgHSoURtx8
	 s8b/CXZr4CGuQ==
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9211efaca89so73078896d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:04:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFQt+bDbFIea17bEU6V/hGfB+P2I6RrB2dtiipNuJlmoiiG/62XVO80LVUj2n/5osj7NUynt4lqanN3wSQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KW6QEPft5Zes9XSIHGjy4WvjY2AeT12ykF+C1Zx6dJHIGivU3
	fCl6zwIVkf2IleYk2QGyNAjwvT22XAVq5vAgw1313kUVF4Cnyv5Hxj7IGfadB1wRZV4Aqj+tKj7
	iqWnK5v1531lkc64jcmygNxovvNbYb7c=
X-Received: by 2002:a05:620a:4446:b0:949:6574:f367 with SMTP id
 af79cd13be357-949bac8c5a9mr7160452985a.80.1796195074863; Tue, 01 Dec 2026
 23:04:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 15:04:23 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
X-Gm-Features: Aa3M54o2wjgT2axXgSQrDSqP5bLGWlwgwZukVp7sbhKoL6xEj78U3u_sH2Jrb_M
Message-ID: <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:02=E2=80=AFPM Chris Wiseman <chriswiseman@google.=
com> wrote:
>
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

Hi Chris, Xueyuan and all,

Thanks for the patch and the report. Just curious, do we need
userspace-triggered proactive compaction for zram on Android after
this patch? I mean, do you have any userspace code that triggers
compaction via /sys/block/zram<id>/compact?

Thanks,
Barry
