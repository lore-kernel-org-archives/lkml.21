Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797643477;
	b=ej6zOhxByoIngMmhRB9kt0OeIIySEJfSVhWMZROQTEcA8zwvzu3/ln51UWHU5LMsuuZs
	 3mDjV/ZQjPjhFidGNB0b9B2kYKiILn21iIL/tsWE9VBV2SevPuYNysWO0zhNaYMZOiSNB
	 UAwNp5alN77w19ljwRtyVbiEU4yGVY8LfSEs8EFwicNL4aW2DxAJoW9yHTyJa/LSbDkAh
	 uVIONUOuLMohsGD/FMNEq4hIuHJRJBGk+0lzNTMuTuC/OYsj8k+uaToyiM2aoZsBxrbkc
	 dt7ugxStoiUIMW6uwCyw5NPymQK4KbXtfVqfEJ6CwTFsRLJG/+r4SkkrfO5nBMtsM3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
	b=CuPFXbgbdSgHOAROPMwLlFnedUWl1MHCyWP9Z3QES1X3M6mRElGBkE1DHvPncUfPaQPE
	 /rM4e1yBYg5tgcsniSj6+wDJcWq5e2bklHFAw/HD6SgA6tu+8q+GDYN/1FIfRMDw6lWC0
	 BCmnhwzn74wThVHkq1fcsDvSAUFc3fl985/C3ijlmgYStCfPeOLGScElby2ddAGpHNfop
	 i9nPhr2wMAmbQffKXFDEuhKq2A/urWHQLQYnqjUTQUI22f4ZtxvGxiCN28/jDGSMSkVND
	 RyAP5E+j0PaDu1fnX3uwGOVwjBtXwsiaDk8azT8PyxbGguNgJawlMR3USw+k/6JVBiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LoSgCt+/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19074606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19074606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LoSgCt+/
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f4f5bf835dso19104115ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797643476; cv=none;
        d=google.com; s=arc-20260327;
        b=N+4QcwJIstRs2Aip9+DM49/5Q06pCgbB4mG08NFnjtH0WC+mj5mtHqJ4i8Uqd5QNu2
         V/okhiWxbP+jbhFOnEf8ZdbnciLkS1KPT1T47/EGjeJAGU4AAYlpZ4UcoPrY9BUrxHEb
         cg8KmQbE3qkyPyFJgjc2F2Gf+83VBNM+li0ElR0YxYl6UP9ORE18fd/SplnQufi+4v6/
         enDlGjo4EdCm+HnPZvPJ1q++D7wXgqawETt8JyDD4ZneG8w2wgAb/LKAEzB7XZqoMV+R
         XIPli0lgRoQ9j0JDx9P922E2MHgLaM+0OBAbWlyocAHUfzb0w+jlt6e55IeU8ISjGncW
         D8aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        fh=OTa/HmzPGXgoYOyZ+rePgClei0cI7tZeqN8AbAt8Kb8=;
        b=Xr4xttWZAbObQ5g6EEyGZYfxonfkPXrC2H6I3uGicUQ2YuMQwCOp0lwklGae7qZpbp
         8dKHHp4VZEsvEamXzZ2unuNL8cIkTmJGLyaCz/SWXONKX3v64n4rh1jx/EmX5tRcsHWi
         tIkTJ4czFguKtSogW3nG4QAIwpWMQRoXiPMmcw/m15tPdb9t6hMNUFhempl44U5SpYaY
         SaLlkPJ0zlaqAt6/QfYi65PMuq+xLdHDNzP7OoAptynS3RoaqBHCIeL5VIP7hGSAhCrV
         65M3BAT3iphdpmvKkuL5kynMWIdnVqPXvpc/GXJEpgBc9QgyCrhaczftQQURL+rn5kP3
         Ydsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797643476; x=1798248276; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        b=LoSgCt+/f6f/wNpsUGSUe+Za35IlaRwX0F5I7U0JCmWzWAywFsai6MU7JbXmyHylgS
         5GDOncAsRwkTG2/vgFMXtjo7DOMX+8UoSEnq68/ubA9wn2T7nXfmr9qJ7sJhuBXoKehy
         3QhoJjyZ20pqIpPpGdZK1mT88arPp5LCGnXGe5Kyy66DCoiwcHhokXH/peHSfO10S/Vr
         ZQxZ9J/WcAenrVaBfgba+dRaJXWquJT0wPxeRXCP3WDrFn4CSZfNvLWW87faT8nKfrPu
         YkWcoTjS8bTW7lWVwmSYcJAUiQNcb9vv1+9NCa9t93MyQyeuwfUBD9d0Cy08XL8cowiw
         GPlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797643476; x=1798248276;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n865b+71YVVT1YTqVzCohCjvWMu2uhM0O9yEJwdzfPI=;
        b=HQkKfdreJ/o619iLJgcJ+IfssPQ3byhMKywa2dDddvdfyB8Ovqp6Pd9YKgYlld72BR
         tQ0+fBH/ZXIKm3SmFWx4AxDZ0Pql3SPqUrFFE6Rllh56iyVKr3KLEI0FxgSz/AwTcwO0
         sooDzQHN+aygsMgzVZGqWTaiYrCmdRXYGuzekPaqbULGDCwMTaGkln0QJbyVcYID94br
         VaOxBZO/8ww93+H16wj1DyB07M+RIoyM4NoJGd5PS8x1wgkew6jU/BEZhRMfnM8/EwDa
         3hnoEZPjkGRyT+bHRg7F3ZyKr0k4wV2ghiGDwIpER39k0ecCsJg0/HjfSFUPNDl05AsO
         dFpQ==
