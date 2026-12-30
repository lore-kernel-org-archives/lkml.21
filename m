Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629355;
	b=DkxZn16ufFnS1pcIcf7R/krd2te0c5V5peO2j4YHq+pfakrzMyfsXe1ce3CXN1XG7mWv
	 yyjvHzIjWUO40dHH4QVjsy6kTvzhTC7ABVxLvbnxLPftsxZecW2VAUFCP2hclRBIuP7vO
	 wmRCXXzgfP8bBuJ5OM/C/qXIp3oOf5kRrzVN6nmNAqARE3Zo/crvwm2Bf9JVu+PNLD3KG
	 I3D+rHD8JKGrzJCQH9f9zI3BFiUoszOgLCgzP+j7vsBugLbWSlXPHF/xgiZx8yEBR3Hcu
	 vhHxS3AnEx5ifjz3X5BUc1eLaf0nn00oPgibuOv1DxTvnPjcG34ZZotZYHxWd8/CzxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
	b=GiIGL4pIuZL7aBgUa6vnLtW7QdpMIKU5dF7L0Xz0SeO04ODFhRlQ+o7bgJok19P8BtPv
	 Bl8pLYa9NBFs2spPldaWtwwJTwHvcrsTGd191fTgGk5bBkGfAjnz7GeDOeZgcWzrPnCiE
	 IhJHAmvDMwmcpJcxWvN5Ky4CVyb9PDq0R4Ivc624TpM047rse0XO34B5uoRWiDdrMK+9J
	 A87wB2iuqM82bdEz+VoZfj0nQdjgdvFio9eoj42hJ73tvbyn3k5w4lKchZTIjmRGGdRIy
	 U/0Lu8Yj5k/SG4gqXB1E3mjL1SjcAxi7cXqn2GmqwUEX+QNVPGZ2RlMR5icELbP7kVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GGvRclJK;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C18606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C18606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GGvRclJK
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef23c94113so4341270f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798629354; x=1799234154; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
        b=GGvRclJK4FnVDDylG9uUdB27n95nUui/QW5oFLyRzQ/cRNb329f9lYxmyCN1DKaKdh
         dOFo7bfsUo1wjcwkTdnS1RNOIublLTiMdlCINLb3JnNoKA53+Xpej0q/3+E6IOMocDLn
         yLttwVUw2CL21W5qA4fhSApUX6POZaeDF176OgqE7nmQUoE7OlBaoUBkMeuj40zuMTMM
         ZAP0S4TZLXJeYyDje5QFnQFHKzSmXeFiSBJrAmQoaK+kwYqyFry9wxIkWbQXGXc06fcf
         V3sLURHrhCi0w1r3XkJr3c40nCFx7tdivI5DFyIOMy1r7XBTaHnrlUTBuuq3kIj59QT7
         Wl8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629354; x=1799234154;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbQj/02KVqhLbZfPIZkrhyCf3+ZeSWbPBZv7+lxbU3c=;
        b=TtDpuOu6A4NuPJoBgwnSA9fTu50GbztLfxaTGHyJt6uv6hamfmtg8CdSlOPjWM2sNL
         EEMLwqKv1vH+WkKjlwxeB8VguXS4nDjUbdKzNtkViaO2p2wAO4H++K9L+7lAitloOQhd
         b+eV0lmLwyL30ACtPrYIvQ0xdhiAVspxjecPempfTH011dcEM3ugDUtjGZznLy0Wnryh
         LydAA07iZNNEHiWxzHEF2+LsnK8wurc0jEwlzfxFjd/yOoR6gVA7E5YcJfRGowluCqUd
         49c0UGtGO68GCPVLWKB1TL8K9PCucpyfLpXuzHr2fj8sVnfpvePGv2Vseae3xyhuI/9A
         WQWA==
X-Forwarded-Encrypted: i=1; AL+hErEpYgU9g8CfiKsRju7DmkDHMS/xeT4anAODs6ODY4ZQYODPwkWF7WVfhBSRhdvGJYFzghXgyiZxap88tUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvo3yNTD1LjtiF9EeAR/eVuiTOj6bcyhwOny5ALOn67syWApup
	aS4hmVAUpvQyKe1yH37+qcxuHzunvun5gUAZ2SQrGTAzKKM3voegPpynieX+xiff9SU=
