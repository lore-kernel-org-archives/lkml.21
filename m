Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622968;
	b=A9J5DaPgQvKPoyr6pyoENLbonPKm3+v8y9Dwrqv6+l+P1QE1k/sLlJ9Xiab5NYmiWj8K
	 5Wh2GxrCFUvGV7McZ+CVVq3lEYmu3hy0yzZvo/ksZaTsMUr/xmf9XSqic2ZO9hT7Z0z/r
	 Di8VqrpaYgqCcZzHIcPbYE/jrIdyRfzD688cfccMzVE0iZ2+GvHCj+aausUEnWLmxGpOU
	 KYwGEanFSrC2qA1UTRz9AVkuauxkrMJ7cZctjqn3lhm3jsyCXfpml6U0ZY0TazaciVfpN
	 6ETwxvKGHaX6c8YWADfZDCBkxu4jl4chCekBSRDRGeLxTQ91cpI3x9Qut9pTWd2aOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=684ppsE9/ZplH72GPY8BICceJbhbmKdfDPWV7Iw+SDo=;
	b=u9KUdmPzZi5W+W+Rr/zdS8+N3b/IE93LDVRwuq6UEbvdIBearBb6K8i0i6SWy+wyybI7
	 2wk5Ry1vEchQYsNVHtycm43/e1LJB2qUBdT2wOTWs5foDl3FJPa6V+P4sDY8NgChH5WVe
	 ZEMF3oQCxswx4V242YeLr4wCz2uRmCdNz6sUQa21nH+fGMuNq7osrIMrNiUfy6jk2gq3A
	 lfSLBnmoPf676QZ2gmpPhVmVX/p8RGQtbzcEpc0fgYvMzBXKhfU3DEJlPTkT3Cs3E5Weh
	 GLB6OfEFxtgeWDa4bxythXfqQF6Gr5zVg/GGY06nZzWCyVOmYRiXdVS/y7XCC5KyHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1oDrsAf;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373BB606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373BB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1oDrsAf
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f717c964faso56374975ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622967; x=1799227767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=684ppsE9/ZplH72GPY8BICceJbhbmKdfDPWV7Iw+SDo=;
        b=C1oDrsAf65Xw/HBpMVIffJkFLxxphlm+24rtfgVEqQ8u1vN5Jg4SJLJiA0eJfbDgtw
         V+dhCSZXULRw2AbcaM7MKqVtlzIf6df1oBDfzYDxv7ccquRxQS6bU+5RAKxoOpOhHTO1
         Qh87E/y8C+JMCFXDsLimKY+A2pQvxIj3xtOIWuDxgeMPl/cOgOTN+mJ2i/QiNh+n0nnr
         gNujLhyOhEtDteo+aSuy2pWI6APob77oqz1HQp5O7vc4/YDWHvxlPB07F19p9MbGqefM
         gw1E96wnJEeAq6h4y+XXi6btpnVvsAYuDcYnYgmLWmOGdxwil/0cukycMKC46NXO47x7
         NQ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622967; x=1799227767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=684ppsE9/ZplH72GPY8BICceJbhbmKdfDPWV7Iw+SDo=;
        b=H0YjUtY3o4OYkEU/LXT+u2zdk5WUmby4xmW+vRYPE+VX2vVAbKiPojCPGt0qBUI+IG
         6den9lJzyobL5VSNRrhFWluxsZz2acZRgTRb9VAR3Oju5IL1mm6TgCZxkbJzWHVDKc1+
         QK2sfps/VlhCXiwdaDBu2vuSiG1d4r/T7tdMA26mgtctgZEvg/pioDzKjVUX3zCyhM1V
         /IQJRz5QfZTYAzwj1+Xht9knW1z4OMilqmb6xXXVj1QhNVZ8spYN0IDl4wNGDT7pOLEE
         bnUolXGUPjgqo8crDuwfTeoETSljSP/54NqOqqx2Cm+UyBJl/StQXqpD4V2l2ypmIqkg
         qzcg==
X-Forwarded-Encrypted: i=1; AL+hErGX/PwjHQnVfAJ84MH3kOoR4gM0n6UL+BeUQrIApBcXXMmfqJY3MFRLjzhXTuiFL7ok3dY/VSJolJTT4x0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiTXzQMV0DXuo8vxyXAo9haHcKINQ5fJwXz0SOx0KQhexFZlNT
	EtAWYJPqdKGQlspwU6ZL756CQfCS1g1LmB3kyQNsDLhyf27Y9BiA3/U/
