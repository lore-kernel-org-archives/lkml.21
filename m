Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=FhOW4zrhk7fhcupop1O6iu89EbaiwjfN7uK9jfpDeNXRGgy1yFxrotEIaIdxL1SG79gF
	 aHR8lDfCi/fSWDEjDeZY1+KsZhXIK1XFTVdCBj6HF07DeiNG+YYToazoOqSXrUa5ecaq6
	 nD4xhlecSJmFDlPIofvypgd79EMQ0pfwLDfbpya1+swx8IxG4ZxsmkBoHEcswAkUJ2MJm
	 I15pvDFVphSPTwHZjCGzHu7+EspwwKde/2wIPcUh/iQlRlScGN76jgvzds9Cg32388NVN
	 ZuRDd7qaJ4fRvIvfZLD57jZF9g6DJzyCGKaGdXV2j9y2ypg0qT5buRVacxEY+mmXF6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9EnGZdMVKO5tmxO/kZKnFQJjxo4CXDdd54WaOPwfuZo=;
	b=rJz9qXEG47oW095tOOLXW3ESMwWd0s7JTj/SH2DdfTo9zlRP2qRAaEtTXGwto3kkW+kP
	 M7TXCt9rA6eg5g5vreov51Qsq9QPx9Bh6GFXdwYtxLQkvxaitJYZgHKiNnie13Zt22g4G
	 QihMoBR5u2F+cBAFXYL5Juz8FKkuJJY+4yhm6F9WY1UWX9g+TIe3Dz1hUaM5PoDAwOKJO
	 o4x0FUziD/XG1Db2YOvlqz4QLOOTyj89lRKbVmFuBM0KI+hn9uDWslj3hLxiORmMWtPvf
	 3+nE7+X8B2PPvzUen3I/B2JnNVNif+GpKqmr4W7qY+QHOZvBsrSnMjyma1UgmNbg4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfAnIhpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C73C6074079
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfAnIhpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48A61F02810;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=9EnGZdMVKO5tmxO/kZKnFQJjxo4CXDdd54WaOPwfuZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RfAnIhpgFxZVLmTU1UmbpDuUECuXWjsZEAIzQQp5fyTuFIqXnv0QrZAr5MFRc7fGs
	 SvvK81hme4t6leM/YPYg4AiP5qHoVqHp/YScBEsrO7yXuB53x6V2uWyThcGWj5ecdN
	 NjFgkRVTwxrmgwxlfX7dWgOVDEGPim807Arm9OIsXWzjhtCIuNykiDa9bTO3dEEmM6
	 pw1dkYH1fgyJJ1mDCm0HK/ySPEuHNyNCX/zov2xVsVOBvFfUoIMFTjf3FHo5bwZU1w
	 LnTMMxyHDHnAaxRuDIlsl2BHcfF7l+TTOJ0sAFtOr8yBm71L/sTCr4O3ddMFVB3438
	 jJqJCOyKW3VwQ==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Boris Brezillon <boris.brezillon@collabora.com>, dri-devel@lists.freedesktop.org, 
	David Airlie <airlied@gmail.com>, linux-kernel@vger.kernel.org, 
	Steven Price <steven.price@arm.com>, =?utf-8?Q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>, 
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH] drm/panfrost: request the GPU irq after perfcnt is set up
Message-ID: <20261214-amusing-boobook-of-wonder-7b1bca@quoll>
References: <20261211191950.2235879-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211191950.2235879-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:19:49 +0800, Yuanfu Xie wrote:
> panfrost_device_init() calls panfrost_gpu_init() at
> drivers/gpu/drm/panfrost/panfrost_device.c:312 and
> panfrost_perfcnt_init() at :324.  panfrost_gpu_init() ends by
> registering panfrost_gpu_irq_handler() with
> devm_request_irq(..., IRQF_SHARED, ...) at panfrost_gpu.c:543, and it
> leaves the perfcnt and clean-cache interrupts unmasked
> (panfrost_gpu.c:91-94).  pfdev->perfcnt is only assigned in
> panfrost_perfcnt_init() at panfrost_perfcnt.c:412, so between :543 and
> :324 the handler can run with pfdev->perfcnt == NULL.
> 
> The last gate before the perfcnt code is the if (!state) test at
> panfrost_gpu.c:34, and state is a read of GPU_INT_STAT, not a
> driver-owned flag, so a set GPU_IRQ_CLEAN_CACHES_COMPLETED bit reaches
> panfrost_perfcnt_clean_cache_done() (panfrost_perfcnt.c:62), which
> calls complete(&pfdev->perfcnt->dump_comp) through a NULL pointer.
> complete() takes the lock embedded in the completion, so the fault
> happens in interrupt context on a low address and takes the IRQ stack
> down with it; a log excerpt is below the --- line.
> 
> Split the IRQ request out of panfrost_gpu_init() into
> panfrost_gpu_init_irq() and call it after panfrost_perfcnt_init().
> The soft reset, the feature probing and the power-on stay in
> panfrost_gpu_init(), so the features that panfrost_perfcnt_init()
> sizes its buffer from are still set up before it runs.  A failure in
> panfrost_gpu_init_irq() unwinds through the existing out_perfcnt
> label, and none of the earlier failure points has requested an IRQ,
> so no path calls free_irq() on a line that was never requested.
> 
> Fixes: 7786fd108777 ("drm/panfrost: Expose performance counters through unstable ioctls")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Log excerpt (11-unpatched-final.log), with the register dump, the "?"
> frames, the <TASK> part after </IRQ> and the other lines between these
> frames omitted:
> 
>  Oops: general protection fault, probably for non-canonical address 0xdffffc000000001a: 0000 [#1] SMP KASAN NOPTI
>  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
>  CPU: 1 UID: 0 PID: 86 Comm: insmod Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
>  Call Trace:
>   <IRQ>
>   __kasan_check_byte+0x14/0x50
>   lock_acquire+0x106/0x2f0
>   _raw_spin_lock_irqsave+0x40/0x60
>   complete+0x22/0xe0
>   panfrost_gpu_irq_handler+0x16b/0x190 [panfrost]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   resend_irqs+0xac/0xe0
>   tasklet_action_common+0x187/0x200
>   handle_softirqs+0x133/0x5f0
>   </IRQ>
>  Kernel panic - not syncing: Fatal exception in interrupt
> 
> Tested on 7.4-rc6 with KASAN, lockdep and DEBUG_SPINLOCK, using the
> unmodified panfrost driver built out of tree and bound to a stub platform
> device that provides a Mali DT node, a fixed clock, three named pseudo IRQs
> and a 64K RAM window as its register file.  The stub kept GPU_INT_STAT bit
> 17 set and a kretprobe held the probe thread for 4 s right after the IRQ
> request, so a GPU interrupt arrived inside the window: 3/3 runs hit the
> same signature, and the excerpt above is one of them.  With this change
> the same harness gave no report in 2/2 runs and the device finished
> probing ([drm] Initialized panfrost 1.7.0).
> The RAM window and the set bit 17 are test scaffolding, so the runs show
> the consequence of the ordering, not a natural hardware event.  The change
> also builds as a module against 7.4-rc6 with W=1 and with default options
> without new warnings, and applies to master b3b75d4f18c4.
> 
> The reproducer is available privately on request.
> 
>  drivers/gpu/drm/panfrost/panfrost_device.c |  4 ++++
>  drivers/gpu/drm/panfrost/panfrost_gpu.c    | 11 +++++++++--
>  drivers/gpu/drm/panfrost/panfrost_gpu.h    |  1 +
>  3 files changed, 14 insertions(+), 2 deletions(-)
> 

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