X-Gm-Gg: AZFdTZeK1DNBJ/LOMEaPCPzHNVDH3ipfNSIXJZdZ54eF08qsCy4ClYoFY+tg7zl1hLD
	nRuvFKqne7yeP3YqFYhDTiivCbP5tCKEil0kwDp58OqKqQWpRse54ynrssjdVjzGHb8YRpw5zI+
	miJhcNbRRSQnjqV3Zx8EeCCZ3RcUtQTTsUfePpzV6gx5Wxu7qg9szTm7lv88f4+EnLlSANHk0UG
	o+0PqaJIiNERfhFbObF44Y7knnU2Dte2YCEk5wwH5KvcONkQCRdDyH/7Fn7lzYOlMrYGNmiji0I
	VRLjgmGUW+2DElSDCBdjIOxel3ikdV0Sy9TaIxp/ebsPyI4KeE2eGpvLLoIEBFe8bdhv04EF8N2
	gfb6vPiUQA3jJU45lcBDm3otKsWigjmu6+phKNrAbtuhmC8s9CdT67LfbjnbkovaWyz35M8xBV9
	7kq0b1NNsf6X/2AF3VzC2wtr3cFO8IqWdg7w+x9pDy/0AtkaFizF6BKTRSFcxh+8gvgXoIx/kmC
	wP5F472vVitCFvrqXKzpakpuBcmFTaLjZUX01TjGgWRe/Stg1mca+Dg5QZpmnXENok39GxRlVFt
	+us6kuSwfWmiY7ncxduYqZYQxF9M9DuSGdbdjYJ/Ki+8+DBFyeWQaPyj6j8zjw==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr437467185e9.13.1798629353637;
        Wed, 30 Dec 2026 03:15:53 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm840131785e9.14.2026.12.30.03.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:15:53 -0800 (PST)
Date: Wed, 30 Dec 2026 12:15:52 +0100
From: Michal Hocko <mhocko@suse.com>
To: Alassane Ndoye <aloutndoye.an@gmail.com>
Cc: akpm@linux-foundation.org, rientjes@google.com, shakeel.butt@linux.dev,
	hannes@cmpxchg.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	vvs@virtuozzo.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed
 charge
Message-ID: <azTn6LM9GN9YkXrs@tiehlicka>
References: <20261230082309.51723-1-aloutndoye.an@gmail.com>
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
In-Reply-To: <20261230082309.51723-1-aloutndoye.an@gmail.com>

On Wed 30-12-26 08:23:09, Alassane Ndoye wrote:
> A task that the OOM killer may not kill, for example one with
> oom_score_adj set to -1000, can spin when its memory cgroup reaches
> memory.max. The charge finds no eligible victim and fails, the fault
> returns VM_FAULT_OOM, and pagefault_out_of_memory() returns to
> userspace, which takes the same fault again. The task uses a full CPU
> and fills the log with
> 
>   python3 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=-1000
>   ...
>   Out of memory and no killable processes...
> 
> until the limit is raised or something else frees memory.
> 
> Before commit a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the
> limit of dying tasks"), such a charge was forced over the limit when the
> OOM killer found no victim. That commit made it fail instead. Failing the
> charge respects the limit, but nothing slows down the retry.
> 
> A task gets to the end of pagefault_out_of_memory() when an allocation
> failed, it is not waiting for a cgroup v1 OOM and it has no fatal signal
> pending. No locks are held there, and an immediate retry is unlikely to
> do better. Sleep for 100 ms first, so that other tasks can free memory or
> raise the limit. Account the sleep as a memory stall, as
> __mem_cgroup_handle_over_high() does, to keep the task visible in
> memory.pressure.
> 
> With one such task on a 2 CPU arm64 VM (medians of 5 runs):
> 
>                                      before      after
>   CPU usage of the task              100.0%       0.5%
>   oom events per second                8566         10
>   raised limit to task exit           11 ms     116 ms
> 
> and with 8 such tasks:
> 
>   CPU usage of all tasks             102.1%       2.6%
>   oom events per second                7553         80
>   raised limit to last task exit      85 ms     157 ms
> 
> The cost is that a task can notice about 100 ms late that memory has
> become available. Shorter sleeps scale poorly with the number of tasks:
> with 8 tasks, a 10 ms sleep still used 23% of a CPU. Fatal signals end
> the sleep early.
> 
> Fixes: a4ebf1b6ca1e ("memcg: prohibit unconditional exceeding the limit of dying tasks")
> Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2086198
> Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>

There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
currently waiting to be merged later this release cycle. Ratelimit should
somehow help to reduce the kernel log footprint. It will not reduce busy
wait cpu cycles

