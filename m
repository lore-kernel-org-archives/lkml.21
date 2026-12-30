Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644274;
	b=uiwDy7z/Yc/QGVyi+IR6zn8/EHYjClFByAlxWtw47H1E958YkH/LOOZanS6yEP/wMdtf
	 z6UxVXqcdaePdSomrIWPcG6nmR5oBVLGc9MjP3hfjAlWcr+zkvCsJW/6tdYPqKOVl/+m7
	 Fgk8MAz6akkz5685zCw1CIT5LX0CXHN/LDdFYZhMn6BxMDilANMiW3wBXY2IMUCFMh+zP
	 XYbcIhxO7pfxUAp6Jay6rMNB17bvQniFTqkLMerVBwsRU219zgDPVSEsJpqclqRjv8lDh
	 /J2CGqLxJEdXB7qaIf2D4I6otLQttY8aKvBDK9OuMVtk+Xa0aMDNCPJeZmvbTxu9WSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ayY07DjfX0y/JVg4NHZX6OO8bdoJ+BeMqh1rXiiMZtg=;
	b=fjTZm1SbxChwAhV1ITztA9CNXuyT1bAdhJeErnPRmKVtUiXAKF+FvnRYaXT61OnwF4A/
	 2gP832Rvv6QBY1szsNVlg4fVbnhob9b9JjSLHzZbAcOtceDk5J1i1yFX58cbp7z7wCVm3
	 lhUw0qJJfSwrpPJRUvxd2uEeGEB6OFV5J0qB4Oiq66y/rMJEa3b8SA3Kc0edLc6/XcQ50
	 YINIuWRIvv7sxFpEVA7eniuR6ePXQgCQkIReTY+pgeHDPj5K+JXOd0Sp4l5X8Q8zIcWmF
	 6R3I5XwHfyDYf8eKLwGlb64HPUeLFPcVAx7z7EE3h698ZxR91IW8TuFuEL6msIs6KZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SF0kPAkP;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5E2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA5E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SF0kPAkP
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso22855275e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798644272; x=1799249072; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ayY07DjfX0y/JVg4NHZX6OO8bdoJ+BeMqh1rXiiMZtg=;
        b=SF0kPAkPV1zbNDYGkmuy4Rw2K1T50PMHg4D5vDhFItclEr+qgub8TCUqVZMKCrnJxf
         YN182DCMH/+HyXJcfUzzswAkxDQGmWIG1Q1XFSXTsSbV326E98BHq2YEqCdT0mJawPfx
         5Rp6rP8Ao2HJRtTuja4WcQkkiyhdYJXNNiqH1ZVJEAiKxMrzjQ5PJ39F0m0g5ZvSSakd
         EvTEuSSlvv71erKjiJxnnmb928CmrMipMjtoo8TX3W2qfHBXKeC4tou9R7+kdNimHDlS
         p3EQyh5BI1cK0J6kWTzjCcxf5P0uHpB3MTWVbCz/Fhy5TeRwAdhUabt2dqRTUuYj4imO
         Qwkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644272; x=1799249072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayY07DjfX0y/JVg4NHZX6OO8bdoJ+BeMqh1rXiiMZtg=;
        b=wIjNuYGvueerIlI7IEg2S5xDhvprlePuQ+jF0Sa8/dW6gVutznsZzTEBEDiWJQKhar
         mS6lEZH7Gp89ljekUftNaJkgvnN+1fdvYwxhfIqbKB5btGGCy408qE4MDqkvOVY0OmJF
         bvjb4F+wylWSgddIE65ic6nGX81jDpFOs5K4fPCi4LhEkep0zV5JRpUJm3K6n6Xzy94i
         /u1jWjNCwr8Az1UGbG5SozhptMg07c3kYYECESFgYHxwXUMy8PAF1EONQywktY27j1S5
         gwywK5jGDZevr78cuW4CAvkowJS+NnP/l4Slm6VHnGwKMruRPm+z7oJh22HMGUSob12P
         dzlQ==
X-Forwarded-Encrypted: i=1; AL+hErElcCLPKRhyJsvsKgkUyxVGMgSQZpsIqnD1WT6mPcL+SX4W+F66v48xTAetT5yTo+FdmwpgaNrGJ8PtvFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMOMuw436x4Hn1kasBQuE7vLfIZ7Sug1IZtRyMVAuktPRFH3CP
	Iz23LJadYi1ia0+KZbuXONmGOz56PEsH/YnN50UiovWYbEi43Kl8rlhJf9zLIL0kR8/rd0LVD/i
	i91X6E8I=
