Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533139;
	b=t4yOshp1AZhtyTba30Xxhg2awZbFCPXFIED+T72JPstqYhCqNQ+IZqi+qP2vRo1ObYDI
	 LJ93TUc2sjzCW8pxys9ff4RVkNltnwcdEvq17V/mzsEX5XzIDwHPhGicLImcINjzyakEj
	 qIYzqqXIQ8zzXAOsPaJisy6r9i9pnEU2oHawx2pVKoQ7wSyPv2rQef9XP/LXdyWfWlPR9
	 bKIWTzzksEtLw/0h+G2XWZPJaWbtLM3TCp0sahLHyf2oDJPDwQLFhGi8Hs/H/gMArT9cO
	 4LJERRVbkxmYyhTKX9r+jRUTNENE4TgwmY9wEuFDRaHWwbqzfDBtkxEKZxZ573IFdiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
	b=Qsju7b1LezBughXOK3mvW3XXydVtiflU8w0VhYkihjFJ7tGbAIyDqZ2S8Ah8ZZOYC81S
	 WCjlfYouBEA3EcZfi77bdnP/9drQgJNasZPVLWVkvliuTT5YH299vNCyD5GY4D1zxJz/v
	 yjM+oH9RAtRb8YziisLfTY5jeERfObRGFziJJDX/GB9HJw4uoRN+DmAiN/cl8m8kJTGIB
	 Nse5DRYsKjCssRivo7UY2xzo8Iuw81rkhBpRy5On3sjA9iUiEK1XKgCmCvRRiqRFP285R
	 qCxpFvJAZrywEx9QZGAsbqMY1emMjwtzS3DaiEGBpZCHnQ1Ht2dFzjCvKs0SWG35eIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3GZewtx;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD815606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD815606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3GZewtx
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1233949eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533138; x=1798137938; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
        b=Z3GZewtx8Sp7k1ULMm4fpnMr56x89tgcfHDmLjDFliJaD5lYxltHIFIOOpVXyPBe2Y
         I2rNCOHDJlfFIl8K1PraIT1ajcGSNpBG2qk5sLmnJLtFOn56E40kleHOtnHnGhHW2RpV
         D223d774GMayVzgIIExrYDy9Ej/d/CASvYM1L4W9N6Bu79CqWmXkWRyrfuYkZZYWaITi
         9U4lZJLdPc9Vgvnxp0v1WhgrqMcdVtRhJCzXlKPLzpBKeaDjsum4/Ic1WLJLfIeUxObY
         y26BSCLHyw3gO5ndDRa1u99YqMCcY+9VqDegexMBxZ7AOCPoGuZRJ9+9o1UkF5c9psdV
         +riQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533138; x=1798137938;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
        b=1AVBu3cmpBb9EC3dYMSHL3tZWF9I8/HldFaauBPD9JbHIobYiyHsfE0or2qK3AEQxb
         d7om5FkWEGapD+3kC19fSlMpGtot47HZmRapwRpkDTROj1BUcpQzYV2bnnWaHs6+Z1hg
         r2mxTjJV4sNxoz6vowUpGtHcBdLCp6csgGiajecwxFp5qgX9MptzXiCOXf4NsnXAEwFT
         GUA79iGdr3BuBO4NZqz/pMmrRlJWwm1ilxtONmYCm3dDL96swOlzHtK8DinUCIj8jM7E
         b6B8YLuU3tbXFGFkaRhfSukVTGI4tL00nau2e6/sUpWyaBkS5ociIBJi1stTzxEAyipl
         mCvg==
X-Forwarded-Encrypted: i=1; AL+hErHF3qHj3cAJAwTriqSxEPE/edKls4ioN0vXQvAoMXsg1YPQC0BRJXZRMsANPEOiQXAXMb6LqamceCfwvhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKjJt9gA8eXNc0boh9MF2eauAo2WjiHsfx5CbS/b5Y3tNX/Ah2
	S+k/CmDJz5t1KDsooHcVw2W1EKBxx2tXNNt82F3+kdgjPgrEhDo2MjIEE7CKOeZABk4F7ghC5Pg
	F8JzAbOSn4TZPl45tZw==
X-Received: from dycqw27-n1.prod.google.com ([2002:a05:7300:c01b:10b0:387:13e7:d0de])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:a508:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a725b311bmr3558530eec.7.1797533137426;
 Thu, 17 Dec 2026 10:45:37 -0800 (PST)
Date: Thu, 17 Dec 2026 10:45:36 -0800
In-Reply-To: <20261217074640.4124384-2-soolaugust@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209033523.680024-1-penghuang@google.com> <20261217074640.4124384-2-soolaugust@gmail.com>
Message-ID: <20261217184536.3185441-1-penghuang@google.com>
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	stable@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 03:46:41PM +0800, zhidao su wrote:
> If the intent is to drain removed on empty cfs_rqs before fair stops,
> the unthrottle path looks like the place: tg_unthrottle_up() re-adds the
> cfs_rq to the leaf list without flushing removed, and after switch_all
> nothing will. Or maybe throttled cfs_rqs can't hold removed entries for
> a reason I'm missing - would be good to know which one it is.
>
> Would a per-cfs_rq flush in tg_unthrottle_up() be the right shape, or is
> there a reason not to?

Hi Zhidao,

Good catch. A throttled empty cfs_rq can indeed hold removed entries while
off leaf_cfs_rq_list, either when a sleeping task wakes and migrates to
another CPU (which wouldn't happen on a single vCPU), or when a task
triggers throttle_cfs_rq() and exits right away so dequeue_entity()
unlists the cfs_rq before task_dead_fair() calls remove_entity_load_avg().

Flushing inside tg_unthrottle_up() wouldn't propagate past cfs_rq->tg to
rq->cfs.avg, and it would add work to normal CFS unthrottling. Instead,
calling __sched_balance_update_blocked_averages(rq) at the end of
unthrottle_cfs_rq() behind if (unlikely(scx_switched_all())) (after
assert_list_leaf_cfs_rq(rq)) should cover it cleanly with no cost when
sched_ext isn't active.

If you'd like to send a follow-up patch on top of sched_ext/for-7.5, I'm
happy to review it; otherwise I can put one together.

Thanks,
Peng
