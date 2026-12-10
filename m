Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897017;
	b=GqyWcQEJ7uCSVzNIi3D8hoEEUYJTaaIS2XAlcFKlt56hysBoG4g2aUovGDuV32tkCFrT
	 kUVHSoFyOusBSg1M7OLxpJFGYu76ugerxXrH+dh8SOz2sgIroTcRC57G2aIvWLly6DZE4
	 BioMCXVNMdbPsuQZg5nB7n9znVIzKFCBCoRJkMttHTDrXdZS/6QJvdtheKm2UrZHKI/ek
	 nyrjx+IYdBLqGUM9Gei5C1XjN3OmkyJlvtvReAwBh6g1bEbgmc5XY7GhOA7lVFri4q5po
	 x7O/Zsh4UuCo6L8UkIG6r2RQ8pbi9otK5QAzsxaYu2sBi1VCVCArgpGlDasFjppr0Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
	b=sFVL+b2G78tETdHLEeFvAzVKXanNT6GeX+obzuRxE2t+EA2cssDk+xOE1C6wcYy2Oi2H
	 45YxF66DmFu7YB9ktLaoK/QWhOb2NVIuWXhS1gzU/J1SEmPvPQEOKd9O7wvEX24HC+cyk
	 2jlJxnvElGoIn3BWDqMzfiMJXw5T2p/gIR2s/PinmjGaQ3i4hwzuSQ1WJfOWXnzCfeci4
	 km/g45e6aYFInkLynEGeYaebgnFDbNfVzqzd1Q0Rp73sjE4mx2ODjZpyjFiG83AcLS0dm
	 hErdfafzkW5it7ny25b/CbS7zD5NV0/M8PCY09qhW0C5dOIKXR7O6efBbb6xZNBFkiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2Lgw5R+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA88606A6AD
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA88606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2Lgw5R+
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso595973eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:03:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897003; cv=none;
        d=google.com; s=arc-20260327;
        b=XzkQJZHX4/ViF8w/zgo2nCLLYVU23ZlwkFXdeXZ+NjChjxp875cMrI/ZXXMzj+L0Ze
         U23Uq6LZOC/u9bHSAsvU6lyznJXTma9ckrc6AIwzo6GpgFu+tzYPwr9pgAQTQw8Bt5By
         5TuarIPTi7CgW3feDS+9ff6rqJ9emPiL12hGXtnUl01pQWplErQxixBvQv/5mnAg+J9W
         k4kYG2n4cFggGGefHRatI1jkfI9ohf3+jRAYTSTC5mddNt8QvmWq0byYFXmRQMVnw7sY
         MM5d6xojxF7XH/6QmcRmL3hC2KytX309bDkmb+uWHhikoZV78+n2hyX6u1/J6Z6naD1V
         pkQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
        fh=9R66+tcZEP1lMP6xCYx9FNIfYO6e9+zonv3YlKuoCT4=;
        b=QDIlN+wiW5/VYxUOSE0XEnI2UaOjvftYILTkkFpNSO2FewhAhPJ49GzKToVX/wL2hw
         dbYNcoFcX2cjKH0QFNkt0yz6L1U4M7ZxAnGKLDXASuvNZq9N8MeE2fOx/d3IOMviMgm0
         ME9W1Fb9d3Lo0K9QC4j9Ae/y7a/YML/iuz+r8zfFl2zlg4uzhQ04kR8eobOWAVhNlREb
         Qzb2cF9D+89XBQ05uPdcN7mgLBfoSXLyZo0G6BjmM8aX6Xaoz2qZtTkHu+aToWNHQuTp
         DZAXXZIbIouZtGh+ZumIHPgqV682JJ1BVwBCARky4DtTJ4LmtWc54tk4GEYtTqNnp/2D
         GEPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897003; x=1797501803; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
        b=q2Lgw5R+oJliBaenQHG4OwzZv782LjzMixRJQaoOaEB8voeZL4wLmcPWmZdRQDDMoq
         3iMlNC9uhjRVDSJlA903o2+DCFLWKTKu18w+BUJjD1faMLUZHQlGmyqhL/3emInUwi6n
         ozIo2vNQN6BnmOvjMdO4bJTUf0JSZl0XMdQDHk7UXwB64UzzyW2wDrIfk2ir6Go3j+/f
         s6tGytnStt0YOjWGI/xX6bd923rDVwOLPpwUrRxz7mgdpno+JINKx9+FizLvAZ3c8FXv
         W538lqZWEtb3ogC4j3IRVOHNlSRwVWs2IbTX5ohSx+DBlcZpiVD9gU+B7wVwhAwQU7q/
         l1Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897003; x=1797501803;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
        b=S/FvftmFOQtithO+A2NRFRoPxcuIoxlpFx9AAixlsvwG/t/JwiwSlPye3rWztGSLEA
         hSeqb9sb1QYK040s/Sv1G0ASCcxu7UH3EHdjEHDcGDRxosIfOthzTOiyVLd0BvIJD3Pc
         aBblFSolbjvXuIDfjchazbUzZQg6Qrs4PAMHUBIo19Q4fWVO3zH2SEbfTkDzslD0MoCl
         pGhWb6nyJAoXjnKHmIpt/rzkGiYegLmKxS2hOMC5dEj7iOCHaO/GDSCVsDzCNczIJBwT
         meu6VHSm/kqQfsFjIWGgMZpjXHKjP7udkXPWUEwjVeDorj3wWN9WFN1W/FmncVcdA9zg
         Xw1w==
