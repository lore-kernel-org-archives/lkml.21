Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523552;
	b=DOyNxea/EJu1Gq0iENm+YhVvGtglekpf6JGzdUrkjpCj/gwyzPZYapBZ6n+QFxB68Yez
	 5Zb3h44tnDa+wh0qE6rq3dva0rCtFngHUCKVAGX97YrjtnbYB2q6yl7epnLHnV9ij89uC
	 zrW3bmCZEXvNF+YREhLi0016WAnXht3AM6/0cLy3KLg5fxcCLedXsE0gD289DhV4ja86o
	 yTKw5RHlAcG3Tkr2AFyxi1151jZHxNBu0gRpk58J4T8hQn8b27EvVI/l2w7+gRrp/Wno0
	 9o4SiRFPFFNIAC0h+a3tlWCQdj3Y03BPpfvZ1wEjj0TmuEbdEU3IssY3E/PjchlNRYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LMDfdFVjjdaN4SWroUQFnJxo77+ab4ncUhkg5Imq3B4=;
	b=JuiyrCCl+IuhAWzfZKy771D5jXw2mQmcPExOKW247HAI5Bw4os4N+ce2vKnLlCGbGJ5b
	 x2eeEc3TqlrIxftiN9UK1kg+E+pQvjf+2QubGkwuWvSD5M1aUX1L2s88RXOGzUWLY8IfY
	 9rBWarQQXgNWsLe7/8GyForXnIVw2FxsTKMDvSfXC3ZU/prU5EDDbaahcQIz4N0r9aZjV
	 hB4XSgpDrq7AhBNZDwFRBFfwVleiOLutC/yZpku1+rCCRr5hWu5kR22uaZGwnwgEq0hp0
	 lbfLlLTNcF/C9mfduQF5y9d0DPtdRMSSWbJkXKOtX0aSe07d5+/dHPY3YewxnK+3kMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TsKqtjd4;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF56606B7EA
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF56606B7EA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TsKqtjd4
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc3706863dso7699075e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523551; x=1798128351; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMDfdFVjjdaN4SWroUQFnJxo77+ab4ncUhkg5Imq3B4=;
        b=TsKqtjd4vY/1Oof2w+0WtWNUJqeCnVs0g/o+Tniwdxe8Py7eMmAx5Zdkazm85fH6yP
         62JJpD9zRmfrXrxUJ8Y+shFDavL+sJZR4jRXECuMdD0lPTH0ny/AUPNGyIZN6JzXknfg
         m2/GpwAllEDUuTl8jHrBIDx/7CrsOWTN5vPSJHpTSn4Q0CfRhmQvLs3sBuWqYbTIOFW6
         475xkQEnEz20jJUVoyIJwfnJYH6PID4VSl44PprxEcDnTEXtKXKodx/18KwlVXRTEhVT
         52eGRmB+Bd1tWI0Q45j8HLxl65TQrgAv+Ll0b+PkEPvsHOabAYVmi9JL94RhbOYWbsir
         8z1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523551; x=1798128351;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMDfdFVjjdaN4SWroUQFnJxo77+ab4ncUhkg5Imq3B4=;
        b=Qo03AckoUthG2d1qq+0Gd3w2xPhhVhmnBIlbuJoSRxsQQQkXO6RvpK//bIXZAxUg0a
         f4j8aGEOI6Uw3/bkBA2/XbAvmeCQnRFr246yQhf/OzVR+O7IUUtBjoSSDVcpSMATVHFB
         5w6n65LglRyUGmtGireo5/uS738TlBNh2c6rK1bU8GW4Y/p3owMhP0qM3DijDIvOy3yI
         CwDtmC9Rb43hsSL/Rb3KkO8Ocfm02XwUb4tOepMxyh9QctTG2AONDamPk9Vv0pCXzo3g
         9WVKAZLMK/+VHjfcj/LhBLLPkpIjO9rs+2ybsCbaOBNQdW0QhaWHIcx7+cF4CW9zkuzR
         axkw==
X-Forwarded-Encrypted: i=1; AL+hErHh+6YHFYjDuWRVUlX/1vCKB+F2xDR9BfB+4Onc5xl7vF/lXY4lq/z+pvZWkFg6lYEsCmtdb1if0Vbg3rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSIMZs820Ir2Z2EOiPWLyzsz8adUr6faP4787s3bMD56PcavGI
	KlnmVh+9mYaGUeiKasehUr6GSkgqylXwHJZNI8ta3HjN2q5S9kj6k+ADdzFgNT0QdMGu5IvlRTF
	o/pdGCXs6t1Kznw==
X-Received: from wmbh20.prod.google.com ([2002:a05:600c:a114:b0:4bc:2a4d:9b44])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a0b:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd9dee88c5mr40337385e9.0.1797523550381;
 Thu, 17 Dec 2026 08:05:50 -0800 (PST)
Date: Thu, 17 Dec 2026 16:05:47 +0000
In-Reply-To: <2026-12-14-1-daily-reply-0015@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214141447.2096622-1-jpiecuch@google.com> <2026-12-14-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217160530.2521315-1-jpiecuch@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST
 warning under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 20:09, Sasha Levin wrote:
>> This is a 6.18.y-only fix: mainline v7.2+ already applied this change in
>> d954004205c1, whose remaining hunks depend on commit 4c95380701f5
>
> d954004205c1 ("sched_ext: Fix rq->core_pick corruption under core scheduling")
> first appears in v7.3-rc1, not v7.2.

Right, will fix in v2.

>> +		 * Under core scheduling, a pick dispatches only when nothing is
>> +		 * locally runnable and can legitimately go idle with @p still
>> +		 * runnable (see do_pick_task_scx()).
>
> do_pick_task_scx() doesn't exist in 6.18, and dispatch there happens
> from balance_scx(), so this comment describes mainline rather than this
> tree. Please write one that fits the 6.18 code.

Will do in v2. The new comment will say that core scheduling can force
the CPU idle even when @p's cookie matches the core's (both are 0), which
is the case this patch fixes.

> 6.12 has the same false warning: it carries
> b7d9c359e5cf ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
> as well. Could you send a v2 for 6.18 with both points fixed, plus a
> 6.12.y version?

Will send v2 for 6.18 and a 6.12.y version shortly.

Thanks,
Kuba
