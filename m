Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795952237;
	b=B0kgtseCb5tKETdEMkE0XFeceN2IapCWASy6UymZpEF4L51BGg+cFC5ymGH1KhsSrBu2
	 7niFs4eryz819tzGud06/U2qFHnNNMb2LgJfokLljJNfWu9iK0VFmTMaiVqV4LG98wpFp
	 L19c3W+gwuk2esEQQK7jP0OO/iG6JSjoj7A2T/BefNqvM+BxHSMvODKOWNAnOOxMBFS/4
	 NIetKeOfqgGotyO9IS3IjBTe5xUlLxMk7LQOWCKUh3uluCpXhwy5kgiZX/aYzd5F0QB+O
	 qwmROuyCWtAso7pqRjnvMKfVqpITfEx0b7GilYyZWYFmCOys8l0jJk+879PUfrfw8AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
	b=d3hQLD6ubdjnk6JQZ8odFbrceziDcG17loKh9M6HRibNvj3WUYk0wmkWzWtd7FXMNLka
	 0x5wjvWw4uuD+kupjS0RVyzWNOCfRs5j19yoT9fZz/K9s9mZKSdyKe+czivOuHegxxfZA
	 HM+Sos3eA4SZ0XEIpwQQ3R7sVXVHZ+dkHLobcJQAf4uIyXWke1k6APkwZyL2RVOijn7Nr
	 2ZgGhQCpSBVvySPOJmRu1CUgIDGo8wY03BdLv9zKEbvGL+BKKm/E7CtjU5/iln0MNOAxy
	 SdCbsWs0K99cEcHc7VrnNXwjg6IngcSemGi1wb7aP4bhN8JngnHXuAFsPNbnW0S4r5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cYb556zJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4AB60A261B
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4AB60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cYb556zJ
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b59dfe466bso1991871c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:37:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795952233; cv=none;
        d=google.com; s=arc-20260327;
        b=qTj9Hup4aPqsyz3cZdyut6eGYwtRQQaDMNTsrGIk1YSvRRFhsYF3T7NWI5Lnr/9u8h
         srJ8aexmPCgSDPq2Rzt7dchHab0dFK18nHzxLJQVj1LVV9BdDyF9CWx7LbUMrIEtbj9o
         nJ/JJXdnNqYiSobmbkyoobOOrNkjR7Cn74o9Z4Dy4h4BlBIPga/Ec1wEQvydYRpyMEJ9
         saQkiyIKzflAVx9bzJHoxMmzgr2Nu5BWotlDD0tkD9gHhKP8WcA2R47m+bH+0bErPil6
         xlEIrX12StiP9j63ZNac9nOw90T8O52z3Vv4zznvqK3UEByV//ZXLpp++xv9I33tKPVQ
         PyLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        fh=ZcXOqq1/Pzldr25G71nZEB2s6j/rZnjm3bOwn95KuUA=;
        b=CL7w73sEQFxat3OylPh1HFDmLKgmOfY1Tl1hBxI1cpQ0OtCHh7esCjXUAoRZzY+vSs
         O01RfWakTnJuITpE/MHQWOGbtjsneMod+wNJeVSTwQOpQCcXnhpijugu4USx8TbT9f0j
         B9dr6EHTzZQ0OQ/M2dpaHvD5sjGAE6a3+N+2IpK9YcoW4L6p+Ih97NyZFAakNhsgHC08
         n7mWRq3h4BD8yuRklwTgLE22T6nwVTmg3QAdqruXSDxI7W/FjJGrm2//aOa53QRObuYs
         TZGP1iDHqbcJlb9716uM5ZBdFIwt4s8JxWIoYe7Nf6gb/o1vIIOYw+jX606ey0Uyyfyb
         WXRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795952233; x=1796557033; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        b=cYb556zJjETIrylqgmXKD3LMmW41fKpde4VhTr6oENpqMF99J8ybeZ6/SWN1ZOnEkx
         9Uhik48/mA8yRViQRj62kQZj9VJJQNyBDt49sMmjLMK+VbdOmfiUA+R6TnRyYw+iGd65
         dfbVHEq33JIQ6r1PZdkRxUQh5RtCM+sZplW3qR51bMXgx/YXkQtoHZ5mMra2j8zvuTiH
         6HxCioMk0JZkdBovdLcMZXJCaHnyRoyEnojYpSTzYLg3oaVabT+a08WEuXn9its5rman
         x+E55HKkktQK2gDqBsqee4HBr/YDsSbcqiC0+yXGN4hvT1RIJH1DZu7pTNsUi/HzlIHE
         EMPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952233; x=1796557033;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        b=f+NmpkfrtzoMW/Dymr87t8DcBqdURUb+oRJuDoreVY3NlhzTl5qxPCfP97gxgr3XtT
         HzIygEFQAZUX55G0H0HpdKgDw9dUbwaEtFwcATGj/k3IX2tLkt4hjf3Kifb3RQGjxjQH
         C8JZvkxJ+Xo72JD7nJUE4jEatJHGtib6iboiYgF3y1Kb8OaggGyBJVp5MCL7KL2zk6td
         SqqE8MsvOK73vjSY3ePerc8lEM2FXjhB1qGs2f3QL18jtE9cUFLFj8iD8oH4+pnEpgQC
         ljSMj1PSVpJeZr+c91WrJwr32pJzMfatkmtZEcBxstjnvo450mcsQIli7hB64+xlbO4r
         ie1A==