X-Forwarded-Encrypted: i=1; AL+hErGMbtEQdcjHDmA8/yd2NBUH5t3jXI8tOg4vAloM1gp6kYICAYYglsAvSfR0u02NdJ5jm+armSjjEVJydfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQg++80/MdO0agVtewfi43GaE4jlXpwd+sFW6UA/8VIdTOsLIS
	nX//iOUBgbVbqEjoIM4vA5xnDawVXcy6c7hUdQoJFx7Mlm2Xc/GqDUYlvHUXLZzNrXVMBH5eGkP
	GSu9zxYwbCHiNrjlyjWlWpArRMgjEa5Y=
X-Gm-Gg: AZFdTZc3JssHma5ABC728DxeqjCrx7RvlKWhj7yo3PSZscZTBLkm+bpk8wTiFMBuUve
	IkVjl6jESvv49miJv5pRWmEmAA4GuePTe5Fgu7AI3L5n8q1oknATcWhS5atRTKFG7y79jpiAbSa
	mubO3l+dgR6+5MyAOVW8sjqFqcTS4ctn+FqRSii+ZN6x/VEdM2jv7ZUEFYLQgWsHPFan5b44FKl
	YH7LhmgJ0uXp08JSE9cE4F4ebT4sW8Uf6VnESB8X86JxIugYNza3ABUI0rXCI0Oa3IJIKb/3Jag
	5VdLO2Y6fr1ZsJtwlde+pfOHUxk8OWz8iER+tDRGUVpZDrFyuYnAWUj/7+ME+Fn9abJm5bnfoJ3
	IWnoWHjZ3HOvl2MBjHJsAic3RerE/DCiopnt/5pjpjqKAKZ3+IMPFXLAggcJ4/IHt4H/65Q==
X-Received: by 2002:a05:7300:b0a9:b0:389:abd8:9f87 with SMTP id
 5a478bee46e88-389bc3c65e2mr4807667eec.29.1796897002797; Thu, 10 Dec 2026
 02:03:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 11:03:11 +0100
X-Gm-Features: Aa3M54rwcIxZI78zv-bvc6bWh2EHDKmJjg_Tbs60OTbUDpCtNlhkJ65CF0GgyRI
Message-ID: <CAH9NwWdkEozfRH+eVHBFozebL0U6FcKN_vp72XQCQsEvv_UNSQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/etnaviv: Report GPU clock changes to userspace
To: Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	Christian Gmeiner <christian.gmeiner@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org, stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi

>
> Userspace that converts GPU cycle counts to time, like Mesa, needs the
> core clock rate a job ran at. The thermal cooling device can change
> this rate at any time, and userspace has no way to learn about it.
>
> This series adds a CLOCK_HISTORY ioctl that returns the last clock
> rate changes of a GPU with their timestamps. Userspace compares them
> with the fence timestamp of a job and knows the rate the job ran at.
> A trace event reports the same changes.
>
> For this a job must run at a single rate. Today the cooling device
> changes the clock while a job is running, which can also hang the GPU.
> On a GC7000 rev 6009 I toggled the cooling state every 200 ms during
> glmark2 runs and got 25 hang recoveries in 24 runs. With this series I
> got none in 34 runs. So the first patches fix the cooling device:
>
> - Patch 1 fixes the GPU state after a failed init and after unbind.
>   Patch 4 uses this state to decide if the clock can be changed.
> - Patches 2-4 change the order of the cooling device registration,
>   skip requests that keep the clock and close a race with runtime
>   suspend.
> - Patch 5 makes a clock change wait for the queued jobs.
> - Patch 6 adds the trace event.
> - Patch 7 keeps the last 256 changes in a ring buffer and adds the
>   ioctl to read them.
>
> Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
> GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
> FSCALE path).
>
> Link to the Mesa MR implementing the userspace side:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538
>
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> ---
> Christian Gmeiner (7):
>       drm/etnaviv: Don't set up a GPU on resume that is not initialized
>       drm/etnaviv: Register the cooling device last and unregister it first
>       drm/etnaviv: Skip cooling requests that keep the clock
>       drm/etnaviv: Don't change the clock of a suspended GPU
>       drm/etnaviv: Change the GPU clock between jobs
>       drm/etnaviv: Add a GPU clock change trace event
>       drm/etnaviv: Add an ioctl to read back GPU clock changes
>
>  drivers/gpu/drm/etnaviv/Makefile               |   5 +-
>  drivers/gpu/drm/etnaviv/etnaviv_drv.c          |  20 ++-
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 240 ++++++++++++++++++++++---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |  12 ++
>  drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  62 +++++++
>  drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 +
>  include/uapi/drm/etnaviv_drm.h                 |  62 ++++++-
>  7 files changed, 378 insertions(+), 32 deletions(-)
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Gentle ping - I would love to land this work in the next kernel version (7.5).

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
