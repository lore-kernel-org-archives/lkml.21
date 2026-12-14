Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=qgfXS5ELbAgL5YDmPbLxwO+XnVd6IT7BZvSNvvKvgMRpmuF6VtxfWVah0/iZUSxnYKnV
	 vjQFXoba8t2ehbUXtc5MFowD2WagJKuo4LdJNNiKzoAUtW2HitOOGw+gszUex0fpr26zq
	 XJHVdQEKSxFVKcfB7X4WD67fbExcnu+g0DzhLwzZrdCkbUGPKoLYbSKDJtTqvwhRjhunV
	 15OWzwQ13QrKBUgS01kxwEwA8eKjUQLCtG6HpL2B/3uT2Vv2h0xLA5+HLk+v5BzZ+kZ9a
	 HGt63BJroXq94k4ZpSPapKRPsAIN4R1moK82g2814DrBXb2PXbf9ckvyIlJjwpZoJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rNQQSOzbqwLogLED0YILUjIPSn5a+N6MvWbXoz2HEeQ=;
	b=Vn/xPloz8HLhDmlFXShup3s0jM0kd6QUDWLMV0WcY7ZykkaNDVHFOImDq2gwdR671yQ6
	 8YAVmZLpGQ59HjSxp4W/vj/9lOVT13K1U8R/REDr5CUQtwIxNm095hPbg/8jXwQZNF+at
	 /fVd5iL9r0O6686OI/L2sMK+UPfmiNiov5ffIN3km1JZBPc/T/7FwAsN8nZCs61Px3JRf
	 muASYaqplOISnI0ofV1Gc0eIuFSfUmCACeThsg7Ni07nJf0ljwokvaR25MOSs0Z8G51oi
	 8VmjhPUWrcKezpnhY63mfbkOG2cd5s82s9qV6yEsZ0bemFgAOmnv94y9rJ8Xh9bHfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5TnQ+b9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C1F607042B;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5TnQ+b9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C52201F02811;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=rNQQSOzbqwLogLED0YILUjIPSn5a+N6MvWbXoz2HEeQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d5TnQ+b9GCOCpNinIHRSSvhDviRV3CoM+jtw5rlXrkyuJvSWjGvSwzr07FIf8KgDp
	 xyyg9dku2SxZglqmOC4mmPkyE+ZPTKl09jD0/N7AVLiUQyoVfEgGFWhGbov/yRJwE/
	 NO4YK0kv6WX3EI7Z1BW8/njU51sMy/lD1dH17DI1o8eaSiC/UzxyYeR1Mrgm4qmWGt
	 RDFJfAPAGrtZ1zoaxxtBYw0oR4LNlLdSuL/TiiXdHRjE1/tAz3wxmAtdnfW/p8jnfU
	 5cLr5bJ0u278XurqF8VKC+ylTvmtVk4aeTpXBQDzTpG/hCiFbPrmG3Ex8IgXpwvA2f
	 rO8AznZ/ZBAjQ==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Abel Vesa <abelvesa@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-kernel@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH] soc: qcom: smp2p: disable the IRQ before removing the
 irq domain
Message-ID: <20261214-asp-of-weird-criticism-ea0435@quoll>
References: <20261212092835.2753082-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092835.2753082-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:28:35 +0800, Hao Jiang wrote:
> qcom_smp2p_remove() destroys every inbound irq_domain with
> irq_domain_remove() while the threaded IRQ installed by
> qcom_smp2p_probe() is still registered. The IRQ is devres-managed and is
> only released by devres_release_all() after qcom_smp2p_remove() returns,
> so an interrupt in that window wakes qcom_smp2p_intr(), which calls
> qcom_smp2p_notify_in() and then irq_find_mapping() on the freed
> irq_domain, reading domain->revmap_size from freed memory.
> 
> The same ordering exists in the probe rollback path. When
> dev_pm_set_wake_irq() fails, set_wake_irq_fail/unwind_interfaces removes
> the domains while the IRQ requested earlier in qcom_smp2p_probe() is
> still installed, so the same use-after-free is reachable from there.
> 
> A KASAN report in qcom_smp2p_intr() from the removal path is included
> below.  Stop the interrupt before the domains are destroyed, in
> qcom_smp2p_remove() and in the set_wake_irq_fail rollback of
> qcom_smp2p_probe(), where the IRQ is known to be registered: disable
> the IRQ after dev_pm_clear_wake_irq() and before the first
> irq_domain_remove().  disable_irq() keeps qcom_smp2p_intr() from being
> invoked while the domains are being torn down and also waits for a
> handler that is already running, so qcom_smp2p_notify_in() can no
> longer call irq_find_mapping() on a freed domain.  The IRQ stays
> devres-managed by devm_request_threaded_irq(), so devres_release_all()
> still releases it and no explicit free_irq() is needed.
> 
> Fixes: 1a561c521ba9 ("soc: qcom: smp2p: Add wakeup capability to SMP2P IRQ")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_QCOM_SMP2P=m).  Without the change, 4/4 runs report the
> slab-use-after-free below; with the change applied, 1/1 run completes
> with no KASAN report, while the interrupt is still injected into the
> remove() window.  The remove() window was widened in the test environment
> only; the driver source and the module under test were not changed.  The
> set_wake_irq_fail rollback is compile-tested only, as the stub device
> always probes successfully.  A reproducer is available privately on
> request.
> 
>  [   11.244653] BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x5f/0x210
>  [   11.244679] Read of size 4 at addr ffff88800bfce908 by task irq/26-qcom_smp/80
>  [   11.244745] Call Trace:
>  [   11.244874]  __irq_resolve_mapping+0x5f/0x210
>  [   11.244893]  qcom_smp2p_intr+0x3c7/0x980 [smp2p]
>  [   11.245380] Allocated by task 79:
>  [   11.245479]  qcom_smp2p_probe+0x4e7/0xd10 [smp2p]
>  [   11.245762] Freed by task 87:
>  [   11.245824]  qcom_smp2p_remove+0x57/0xe0 [smp2p]
> 
>  drivers/soc/qcom/smp2p.c |    7 +++++++
>  1 file changed, 7 insertions(+)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