X-Forwarded-Encrypted: i=1; AL+hErE5WL/PdEmeyupgzRy5quAJyf8n+DSDvAH9gE+S3WyJPRLjp8XgWlcrn8/9CLvP4q9DrOQwHlI4v8y2rOQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FB12TGUIupzoQTjvP9BkYumvfP631FmwGVsqtjXYRQknw71XA
	7u5cqbqesztKhplE+hqdFQt6geguD6iaqtExq7rfxfiOhqoV2Xiy3hd9mSn4bfxP10kQNvkGLAL
	eFtEuquOPF//rRgTgd90gQCZ8zjPz9EafsKZdpTCK
X-Gm-Gg: AZFdTZeyXUrc+dgaSEQito+HZgr73B755kUMGlCvl+JcePF6KFlMv537MoRUQMTso5n
	Ns9zbVaCTQI4NLRVEaj6+Ct4LmoX/IF9CCBuXvZezhO8QgV/PM807pTyzVEFPWJIO/fArTcqjLE
	p/bG1M7ePDR7eiAEcYZN1WcoO6o2qayU4hxq66+Dw6syM7sGjbpdxVzQRjlwS7LRchGD72+M9ub
	CUagK+aNzfvq6DsY735wzxhQMkCsvge68/kk+c8uD++Ovv5Fi6/1XH7S4VmKcWZ9wyzAQ425IJR
	zsMNlqYErhMfhBw2V4I4OlIWGt/JiCc/9G2Zz01kvOx1EN3SUW+2dXboQBdK/LK9ZBdf4eo9e0k
	7qbv37V887NYzCpHnuZQyT779pq2CNB9mSXSKn5lC4NWQdQK32IPo7XXg0jV8PjdspLtmNnpyvO
	4UtKj6AbU1UIu3
X-Received: by 2002:a05:7022:1585:b0:147:8a40:cdf3 with SMTP id
 a92af1059eb24-1b5568f00a6mr28283405c88.24.1795952232343; Sun, 29 Nov 2026
 03:37:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
In-Reply-To: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
From: Marco Elver <elver@google.com>
Date: Sun, 29 Nov 2026 12:36:35 +0100
X-Gm-Features: Aa3M54p6rfvlAuAiUWARiIsKY4BIW4DatFiNMB1dQvd68AQici1fyEHewWHbKes
Message-ID: <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
To: Chris Down <chris@chrisdown.name>
Cc: Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, kernel-team@meta.com, 
	"the arch/x86 maintainers" <x86@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 19:22, Chris Down <chris@chrisdown.name> wrote:
