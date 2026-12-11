Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989800;
	b=4QaMJWO+e+ipFiN6nUKNEAnRhDYSIcL+f53GwylHfE9xTzkJnJHvP/RTM75tO7OqYyld
	 iiu50uyeif1N7mCne8/OJPlnvk2Ho4l9intlr25x20RHHkPSVirTfX39VS0/Ds/GqrdoO
	 yQ0ibdrp+K1NnwkY24o+47rGjxY7qm7RJRs3pBQvraruaTmzUUk6/Uy11PJAUwoyrWZEq
	 cBRV988xsJetHyzzNi5Sh3JTnMSWSL6BXNkG3vWVLpxRgLF/RRX9yNvpNARz5HXSJSUgV
	 fDecNG/r65TLVIzYlelzkhf+qScGonms6z3FK19U1/vv+X4/qM+WPBVPLVBCAcJt4NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KotE6rrN7jGLw2LRjJahANvMmMFY7aEnf+SVKO+j2yw=;
	b=GzJhKpkFwuZipoUvMA2YPR/bHGTFKtzvbukBQqMr4srFkdg+L/zCaUYzM47dVNtGYOHW
	 wfAN1/cy0n9uu+WVjh4AFk83axzLN77d7yGg9mivHEKfQlhqy/whVUKCzZN+nLpfeLWsC
	 3JOYzoA2Q2O39EY3KE3JngM9jWQU8bTb4NF/2nXNlbJZ6C8gAOt+ysFaevHEdVUNBiD6C
	 4gC1kPfYlNdEiNSDeQyAyvRDdLFwUxadjwSpu607jHMwQx2vGaId+rg95Nvw+yqgMYVte
	 YoO+utFVSrgxzOAhiTNbY8fYoytMwr+LLak7E6lxEuXSWJV9z59BUPzv9zpEv2A+eYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zj+Yde5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670A7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zj+Yde5b
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so1464518eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:50:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989799; cv=none;
        d=google.com; s=arc-20260327;
        b=EkIkkieW6r/96nQswErtWicsDzIKq3nhV+VVT2DtvkK4NK01+nkc0oipUAD/eUalpq
         2oAnXHMc3sNVlh2shDnFIOxrlgBoQUY4X9pW4hOjt5x7UT0glRtg1O9oROjODzqxcxOh
         zJAsV2MU3Z6CfSCSfhkAMXVzUk5ILYkEQD8NT+XFoWdV8kEmThIKmYLLt2KEl42PHaTH
         HlK8cyAGAFI25AM4yilCtVsH7skgzoz65rPRCKEa97+0nWaZrOze5E80wgYCChq9hUhL
         afOaNnH+VVnLMj4m5JbJk6in2pWpJohoZiUqii8w4g/cWSgT0bH3/SGHlOt8LJJtY9Jb
         T+Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KotE6rrN7jGLw2LRjJahANvMmMFY7aEnf+SVKO+j2yw=;
        fh=S0da8Xe0SEkpd6KtX1PutydWyLSIhUhPCfWlQyUiO2o=;
        b=sPopc4qgvbbna7g91UKNCJZeC/n+fMJAuZi4Qtpf6pQ9F2xykXspYBgjcLrXuGTqzV
         S/YbaOtliSzDlVNAn+6JiJqWE5a83mLcP91SqRmPcG0/KuJO6LedeGyVbDmfKhhKLT3P
         gEyD1k6ZnUKa/5ri/1EPFWxYWx31kjDhGpC/dnQn3EKdDIzbEcP+O3qhixflhrBJeKND
         hL96wqSYLDS1px8qjaCb8ueTabgENfybu1JxsRAyGmvp6X2xDdAy9j7XD4zftplI0T5x
         fr0gOgB3iCiloXQikdvhpXe9apvNyfx2apuFoEv+SmEG+cE/1taW9GB4jWJm6vbQgQi7
         Creg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989799; x=1797594599; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KotE6rrN7jGLw2LRjJahANvMmMFY7aEnf+SVKO+j2yw=;
        b=zj+Yde5bouAbz33bI+1gKP0w0ZssyKQoI8WXqUP+Gzo+jRAPnbOSphDsUsUujk/tHQ
         gjO/RVgB9ouFLZWSteH6Ag4Qnp1Q3krgvpOWhuWdXP+o74kLqki0GKT3AfJgmzQNDEKb
         3U6VG93orbXo1u4+4Fk7GK4cg42nR1Q3c5OKTOUoDcoIm6BuUMgphZlVbKbpt6WPNtYy
         Dw2jSW842D6JmZjqkZw18AmRubRsye9qXspK3uPTVcXK04mqoW0D+DIaAzfXI2etoNGe
         iVqP3YHsg6N61k1FPsrF1WHjtk1mKLHrPSEc/iC4UFpKOsOwbu+f9+fiPXWKBIGJfs8P
         DQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989799; x=1797594599;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KotE6rrN7jGLw2LRjJahANvMmMFY7aEnf+SVKO+j2yw=;
        b=d6h9Lg6EHZqAI0fbG7myBes1UI8ygzrfTn4ZaeFYYdCyLgVwwAWVbe7ce0PuD6vOKj
         xoQC+Nh+5z+2Kn1Z+FZec3o4xXQ3QauUaaF8sAJNt77uqn63dlF1MVQhmFfbUgvRrKyr
         PfSE3QQzCAhRMKqZcBLOGM5T2UL5A3YTxMC49dZBvinYzi+bOcXZ4iuTH2Nh/C9CleFT
         bAWICvLWU+m6iB3C+RXoBI8U7CGciQOS8nM3qwwDMW0sGEOvvkYmhh04U+AAvv8B7N0K
         qiGACs+RdnzbQC/GXYcI34N+42yPM6OyXQXfxrbpKQ7bWfbRJ5UrTdsBgxZYpXrOWsK0
         NsuQ==