X-Gm-Gg: AZFdTZe9s+ZgjLbMDafjZAVXZcuwbKsDEWPrfzNwLLJSH5odNXrNfaw5plim0eTOwL7
	rvSSszCWDYmIm22txruM7D+8t9hVJReDqIZ7TsupqbWzoF4uPlIMWj5+z30W2ySxTavcYKDrqkL
	FQxfPglCdDHXrnnBnzzhBYCOTRQ0X7jJDmsqxwnpYBjb+GlwbFRcmT0ki/mZHw/sM2NkeUbYegU
	AYZYNQsAS8C8WWi1V8FnBCVlVUe2inVWfNv5ZPjEyR4m4sJ+C/owmfNhMeeWrdMx5Z/bAPtJO/5
	DxNLo5fD8tbIrZcKgcth24C6lyeF61VWs1y2Qo8UMMnTOqG/7sQdONqRN78gatoH86Qym8o8lJp
	0eIDvJz/vI2S0ijS/M2Wj1Ms876yFhyOAFWlfx7Nw3kDXQEe+XKV2HHyIpfglnWB/OrjCwE2ZYR
	/fS1ZVsMIN7rkDX1q3OAZnni5j3Z9vlHbdPXc2kc+Pl4N6T14nNui+bKeUhO+pVVTWDqXwLPZku
	jwnz7IfzO55c/JpOrJewvSztgYqRNkuADX0FCpZSus2Iq52cI8V6dRDCEwLsP6iC/Pz/APmt+kG
	BJNACUyF9vLQ0T+SWnKYx28oYyyr5rGWBym9YI0I+Xy1ie3a9lo82339
X-Received: by 2002:a17:903:1670:b0:2f7:12b2:5a11 with SMTP id d9443c01a7336-2f7722f9702mr218829625ad.15.1798622967429;
        Wed, 30 Dec 2026 01:29:27 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm123382715ad.27.2026.12.30.01.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue
Date: Wed, 30 Dec 2026 17:29:21 +0800
Message-ID: <20261230092921.1506308-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292404@kernel.org>
References: <20261230064426.1395786-1-0xbeac@gmail.com> <sashiko-outbox-292404@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the review. All five findings are valid and will be
addressed in v4:

1. [High] irq_handler() racing etnaviv_gpu_recover_hang() on
   gpu->event[i].fence:
   Valid. Adding dma_fence_get()/dma_fence_put() on gpu->event[].fence
   introduced a double-put / UAF race with irq_handler() during hang
   recovery because etnaviv_gpu_recover_hang() does not disable gpu->irq
   and irq_handler() does not take event_spinlock. In v4, I drop the
   extra event fence refcounting and leave etnaviv_gpu_submit(),
   irq_handler()'s fence path, and etnaviv_gpu_recover_hang() untouched;
   with the scheduler workqueues stopped before quiesce/abort, pending
   fences stay pinned by s_fence->parent and are signaled/freed by
   etnaviv_sched_cancel_job() during drm_sched_fini().

2. [Medium] etnaviv_gpu_bind() runtime PM cycle corrupting gpu->state:
   Valid. Re-introducing pm_runtime_resume_and_get()/put_autosuspend()
   in etnaviv_gpu_bind() regressed commit 448406eaf6c2 ("drm/etnaviv:
   avoid runtime PM usage in etnaviv_gpu_bind") and could advance
   gpu->state to ETNA_GPU_STATE_IDENTIFIED before etnaviv_gpu_init().
   In v4, I remove runtime PM usage from etnaviv_gpu_bind(), move
   enable_irq(gpu->irq) to the end of etnaviv_gpu_init() (tracked via
   gpu->irq_enabled) where the GPU is already clocked and initialized,
   and reset gpu->state to ETNA_GPU_STATE_UNKNOWN on unbind so rebind
   starts cleanly.

3. [Medium] etnaviv_gpu_unbind() racing event_alloc() before sched fini:
   Valid. An in-flight work_run_job could still be inside
   etnaviv_gpu_submit() -> event_alloc() while etnaviv_gpu_quiesce()
   and etnaviv_gpu_abort_events() ran, causing PM refcount underflow
   and leaks. In v4, etnaviv_gpu_unbind() stops the scheduler first
   (drm_sched_wqueue_stop(), synchronize_irq(),
   cancel_delayed_work_sync(&gpu->sched.work_tdr), and a second
   drm_sched_wqueue_stop() in case an in-flight timeout recovery called
   drm_sched_start()) before quiescing or aborting events. I also keep
   etnaviv_gpu_rpm_suspend()'s idle checks active until gpu->irq_enabled
   is cleared in etnaviv_gpu_quiesce(), and use cancel_work_sync() in
   the suspended fallback path so sync_point_worker() cannot run with
   clocks off.

4. [Medium] etnaviv_gpu_isolate() breaking ETNA_SEC_KERNEL reset and
   rebind:
   Valid. Writing ISOLATE_GPU | SOFT_RESET unconditionally skipped
   VIVS_MMUv2_AHB_CONTROL_RESET on ETNA_SEC_KERNEL cores and left the
   bits latched on platforms without an external reset or power domain,
   breaking rebind. In v4, I drop etnaviv_gpu_isolate() and rely on
   etnaviv_hw_reset() and etnaviv_gpu_hw_suspend().

5. [Low] Unmarked gpu->state write in irq_handler():
   Valid. In v4, irq_handler() uses WRITE_ONCE(gpu->state,
   ETNA_GPU_STATE_FAULT) to pair with READ_ONCE(gpu->state) in
   etnaviv_gpu_quiesce().

Thanks,
Yuansheng