X-Forwarded-Encrypted: i=1; AL+hErGC4cP1CeUQQmQph+VMZZcxmYziPphMk5ji1OIzecr7aqXxAD0JyWgbkGtoHXGdSTeI93m0ysouZPG+Dgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZcJF8uJFKBcWluyTLYfzEuvQSazveJ0MsQ5rZuOtLKPZZMtRu
	wWxPIlqRNS7i0ZsiAtvLwA9GpUBX9Ybs/7+n/SgmoC3eKfcrVdelBPy8KcCRjv5Xjlz4DDrcvFp
	QdYmzxGHtS5dRDukkCs8WFsL0Jef7XR0=
X-Gm-Gg: AZFdTZeQ/brwbwzMZNbAaGKz959+dGTvW+vVeWUN+L6KIUvv1+dD/g5wIv7kqGL0q7a
	4NXKQoWZXXOXK42wc6vUoKwyaF3w2UM+KrrFIX4BONYI2yYyIJrnVZcARNdhHEp3jVJoeUHK3Mo
	HLm3FSeAbnIQAFLlM0VEFAFDu5+tB0kEITY/UYtIKL+Lei5uBpv0Tx9yO/lcUVmHMzvkzY6zxpj
	vstwtL9TSr92M2xVb9UULqBhjMXlLAHhHPLsn+lGvr8kcJc358xUH4GFW9cv7+8S+MdgEI6kXn1
	mEvVwyRMHIWGwPqswFy7ApvJUOeR0KadhTTsp+t7uJ+2je7uJZ27rDtX/qbgWy5JNlKaAgPkPuq
	+BmYXtv2uy1G8XOHjw6TQJovw1UUbLw9vIIdGD6ExwBrn+kdCz37nJ30pBRlXDjUxXzAOgqLLGJ
	JC8za0KPHvlDtIsQ==
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id
 d9443c01a7336-2f58cfeca5emr1624625ad.73.1797643476366; Fri, 18 Dec 2026
 17:24:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200009.99151-1-alizademhdi@gmail.com> <623c31de3a0cb08bbb168a2a44009b9a@kernel.org>
In-Reply-To: <623c31de3a0cb08bbb168a2a44009b9a@kernel.org>
From: Mahdi Alizadeh <alizademhdi@gmail.com>
Date: Fri, 18 Dec 2026 17:24:00 -0800
X-Gm-Features: Aa3M54pay6-47-EghxIzxOZy-VQ-qchV9DY12yB11ffLC88MNC2Wa8ne30mMzxs
Message-ID: <CANes_h+7enq2AeyrXCcs8+LkgABwS8dE85csvBKHJntTDR-9SQ@mail.gmail.com>
Subject: Re: [PATCH] tools/sched_ext: scx_simple, scx_sdt: Clear SCX_WAKE_SYNC
 in select_cpu
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Josh Don <joshdon@google.com>, Barret Rhoden <brho@google.com>, Hao Luo <haoluo@google.com>, 
	sched-ext@lists.linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tejun,

> Wouldn't adding a comment be enough here? These are example schedulers and
> don't have to be fully correct, and it's more useful for them to
> demonstrate sync wakeups. A real scheduler that does sync wakeups would
> need to keep track of the tasks that can only run on that CPU but aren't on
> its local DSQ.

That makes sense. The pinned pipe numbers in v1 point the same way:
both samples did more round trips with the sync pick than without it.
I'll send a v2 that keeps SCX_WAKE_SYNC and adds a comment at the
scx_bpf_select_cpu_dfl() call instead. I'll do the same for patch 1 of
the flatcg series.

Thanks,
Mahdi