X-Gm-Gg: AZFdTZdIdhFUtHqbdrYv0xCqwZU2PhdmwsEs+0hSeFJ4cqq2PwyN+MwmrqcAC9c1Uoq
	hjYNNPuF5e0IBQHEZGfiwwKJD8oS2mKlDWqLRAp/h7JUvlovhKK3NGKqmLU4IsHK3PBojIqKVof
	DHf6X1gfUTSredoEWMBre8X0vrl50azV5Bvxdmcr5XZLCG/GsiEsE9eMxpBcm9OGuQfUnMPTaia
	1xyEcLVs3xm8HVc3my5/TroUPp2MU06PKeQQc5IZHQ+vOMAY1FnbWy6eipR+cjTueXeepp/BQqa
	6Fb0/3D4ZE87O+Wvnkjl9mXZ0i1LpnSP9+KyjD+P9mY9CaYSaJ8qlIu3SpV+6j5KgeFhpu6YWZ9
	6yyHkJQR9NfRTpbZyIHBjnFwPYLsJ0WfomtZ4noeHyctOhjwbkgnkZAwEy7uPl1Dp3pJYZx9NeD
	Yj/AhXWPL5rTk5li85nHeLo0xZqjn4DHKBFExuPCT0ttVtu8N+V7aIVYgkq8e1cFwsUJBoD7Xl5
	RiPdkJ5H7elYx/IW83SbeJVux9CtVIrlRn/vH2IXsOS7qVcLd4NLqNlcGyULFAVWDRvF1ZbVcSU
	X9fOCw4OdV1jIdqDfTF5Gtua+liI4G70YZcDaD1TWnOu/+xIfaKb8QB64XwFx/r4gtWuRWHmzx4
	kcQoZIEM=
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr370815075e9.30.1798644272114;
        Wed, 30 Dec 2026 07:24:32 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm877702795e9.5.2026.12.30.07.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:24:31 -0800 (PST)
Date: Wed, 30 Dec 2026 16:24:30 +0100
From: Michal Hocko <mhocko@suse.com>
To: Alassane Ndoye <aloutndoye.an@gmail.com>
Cc: akpm@linux-foundation.org, rientjes@google.com, shakeel.butt@linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm, oom: drop the VM_FAULT_OOM warning from
 pagefault_out_of_memory()
Message-ID: <azUiLuKkI2Lnrw5P@tiehlicka>
References: <20261230140126.36833-1-aloutndoye.an@gmail.com>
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
In-Reply-To: <20261230140126.36833-1-aloutndoye.an@gmail.com>

On Wed 30-12-26 14:01:26, Alassane Ndoye wrote:
> pagefault_out_of_memory() prints
> 
>   Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> 
> when a page fault failed with VM_FAULT_OOM and there is no cgroup v1 OOM
> to wait for. Commit 60e2793d440a ("mm, oom: do not trigger out_of_memory
> from the #PF") added it to notice faults that return VM_FAULT_OOM without
> a failed allocation.
> 
> It also fires when nothing is wrong with the fault path. If the only task
> in a memcg has oom_score_adj set to -1000 and the memcg is at its limit,
> the charge fails and each fault ends up here. The OOM killer has already
> reported that there is no killable process by then. The warning adds
> nothing to that. It names neither the task nor the fault handler, so it
> is not much help with a broken handler either.
> 
> Drop it, along with the fatal signal check that only guarded it. The
> fault is retried as before.
> 
> Suggested-by: Michal Hocko <mhocko@suse.com>
> Link: https://lore.kernel.org/all/azTn6LM9GN9YkXrs@tiehlicka/
> Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>

Acked-by: Michal Hocko <mhocko@suse.com>

Thanks!

I will give this few more days for a review feedback and will route it through
memcg tree if there are no other objections.

> ---
> 
> Notes:
>     As discussed in the RFC thread linked above. I am dropping the
>     throttling part of that RFC.
>     
>     Tested in an arm64 VM with a small custom config: the warning is gone,
>     the OOM report is still there, and test_memcontrol passes 19/19.
>     
>     Also applies to linux-next. oom/for-next needs git am -3, because the
>     line after the function differs there.
> 
>  mm/oom_kill.c | 12 +-----------
>  1 file changed, 1 insertion(+), 11 deletions(-)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index e025efb35..29768246e 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -1216,17 +1216,7 @@ bool out_of_memory(struct oom_control *oc)
>   */
>  void pagefault_out_of_memory(void)
>  {
> -	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
> -				      DEFAULT_RATELIMIT_BURST);
> -
> -	if (mem_cgroup_oom_synchronize(true))
> -		return;
> -
> -	if (fatal_signal_pending(current))
> -		return;
> -
> -	if (__ratelimit(&pfoom_rs))
> -		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
> +	mem_cgroup_oom_synchronize(true);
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
