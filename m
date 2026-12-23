Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798055977;
	b=CeqTf7n1iKVKgp320eixmYHmefDN2K/GuL8+WE8g2grtHYyNgrilgMMQoBAXCSXhcMrg
	 PjkOR6Vfeqqh6z6XSCEPHziV/v/PPAXor/l2pd/83GlJH5nmBHoold/Gv1PdmdQQlZrpU
	 GyUK38yM1V3Nk8ykZAWc6mx9P0S7lNYrBOkZGvVqIiAEQwyyA2mOyKb0d+ydUYh5GiQNG
	 Rr4aBEBlOIbdjLIk8dOmEraPH7RH/Fp4fC4ash4U//7MqTxS8EOs89v3GV+Z3QQNfY/At
	 aSLLXUnWjGTN1XRc+i38qorq26kFwc+gr/JR4W6Zf/Cok0/m0QIsHWmVl3J2am2t6sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/4BJMqOpVxOYHcKhwshcv/aKB9z0kRqxPx/DSEP7vU0=;
	b=Z1YLAsK3e9Ob7nrBmmXDZhqR0Qww9oLtvVXVozxXmgI2HgeDu43/sXQzgW1x3qVdW/Jr
	 egs7OPEXqu8gvkhHmNMVIAIPnWfRYEbmMsOvXVxBCF/IK5TW0l0ZBpTEZmKm1np68lV1B
	 IbjmtaVtWPqqDajVnzc81k4a2l4Pnb5Xzb4wzI9Z9yVO6mGdDPlTKD3io3utpxmCk857E
	 Zt8o4CcC1lm4EA0prMQ6kXUvQ6bDnT0ovKqpnm+jEW7ek98wqAjMhStHgtL6P58TfsvVd
	 1LLgL04phBlUEzyhIO05jc8Zt9FEudgi0KfaMN1f/J/0XJm71SqR0Nk09P9G8YaDVyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dw0XNKNB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B68606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dw0XNKNB
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6820cdfc8dcso2120935d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:59:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798055976; cv=none;
        d=google.com; s=arc-20260327;
        b=rA3Jbd9RDkeC0udSlpadpSq8r+5nnDiUwAihIW70gFaWWY0e+sAqJJlt6V4ytO7ROB
         52mGLdgrrI1eyYTHwwaE+ylvZP5dbvf4+juJTQE90jeD1IDPk5P1zLklTpVDr8bNz7J9
         A0j7BLRWRdVx0+I+sVJ0AH7Ooy+Gl0Ef5LNYbkLbLkB3LiZXmh+BblpeNf1HvsrdE0A4
         fZNqPItOW3r7uYFdXYwymaht0/mVJdB3LTw5vusT36BBXrLBZxqXyXCvAG5FsczP03+s
         ZxqB1DIDW99+AW9fFllC1XTN3FU0sCVwBEadIboenLFDHPXE2sBcsK1z4kH44+n5Rvdb
         HXeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/4BJMqOpVxOYHcKhwshcv/aKB9z0kRqxPx/DSEP7vU0=;
        fh=tIKapRy268HJvyBqjZCU5nXtjZB0oyl/+ZPnIaw+Ldg=;
        b=czKgr0tb0t2z7A/OjlJR/tcFg3td3He3ER6mcdFV44eq2/OefSo1/ajL7KM5RvgmWI
         Bag9PZkttpP89Dq9LY3bDyw7LB1HGyWUz2zuIXSDx0IlQKeyZdV/9WUZEl9sTeFXGGK/
         eZv3MELlkxLhucuFuaSpgkJ8N3ZUH+qN7OcbHiPfqBX60EGAnwOEHnAeCJsW/H55FvRz
         /WCPRz1uoAXNvFclqjOyy0aa+9Mjt1DYGiZtttT67WYx1UP+AZOfwyoeWxDPOR8hAUKY
         YH3Je8Xe+w5RBcW9QE9s8+8IDdNDifS8HzmmTyockhLEGdiraWaFeX6GkNtovQUsVjXJ
         ci4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798055976; x=1798660776; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4BJMqOpVxOYHcKhwshcv/aKB9z0kRqxPx/DSEP7vU0=;
        b=Dw0XNKNBf6l6MucDsGw2CJvVCFaoeZuAIMCASPEmGAuVGg2sXxuIWqOyRBNYc2ly0K
         dRU+UDkXYVPiWrGxYdsVVA6uUouR9W8Pknd7Djybby9cbucaiLsOptfIicuKhuEDVq3d
         yOtJqqeJERmD/l0Z+G1mcaZHiDC2Otq+KjBHrvOtzp9IEqHYQ9167+h56hIl9M4RsTkn
         pMOgZzYSo+tpah/xfvhjSMBxpZ3/JLiggdlO648a0YLRn+AbeOlJfxUpfmlqZSbMAX0Z
         bSvhUOP27zBMlBmb0b+ZXhGjB11iCsTHCVdKdBKRJl8ydDi2Miq6UjpsRC5PliDuhMgI
         o2AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055976; x=1798660776;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/4BJMqOpVxOYHcKhwshcv/aKB9z0kRqxPx/DSEP7vU0=;
        b=B+2nAyp0tPoz2zs8M/u+zb8xuXiNpcfUjfX9WL+emgRm+BqezYoSH6nr6LVm86QV3y
         GiImA1YvWYPAQBV4fkHgtsNM5jhQvo2+XnsLYCtQHM2PdfWm3FtQHoYbdtwboUHr9Ih9
         LA7HVe7wJBork0OicZI566k6QU5AktBskUImeHoRt1acnXFj9KXYwgi2esVrz3N45S0r
         jVfC4o4DpIwG5vXL1b+9qLVADVb6iEbokjqIsqKwmt3vLWFZDGLbXmTezMC/D6LOo1O2
         rgPjpz/Hf27QdUOZVJZA6RZgbQJP5Lj2ITgCgpEAcYAEJwYr+6c5jinRlIP6jriz1GWB
         qhbw==