X-Forwarded-Encrypted: i=1; AL+hErFZuL+cOchnRhpl4uf3VlMl5tzEAiGcHrUdRkD/HaHr2jpYQShmS8Amw+QaqHaaUxOMSmua82Ow+gtFAcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ14yQKuOWnT4zNWt7/STASwgfqPCoj/FpmUch4fnfxamn14k4
	X0Hi5DcBn7FFdmxozR4wy7iYyfbHndx1zfPSgzFih0cqfbKEfRryjpd7Om4ViB3wIHN42x9M5Tw
	4+3O5yvFhwb4re9PSU0FA/CVbS0Pbfg8=
X-Gm-Gg: AZFdTZeD3528iKIlftNyoaA9kOZYcJGrn5jaC1fDCxBIg39LgXflrmthD/86usRlD6z
	QoyW68TbXK4IXpXA3RThBYlOkIgyHF1BT7b0Yyl2UFCw7Q01foHQ8kGWtD96pjRkavWBcOIhFWQ
	MBbpL2n9chaQH9ckEa+SsmQhXdjp31PxHsVRQvimkhSp24fc9mvk6YUdXQeYub+pgFcXs1/SH48
	uROXw1J2mPSXMbShAZRpVf4ktUE3JrVbX1vrLU/XOQSxYpnNVBxtA95vaVMShG49zigKcxExh3p
	iET5bjwjpqptQbT/ex8S0CiMunjEsH3nWdM1V0s6uoVf/dionc7V47mb/5937zQjsszGLfbMHqj
	1ivfTg04wny/E5UM2IIHDka8UATjHQHN1KLXJ4t5vyHlQ/98DSLOBFA3/hjJRJEG+u6cydex4gA
	iMJWaohiz6+6UnmXE=
X-Received: by 2002:a05:7301:678f:b0:387:5117:e0 with SMTP id
 5a478bee46e88-389e35a5bc6mr2227996eec.7.1796989799440; Fri, 11 Dec 2026
 03:49:59 -0800 (PST)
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
 <20261120-etnaviv-gpu-freq-trace-v1-7-445fc6eacddf@igalia.com> <2c16c8f0a5bc44fdc767d7830781ca1ef943cb65.camel@pengutronix.de>
In-Reply-To: <2c16c8f0a5bc44fdc767d7830781ca1ef943cb65.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 12:49:45 +0100
X-Gm-Features: Aa3M54p0h3LHeKolBDrIqlhUIONSKfKnW-77YFeMFpnD3bXqD0d-z-Jx2cxWmgM
Message-ID: <CAH9NwWd=335T320-5MfR0J40zgFNCSszuO6FwTY+i+J_xKGUhA@mail.gmail.com>
Subject: Re: [PATCH 7/7] drm/etnaviv: Add an ioctl to read back GPU clock changes
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, kernel-dev@igalia.com, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>
Content-Type: text/plain; charset="UTF-8"

Am Fr., 11. Dez. 2026 um 11:02 Uhr schrieb Lucas Stach <l.stach@pengutronix.de>:
>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > Userspace that converts GPU cycle counts to time needs the core clock
> > rate a job ran at. The trace event has this information, but only a
> > privileged tracer can read it.
> >
> > Keep the last 256 clock changes per GPU in a ring buffer, 10 KiB per
> > GPU. A record is written together with the trace event. It has the
> > same times and flags, the rate after the change and a sequence number.
> > The ring only fills as fast as the thermal governor changes the
> > cooling state.
> >
> > Add an ioctl that returns the records newer than a given sequence
> > number. It also returns the newest sequence number the kernel has, so
> > a reader knows when to call again. A reader that has fallen behind
> > sees a gap in the sequence numbers. The caller passes the size of its
> > record struct, so the record can grow later without a new ioctl. The
> > first clock setup after bind is recorded too, so a new process can
> > read the current rate.
> >
> > Bump the minor version so userspace can check for the ioctl.
> >
> How would userspace correlate the clock changes to when a job from its
> context has actually run on the GPU?

Mesa takes the CPU time at submit and the timestamp of the out fence.
It uses the rate of the newest record before the fence. A change after
the submit is fine if it happened between jobs. If the BUSY flag says
a job was running during the change, the rate is unknown and Mesa
drops the timestamp.

> If we only change the clock
> between jobs, why can't this be a per context ringbuffer with
> statistical information about the actually executed jobs? An entry
> could then be something like
>
> fence ID (so userspace can match it with its submitted jobs)
> start time (timestamp of the scheduled fence after the job is finished)
> end time (timestamp of the finished fence)
> clock rate (the GPU clock rate used during execution of this job)
>
> Maybe throw in some reserved fields in the entry, so it is extensible
> with more information if needed.
>

That is simpler for userspace. It gets the rate of its job and does not
have to match time windows. I will do it this way in v2. Two questions
before I start:

- Fence IDs of one context are not contiguous, so a reader that fell
  behind can not see a gap. I would add a per context sequence number
  to each entry. Is that ok for you?

- Mesa reads the entries when it resolves a timer query or a u_trace
  flush, which can be a few frames after the submit. glmark2 submits a
  few hundred jobs per second. I would start with 256 entries per
  context and allocate the ring on the first ioctl call, so contexts
  that never call it pay nothing. Does that sound fine?

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