The fundamental problem of an unkillable task being an active memory
consumer and hitting the limit is something that we do not deal with
otherwise. As you are correctly pointing out there is not much we can do
actually in this (hopefully rather unusual) situation. Throttling is
certainly an option. The real question is whether this represents any
sensible workload and thus whether this is really worth fixing.

> ---
> 
> Notes:
>     This is my first kernel patch, so please point out anything I got wrong
>     in the process as well as in the code.

Good work! The problem description was very useful and the proposal
sensible even if we decide this is not really worth fixing.

>     I am sending it as an RFC because of these questions:
>     
>      - Is pagefault_out_of_memory() the right place to throttle? It needs no
>        new state and also covers cgroup v1. I first tried a flag in
>        task_struct that was set only when the OOM scan found no victim. It
>        touched six files, and that version slept outside psi_memstall, which
>        hid the stuck task from memory.pressure.

Yes this is not a bad choice. Most notably because this is a well
defined place to sleep without other locks involved. So there is no risk
of blocking other tasks through shared locks. Slight dowside is that
this will only capture ooms triggered through #PF.

Normally we just assume that the memory reclaim will take some time but
with a very small limit there might be simply no opportunity to sleep
and this will turn into a busy loop effectivelly.

All that being said I would rather move the sleep to out_of_memory to
catch all callers. As long as we conclude that we really need to have
this fixed...

>      - Is HZ / 10 acceptable? Medians of 5 runs, CPU of all tasks:

Quite honestly, there is no great value to use. HZ/10 is as good as any.
Considering there is no other way other than external userspace
intervention to resolve the situation even a longer sleep should be
acceptable.

>     
>          sleep       1 task    8 tasks
>          none        100.0%     102.1%
>          1 jiffy       4.5%      40.0%   (HZ=250)
>          10 ms         2.5%      23.2%
>          100 ms        0.5%       2.6%
>     
>      - The "Huh VM_FAULT_OOM leaked out" warning also fires in this case. I
>        left it alone. Should it stay for a memcg with no eligible victim?

The warning is not particularly useful here. I think we should drop it
or make it more targetted to exclude unkillable tasks (oom_unkillable_task
is unfortunatelly not capturing oom disabled tasks because dump_task
has historically shown OOM_SCORE_ADJ_MIN - not sure anybody depends on
that)..

>      - Should this go to stable? The commit in the Fixes tag was backported,
>        for example to 5.10.80 and 5.15.3.

I am not really sure. This is a very odd setup and I would even call it
a configuration bug as there is nothing kernel can actual do to resolve
the situation. As already said I would leave this alone unless this is
a practical problem to solve.

>     I checked the Fixes tag by running the reproducer with a fixed limit of
>     10M on v5.15 plus the first two patches of that series, with and without
>     a4ebf1b6ca1e. Without it, the task finished in 3 of 3 runs and peaked at
>     28-29M. With it, the task was still stuck after 5 seconds in 3 of 3 runs.

        case OOM_FAILED:
                goto force;

removed by a4ebf1b6ca1e. This is exactly to prevent oom disabled tasks
to runaway without any bounds.
 
Thanks!

>  mm/oom_kill.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index e025efb35..80630fbe6 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -45,6 +45,7 @@
>  #include <linux/mmu_notifier.h>
>  #include <linux/cred.h>
>  #include <linux/nmi.h>
> +#include <linux/psi.h>
>  
>  #include <asm/tlb.h>
>  #include "internal.h"
> @@ -1218,6 +1219,7 @@ void pagefault_out_of_memory(void)
>  {
>  	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
>  				      DEFAULT_RATELIMIT_BURST);
> +	unsigned long pflags;
>  
>  	if (mem_cgroup_oom_synchronize(true))
>  		return;
> @@ -1227,6 +1229,16 @@ void pagefault_out_of_memory(void)
>  
>  	if (__ratelimit(&pfoom_rs))
>  		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
> +
> +	/*
> +	 * Returning retries the fault. If the OOM killer found no eligible
> +	 * victim in a memcg at its limit, nothing has freed any memory and
> +	 * the retry fails the same way. No locks are held here, so give other
> +	 * tasks some time to free memory or to raise the limit.
> +	 */
> +	psi_memstall_enter(&pflags);
> +	schedule_timeout_killable(HZ / 10);
> +	psi_memstall_leave(&pflags);
>  }
>  
>  #ifdef CONFIG_MMU
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.54.0 (Apple Git-157)

-- 
Michal Hocko
SUSE Labs