X-Forwarded-Encrypted: i=1; AL+hErGR1ZsJZiXwb4YDmp6ySUhrJgFCOmCLYIdbJlJpF5NoLRyDvhAHmGlLptLSdlj46mnno4/yK9gth/qJx1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ/URCETp6rPeBrpQXpKKzCLW6gqikOotyO9LBBhJjDgvFK1GU
	9N/hA6S5aoedADhPR3vCRUXk5e8JtOUzRNJsW+eGRbdk+JkrQInRYG4c2btHEKMpA/CkcJwU4gl
	z0HhXcv5iY2ySMxSm1fazBmcZB4jwbXg=
X-Gm-Gg: AZFdTZfD3SPIfxEFCXsHRTB9cY5NVVT1uCGIJzUTBynL7T6eAGO9meBJfRBt1RrwsXD
	RmQ1Xcx7estp5ug00UAmi17q7kSK/TzMuLjVSzmVjnXk5CJoePRgayma8erUud9q05QpaC34zV0
	p2WxcS9eOryZZ25hH3+cDbuOFOdXvhFZ4iqLHmboqM4cYmHO+pCGULZX+aqnMK9H4QH4iakGbY4
	vpRD2er9CzbHqB5L7wRIohZxIQbGAmoFrSaoqQOkxgWZzM5iszOTlE+OABBnk8ukMd+w51hN6nv
	rphffLKncPRjiwFx7FZuHkLYi9NbbgfQ7ilRu08zJYjcZK4Y2i4AMDhbVp6WcqoZEm17FjfBJVp
	1YsBgYXx5gfkg3wo92CZPu9zcvK6J4eAi4mA9Nn6BvyXq0S2sh7L4bprbPHaEJ/i9i5dfGLnvQV
	NO0IYz
X-Received: by 2002:a05:690e:4084:b0:67c:864:5982 with SMTP id
 956f58d0204a3-6820eb751demr2515265d50.76.1798055976292; Wed, 23 Dec 2026
 11:59:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222163945.101132-1-taehyunkim.mail@gmail.com>
 <20261222184201.108586-1-taehyunkim.mail@gmail.com> <79fe78ef-1fe0-47ba-95dd-e14b2c38b12a@amd.com>
 <CA+Ud2mMEZR-Xe3gJRRgdzDMD+4DarvjDyPuwseH38k3WP3fjLQ@mail.gmail.com>
In-Reply-To: <CA+Ud2mMEZR-Xe3gJRRgdzDMD+4DarvjDyPuwseH38k3WP3fjLQ@mail.gmail.com>
From: Taehyun Kim <taehyunkim.mail@gmail.com>
Date: Thu, 24 Dec 2026 04:59:25 +0900
X-Gm-Features: Aa3M54rVgKCseqZqCZWFzv8R_zGjvUc2oH_DVy401sovxJHwnIkOsjIp1ZIX_wA
Message-ID: <CA+Ud2mPL0pBA5AkV6zNL+gUCQ8oG8W6nS1+ML6HGGDYEk44L4g@mail.gmail.com>
Subject: Re: [PATCH] sched/fair: Cap per-CPU group shares at tg->shares in calc_concur_shares()
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Following up on my previous note with KVM measurements after building
the scale_load(sched_prio_to_weight[0]) (nice -20) cap variants for
both calc_concur_shares() and calc_tasks_shares(), plus two follow-up
approaches I prototyped for the trade-offs of capping shares_max at
tg_shares.

1. Empirical check of the nice -20 cap (concur and tasks modes)
---------------------------------------------------------------
(a) calc_concur_shares() with the nice -20 cap (8 vCPUs, 100:100,
    5 runs of 5s, same setups as my earlier follow-up):

    - Unpinned bursty workers (staggered / synchronized):
      0 / 0 overruns, wakeup p99 1.79 / 1.76 ms,
      completion p99 10.06 / 11.98 ms.
    - Intra-group nice asymmetry (1 nice 0 + 7 bg nice vs. 8 nice 0):
        bg nice | B CPU0% | B p99 ms | A agg cores
        --------+---------+----------+------------
            +5  |  29.12% |     8.89 |        3.81
           +10  |  17.95% |    14.90 |        3.12
           +15  |  13.49% |    20.07 |        2.15

    This confirms the calculation: at N=8, nr * tg_shares stays well
    below 88761, so the nice -20 cap avoids the bursty-worker
    regression only by being a no-op, leaving single-CPU inflation
    unmitigated (e.g. +10 B p99 14.90 ms vs. 14.86 ms unpatched,
    5.26 ms with tg_shares cap).