>
> KFENCE can gate allocations by toggling a static key for each sample, or
> by leaving the key enabled and checking an allocation gate. Static keys
> mode saves a load and compare per allocation, but sends IPIs to all CPUs
> each time it toggles the key, which is twice per sample interval.
>
> On x86 the saving is too small to be worth that. In an 8 CPU x86 VM, a
> kmem_cache_alloc()/kmem_cache_free() pair takes 8.0ns in static keys
> mode, which is the same as with KFENCE off. With the dynamic branch it
> takes 8.4ns. A kmalloc()/kfree() pair takes 13.3ns in all three.
>
> So static keys mode saves about half a nanosecond per allocation at
> best. At a million allocations a second on a CPU, that accounts for
> 0.05% of it. Toggling the key, on the other hand, takes milliseconds on
> machines with hundreds of CPUs and can hurt tail latencies, which is why
> commit 4f612ed3f748 ("kfence: default to dynamic branch instead of
> static keys mode") made the dynamic branch the default.
>
> Given this, let's stop offering CONFIG_KFENCE_STATIC_KEYS on x86. x86
> configs that have it set will get the dynamic branch from now on. Other
> architectures keep the option for now, because we don't have numbers for
> them yet.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Can you remind me what concrete problem you encountered that prompted all this?

> ---
> v1 at https://lore.kernel.org/r/auA7FdubFEDVPB7v@chrisdown.name
>
> v2: Drop the boot parameter and stop offering CONFIG_KFENCE_STATIC_KEYS
>     on x86 instead (Marco)
>
>  Documentation/dev-tools/kfence.rst | 3 ++-
>  lib/Kconfig.kfence                 | 1 +
>  2 files changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/Documentation/dev-tools/kfence.rst b/Documentation/dev-tools/kfence.rst
> index b03d1201ddae..88acca8a00e6 100644
> --- a/Documentation/dev-tools/kfence.rst
> +++ b/Documentation/dev-tools/kfence.rst
> @@ -264,7 +264,8 @@ through the main allocator's fast-path by relying on static branches via the
>  static keys infrastructure. The static branch is toggled to redirect the
>  allocation to KFENCE. Depending on sample interval, target workloads, and
>  system architecture, this may perform better than the simple dynamic branch.
> -Careful benchmarking is recommended.
> +Careful benchmarking is recommended. This option is not available on x86, where
> +it saves too little to be worth the IPIs that toggling the static branch sends.
>
>  KFENCE objects each reside on a dedicated page, at either the left or right
>  page boundaries selected at random. The pages to the left and right of the
> diff --git a/lib/Kconfig.kfence b/lib/Kconfig.kfence
> index 6fbbebec683a..0b11010934b6 100644
> --- a/lib/Kconfig.kfence
> +++ b/lib/Kconfig.kfence
> @@ -60,6 +60,7 @@ config KFENCE_DEFERRABLE
>  config KFENCE_STATIC_KEYS
>         bool "Use static keys to set up allocations" if EXPERT
>         depends on JUMP_LABEL
> +       depends on !X86 # Saves too little to be worth the IPI broadcasts

One thing of note: this option is already "if EXPERT", which implies
DEBUG_KERNEL, so who are we trying to save from making a stupid
choice? If an "expert" sysadmin decides this is what they want, why
stop them?
For production kernels, the general notion of selecting EXPERT or
DEBUG_KERNEL has always been a little odd, so that begs the question:
why not leave it just EXPERT-selectable?
What are we gaining by restricting X86 if it's already constrained with !EXPERT?

As I mentioned in the other thread, I favor ensuring this is not
selectable on X86, but maybe it's already sufficiently constrained?

The main problem is that x86 systems that are used for testing are now
artificially constrained from covering these codepaths, to the
detriment of other architectures where this option is still valid.

Having pondered this a bit longer, I'm quite split on what to do. One
option is to leave as-is, but does knowing it's constrained by EXPERT
cover the case you were worried about?