(b) calc_tasks_shares() with 1-CPU pinning (100:100, unprivileged
    nice 0 group A with N pinned threads vs. 1 nice 0 thread in
    group B):

      N   | orig B% | nice-20 cap B% | tg_shares cap B%
     -----+---------+----------------+-----------------
       1  |  50.00% |         50.00% |           49.97%
      16  |   6.25% |          6.25% |           50.00%
      64  |   1.57% |          1.60% |           49.89%
      80  |   1.34% |          1.32% |           49.38%
     100  |   1.01% |          1.15% |           48.85%
     200  |   0.50% |          1.12% |           49.49%
     400  |   0.28% |          1.15% |           49.95%

    The nice -20 cap is a no-op up to N=86, and above it an
    unprivileged nice 0 group can still starve a peer down to ~1.15%.
    Capping shares_max at tg_shares in both calc_concur_shares() and
    calc_tasks_shares() closes both modes.

2. System-wide fairness under the tg_shares cap
-----------------------------------------------
To check whether capping shares_max at tg_shares collapses concur to
"up"-like behavior, I ran an overloaded 8-vCPU pipe ping-pong test
(cgroup A: 4 pairs, cgroup B: 16 spinners, cpu.weight 100:100, n=3,
p50/p99 latency in us):

  mode          | kOps/s (mean+/-sd) | p50/p99 | A share (A/B core)
  --------------+--------------------+---------+-------------------
  smp           |   1869.0 +/-  92.0 | 1.0/2.0 | 46.8% (3.74/4.25)
  concur (orig) |   1412.5 +/-  32.9 | 2.0/2.7 | 36.5% (2.92/5.07)
  concur (cap)  |   1284.9 +/- 273.8 | 1.0/2.0 | 32.3% (2.58/5.40)
  up            |    507.4 +/- 117.9 | 1.7/4.7 | 13.4% (1.07/6.90)

Scaling below tg_shares remains intact, preserving concur's advantage
over "up".

3. Trade-offs and alternatives tried
------------------------------------
(a) Intra-group nice asymmetry (per-CPU clipping):
    __calc_smp_shares() clips each CPU independently at tg_shares
    without redistributing surplus. With 1 nice 0 + 7 nice +15 in A vs.
    8 nice 0 in B (8 vCPUs, 100:100), B recovers from 13.5% to 46.7% on
    the contended CPU (residual skew reflects integer truncation in
    tg_tasks()), while A drops from 2.15 to 1.82 cores.
    A prototype that distributed shares evenly across active CPUs
    (ignoring local load ratios) fixed A (4.00 cores, 50:50 per CPU)
    but regressed overloaded ping-pong to 18.2% (732.8 +/- 91.0
    kOps/s), near "up", by preventing cross-CPU share borrowing.

(b) Unpinned bursty worker collisions (469 overruns earlier):
    When two same-cgroup bursty workers wake on the same busy CPU,
    capping shares_max removes the inflation that previously masked the
    collision, and equalized per-CPU group weights on the root rq slow
    recovery.
    Spreading same-cgroup wakeups in select_idle_sibling() (bounded LLC
    scan for nr_running == 1, !ttwu_pending, no same-cgroup runnable)
    eliminated the 469 overruns (0 overruns across 5 runs, p99 9.56 ms)
    and kept ping-pong at 1200.7 kOps/s (p99 3.0 us) once WF_SYNC
    wakeups were excluded (in an earlier prototype without excluding
    WF_SYNC, cross-CPU bouncing collapsed one trial to 2.0 kOps/s and
    2002 us p99). I dropped it from the patch because of
    wakeup-hotpath risks:
    - Remote rq scanning under pi_lock/IRQ-off when SIS_UTIL skips
      idle scanning.
    - nr_running == 1 does not reflect CFS utilization (capacity_of()
      does not subtract it), risking saturated spinner CPUs.
    - DELAY_DEQUEUE keeps delayed tasks in rq->nr_running (false
      contention).
    - Inherited cpu.idle (cfs_rq->idle vs. tg_is_idle()), concurrent
      wakeup pile-ups on the first candidate CPU, and locality effects
      on non-WF_SYNC wakeups and non-concur/autogroup groups.

Direction for v2
----------------
Both prototypes carried worse side effects than the trade-offs they
targeted, so capping shares_max at tg_shares in both helpers still
looks like the cleanest v2. Would you address the remaining collision
and asymmetry trade-offs on the load-balancer side, or treat them as
acceptable trade-offs of bounding per-CPU shares at tg_shares?

Thanks,
Taehyun
